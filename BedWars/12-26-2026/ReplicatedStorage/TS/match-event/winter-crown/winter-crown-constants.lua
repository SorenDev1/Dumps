-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    EVENT = "Winter Crown",
    SHATTER = "SHATTER",
    COUNTDOWN_CARD = "WINTER CROWN"
}
local t2 = {
    WARNING = "The Winter Crown lands at the center in %d seconds!",
    ARRIVAL = "The Winter Crown has landed! Mine it out of the ice!",
    ARRIVAL_NO_CAGE = "The Winter Crown has landed! Claim it at the center!",
    SPAWN_NO_CENTER = "This map has no center marker, so the Winter Crown cannot spawn here.",
    SPAWN_ALREADY_ACTIVE = "The Winter Crown is already in play.",
    SPAWN_NOT_RUNNING = "The Winter Crown can only spawn while the match is running.",
    SPAWN_WRONG_GAME_TYPE = "The Winter Crown only spawns in BedWars and Kit Fusion matches.",
    SPAWN_STARTED = "Winter Crown incoming: it lands in %d seconds.",
    SPAWN_KILLED = "The Winter Crown is switched off right now.",
    SPAWN_TITAN_AT_CENTER = "The Titan is on the center. Defeat it before spawning the Winter Crown.",
    TITAN_HELD = "The Titan will spawn once the Winter Crown's ice cage opens.",
    MONARCH_REFUSED = "The Monarch can't spawn while the Winter Crown holds the center.",
    CORONATION_SELF = "You are the Winter King!",
    CORONATION_OWN_TEAM = "%s is the Winter King. Protect them!",
    CORONATION_OTHERS = "%s is the Winter King. Dethrone them!",
    DETHRONED = "%s dethroned %s! The Winter Crown has fallen.",
    DETHRONED_RETURNS = "%s dethroned %s! The crown returns to the center.",
    BANNER_NAME_FORMAT = "<stroke thickness=\"2\" transparency=\"0.5\"><font color=\"%s\"><b>%s</b></font></stroke>",
    KING_FELL = "The Winter King has fallen. The crown returns to the center.",
    KILL_SWITCH = "The Winter Crown has been switched off for this match.",
    ICE_WALL_NO_ROOM = "There's no room for an Ice Wall here.",
    KILL_FEED_CROWN = "Winter Crown",
    KILL_FEED_CROWN_DROPPED = "Winter Crown (dropped)"
}
local t3 = {
    POINTER_DISTANCE_FORMAT = "<b>%sm</b>",
    CAGE_PERCENT_FORMAT = "%d%%",
    RING_CONTESTED = "CONTESTED",
    RING_LOCK_FORMAT = "%ds",
    SHATTER_COMBO_FORMAT = "%s x%d"
}
local v1 = Color3.fromRGB(150, 225, 255)
local t4 = {
    QueueType.BEDWARS_TO1,
    QueueType.BEDWARS_TO2,
    QueueType.BEDWARS_TO4,
    QueueType.BEDWARS_VOICE_CHAT,
    QueueType.BEDWARS_LUCKY_BLOCK,
    QueueType.BEDWARS_LUCKY_BLOCK_TO2,
    QueueType.COMBINED_KIT_TO4,
    QueueType.BEDWARS_5v5,
    QueueType.BEDWARS_16v16,
    QueueType.BEDWARS_RANKED_S18
}
local t5 = {
    GameType.BEDWARS,
    GameType.COMBINED_KIT
}
local t6 = {
    QueueType.BEDWARS_5v5,
    QueueType.BEDWARS_16v16
}
local t7 = {
    warning = 180,
    countdown = 230,
    sweep = 237,
    arrival = 240,
    cageFailsafe = 360
}
local t8 = {
    warning = 10,
    countdown = 20,
    sweep = 27,
    arrival = 30,
    cageFailsafe = 90
}

