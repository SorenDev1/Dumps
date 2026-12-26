-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local MageElement = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "mage", "mage-kit-util").MageElement
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    SPLIT_RANGE = 30 * BLOCK_SIZE,
    SNOW_CONE_ARROW_COST = 1,
    SNOW_CONE_BLOCK_COST = 3,
    SNOW_CONE_SWORD_COST = 5,
    SNOW_CONE_ARROW_BASE_DMG = 1.3,
    SNOW_CONE_ARROW_STACK_BONUS = 0.01,
    SNOW_CONE_BLOCK_BASE_DMG = 1.5,
    SNOW_CONE_BLOCK_STACK_BONUS = 0.01,
    SNOW_CONE_SWORD_BASE_DMG = 1.3,
    SNOW_CONE_SWORD_STACK_BONUS = 0.04,
    RepairSnowConeMachinePrice = 5,
    RepairSnowConeMachineCurrency = ItemType.DIAMOND,
    VOLLEY_ENCHANT_COOLDOWN = 2.75,
    VOLLEY_ENCHANT_ARROW_COUNT = 4,
    WALL_HEIGHT = 5,
    WALL_HALF_WIDTH = 4,
    TNT_WARS_DRONE_COOLDOWN = 60,
    TNT_WARS_BALLOON_COUNT = 8,
    TNT_WARS_BALLOON_TNT_COUNT = 8,
    TNT_WARS_BALLOON_TRAVEL_TIME = 30,
    TNT_WARS_BALLOON_NUMBER_ROTATIONS = 3,
    EVELYNN_INTERNAL_COOLDOWN = 5,
    HANNAH_BASE_EXECUTE_THRESHOLD = 0.25,
    HANNAH_MAX_COMBO = 3,
    HANNAH_COMBO_EXECUTE_BOOST = 0.06,
    HANNAH_COMBO_EXPIRATION_SEC = 8,
    HANNAH_EXECUTE_MAX_DISTANCE = 30,
    PIRATE_TELESCOPE_DURATION = 5,
    PIRATE_TELESCOPE_RANGE = 15,
    PIRATE_SHOVEL_IRON = 60,
    PIRATE_SHOVEL_DIAMOND = 112,
    PIRATE_SHOVEL_EMERALD = 130,
    PIRATE_FLAG_RANGE = 22,
    HANNAH_EXECUTE_THRESHOLD = 0.2,
    GLITCH_LB_TELEPORT_DURATION = 0.05,
    GLITCH_LB_ANNOUNCEMENT_DURATION = 1.25,
    LEARN_TOME_DURATION = 2,
    MAGE_SWORD_DAMAGE_MULTIPLIER = 0.8,
    MAGE_DAMAGE_TAKEN = 1.05,
    MAGE_TOME_INITIAL_DELAY = 30,
    MAGE_TOME_INTERVAL_DURATION = 180,
    MAGE_ELEMENT_CYCLE = {
        MageElement.NATURE,
        MageElement.FIRE,
        MageElement.ICE
    },
    TOTAL_TOME_COUNT = 3,
    MAGE_BURN_DURATION = 6,
    MAGE_BURN_DAMAGE = 4,
    MAGE_BURN_INTERVAL = 0.5,
    MAGE_ICE_GROUND_DURATION = 6,
    MAGE_LIFE_STEAL_PERCENTAGE = 0.3,
    MAGE_LIFE_STEAL_DURATION = 3,
    NECROMANCER_CLAIM_SKELETON_EFFECT_DURATION = 0.5,
    NECROMANCER_SUMMON_SKELETON_DURATION = 0.5,
    NECROMANCER_RANDOM_GRAVESTONE_INTERVAL = 10,
    NECROMANCER_SUMMONED_SKELETON_MAX = 5,
    SKELETON_SWORD_DAMAGE_REDUCTION = 0.75,
    SKELETON_LIFE_TIME = 120,
    THRUSTER_DURATION = 5,
    VENDING_MACHINE_COOLDOWN = 15,
    FRONT_DAMAGE_REDUCTION = 0.1,
    BACK_DAMAGE_REDUCTION = 0.25,
    GROUNDED_SLOW_PERCENT = 0.5,
    GROUNDED_SLOW_DURATION = 1,
    MAX_PLACED = 3,
    SOLAR_PANEL_RESOURCE_GEN_TIME = 24,
    JailorKit = {
        RESPAWN_DELAY_MULTIPLIER = 2
    },
    NEW_YEARS_BALL_DROP_TIME = 10,
    NEW_YEARS_LB_SPAWN_COUNT = 20,
    FOREST_COOLDOWN = RunService:IsStudio() and 1 or 45,
    FOREST_INSTANT_HP_BY_STRENGTH = 10,
    FOREST_HP_SCALE_PER_STACK = 0.015,
    WIND_MAX_STACK = 15,
    FireSheepActivationDelay = 2,
    FireSheepSearchRate = 1,
    FireSheepHayDispenseInterval = 60,
    FireSheepAttackChargeTime = 1,
    LIFE_STEAL_1 = 0.08,
    LIFE_STEAL_2 = 0.12,
    LIFE_STEAL_3 = 0.15,
    LIFE_STEAL_4 = 0.265,
    CyberDrone = {
        BASE_SPEED = 1.5,
        BOOSTED_SPEED = 1.85,
        SPEED_BOOST_DURATION = 4,
        SPEED_BOOST_COOLDOWN = 12,
        TNT_CAPACITY = 10
    },
    OWL_FIRE_COOLDOWN = 0.5,
    SpiritAssassinKit = {
        SPIRIT_ASSASSIN_SPEED_DURATION = 3,
        SPIRIT_ASSASSIN_SPEED_MODIFIER = 1.4,
        SPIRIT_ASSASSIN_ORB_COOLDOWN = 30,
        SPIRIT_ASSASSIN_ORB_LIFETIME = 10,
        SPIRIT_ASSASSIN_SPIN_DAMAGE = 15,
        SPIRIT_ASSASSIN_SHIELD_AMOUNT = 20,
        SPIRIT_ASSASSIN_STACK_CONSTANT = 25
    },
    BakerKit = {
        SPEED_PIE_MULTIPLIER = 1.275,
        SPEED_PIE_DURATION_SEC = 80,
        APPLE_HEAL = 20,
        GOLD_APPLE_HEAL = 30
    },
    RAINBOW_AXE_PRISM_INTERVAL = 0.4,
    RAINBOW_AXE_BASE_PRISM_DAMAGE = 10,
    RAINBOW_AXE_PRISM_DAMAGE_MULTIPLIER = 0.3,
    RAINBOW_AXE_ABILITY_COOLDOWN = 15,
    DrillKit = {
        EARLY_GAME_DRILL_HP = 425,
        MID_GAME_DRILL_HP = 700,
        LATE_GAME_DRILL_HP = 850,
        EARLY_GAME_DRILL_DAMAGE = 30,
        MID_GAME_DRILL_DAMAGE = 42,
        LATE_GAME_DRILL_DAMAGE = 54,
        DRILL_ATTACK_COOLDOWN = 0.5
    },
    BLOOM_REQ = 2,
    TRIGGER_DISTANCE = BLOCK_SIZE * 5,
    BLOOM_DEFAULT_DURATION = 3.6,
    FLOWER_LIFETIME = 600,
    MAX_FLOWER = 7,
    DAMAGE_PER_BEE = 3,
    ACTIVATION_TIME = 1,
    MAX_BEE = 10,
    BLOSSOM_ATTACK_MULTIPLIER = 1.3,
    BLOSSOM_DEFENSE_MULTIPLIER = 1.3,
    BLOSSOM_HORIZONTAL_KNOCKBACK_MULTIPLIER = 1.5,
    BLOSSOM_VERTICAL_KNOCKBACK_MULTIPLIER = 1.3,
    BLOSSOM_HEAL_AMOUNT = 1,
    BLOSSOM_HEAL_RATE = 0.3,
    BLOSSOM_CHARM_MAX_PROGRESS = 500,
    BLOSSOM_CHARM_IRON_PROGRESS = 2,
    BLOSSOM_CHARM_DIAMOND_PROGRESS = 20,
    BLOSSOM_CHARM_EMERALD_PROGRESS = 30,
    BLOSSOM_CHARM_PICKUP_DISTANCE = 5,
    FLORA_BEEHIVE_GRENADE_DAMAGE = 34,
    FLORA_SEEKING_BEE_ARMOR_PEN = 0.3,
    FLORA_SEEKING_BEE_DAMAGE = 5,
    FLORA_SEEKING_BEE_COUNT = 4,
    FLORA_GRENADES_GRANTED_ON_KILL = 1,
    FLORA_GRENADE_INTERVAL = 45,
    HUNTER_GOAL_ROTATION_INTERVAL = 30,
    HUNTER_WIN_SKULL_COUNT = 20,
    HUNTER_MODE_DURATION = 600,
    SKULL_DROP_HEAL_ON_KILL = 85,
    CHAMBER_GAME_DURATION = 480,
    CHAMBER_MAX_KILLS = 30,
    CHAMBER_MOVE_SPEED_MULT = 1.5,
    CHAMBER_PLAYER_MAX_HEALTH = 100,
    CHAMBER_PLAYER_RESPAWN_TIME = 3,
    CHAMBER_HEALTH_DROP_DURATION = 10,
    ORANGE_HEAL_AMOUNT = 10,
    FIREBALL_BURN_STRENGTH = 1,
    FIREBALL_BURN_DURATION = 2,
    TRAVELING_MERCHANT_DAMAGE_MULTIPLER = 1.2,
    TRAVELING_MERCHANT_DAMAGE_DURATION = 120,
    TRAVELING_MERCHANT_HEAL_AMOUNT = 2,
    TRAVELING_MERCHANT_HEAL_DURATION = 120,
    HEADHUNTER_HEADSHOT_DAMAGE_MULTIPLIER = 1.5,
    FLYING_CLOUD_STRIKE_DAMAGE = 35,
    FLYING_CLOUD_STRIKE_COOLDOWN = 2,
    FLYING_CLOUD_STRIKE_MAX_RANGE = BLOCK_SIZE * 12,
    FLYING_CLOUD_SPEED = 90,
    FLYING_CLOUD_STRIKE_RADIUS = BLOCK_SIZE * 6,
    TRIPLE_SHOT_HORIZONTAL_KB_MULT = 0.5,
    TRIPLE_SHOT_HORIZONTAL_KB_DECAY = 0.15,
    TRIPLE_SHOT_VERTICAL_KB_MULT = 0.45,
    TRIPLE_SHOT_VERTICAL_KB_DECAY = 0.15,
    HOT_AIR_BALLOON_SPEED = 24,
    HOT_AIR_BALLOON_HEALTH = 1800,
    HOT_AIR_BALLOON_YAW_MULTIPLIER = 0.5,
    SPIRIT_BRIDGE_DURATION = 30,
    SPIRIT_BRIDGE_MOVEMENT_SPEED_MULTIPLIER = 3,
    SPIRIT_ARMOR_AOE_RADIUS = BLOCK_SIZE * 12,
    SPIRIT_ARMOR_SHIELD_MIN = 12,
    SPIRIT_ARMOR_SHIELD_MAX = 40,
    SPIRIT_BRIDGE_DISTANCE_FOR_MAX_SHIELD = 140,
    SPIRIT_ARMOR_DELAY = 1,
    SPIRIT_FORM_CONTACT_HEAL = 50,
    SPIRIT_FORM_DAMAGE_REDUCTION_MULTIPLIER = 0.5,
    SPIRIT_FORM_HORIZONTAL_KNOCKBACK_MULTIPLIER = 0.2,
    ELEKTRA = {
        ELECTRIC_DASH_DURATION = 0.3,
        ELECTRIC_DASH_COOLDOWN = 0.25,
        ELECTRIC_DASH_ANTI_GRAVITY_DURATION = 0.2,
        ELECTRIC_DASH_SECONDS_PER_CHARGE = 10,
        ELECTRIC_DASH_SECONDS_PER_CHARGE_HIT = 6,
        ELECTRIC_DASH_DAMAGE = 15,
        ELECTRIC_DASH_DEPTH_GOAL = 9 * BLOCK_SIZE,
        ELECTRIC_DASH_HEIGHT_LIMIT = 5 * BLOCK_SIZE
    },
    RADIOACTIVE_PLANT_ACTIVATION_DELAY = 5,
    RADIOACTIVE_PLANT_SEARCH_RATE = 0.5,
    RADIOACTIVE_PLANT_DAMAGE_RATE = 0.5,
    RADIOACTIVE_PLANT_IRON_DAMAGE = 3,
    RADIOACTIVE_PLANT_DIAMOND_DAMAGE = 5,
    RADIOACTIVE_PLANT_COMBO_DAMAGE = 2,
    RADIOACTIVE_PLANT_AOE_DURATION = 10,
    RADIOACTIVE_PLANT_IRON_AOE_RANGE = 20,
    RADIOACTIVE_PLANT_DIAMOND_AOE_RANGE = 15,
    RADIOACTIVE_PLANT_COMBO_AOE_RANGE = 10,
    SCYTHE_MAX_CHARGE_DURATION = 2,
    EMERALD_SWORD_EXTRA_DAMAGE = 1.2,
    ZAPPED_DURATION = 10,
    ZAPPED_1_HEAL_SHIELD_REDUCTION = 0.4,
    ZAPPED_2_HEAL_SHIELD_REDUCTION = 0.6,
    ZAPPED_3_HEAL_SHIELD_REDUCTION = 0.85,
    SPIDER_WEB_STUN_DURATION = 2,
    AXOLOTL = {
        SHIELD = 15,
        AXOLOTL_DAMAGE_MULT = 1.16,
        AXOLOTL_BREAK_SPEED_MULT = 1.4,
        HEALTH_REGEN_DURATION = 5,
        HEALTH_REGEN_TICK_RATE = 0.4,
        PERC_MAX_HEALTH_PER_TICK = 0.01
    },
    StarCollectorStella = {
        TEAM_BUFF_RANGE = 35
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 523
        return "SpiderWebBalance"
    end
})

