local mock = dofile("tests/wowmock.lua")
local present = { player=true, pet=true, party1=true, target=true }
local values = { player={false, 95}, pet={false, 50}, party1={true, 100} }
function UnitExists(unit) return present[unit] == true end
function UnitCanAttack(_, unit) return unit == "target" end
function UnitName(unit) return ({target="Enemy", targettarget="Enemy", player="Hero", pet="Pup", party1="Friend"})[unit] end
function UnitDetailedThreatSituation(unit) local v=values[unit]; if v then return v[1], 0, v[2], v[2], 10 end end
function PlaySound(id) mock.sound = (mock.sound or 0) + 1; mock.soundId=id end
SOUNDKIT={RAID_WARNING=42}
local AR=mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder"); mock.event("PLAYER_LOGIN")
local threat=AR.Threat
threat:Refresh()
local f=threat.frame
assert(f:IsShown() and f.rows[1].label.text:find("Friend") and f.rows[1].bar.color[1] > 0.8, "aggro sorts first and is red")
assert(f.rows[1].mark.text == AR.L.THREAT_AGGRO and f.rows[1].mark:IsShown() and not f.rows[2].mark:IsShown(), "aggro mark only on the tanking unit")
assert(f.rows[1].percent.text == "100%" and f.rows[2].percent.text == "95%" and f.rows[3].percent.text == "50%", "row ordering")
assert(f.rows[1].bar.color[1] == 0.9 and f.rows[2].bar.color[2] == 0.55 and f.rows[3].bar.color[3] == 0.35, "aggro, high and safe colours")
AR.Settings:Set("threat.warn", "70"); AR.Settings:Set("threat.sound", true); threat.warned=false; threat:Refresh()
assert(mock.sound == 1, "warning sound plays once on entry")
threat:Refresh(); assert(mock.sound == 1, "warning sound does not repeat")
AR.State.inCombat = true
local oldLockdown = InCombatLockdown
InCombatLockdown = function() return true end
AR.Settings:Set("threat.warn", "off"); threat:Refresh()
assert(f.backdropBorder[1] ~= 0.9, "no warning border")
AR.Settings:Set("threat.warn", "70"); threat:Refresh()
assert(f.backdropBorder[1] == 0.9, "warning border changes in combat")
AR.Settings:Set("threat.view", "self"); threat:Refresh()
assert(f.backdropBorder[1] == 0.9, "self view also warns when grouped")
AR.Settings:Set("threat.view", "group")
InCombatLockdown = oldLockdown
AR.State.inCombat = false
local number = threat.numberFrame
assert(AR.Settings:Get("threat.style") == "both" and f:IsShown() and number:IsShown(), "both by default")
assert(number.text.text == "95%" and number.text.textColor[1] == 0.9, "own percentage, red while warning")
AR.Settings:Set("threat.warn", "off"); threat:Refresh(); assert(number.text.textColor[2] == 0.55, "orange from 80")
AR.Settings:Set("threat.style", "bars"); assert(f:IsShown() and not number:IsShown())
AR.Settings:Set("threat.style", "number"); assert(not f:IsShown() and number:IsShown())
AR.Settings:Set("threat.view", "self"); assert(number.text.text == "95%")
values.player = nil; threat:Refresh(); assert(not number:IsShown(), "no own data, no number")
values.player = { false, 95 }
AR.Settings:Set("threat.view", "group"); AR.Settings:Set("threat.style", "both"); AR.Settings:Set("threat.warn", "70")
-- Friendly target falls back to its attackable target.
function UnitCanAttack(_, unit) return unit == "targettarget" end
present.targettarget=true; present.target=false; threat:Refresh(); assert(f.enemy.text == "Enemy")
-- Self view keeps only the player row.
AR.Settings:Set("threat.view", "self"); threat:Refresh(); assert(threat.rows == 1 and f.rows[1]:IsShown() and f.rows[2]:IsShown() == false)
-- Secret results preserve fixed order and neutral colors without evaluating secret booleans.
local secretValue=setmetatable({}, {__eq=function() error("secret comparison") end})
function issecretvalue(value) return rawequal(value, secretValue) end
values.player={secretValue, 90}; values.pet={false,100}; values.party1={false,70}
AR.Settings:Set("threat.view", "group"); threat:Refresh()
assert(f.rows[1].label.text==AR.L.THREAT_YOU and f.rows[1].bar.color[1] < 0.8 and not f.rows[1].mark:IsShown(), "secret data: neutral colour and no aggro mark")
assert(threat.numberFrame.text.text == "90%" and threat.numberFrame.text.textColor[2] == 0.82, "secret data: plain number")
-- No pet/group hides unless solo display is enabled; disabled module hides.
present.pet=false; present.party1=false; AR.Settings:Set("threat.solo", false); threat:Refresh(); assert(not f:IsShown())
AR.Settings:Set("threat.solo", true); threat:Refresh(); assert(f:IsShown())
AR.Settings:Set("threat.enabled", false); assert(not f:IsShown() and not threat.numberFrame:IsShown())
-- Settings panel lifecycle drives the preview and restores real data on close.
AR.Settings:Set("threat.enabled", true); local panel=AR.UI.SettingsPanel; panel:Open()
assert(threat.frame:IsShown() and panel.frame:IsShown() and f.enemy.text == AR.L.THREAT_ENEMY_SAMPLE)
assert(panel.rows["threat.enabled"] and panel.rows["threat.view"] and panel.rows["threat.scale"], "threat settings section")
assert(panel.sections.threat and panel.sections.threat.header.text == AR.L.SETTINGS_SECTION_THREAT and panel.sections.general and panel.reposition, "Recolocar stays in General")
local scaleRow = panel.rows["threat.scale"]; scaleRow.plus:RunScript("OnClick")
assert(math.abs(AR.Settings:Get("threat.scale") - 1.05) < 0.001 and math.abs(f.scale - 1.05) < 0.001, "scale applies at once")
assert(f.rows[1].percent.text == "100%" and f.rows[2].percent.text == "76%" and f.rows[3].percent.text == "42%", "preview rows")
panel:Close(); assert(not panel.frame:IsShown() and f.enemy.text == "Enemy" and threat.rows == 1, "real data after preview")
panel:Open(); AR.Settings:Set("threat.enabled", false); AR.Settings:Set("threat.enabled", true)
assert(f:IsShown() and f.enemy.text == AR.L.THREAT_ENEMY_SAMPLE, "preview after enabling with settings open")
panel:Close()
-- Missing API: the module is unavailable and nothing is drawn.
AR.Settings:Set("threat.enabled", false)
local savedAPI = UnitDetailedThreatSituation
UnitDetailedThreatSituation = nil
AR.Settings:Set("threat.enabled", true)
assert(AR.Modules:Status().threat.state == "unavailable" and not f:IsShown())
UnitDetailedThreatSituation = savedAPI
AR.Settings:Set("threat.enabled", false); AR.Settings:Set("threat.enabled", true)
assert(AR.Modules:Status().threat.state == "enabled")
