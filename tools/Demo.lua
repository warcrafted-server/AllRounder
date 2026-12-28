local _, AR = ...

-- Solo en la copia de desarrollo (lo añade tools/toc_dev.py): un personaje de muestra y las capturas de la ficha, en los dos idiomas.
-- No toca lo guardado: los datos del jugador se apartan y vuelven al terminar, al recargar o al salir.
local NS, Main, State = AR.Learn, AR.UI.Main, AR.State
local Known, Common = NS.Known, NS.UI.Common
local Demo = {}
AR.Demo = Demo

local LEVEL, KNOWN_LEVEL, CLASS, CLASS_ID, RACE_ID, JUNGLE, FLAY = 34, 32, "PRIEST", 5, 5, 1434, 15407
local FIELDS = { "char", "loc", "quests", "auras", "spells", "talents", "library", "inCombat" }
local real = { Refresh = AR.StateManager.Refresh, Current = Known.Current, Characters = Known.Characters, Collect = Known.CollectState }
local mine

local function say(text) print("|cffffd100AllRounder:|r " .. text) end

local function repaint()
    AR.StateManager.Refresh = real.Refresh
    AR.Engine:Restore("demo")
    AR.StateManager:Refresh()
    Main:Refresh(true)
end

local function restore()
    if not mine then return end
    local saved = mine
    mine = nil
    for _, field in ipairs(FIELDS) do State[field] = saved.state[field] end
    AllRounderCharDB, NS.charDB = saved.char, saved.learn
    AllRounderDB.window.tab, AllRounderDB.window.views, Main.selected = saved.tab, saved.views, saved.tab or "now"
    AR.StateManager.Refresh, Known.Current, Known.Characters, Known.CollectState = real.Refresh, real.Current, real.Characters, real.Collect
end

local function nameOf(npc)
    return AR.Data:Name(AR.Data.spots[npc] or AR.Data.npcs[npc]) or "?"
end

-- Los textos de las misiones salen de los datos del addon: así cambian con el idioma.
local function quests()
    local inLog, objectives = {}, {}
    local function add(id, complete, kind, target, have, need)
        local title = AR.Data:Name(AR.Data.quests[id])
        inLog[id] = { title = title, level = AR.Data.quests[id].lvl, isComplete = complete }
        if complete then return end
        objectives[#objectives + 1] = { questID = id, questTitle = title, type = kind, index = 1, have = have, need = need,
            text = string.format("%s: %d/%d", target, have, need), itemName = kind == "item" and target or nil }
    end
    local english = AR.L._active == AR.L._enUS
    add(186, true)
    add(191, false, "monster", nameOf(736), 4, 10)
    add(194, false, "monster", nameOf(685), 7, 10)
    add(213, false, "item", english and "Tumbled Crystal" or "Cristal volcado", 3, 8)
    add(209, false, "item", english and "Skullsplitter Tusk" or "Colmillo de Machacacráneos", 5, 18)
    State.quests = { inLog = inLog, objectives = objectives, items = {}, isCompleted = mine.state.quests.isCompleted, missingByName = function() end }
end

