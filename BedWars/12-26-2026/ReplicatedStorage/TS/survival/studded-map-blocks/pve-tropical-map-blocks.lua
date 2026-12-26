-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local StuddedMapBlockTypes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "studded-map-block-types").StuddedMapBlockTypes

return {
    PVETropicaMapBlocks = {
        [ItemType.GRASS] = {
            color = Color3.fromRGB(23, 140, 20),
            surfaces = StuddedMapBlockTypes.LEAVES
        },
        [ItemType.STONE] = {
            color = Color3.fromRGB(107, 107, 107)
        },
        [ItemType.SAND] = {
            color = Color3.fromRGB(217, 194, 163)
        },
        [ItemType.CLAY_LIGHT_BROWN] = {
            color = Color3.fromRGB(158, 110, 64)
        },
        [ItemType.WOOL_WHITE] = {
            color = Color3.fromRGB(255, 255, 255)
        },
        [ItemType.WOOL_RED] = {
            color = Color3.fromRGB(255, 69, 69),
            surfaces = StuddedMapBlockTypes.WOOL
        },
        [ItemType.SANDSTONE] = {
            color = Color3.fromRGB(209, 163, 64)
        },
        [ItemType.SNOW] = {
            color = Color3.fromRGB(199, 237, 250)
        },
        [ItemType.WOOD_PLANK_SPRUCE] = {
            color = Color3.fromRGB(112, 87, 36),
            surfaces = StuddedMapBlockTypes.WOOD
        },
        [ItemType.COBBLESTONE] = {
            color = Color3.fromRGB(168, 168, 168)
        },
        [ItemType.CLAY_DARK_GREEN] = {
            color = Color3.fromRGB(101, 140, 101),
            surfaces = StuddedMapBlockTypes.LEAVES
        },
        [ItemType.SPRUCE_LOG] = {
            color = Color3.fromRGB(69, 56, 20),
            surfaces = StuddedMapBlockTypes.WOOD
        },
        [ItemType.CLAY_GREEN] = {
            color = Color3.fromRGB(101, 140, 101),
            surfaces = StuddedMapBlockTypes.LEAVES
        },
        [ItemType.ICE] = {
            color = Color3.fromRGB(130, 222, 255)
        },
        [ItemType.WOOL_BLUE] = {
            color = Color3.fromRGB(48, 54, 237),
            surfaces = StuddedMapBlockTypes.WOOL
        },
        [ItemType.WOOL_YELLOW] = {
            color = Color3.fromRGB(250, 217, 43),
            surfaces = StuddedMapBlockTypes.WOOL
        },
        [ItemType.WOOL_GREEN] = {
            color = Color3.fromRGB(48, 237, 69),
            surfaces = StuddedMapBlockTypes.WOOL
        }
    }
}
