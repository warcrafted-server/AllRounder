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
-- La vista previa enseña datos de muestra y al quitarla vuelven los reales.
AR.Settings:Set("threat.enabled", true); AR.Screen:SetPreview(true)
assert(f:IsShown() and f.enemy.text == AR.L.THREAT_ENEMY_SAMPLE)
assert(f.rows[1].percent.text == "100%" and f.rows[2].percent.text == "76%" and f.rows[3].percent.text == "42%", "preview rows")
AR.Settings:Set("threat.scale", 1.05); assert(math.abs(f.scale - 1.05) < 0.001, "scale applies at once")
AR.Settings:Set("threat.enabled", false); AR.Settings:Set("threat.enabled", true)
assert(f:IsShown() and f.enemy.text == AR.L.THREAT_ENEMY_SAMPLE, "la muestra sigue al volver a activarla")
mock.event("PLAYER_REGEN_DISABLED"); assert(not AR.Screen.preview and f.enemy.text == "Enemy", "al entrar en combate, datos reales")
mock.event("PLAYER_REGEN_ENABLED")
AR.Screen:SetPreview(true); AR.Screen:SetPreview(false)
assert(f.enemy.text == "Enemy" and threat.rows == 1, "real data after preview")
-- Missing API: the module is unavailable and nothing is drawn.
AR.Settings:Set("threat.enabled", false)
local savedAPI = UnitDetailedThreatSituation
UnitDetailedThreatSituation = nil
AR.Settings:Set("threat.enabled", true)
assert(AR.Modules:Status().threat.state == "unavailable" and not f:IsShown())
UnitDetailedThreatSituation = savedAPI
AR.Settings:Set("threat.enabled", false); AR.Settings:Set("threat.enabled", true)
assert(AR.Modules:Status().threat.state == "enabled")

-- Aviso de Desvanecer: solo sacerdote que lo conoce, con el aviso y fuera de reutilización.
values = { player={false, 95}, pet={false, 50}, party1={true, 100} }
present.pet=true; present.party1=true; present.target=true; present.targettarget=false
function UnitCanAttack(_, unit) return unit == "target" end
function issecretvalue() return false end
mock.now = 123
AR.State.char.class = "PRIEST"
local fadeKnown = { [586] = true }
AR.State.spells.isKnown = function(id) return fadeKnown[id] == true end
C_Spell.GetSpellCooldown = function() return { startTime = 0, duration = 0 } end
AR.Settings:Set("threat.view", "group"); AR.Settings:Set("threat.style", "both"); AR.Settings:Set("threat.warn", "70")
threat:Refresh()
assert(f:IsShown() and number:IsShown() and number.fade:IsShown() and number.fade.text == AR.L.THREAT_FADE and not f.fade:IsShown(), "con número, el texto sale a su lado")
AR.Settings:Set("threat.style", "bars"); threat:Refresh()
assert(f:IsShown() and not number:IsShown() and f.fade:IsShown() and f.fade.text == AR.L.THREAT_FADE and not number.fade:IsShown(), "con barras, el texto sale junto al marco")
C_Spell.GetSpellCooldown = function() return { startTime = 100, duration = 30 } end
threat:Refresh(); assert(not f.fade:IsShown() and not number.fade:IsShown(), "en reutilización no sale el texto")
C_Spell.GetSpellCooldown = function() return { startTime = 122.9, duration = 1.2 } end
threat:Refresh(); assert(f.fade:IsShown(), "la reutilización global no cuenta")
local secretNumber = {}
function issecretvalue(value) return rawequal(value, secretNumber) end
C_Spell.GetSpellCooldown = function() return { startTime = secretNumber, duration = secretNumber } end
threat:Refresh(); assert(not f.fade:IsShown(), "valores secretos: sin texto y sin error")
C_Spell.GetSpellCooldown = function() error("no disponible") end
threat:Refresh(); assert(not f.fade:IsShown(), "si la API falla no se muestra el texto")
function issecretvalue() return false end
C_Spell.GetSpellCooldown = function() return { startTime = 0, duration = 0 } end
fadeKnown = {}
AR.Settings:Set("threat.style", "both"); threat:Refresh()
assert(not number.fade:IsShown() and not f.fade:IsShown(), "sin el hechizo no sale el texto")
fadeKnown = { [586] = true }
AR.State.char.class = "MAGE"; threat:Refresh()
assert(number:IsShown() and not number.fade:IsShown(), "otra clase no ve el texto")
AR.State.char.class = "PRIEST"
AR.Settings:Set("threat.warn", "off"); threat:Refresh()
assert(not number.fade:IsShown() and not f.fade:IsShown(), "sin aviso de amenaza no sale el texto")
AR.Settings:Set("threat.warn", "70"); threat:Refresh()
assert(number.fade:IsShown(), "el texto vuelve con el aviso")
AR.Settings:Set("threat.enabled", false)
assert(not number.fade:IsShown() and not f.fade:IsShown(), "al ocultarse el aviso se oculta el texto")