function Demo.Start()
    if mine then return end
    local window = AllRounderDB.window or {}
    AllRounderDB.window = window
    mine = { state = {}, char = AllRounderCharDB, learn = NS.charDB, tab = window.tab, views = window.views }
    for _, field in ipairs(FIELDS) do mine.state[field] = State[field] end
    AllRounderCharDB, NS.charDB, window.views = {}, {}, {}
    AR.StateManager.Refresh = function() end
    local known = {}
    for _, spell in ipairs(AR.Data.classSpells[CLASS]) do known[spell.id] = spell.lvl <= KNOWN_LEVEL end
    State.char = { level = LEVEL, xp = 31400, xpMax = 48200, rested = 26500, resting = true, class = CLASS, race = "Scourge", raceID = RACE_ID,
        faction = "Horde", money = 486000,
        gear = setmetatable({}, { __index = function(_, slot) return 27 + slot * 5 % 7 end }) }
    State.loc = { mapID = JUNGLE, x = 0.356, y = 0.108 }
    State.auras, State.talents, State.inCombat = {}, { unspent = false }, false
    State.spells = { isKnown = function(id) return known[id] == true end }
    local owned, count, total = {}, 0, 0
    for item in pairs(AR.Data.books) do
        total = total + 1
        if total % 3 > 0 then owned[item], count = true, count + 1 end
    end
    State.library = { owned = owned, bags = {}, turnedIn = owned, ownedCount = count, bagCount = 0, turnedInCount = count, total = total }
    local learned = { [FLAY] = true }
    for id, yes in pairs(known) do if yes then learned[id] = true end end
    local sample = { class = CLASS_ID, level = LEVEL, race = RACE_ID, fac = "H", spells = learned }
    function Known.Current() return sample end
    function Known.Characters() return {} end
    function Known.CollectState(_, entry) return entry.tipo == 2 and entry.id % 4 == 0 end
    quests()
    AR.Engine:Restore("demo")
    Main:Refresh(true)
end

function Demo.Stop()
    restore()
    repaint()
end