self.__index = self

function self.new(...) -- line: 528
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 532
end

self.SPIDER_WEB_STUN_DURATION = 2
self.SPIDER_WEB_SETUP_TIME = 2
self.SPIDER_WEB_DEBUFF_TIME = 7
self.SPIDER_LIFETIME = 20

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 542
        return "WarlockBalance"
    end
})

self2.__index = self2

function self2.new(...) -- line: 547
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 551
end

self2.TICK_INTERVAL = 0.75
self2.BASE_DAMAGE_PER_TICK = 6
self2.LIFESTEAL_RATIO = 0.5
self2.ALLY_LINK_HEAL_PER_TICK = 3
self2.ALLY_LINKED_DAMAGE_AMPLIFY = 1.25
self2.SELECTOR_RANGE = 27
self2.MAX_RANGE = 30
self2.RANGE_MULTIPLIER = 21
self2.BOUNS_RANGE_PER_STACK = 0.5
self2.DAMAGE_MULT_AT_MAX_RANGE = 0.8
self2.DAMAGE_MULT_AT_MIN_RANGE = 1.5
self2.ENERGY_CONVERSION_RATE = 0.8
self2.MAX_ENERGY = 30
self2.FINAL_DAMAGE_MULTIPLIER = 1.15

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 571
        return "DiscoGrenadeBalance"
    end
})

