-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

return {
    SpiritGardenerKitBalance = {
        SEED_DESPAWN_TIME = 90,
        SPIRIT_ENERGY_ORBS_SPAWNED_PER_INTERVAL = 4,
        SPIRIT_ENERGY_ON_COLLECTION = 20,
        FIRST_SPAWN_STARTING_ENERGY = 50,
        MAX_ENERGY = 100,
        ENERGY_PER_TICK = 0.5,
        ENERGY_SECONDS_PER_TICK = 1,
        WATER_ENERGY_COST_PER_FLOWER_PER_SECOND = 0.5,
        WATER_ENERGY_COST_PER_SECOND_BY_FLOWER_TYPE = {
            [ItemType.TEARBLOOM_FLOWER] = 0.5,
            [ItemType.SOULVINE_FLOWER] = 0.5,
            [ItemType.CRYSTALHEART_FLOWER] = 1
        },
        WATER_ABILITY_COOLDOWN = 0.6,
        WATER_ABILITY_MAX_MOVEMENT = 0.6,
        WATER_ABILITY_RANGE = BLOCK_SIZE * 7,
        WATER_HEAL_PER_SECOND = 1.25,
        FLOWER_BUFF_RADIUS = BLOCK_SIZE * 7,
        FLOWER_GENERATOR_RADIUS = BLOCK_SIZE * 7,
        FLOWER_TICK_RATE = 1,
        FLOWER_DECAY_PER_SECOND = 0.1,
        FLOWER_TEAM_GENERATOR_SPEED_MULTIPLIER = 1.08,
        FLOWER_GLOBAL_GENERATOR_SPEED_MULTIPLIER = 1.3,
        FLOWER_HEALTH = 10,
        SOULVINE_BUFF_DAMAGE_PERCENT_PER_STACK = 3,
        TEARBLOOM_BUFF_HEAL_PER_STACK = 1.25,
        MAX_BUFF_STACKS = 10,
        FLOWER_DAMAGED_THRESHOLD = 1,
        DISTANCE_CAN_PLACE_FLOWERS = 18
    },
    SpiritGardenerUtil = {
        CROP_PLANT_SOUNDS = {
            GameSound.CROP_PLANT_1,
            GameSound.CROP_PLANT_2,
            GameSound.CROP_PLANT_3
        }
    }
}
