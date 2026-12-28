local ADDON, AR = ...
local NS = AR.Learn

NS.UI = NS.UI or {}

-- Aspecto de la ventana de profesiones del juego: marco de Blizzard, fondos marrones, bordes y filetes de
-- bronce y letra del juego. Las pestañas rehechas con UI/Native.lua dibujan sus propios paneles.

-- Nombres de fuente: CreateFontString exige la cadena, no el objeto.
local FONTS = {
    title = "GameFontNormalLarge",
    body = "GameFontHighlight",
    normal = "GameFontNormal",
    label = "GameFontNormalSmall",
    small = "GameFontHighlightSmall",
}

-- false = sin textura.
local TEXTURES = {
    white = "Interface\\Buttons\\WHITE8X8",
    window = false,
    tab = false,
    background = "Interface\\Tooltips\\UI-Tooltip-Background",
    border = "Interface\\Tooltips\\UI-Tooltip-Border",
    borderSize = 1,
    -- El grosor del borde de tooltip solo vale con su textura: los marcos lisos siguen con 1 px.
    texturedBorderSize = 16,
    borderInset = 4,
    divider = false,
    dividerHeight = 1,
    rowHighlight = false,
    statusBar = "Interface\\TargetingFrame\\UI-StatusBar",
    help = "Interface\\COMMON\\help-i",
    settings = "Interface\\Buttons\\UI-OptionsButton",
    dropdownArrow = "Interface\\ChatFrame\\ChatFrameExpandArrow",
    pageArrow = false,
    checkMark = false,
    mapCheck = "Interface\\Buttons\\UI-CheckBox-Check",
    knownMark = "Interface\\RaidFrame\\ReadyCheck-Ready",
    dialogBackground = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
    dialogBorder = "Interface\\DialogFrame\\UI-DialogBox-Border",
    mark = false,
    mapPoint = "Waypoint-MapPin-Tracked",
    mapRecipe = "Interface\\Icons\\INV_Scroll_03",
    mapButtonBg = "Interface\\Minimap\\UI-Minimap-Background",
    mapButtonBorder = "Interface\\Minimap\\MiniMap-TrackingBorder",
    mapButtonHighlight = "Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight",
    mapMask = "Interface\\CharacterFrame\\TempPortraitAlphaMask",
    mapArrow = "Interface\\ChatFrame\\ChatFrameExpandArrow",
    questionMark = "Interface\\Icons\\INV_Misc_QuestionMark",
    stepDone = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12|t ",
    stepNow = "|cffffd100>|r ",
    stepNext = "- ",
}