-- Lo que da el cliente sale en su idioma: para las capturas en inglés se cambia el texto ya pintado.
local ITEMS = "7723:Mograine's Might;7724:Gauntlets of Divinity;7726:Aegis of the Scarlet Commander;3456:Dog Whistle;7682:Torturing Poker;7683:Bloody Brass Knuckles;7684:Bloodmage Mantle;7685:Orb of the Forgotten Seer;7686:Ironspine's Eye;7687:Ironspine's Fist;7688:Ironspine's Ribcage;7689:Morbid Dawn;7690:Ebon Vise;7691:Embalmed Shroud;7708:Necrotic Wand;7709:Blighted Leggings;7710:Loksey's Training Stick;7711:Robe of Doan;7712:Mantle of Doan;7713:Illusionary Rod;7714:Hypnotic Blade;7717:Ravager;7718:Herod's Shoulder;7719:Raging Berserker's Helm;7720:Whitemane's Chapeau;7721:Hand of Righteousness;7722:Triune Amulet;7731:Ghostshard Talisman;7756:Dog Training Gloves;10330:Scarlet Leggings;19507:Inquisitor's Shawl;19508:Branded Leather Bracers;19509:Dusty Mail Boots;274290:Painwalker Buckler;274291:Polished Skullcap;274292:Houndmaster Boomerang;274293:Spellsever Crossbow;274294:Library Walkers;274295:Band of Crimson Light;1529:Jade;10603:Schematic: Catseye Ultra Goggles;15928:Silver-thread Rod;216748:Grimoire of Portal of Summoning;217249:Pattern: Earthen Silk Belt;217251:Pattern: Crimson Silk Shoulders;217264:Pattern: Guardian Leather Bracers;251350:Plans: Veteran's Chain Helm;251351:Plans: Guard's Chain Helm;251352:Plans: Protector's Chain Helm;251353:Plans: Acolyte's Chain Helm;251354:Plans: Crusader's Chain Helm;251398:Plans: Officer's Boots;251399:Plans: Sentinel's Boots;251400:Plans: Warder's Boots;251401:Plans: Prefect's Boots;251402:Plans: Justicar's Boots;252455:Defender's Leather Helm;252456:Totemic Leather Helm;252814:Pattern: Brawler's Leather Helm;252815:Pattern: Trapper's Leather Helm;252816:Pattern: Defender's Leather Helm;252817:Pattern: Totemic Leather Helm;252818:Pattern: Stormrider's Leather Helm;252819:Pattern: Wisdom's Leather Helm;252843:Pattern: Prowler's Leather Shoes;252844:Pattern: Skulker's Leather Shoes;252845:Pattern: Warden's Leather Shoes;252846:Pattern: Skycaller's Leather Shoes;252847:Pattern: Mender's Leather Shoes;252896:Pattern: Stalker's Mail Boots;252897:Pattern: Skycaller's Mail Boots;252898:Pattern: Skirmisher's Mail Boots;252899:Pattern: Mender's Mail Boots;253976:Pattern: Filigreed Pristine Circlet;253978:Pattern: Filigreed Silky Circlet;253980:Pattern: Filigreed Flame Circlet;253982:Pattern: Filigreed Shadow Circlet;253984:Pattern: Filigreed Pearly Circlet;253986:Pattern: Filigreed Shining Circlet;254038:Pattern: Gilded Cord;254040:Pattern: Frothing Cord;254042:Pattern: Fiery Cord;254044:Pattern: Black Cord;254046:Pattern: Golden Cord;254048:Pattern: Radiant Cord;262889:Sealed Expert's Writ;273109:Blueprint: Trapper's Workbench"
local SPELLS = "458:Brown Horse;459:Gray Wolf;468:White Stallion;470:Black Stallion;471:Palomino Stallion;472:Pinto Horse;578:Black Wolf;579:Red Wolf;580:Large Timber Wolf;581:Winter Wolf;4055:Mechanical Squirrel;6648:Chestnut Mare;6653:Dire Wolf;6654:Brown Wolf;6777:Gray Ram;6896:Black Ram;6897:Blue Ram;6898:White Ram;6899:Brown Ram;8394:Striped Frostsaber;8395:Emerald Raptor;8980:Skeletal Horse;10673:Summon Bombay;10674:Summon Cornish Rex;10675:Summon Maine Coon;10676:Summon Orange Tabby;10677:Summon Siamese;10678:Summon Silver Tabby;10679:Summon White Kitten;10680:Summon Cockatiel;10682:Summon Hyacinth Macaw;10683:Summon Green Wing Macaw;10684:Summon Senegal;10685:Summon Ancona;10688:Summon Cockroach;10695:Summon Dark Whelpling;10696:Summon Azure Whelpling;10697:Summon Crimson Whelpling;10698:Summon Emerald Whelpling;10699:Summon Bronze Whelpling;10703:Summon Wood Frog;10704:Summon Tree Frog;10705:Summon Eagle Owl;10706:Summon Hawk Owl;10707:Summon Great Horned Owl;10709:Summon Prairie Dog;10711:Summon Snowshoe Rabbit;10712:Summon Arctic Hare;10714:Summon Black Kingsnake;10716:Summon Brown Snake;10717:Summon Crimson Snake;10787:Panther;10788:Leopard;10789:Spotted Frostsaber;10790:Tiger;10792:Spotted Panther;10793:Striped Nightsaber;10796:Turquoise Raptor;10799:Violet Raptor;10873:Red Mechanostrider;10969:Blue Mechanostrider;11825:Electrified Net;11826:Electromagnetic Gigaflux Reactivator;12243:Summon Mechanical Chicken;13548:Summon Farm Chicken;15048:Summon Bomb;15049:Summon Robot;15067:Summon Sprite Darter Hatchling;15648:Summon Corrupted Kitten;15779:White Mechanostrider;16055:Nightsaber;16056:Frostsaber;16058:Primal Leopard;16059:Tawny Sabercat;16060:Golden Sabercat;16080:Red Wolf;16081:Arctic Wolf;16082:Palomino Stallion;16083:White Stallion;16084:Mottled Red Raptor;17229:Winterspring Frostsaber;17450:Ivory Raptor;17453:Green Mechanostrider;17454:Unpainted Mechanostrider;17455:Purple Mechanostrider;17456:Red & Blue Mechanostrider;17458:Fluorescent Green Mechanostrider;17459:Icy Blue Mechanostrider;17460:Frost Ram;17461:Black Ram;17462:Red Skeletal Horse;17463:Blue Skeletal Horse;17464:Brown Skeletal Horse;17465:Green Skeletal Warhorse;17468:Pet Fish;17469:Pet Stone;17481:Rivendare's Deathcharger;17707:Summon Panda;17708:Summon Diablo;17709:Summon Zergling;18363:Riding Kodo;18989:Gray Kodo;18990:Brown Kodo;18991:Green Kodo;18992:Teal Kodo;19772:Summon Lifelike Toad;22717:Black War Steed;22718:Black War Kodo;22719:Black Battlestrider;22720:Black War Ram;22721:Black War Raptor;22722:Red Skeletal Warhorse;22723:Black War Tiger;22724:Black War Wolf;23219:Swift Mistsaber;23220:Swift Dawnsaber;23221:Swift Frostsaber;23222:Swift Yellow Mechanostrider;23223:Swift White Mechanostrider;23225:Swift Green Mechanostrider;23227:Swift Palomino;23228:Swift White Steed;23229:Swift Brown Steed;23238:Swift Brown Ram;23239:Swift Gray Ram;23240:Swift White Ram;23241:Swift Blue Raptor;23242:Swift Olive Raptor;23243:Swift Orange Raptor;23246:Purple Skeletal Warhorse;23247:Great White Kodo;23248:Great Gray Kodo;23249:Great Brown Kodo;23250:Swift Brown Wolf;23251:Swift Timber Wolf;23252:Swift Gray Wolf;23338:Swift Stormsaber;23428:Summon Albino Snapjaw;23429:Summon Loggerhead Snapjaw;23430:Summon Olive Snapjaw;23431:Summon Leatherback Snapjaw;23432:Summon Hawksbill Snapjaw;23509:Frostwolf Howler;23510:Stormpike Battle Charger;23530:Summon Tiny Red Dragon;23531:Summon Tiny Green Dragon;23811:Summon Jubling;24242:Swift Razzashi Raptor;24252:Swift Zulian Tiger;24576:Chromatic Mount;25162:Summon Disgusting Oozeling;25849:Summon Baby Shark;25953:Summon Blue Qiraji Battle Tank;26010:Summon Tranquil Mechanical Yeti;26054:Summon Red Qiraji Battle Tank;26055:Summon Yellow Qiraji Battle Tank;26056:Summon Green Qiraji Battle Tank;26541:Summon Helper;27570:Summon Peddlefeet;28487:Summon Terky;28505:Summon Poley;28871:Summon Spirit of Summer;29059:Skeletal Steed;30174:Riding Turtle;42609:Sinister Squashling;64659:Venomhide Ravasaur;104047:Lunar Lantern;104049:Festival Lantern;142880:Blossoming Ancient;330659:Summon Panda;429856:Summon Sentinel Nightsaber;429857:Summon Outrider Wolf;436288:Mottled Blood Raptor;1214283:Swift Spectral Tiger;1277329:Green Skeletal Horse;1277330:Dark Skeletal Horse;1277336:Purple Skeletal Horse;1281641:Summon Musical Gustjumper;1283932:Summon Uber Diablo;1286011:Swift Empyrean Galestrider;1286021:Swift Regal Galestrider;1286022:Swift Stormy Galestrider;1286024:Empyrean Galestrider;1286025:Regal Galestrider;1286026:Stormy Galestrider;1286629:Summon Snowy Wolf Pup;1294897:Striped Dawnsaber;1295387:Ochre Skeletal Warhorse;1295678:Umber Galestrider;1295683:Swift Umber Galestrider;1295738:Summon Wild Chicken;1296202:Rat Familiar;1297608:Summon Excitable Slime;1298450:White Kodo;1298496:Black Skeletal Horse;1299341:Summon Bitter Baitling;1301636:Pack Kodo;1302196:Summon Prairie Wolf Pup;1302285:Frog Familiar;1302303:Cat Familiar;1302650:Summon Spectral Bear Cub;1302661:Spectral Bear;1303075:Lavender Kodo;1308283:Summon Shadowgale Squirrel;1308870:Summon Weevil K. Neevil;1309208:Cerulean Prideclaw;1309405:Veteran Adventurer's Loyal Companion;1309420:Summon Pachimari;1309423:Galestrider Chick;1309545:Summon Plagued Cockroach;1309546:Summon Undercity Cockroach;1309547:Summon Jungle Boa;1309730:Summon Brown Ground Squirrel;1309736:Summon Red Ground Squirrel;1309752:Summon Brown Rabbit;1310329:Summon Diablo;1310330:Summon Zergling;1310331:Summon Panda;1312880:Summon Baby Crocolisk;1314120:Summon Condor Hatchling;1315267:Summon Tallstrider Hatchling;1315451:Summon Minfernal;1316778:Summon Minimule;1318286:Summon Azurky;1320758:Summon Spawn of Grubthor;1321200:Verdant Sea Turtle;1321221:Crimson Rooster;1321233:Spectral Wolf Pack"
local SLOTS = { HEAD = "Head", NECK = "Neck", SHOULDER = "Shoulder", CLOAK = "Back", CHEST = "Chest", ROBE = "Chest", WRIST = "Wrist", HAND = "Hands",
    WAIST = "Waist", LEGS = "Legs", FEET = "Feet", FINGER = "Finger", TRINKET = "Trinket", WEAPON = "One-Hand", SHIELD = "Off Hand",
    ["2HWEAPON"] = "Two-Hand", WEAPONMAINHAND = "Main Hand", WEAPONOFFHAND = "Off Hand", HOLDABLE = "Held In Off-hand", RANGED = "Ranged",
    RANGEDRIGHT = "Ranged" }
