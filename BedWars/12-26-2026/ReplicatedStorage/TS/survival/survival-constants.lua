-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local StuddedMapBlockTypes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "studded-map-block-types").StuddedMapBlockTypes
local PVEIcebergMapBlocks = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "studded-map-blocks", "pve-iceberg-map-blocks").PVEIcebergMapBlocks
local PVETropicaMapBlocks = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "studded-map-blocks", "pve-tropical-map-blocks").PVETropicaMapBlocks
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "SurvivalConstants"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 19
end

self.COMBO_BOOST_AMOUNT = 5
self.COMBO_COOLDOWN = 10
self.COMBO_ATTACK_MULTIPLIER = 1.3
self.INTERMISSION_TIME = 25
self.WAVE_TIME = 45
self.WEB_STUN_SECONDS = 5
self.KING_WEB_STUN_SECONDS = 1
self.BROKEN_BED_PENGUIN_SPEED_MULTIPLIER = 3.5
self.BROKEN_BED_PENGUIN_DAMAGE_MULTIPLIER = 1.5
self.PENGUIN_WOUND_START_WAVE = 21
self.PENGUIN_WOUND_DURATION = 5
self.PENGUIN_WOUND_HEAL_REDUCTION = 0.4

self.PENGUIN_HEALTH_SCALE = function(p2) -- line: 33
    if p2 <= 11 then
        return 1 + (p2 - 1) / 10 * 2
    end

    return 3 * 1.1 ^ (p2 - 11)
end

self.PENGUIN_DAMAGE_REDUCTION = function(p3) -- line: 36
    return (math.clamp((p3 - 15) * 0.02, 0, 0.5))
end

self.PENGUIN_MAX_HP_DAMAGE_FRACTION = function(p4) -- line: 39
    return math.clamp(math.ceil((p4 - 15) / 3), 0, 40) / 100
end

self.PENGUIN_DAMAGE_SCALE = function(p5) -- line: 42
    if p5 <= 11 then
        return 1 + (p5 - 1) / 10 * 1.75
    end

    return 2.75 * 1.07 ^ (p5 - 11)
end

self.PENGUIN_WALK_SPEED_SCALE = function(p6) -- line: 45
    return 1 + (p6 - 1) / 10 / 2
end

self.PLAYERS_ALIVE_SCALE_RATIO = function(p7) -- line: 48
    return math.max(p7, 2) / 5
end

self.CRATES_PER_WAVE = function(p8) -- line: 51
    return 12 + (p8 - 1)
end

self.IRON_PER_WAVE = function(p9) -- line: 54
    return 1 + (p9 - 1) * 10
end

self.DECAY_DEBRIS_PERCENT = 0.25
self.BLOCKS_TO_DESTROY_PER_TICK = 40
self.DESTROY_BLOCKS_PER_TICK_SECONDS = 0.25
self.BASE_BED_HEALTH = 300
self.BED_HEALTH_UPGRADE_I = 100
self.BED_HEALTH_UPGRADE_II = 100
self.BED_HEALTH_UPGRADE_III = 100
self.MAX_ALIVE_PENGUINS = 35
self.TEST_MODE_BED_HEALTH = 50000
self.TEST_MODE_MAX_PENGUINS_PER_WAVE = 3
self.TEST_MODE_PIRATE_SHIP_HEALTH = 50
self.TEST_MODE_INTERMISSION_TIME = 5
self.PENGUIN_LIFE_TIME = 150
self.STUDDED_MAP_BLOCKS = {
    pve_Tropica = PVETropicaMapBlocks,
    pve_Iceberg = PVEIcebergMapBlocks
}
self.STUDDED_SHOP_BLOCKS = {
    [ItemType.WOOL_BLUE] = {
        color = Color3.fromRGB(77, 77, 255),
        surfaces = StuddedMapBlockTypes.WOOL
    },
    [ItemType.STONE_BRICK] = {
        color = Color3.fromRGB(120, 120, 120)
    },
    [ItemType.OBSIDIAN] = {
        color = Color3.fromRGB(38, 18, 54)
    },
    [ItemType.WOOD_PLANK_OAK] = {
        color = Color3.fromRGB(222, 163, 110),
        surfaces = StuddedMapBlockTypes.WOOD
    },
    [ItemType.BLASTPROOF_CERAMIC] = {
        color = Color3.fromRGB(194, 94, 51)
    }
}

return {
    SurvivalConstants = self
}
