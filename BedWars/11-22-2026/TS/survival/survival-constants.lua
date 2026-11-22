-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local StuddedMapBlockTypes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "studded-map-block-types").StuddedMapBlockTypes
local PVEIcebergMapBlocks = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "studded-map-blocks", "pve-iceberg-map-blocks").PVEIcebergMapBlocks
local PVETropicaMapBlocks = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "studded-map-blocks", "pve-tropical-map-blocks").PVETropicaMapBlocks
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "SurvivalConstants"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 20
end

self.COMBO_BOOST_AMOUNT = 5
self.COMBO_COOLDOWN = 10
self.COMBO_ATTACK_MULTIPLIER = 1.3
self.INTERMISSION_TIME = RunService:IsStudio() and 20 or 40
self.WAVE_TIME = 45

self.PENGUIN_HEALTH_SCALE = function(p2) -- line: 27
    return 1 + (p2 - 1) / 10 * 2
end

self.PENGUIN_DAMAGE_SCALE = function(p3) -- line: 30
    return 1 + (p3 - 1) / 10 * 1.75
end

self.PENGUIN_WALK_SPEED_SCALE = function(p4) -- line: 33
    return 1 + (p4 - 1) / 10 / 2
end

self.PLAYERS_ALIVE_SCALE_RATIO = function(p5) -- line: 36
    return math.max(p5, 2) / 5
end

self.CRATES_PER_WAVE = function(p6) -- line: 39
    return 12 + (p6 - 1)
end

self.IRON_PER_WAVE = function(p7) -- line: 42
    return 1 + (p7 - 1) * 10
end

self.DECAY_DEBRIS_PERCENT = 0.25
self.BLOCKS_TO_DESTROY_PER_TICK = 40
self.DESTROY_BLOCKS_PER_TICK_SECONDS = 0.25
self.BASE_BED_HEALTH = 300
self.BED_HEALTH_UPGRADE_I = 100
self.BED_HEALTH_UPGRADE_II = 100
self.BED_HEALTH_UPGRADE_III = 100
self.MAX_ALIVE_PENGUINS = 35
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