self3.__index = self3

function self3.new(...) -- line: 576
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(_) -- line: 580
end

self3.DURATION = 5

local self4 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 587
        return "FireworkCrateBalance"
    end
})

self4.__index = self4

function self4.new(...) -- line: 592
    -- upvalues: self4 (copy)
    local self = setmetatable({}, self4)

    return self:constructor(...) or self
end

function self4.constructor(_) -- line: 596
end

self4.SHOT_COUNT = 10
self4.FIRE_DELAY = 2
self4.EXTRA_SHOTS = 20

local self5 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 605
        return "DragonSwordBalance"
    end
})

self5.__index = self5

function self5.new(...) -- line: 610
    -- upvalues: self5 (copy)
    local self = setmetatable({}, self5)

    return self:constructor(...) or self
end

function self5.constructor(_) -- line: 614
end

self5.SWORD_REGEN_TIME = 12
self5.MAX_SWORD = 3
self5.SWORD_DAMAGE_MULTIPLIER = 1.35
self5.BURN_DURATION = 5

local self6 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 624
        return "HarpoonBalance"
    end
})

self6.__index = self6

function self6.new(...) -- line: 629
    -- upvalues: self6 (copy)
    local self = setmetatable({}, self6)

    return self:constructor(...) or self
end

function self6.constructor(_) -- line: 633
end