return {
    WINTER_CROWN_COUNTDOWN_ID = "winter_crown",
    WINTER_CROWN_MIN_DEATHMATCH_TIME = 900,
    WINTER_CROWN_SPAWN_COMMAND_LEAD_TIME = 10,
    getWinterCrownTimeline = function() -- getWinterCrownTimeline | line: 73
        -- upvalues: RunService (copy), t7 (copy), t8 (copy)
        if RunService:IsStudio() then
            return t8
        end

        return t7
    end,
    WinterCrownNames = t1,
    WinterCrownMessages = t2,
    WinterCrownUiText = t3,
    WINTER_CROWN_THEME_COLOR = v1,
    VALID_WINTER_CROWN_QUEUE_TYPES = t4,
    WINTER_CROWN_SPAWN_GAME_TYPES = t5,
    WINTER_CROWN_TWO_TEAM_QUEUE_TYPES = t6,
    WinterCrownCage = {
        HALF_WIDTH_CELLS = 1,
        HOLLOW_HALF_WIDTH_CELLS = 0,
        HOLLOW_HEIGHT_CELLS = 3,
        ROOF_TAPER_CELLS = 1,
        CROWN_HEIGHT = 2.6,
        HEALTH_PER_PLAYER = 200,
        CARD_PERCENT_STEP = 5,
        MIN_HEALTH = 400,
        HIT_DAMAGE_MULTIPLIER = 1,
        EXPLOSION_DAMAGE = {
            tnt = 80,
            fireball = 60,
            siegeTnt = 300,
            other = 60
        },
        CRACK_STAGES = { 0.75, 0.5, 0.25 },
        SHATTER_PUSH_RADIUS = 14,
        SHATTER_PUSH_DISTANCE = 4,
        SHATTER_BREAK_EFFECT_EVERY = 34,
        RISE_TIME = 1.5,
        LANDING_PUSH_DISTANCE = 9,
        LANDING_KNOCKBACK_RADIUS = 15,
        LANDING_KNOCKBACK_TARGET_DISTANCE = 23,
        LANDING_KNOCKBACK_MIN_PUSH = 6,
        KNOCKBACK_FLOOR_DROP_CELLS = 1,
        KNOCKBACK_MIN_FLOOR_PUSH = 1.5,
        KNOCKBACK_ORIGIN_BACK = 100,
        LANDING_KNOCKBACK_DELAY = 0.25,
        REFILL_CHECK_INTERVAL = 1,
        CENTER_FLOOR_SEARCH_DOWN = 8,
        CENTER_FLOOR_SEARCH_UP = 4,
        CENTER_FLOOR_FREE_CELLS = 2,
        EXPLOSION_DEFAULT_RADIUS_BLOCKS = 10,
        EXPLOSION_MAX_REACH = 30,
        EXPLOSION_CHIP_TYPES = {
            ExplosionType.TNT,
            ExplosionType.FIREBALL,
            ExplosionType.SIEGE_TNT,
            ExplosionType.LUCKYBLOCK_TNT,
            ExplosionType.ROCKET_MISSILE,
            ExplosionType.GUIDED_MISSILE,
            ExplosionType.CARROT_ROCKET,
            ExplosionType.METEOR,
            ExplosionType.INVISIBLE_LANDMINE,
            ExplosionType.HELICOPTER,
            ExplosionType.UFO,
            ExplosionType.HELICOPTER_MISSILE,
            ExplosionType.DINO_CHARGE_I,
            ExplosionType.DINO_CHARGE_II,
            ExplosionType.BOMBER_PENGUIN_EXPLOSION,
            ExplosionType.ULTRA_BOMBER_PENGUIN_EXPLOSION,
            ExplosionType.KING_PENGUIN_EXPLOSION,
            ExplosionType.TENNIS_BALL_EXPLOSION,
            ExplosionType.C4_BOMB,
            ExplosionType.EXPLOSIVE_TRAP,
            ExplosionType.EXPLODING_ARROW,
            ExplosionType.TNT_BALLOON_TNT,
            ExplosionType.TNT_WARS_CANNON_TNT,
            ExplosionType.LAUNCHED_PLAYER,
            ExplosionType.PUMPKIN_BOMB,
            ExplosionType.BLACKHOLE_BOMB,
            ExplosionType.COSMIC_METEOR,
            ExplosionType.HOT_POTATO,
            ExplosionType.NEW_YEARS_PARTY_CANNON,
            ExplosionType.RAINBOW,
            ExplosionType.EASTER_EGG,
            ExplosionType.PIRATE_GUNPOWDER_BARREL,
            ExplosionType.HOT_AIR_BALLOON_TNT,
            ExplosionType.GAUNTLETS_PUNCH,
            ExplosionType.CURSED_GEM,
            ExplosionType.FIREWORK_ROCKET,
            ExplosionType.COMET,
            ExplosionType.SOLAR_FLARE,
            ExplosionType.TINKER,
            ExplosionType.MAX_TINKER,
            ExplosionType.BALLISTA_PROJECTILE,
            ExplosionType.SORCERER_EXPLOSION_1,
            ExplosionType.SORCERER_EXPLOSION_2,
            ExplosionType.SORCERER_EXPLOSION_3,
            ExplosionType.SORCERER_EXPLOSION_4,
            ExplosionType.SORCERER_EXPLOSION_5,
            ExplosionType.SORCERER_EXPLOSION_1_HUGE,
            ExplosionType.SORCERER_EXPLOSION_2_HUGE,
            ExplosionType.SORCERER_EXPLOSION_3_HUGE,
            ExplosionType.SORCERER_EXPLOSION_FRAG_1,
            ExplosionType.SORCERER_EXPLOSION_FRAG_2,
            ExplosionType.SORCERER_EXPLOSION_FRAG_3,
            ExplosionType.SORCERER_EXPLOSION_FRAG_1_HUGE,
            ExplosionType.SORCERER_EXPLOSION_FRAG_2_HUGE,
            ExplosionType.SORCERER_EXPLOSION_FRAG_3_HUGE,
            ExplosionType.EXPLOSIVE_TOOL_ENCHANT,
            ExplosionType.EXPLODING_TANK_BLOCK,
            ExplosionType.WATER_BALLOON,
            ExplosionType.FROST_BALLOON,
            ExplosionType.SLIME_BALLOON
        },
        EXPLOSION_DEFAULT_POWER = 5,
        EXPLOSION_SOURCE_WINDOW = 1,
        CRITICAL_STRIKE_BAR_MULTIPLIER = 2,
        SHATTER_KNOCKBACK_HORIZONTAL_PER_STUD = 0.19,
        SHATTER_KNOCKBACK_VERTICAL = 0.5,
        SHATTER_PUSH_HEIGHT = 22,
        SHATTER_PUSH_DEPTH = 3,
        CHARACTER_HALF_WIDTH = 1,
        CHARACTER_HEIGHT = 5,
        OVERLAP_MARGIN = 0.05,
        LANDING_EXTRA_RINGS = 1,
        LANDING_LIFT = 0.1
    },
    WinterCrownBuild = {
        CENTER_RADIUS_BLOCKS = 4,
        GROUND_RADIUS_BLOCKS = 3,
        BLOCKS_BELOW_FLOOR = 1,
        BLOCKS_ABOVE_FLOOR = 8,
        DENY_REGION_KEY_ATTEMPTS = 7,
        SERVER_PLACED_CLUTTER_TYPES = {
            ItemType.WOOL_WHITE,
            ItemType.WOOL_BLUE,
            ItemType.WOOL_CYAN,
            ItemType.WOOL_GREEN,
            ItemType.WOOL_ORANGE,
            ItemType.WOOL_PINK,
            ItemType.WOOL_PURPLE,
            ItemType.WOOL_RED,
            ItemType.WOOL_YELLOW,
            ItemType.WOOL_BROWN,
            ItemType.INVISIBLE_BLOCK,
            ItemType.GUM_BLOCK,
            ItemType.SNOW,
            ItemType.ZIPLINE_BASE,
            ItemType.SPIDER_WEB,
            ItemType.SPIDER_QUEEN_WEB
        }
    },
    WinterCrownClaim = {
        CENTER_RING_RADIUS = 12,
        GROUND_RING_RADIUS = 8,
        RING_HEIGHT = 9,
        RING_DEPTH = 2,
        ENEMY_DRAIN_MULTIPLIER = 2,
        ARRIVAL_GRACE = 0.5,
        MELT_DELAY = 1,
        MELT_RATE = 0.25,
        MAJORITY_RATE_MULTIPLIER = 0.5,
        HEAD_START_FRACTION = 0.5,
        HEAD_START_PROTECTION = 5,
        TICK = 0.1,
        LOS_EYE_OFFSET = 2,
        CENTER_CLAIM_TIMES = { 4, 3, 2.5 },
        GROUND_CLAIM_TIMES = { 3, 2.25, 2 }
    },
    WinterCrownCoronation = {
        BURST_RADIUS = 15,
        BURST_PUSH_DISTANCE = 6,
        BURST_HEIGHT = 15,
        BURST_DEPTH = 3,
        BURST_KNOCKBACK_HORIZONTAL = 0.6,
        BURST_KNOCKBACK_VERTICAL = 0.3,
        WARD_DURATION = 1.5,
        WARD_DAMAGE_MULTIPLIER = 0.5,
        BLIZZARD_UNLOCK_DELAY = 3,
        BANNER_MIN_GAP = 15
    },
    WinterCrownBlizzard = {
        RADIUS = 30,
        STACK_INTERVAL = 0.5,
        STACK_FADE = 2,
        SLOW_MULTIPLIER = 0.9,
        STACKS_TO_BRITTLE = 3,
        REFREEZE_LOCKOUT = 3,
        TICK = 0.25,
        PARTICLE_CAP = 100,
        PARTICLE_CAP_LOW = 40,
        VERTICAL_REACH = 12,
        HEAD_FALLBACK_OFFSET = 1.5,
        MAX_TICK_STEP = 0.5,
        STACK_TIME_EPSILON = 0.01,
        MAX_FAILED_TICKS = 12
    },
    WinterCrownAbilityOrder = {
        ICE_WALL = 2100,
        DROP_CROWN = 2200
    },
    WinterCrownBlizzardButton = {
        SWEEP_RESYNC_TOLERANCE = 0.5,
        SWEEP_REAPPLY_DELAY = 0.1,
        FLAMEWORK_READY_TIMEOUT = 30
    },
    WinterCrownIceWall = {
        WIDTH = 5,
        HEIGHT = 4,
        THICKNESS = 2,
        DISTANCE = 2,
        LAYER_INTERVAL = 0.15,
        MELT_TIME = 30,
        MELT_LAYER_INTERVAL = 0.12,
        MELT_BREAK_EFFECT_EVERY = 2,
        COOLDOWN = 20,
        MIN_COLUMNS = 4,
        REFUSAL_THROTTLE = 0.5,
        FEET_PROBE_HEIGHT = 0.5,
        GROUND_SEARCH_DEPTH = 2,
        CORE_HALF_WIDTH = 0.5,
        CHARACTER_HEIGHT = 5,
        OVERLAP_MARGIN = 0.05,
        PUSH_LIFT = 0.1,
        PUSH_SETTLE_TIME = 0.05,
        STEP_ALLOWANCE = 1
    },
    WinterCrownResolve = {
        HEALTH_FRACTION = 0.35,
        MELEE_DAMAGE_MULTIPLIER = 1.15,
        SHIELD_AMOUNT = 30,
        SHIELD_DURATION = 8,
        HEALTH_POLL_INTERVAL = 0.25,
        SOUND_MIN_GAP = 8
    },
    WinterCrownMantle = {
        DAMAGE_CUT_PER_STAGE = 0.05
    },
    WinterCrownBrittle = {
        DURATION = 10,
        FLICKER_TIME = 1,
        SHATTER_BONUS = 0.25,
        SHATTER_KNOCKBACK = 1.2,
        SHIELD_PER_SHATTER = 10,
        KING_HEAL_PER_SHATTER = 20,
        SHIELD_CAP = 20,
        SHIELD_DURATION = 6,
        COMBO_WINDOW = 6
    },
    WinterCrownFrostbite = {
        MAX = 100,
        FREE_TIME = 20,
        FILL_TIME = 240,
        FILL_TIME_TWO_TEAM = 240,
        DRAIN_PER_SECOND_AT_MAX = 2,
        DRAIN_FLOOR_FRACTION = 0.5,
        REGEN_AT_MAX = 0.25,
        WEARER_HEAL_MULTIPLIER = 0.5,
        SPEED_AT_MAX = 0.9,
        SPEED_STEP = 0.02,
        ARMOR_BONUS_AT_MAX = 0.1,
        KILL_THAW = 10,
        NO_REGEN_MAX_HEALTH_LOSS = 15,
        DROP_FADE_TIME = 22.5,
        TICK = 0.5,
        STAGES = { 25, 50, 75, 100 },
        NO_REGEN_KITS = { BedwarsKit.NAZAR }
    },
    WinterCrownSpeed = {
        SLOW_ALLOWANCE_GRACE = 1,
        SLOW_ALLOWANCE_SAFE_STEP = 0.9
    },
    WinterCrownTransfer = {
        ENEMY_HIT_CREDIT_WINDOW = 8,
        LOCKOUT = 45,
        DROP_HOLD_TIME = 1.5,
        DROP_BLOCKED_AFTER_HIT = 5,
        GROUND_RETURN_TIME = 30,
        GROUND_RETURN_MAX_TIME = 60,
        RETURN_FLIGHT_TIME = 3,
        HOVER_HEIGHT = 3,
        CENTER_HOVER_HEIGHT = 6.5,
        VOID_DEATH_MARGIN = 50,
        DROP_SEARCH_HEIGHT_WEIGHT = 4,
        ZONE_REASSERT_INTERVAL = 1,
        SAFE_GROUND_INTERVAL = 0.25,
        DROP_SEARCH_RADIUS_BLOCKS = 2,
        DROP_GRACE = 0.25,
        TITAN_HOVER_HEIGHT = 22,
        TITAN_CHECK_INTERVAL = 0.5
    },
    WinterCrownRewards = {
        CROWN_TAKEN_UNITS = 1,
        ACTIVE_REIGN_COMBAT_WINDOW = 15,
        ACTIVE_REIGN_SECONDS_PER_UNIT = 60,
        DETHRONE_HELP_WINDOW = 15,
        DETHRONE_HELP_MIN_REIGN = 20,
        DETHRONE_HELP_UNITS = 1,
        MATCH_UNIT_CAP = 2,
        KING_HIT_IGNORED_DAMAGE_TYPES = {
            DamageType.BURN,
            DamageType.POISON,
            DamageType.INFECTED_POISON,
            DamageType.BLEED,
            DamageType.STATIC,
            DamageType.RADIATION
        }
    },
    WinterCrownVisibility = {
        BEAM_HEIGHT = 400,
        AURA_RADIUS = 3
    },
    WinterCrownAudio = {
        MAX_CROWN_SOUNDS = 3,
        SOUND_SLOT_SECONDS = 1.2
    }
}