local KINDS = { [4] = { [0] = "Miscellaneous", "Cloth", "Leather", "Mail", "Plate", [6] = "Shields" }, [2] = { [0] = "One-Handed Axes", "Two-Handed Axes",
    "Bows", "Guns", "One-Handed Maces", "Two-Handed Maces", "Polearms", "One-Handed Swords", "Two-Handed Swords", [10] = "Staves", [13] = "Fist Weapons",
    [15] = "Daggers", [18] = "Crossbows", [19] = "Wands" } }
local CLASSES = { WARRIOR = "Warrior", PALADIN = "Paladin", HUNTER = "Hunter", ROGUE = "Rogue", PRIEST = "Priest", SHAMAN = "Shaman", MAGE = "Mage",
    WARLOCK = "Warlock", DRUID = "Druid" }
-- Las dos descripciones que salen en las capturas, con los números que dé el cliente.
local PAIN = 2767
local TEXTS = {
    [PAIN] = "A word of darkness that causes %s Shadow damage over %s sec.",
    [FLAY] = "Assault the target's mind with Shadow energy, causing %s Shadow damage over %s sec and slowing their movement speed by %s%%.",
}

local words
local function dictionary()
    if words then return words end
    words = {}
    local function put(own, english) if type(own) == "string" and own ~= "" and english then words[own] = english end end
    for id, name in ITEMS:gmatch("(%d+):([^;]+)") do put(C_Item.GetItemNameByID(tonumber(id)), name) end
    for id, name in SPELLS:gmatch("(%d+):([^;]+)") do put(C_Spell.GetSpellName(tonumber(id)), name) end
    for _, spell in ipairs(AR.Data.classSpells[CLASS]) do put(C_Spell.GetSpellName(spell.id), spell.name.en) end
    for _, talent in ipairs(NS.Data.talents[CLASS_ID]) do put(C_Spell.GetSpellName(talent.spell), talent.en) end
    for id, zone in AR.DataPairs(AR.Data.zones) do
        local info = C_Map.GetMapInfo(id)
        put(info and info.name, (zone.name or zone).en)
    end
    for slot, name in pairs(SLOTS) do put(_G["INVTYPE_" .. slot], name) end
    for class, list in pairs(KINDS) do for sub, name in pairs(list) do put(C_Item.GetItemSubClassInfo(class, sub), name) end end
    for class, name in pairs(CLASSES) do put(LOCALIZED_CLASS_NAMES_MALE[class], name) end
    for id, text in pairs(TEXTS) do
        local own, numbers = C_Spell.GetSpellDescription(id), {}
        for number in tostring(own):gmatch("%d[%d.,]*") do numbers[#numbers + 1] = number:gsub("[.,]$", "") end
        local ok, english = pcall(string.format, text, unpack(numbers))
        if ok then put(own, english) end
    end
    return words
end

local function split(text, mark, each)
    local parts, from = {}, 1
    while true do
        local first, last = text:find(mark, from, true)
        parts[#parts + 1] = each(text:sub(from, (first or 0) - 1))
        if not first then return table.concat(parts, mark) end
        from = last + 1
    end
end

local function translate(text)
    if words[text] then return words[text] end
    text = split(text, " · ", function(piece)
        -- «Zona (x, y)»
        local zone, place = piece:match("^(.-)( %(%d.*%))$")
        if words[zone] then return words[zone] .. place end
        return words[piece] or split(piece, ", ", function(bit) return words[bit] or bit end)
    end)
    local own = LOCALIZED_CLASS_NAMES_MALE[CLASS]
    return (text:gsub(own, CLASSES[CLASS]))
end

local function english(frame)
    for _, region in ipairs({ frame:GetRegions() }) do
        local text = region:IsShown() and region.GetText and region:GetText()
        if text and text ~= "" then
            local other = translate(text)
            if other ~= text then region:SetText(other) end
        end
    end
    for _, child in ipairs({ frame:GetChildren() }) do if child:IsShown() then english(child) end end
end

local function speak(inEnglish)
    if inEnglish then
        AR.L._active = AR.L._enUS
        NS.L._active = NS.L._enUS
    else
        AR.SetLocale()
    end
    if mine then quests() end
    AR.Engine:Restore("demo")
    Main:RefreshLanguage()
end

local function sheet(tab, view, module, key)
    return function()
        local list = module and module.list
        if list then list.selectedKey = key end
        Main:SetView(tab, view)
        list = module and module.list
        if list and key and list.selectedKey ~= key then
            list.selectedKey = key
            list:SetModel(list.model)
        end
    end
end

local modules = Main.modules
local flay
for _, talent in ipairs(NS.Data.talents[CLASS_ID]) do if talent.spell == FLAY then flay = "t" .. talent.node end end
local SHEETS = {
    sheet("now", "now", modules.now, "now:here"),
    sheet("class", "class", modules.class, "class:trainer"),
    sheet("class", "class", modules.class, "class:talents"),
    sheet("class", "spells", modules.spells, "s" .. PAIN),
    sheet("class", "talents", modules.talents, flay),
    sheet("dungeons", "dungeons", modules.dungeons, "dungeon:189:summary"),
    sheet("dungeons", "dungeons", modules.dungeons, "dungeon:189:boss:3975"),
    sheet("dungeons", "dungeons", modules.dungeons, "dungeon:189:loot"),
    function()
        sheet("collect", "collect", modules.collect, "c6653")()
        modules.collect.bar.dropdown:SetValue(1)
        modules.collect:Refresh()
    end,
    sheet("collect", "library", modules.library),
}

local backdrop, shield, running
local minimap = AR.MinimapButton.IsOn
local function stage()
    if not backdrop then
        backdrop = CreateFrame("Frame", nil, UIParent)
        backdrop:SetAllPoints()
        local black = backdrop:CreateTexture(nil, "BACKGROUND")
        black:SetAllPoints()
        black:SetColorTexture(0, 0, 0)
        -- Que el ratón no resalte nada.
        shield = CreateFrame("Frame", nil, UIParent)
        shield:SetAllPoints()
        shield:SetFrameStrata("TOOLTIP")
        shield:EnableMouse(true)
    end
    backdrop:SetFrameStrata("DIALOG")
    backdrop:Show()
    shield:Show()
end

local kept
local function open()
    Main:Open()
    local frame = Main.frame
    kept = kept or { strata = frame:GetFrameStrata(), scale = frame:GetScale(), point = { frame:GetPoint(1) } }
    frame:SetFrameStrata("FULLSCREEN_DIALOG")
    frame:SetScale(UIParent:GetHeight() * 0.86 / frame:GetHeight())
    frame:ClearAllPoints()
    frame:SetPoint("CENTER", UIParent, "CENTER")
end

local function close()
    local frame = Main.frame
    Main:Close()
    frame:SetFrameStrata(kept.strata)
    frame:SetScale(kept.scale)
    frame:ClearAllPoints()
    frame:SetPoint(unpack(kept.point))
    kept = nil
end

function Demo.Shoot()
    if running then return end
    if InCombatLockdown() then return say("sal del combate para hacer las capturas.") end
    running = true
    if SettingsPanel and SettingsPanel:IsShown() then SettingsPanel:Close(true) end
    local format, quiet = C_CVar.GetCVar("screenshotFormat"), _G.ActionStatus
    C_CVar.SetCVar("screenshotFormat", "png")
    if quiet then quiet:UnregisterEvent("SCREENSHOT_SUCCEEDED") end
    local queue, count = {}, 0
    local function shot(action, after) queue[#queue + 1] = { action = action, after = after } end
    for _, inEnglish in ipairs({ false, true }) do
        for i, show in ipairs(SHEETS) do
            shot(function()
                if i == 1 then speak(inEnglish) open() end
                show()
            end, inEnglish and function() dictionary() english(Main.frame) end or nil)
        end
    end
    shot(function()
        modules.collect.bar.dropdown:SetValue("all")
        close()
        restore()
        speak(false)
        repaint()
        -- La ventana de opciones es translúcida y está una capa más abajo que la nuestra.
        backdrop:SetFrameStrata("MEDIUM")
        backdrop:SetFrameLevel(9000)
        AR.MinimapButton.IsOn = function() return true end
        AR.UI.OpenSettings()
    end)
    local function step()
        local one = table.remove(queue, 1)
        if not one then
            shield:Hide()
            backdrop:Hide()
            AR.MinimapButton.IsOn = minimap
            if SettingsPanel then SettingsPanel:Close(true) end
            C_CVar.SetCVar("screenshotFormat", format)
            if quiet then quiet:RegisterEvent("SCREENSHOT_SUCCEEDED") end
            running = nil
            return say(count .. " capturas hechas.")
        end
        one.action()
        C_Timer.After(1.5, function()
            -- Se cambia justo antes de la foto: la lista se repinta al llegar datos de objetos.
            if one.after then one.after() end
            C_Timer.After(0.1, function()
                Screenshot()
                count = count + 1
                C_Timer.After(1, step)
            end)
        end)
    end
    stage()
    -- Los objetos se piden antes: el cliente tarda en tenerlos.
    for id in ITEMS:gmatch("(%d+):") do C_Item.RequestLoadItemDataByID(tonumber(id)) end
    for id in pairs(TEXTS) do C_Spell.RequestLoadSpellData(id) end
    Demo.Start()
    C_Timer.After(3, step)
end

AR.Events:On("PLAYER_LOGOUT", restore)
AR.Events:On("PLAYER_LOGIN", function()
    local page, layout = Settings.RegisterVerticalLayoutCategory("AllRounder: capturas")
    layout:AddInitializer(CreateSettingsButtonInitializer("Todas las capturas", "Hacer", Demo.Shoot, "Tarda un minuto. No toques nada hasta que lo diga el chat.", true))
    local setting = Settings.RegisterProxySetting(page, "AllRounder_Demo", "boolean", "Personaje de muestra", false,
        function() return mine ~= nil end, function(first, value)
            if value == nil then value = first end
            if value then Demo.Start() else Demo.Stop() end
        end)
    Settings.CreateCheckbox(page, setting, "Un sacerdote inventado para trastear. Tus datos no cambian y vuelven al apagarlo o recargar.")
    Settings.RegisterAddOnCategory(page)
end)