self6.MAX_ANCHOR_TIME = 10
self6.COOLDOWN = 9

local self7 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 641
        return "RebellionBalance"
    end
})

self7.__index = self7

function self7.new(...) -- line: 646
    -- upvalues: self7 (copy)
    local self = setmetatable({}, self7)

    return self:constructor(...) or self
end

function self7.constructor(_) -- line: 650
end

self7.MAX_TRIUMPH_STACKS = 20
self7.PRESS_THE_ATTACK_MAX_TRIUMPH_STACKS = self7.MAX_TRIUMPH_STACKS
self7.PRESS_THE_ATTACK_MIN_SHIELD = 10
self7.PRESS_THE_ATTACK_MAX_SHIELD = 20
self7.DAMAGE_BUFF = 0.05
self7.BUFF_TICK_RATE = 0.75
self7.BASE_HEAL_PER_TICK = 1
self7.DAMAGE_REDUCTION_PER_STACK = 0.01
self7.AURA_DISTANCE = 18

local self8 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 665
        return "DinoTamerBalance"
    end
})

self8.__index = self8

function self8.new(...) -- line: 670
    -- upvalues: self8 (copy)
    local self = setmetatable({}, self8)

    return self:constructor(...) or self
end

function self8.constructor(_) -- line: 674
end

self8.DINO_CHARGE_SPEED_MULTIPLIER = 2.5
self8.DINO_CHARGE_WALK_SPEED_MULTIPLIER = 1.1
self8.DINO_CHARGE_DURATION = 3
self8.DINO_CHARGE_COOLDOWN = 40
self8.TIME_TO_GET_DINO_CHARGE_II = 2

return {
    BalanceFile = t1,
    SpiderWebBalance = self,
    WarlockBalance = self2,
    DiscoGrenadeBalance = self3,
    FireworkCrateBalance = self4,
    DragonSwordBalance = self5,
    HarpoonBalance = self6,
    RebellionBalance = self7,
    DinoTamerBalance = self8
}