local Theme = {
    name = "blizzard",
    shadow = false,
    fonts = FONTS,
    textures = TEXTURES,
    spacing = { window = 12, xs = 4, s = 8, m = 12, l = 16 },
    sizes = { row = 40, header = 22, icon = 28, itemIcon = 24 },
    mediaIcon = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Icon",
    window = {
        width = 864,
        height = 572,
        templates = { "ButtonFrameTemplate", "PortraitFrameTemplate", "BackdropTemplate" },
        insetLeft = 6,
        insetRight = 6,
        insetTop = 60,
        insetBottom = 6,
    },
    dock = {
        width = 360,
        gap = 66,
        overhangTop = 0,
        overhangBottom = 0,
        scrollTop = 0,
        scrollBottom = 0,
        capWidth = 0,
        capU = 0,
        side = 26,
        titleTop = -28,
        subtitleGap = -7,
        headerRuleTop = -76,
        scrollTopOffset = -84,
        scrollRight = 28,
        scrollBottomOffset = 22,
        footerBottom = 20,
        footerHeight = 28,
        footerRuleOffset = 6,
        buttonWidth = 70,
        buttonHeight = 20,
        buttonReserve = 78,
        sourceLineGap = 8,
    },
    style = {
        panelBoxes = true,
        underlineInputs = false,
        rowSelectedBar = true,
        inkControls = false,
        rowMetaOnSubtitle = false,
        rowHeight = 40,
        rowTitleOffset = -4,
        rowSubtitleOffset = -21,
        rowIconOffset = 0,
        detailLineSpacing = 3,
        detailLineGap = 8,
        detailLinePad = 0,
        detailBlockGap = 22,
        detailLabelHeight = 20,
        detailButtonWidth = 80,
        detailButtonHeight = 20,
        detailButtonReserve = 90,
    },
    colors = {
        background = { 0.10, 0.07, 0.04, 0.92 },
        backgroundDeep = { 0.05, 0.035, 0.02, 0.92 },
        card = { 0.16, 0.11, 0.06, 0.85 },
        cardHover = { 0.26, 0.18, 0.09, 0.90 },
        border = { 0.62, 0.50, 0.30, 1 },
        borderDim = { 0.45, 0.35, 0.22, 1 },
        -- Bronce apagado de los separadores de la ventana de profesiones.
        rule = { 0.52, 0.40, 0.24, 0.8 },
        gold = { 1, 0.82, 0, 1 },
        -- Sobre el mapa del mundo.
        mapLabel = { 1, 0.82, 0.1 },
        mapBg = { 0.08, 0.06, 0.04, 0.94 },
        mapBgHover = { 0.16, 0.12, 0.08, 0.96 },
        mapControlBg = { 0.13, 0.10, 0.07, 0.96 },
        mapBorder = { 0.62, 0.48, 0.22, 1 },
        mapBorderActive = { 1, 0.82, 0.15, 1 },
        mapText = { 0.95, 0.90, 0.78, 1 },
        mapTextDim = { 0.72, 0.65, 0.52, 1 },
        mapIconOn = { 1, 1, 1, 1 },
        mapIconOff = { 0.62, 0.62, 0.62, 0.82 },
        mapRingOn = { 1, 1, 1, 1 },
        mapRingOff = { 0.75, 0.70, 0.58, 0.92 },
        mapRingSoft = { 0.88, 0.84, 0.74, 0.95 },
        goldBright = { 1, 0.86, 0.35, 1 },
        goldDeep = { 0.55, 0.45, 0.20, 1 },
        wood = { 0.05, 0.035, 0.02, 1 },
        woodHi = { 0.30, 0.22, 0.12, 1 },
        parchment = { 0.16, 0.11, 0.06, 1 },
        parchmentDark = { 0.20, 0.14, 0.08, 1 },
        parchmentEdge = { 0.62, 0.50, 0.30, 1 },
        parchmentLight = { 0.22, 0.16, 0.09, 1 },
        ink = { 1, 1, 1, 1 },
        inkSoft = { 0.72, 0.72, 0.72, 1 },
        text = { 1, 1, 1, 1 },
        textDim = { 0.72, 0.72, 0.72, 1 },
        rowTitle = { 1, 0.82, 0, 1 },
        chromeText = { 0.80, 0.80, 0.80, 1 },
        chromeTextDim = { 0.62, 0.62, 0.62, 1 },
        chromeHighlight = { 1, 0.82, 0, 1 },
        bar = { 0.58, 0, 0.55, 1 },
        xp = { 0.58, 0, 0.55, 1 },
        unconfirmed = { 0.50, 0.50, 0.55, 1 },
        rested = { 0, 0.39, 0.88, 1 },
        highlight = { 1, 1, 1, 0.08 },
        rowSelected = { 0.60, 0.45, 0.15, 0.35 },
        rowAltA = { 0, 0, 0, 0 },
        rowAltB = { 0, 0, 0, 0 },
        panelTint = { 0.16, 0.11, 0.06, 0.85 },
        panelBorderTint = { 0.62, 0.50, 0.30, 1 },
        tooltipText = { 1, 1, 1, 1 },
        statusKnown = { 0.62, 0.62, 0.62, 1 },
        statusAvailable = { 0.30, 0.95, 0.30, 1 },
        statusSoon = { 1.00, 0.88, 0.20, 1 },
        statusFar = { 1.00, 0.55, 0.15, 1 },
        statusUnknown = { 0.95, 0.95, 0.95, 1 },
        statusUnavailable = { 0.50, 0.50, 0.52, 1 },
        statusMissing = { 0.96, 0.86, 0.46, 1 },
        skillOptimal = { 1.0, 0.5, 0.25, 1 },
        skillMedium = { 1, 1, 0, 1 },
        skillEasy = { 0.25, 0.75, 0.25, 1 },
        skillTrivial = { 0.5, 0.5, 0.5, 1 },
        -- Talentos: «nuevo» y «cambiado» no son estados de aprendizaje.
        talentNew = { 0.36, 0.78, 0.36, 1 },
        talentChanged = { 0.96, 0.62, 0.24, 1 },
        -- El cuadro emergente del mapa tiene fondo oscuro: sus estados van aparte.
        statusOnDark = {
            available = { 0.30, 0.95, 0.30 },
            soon = { 1.00, 0.88, 0.20 },
            far = { 1.00, 0.55, 0.15 },
            known = { 0.62, 0.62, 0.62 },
            unknown = { 0.95, 0.95, 0.95 },
            unavailable = { 0.50, 0.48, 0.45 },
            missing = { 0.96, 0.86, 0.46 },
        },
    },
}

local function clamp(value)
    value = tonumber(value) or 0
    if value < 0 then return 0 end
    if value > 1 then return 1 end
    return value
end

function Theme.Hex(color)
    color = type(color) == "table" and color or {}
    local r = math.floor(clamp(color[1]) * 255 + 0.5)
    local g = math.floor(clamp(color[2]) * 255 + 0.5)
    local b = math.floor(clamp(color[3]) * 255 + 0.5)
    return string.format("ff%02x%02x%02x", r, g, b)
end

function Theme.SegmentsText(segments)
    local parts = {}
    for _, segment in ipairs(segments or {}) do
        local text = tostring(segment.text or "")
        if segment.color then
            text = string.format("|c%s", Theme.Hex(segment.color)) .. text .. "|r"
        end
        parts[#parts + 1] = text
    end
    return table.concat(parts)
end

NS.UI.Theme = Theme
