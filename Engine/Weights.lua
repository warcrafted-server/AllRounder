local ADDON, AR = ...

AR.Engine = AR.Engine or {}
AR.Engine.Weights = {
    VALUE = {
        default = 50,
        turnin = 90,
        trainer = 80,
        classquest = 70,
        objective = 75,
        bonus = 85,
        legacy = 40,
        rewardquest = 60,
        sleepingbag = 95,
        bagquest = 78,
        bagvendor = 76,
        weaponquest = 72,
        dungeon = 55,
        library = 55,
        librarian = 88,
        profession = 58,
        pvp = 52,
    },
    CONF = {
        CJ = 1.0,
        VC = 0.9,
        FF = 0.85,
        HC = 0.6,
        EST = 0.5,
        DESC = 0,
    },
    GOAL = {
        default = 1,
        xp = 1,
        legacy = 1,
        professions = 1,
        collect = 1,
    },
    WINDOW_DECAY = 5,
    URGENCY_MAP = 0.2,
    URGENCY_EXPIRING = 0.3,
    URGENCY_MAX = 0.5,
    N = 5,
}
