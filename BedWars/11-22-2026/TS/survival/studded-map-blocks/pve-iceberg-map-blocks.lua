-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local StuddedMapBlockTypes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "studded-map-block-types").StuddedMapBlockTypes

return {
    PVEIcebergMapBlocks = {
        [ItemType.ICE] = {
            color = Color3.fromRGB(130, 222, 255)
        },
        [ItemType.SNOW] = {
            color = Color3.fromRGB(204, 227, 232)
        },
        [ItemType.ANDESITE] = {
            color = Color3.fromRGB(79, 82, 87)
        },
        [ItemType.CLAY] = {
            color = Color3.fromRGB(153, 135, 181)
        },
        [ItemType.WOOD_PLANK_SPRUCE] = {
            color = Color3.fromRGB(112, 69, 43),
            surfaces = StuddedMapBlockTypes.WOOD
        },
        [ItemType.BARREL] = {
            color = Color3.fromRGB(143, 92, 61),
            surfaces = StuddedMapBlockTypes.WOOD
        },
        [ItemType.COPPER_BLOCK] = {
            color = Color3.fromRGB(184, 115, 51)
        },
        [ItemType.OAK_LOG] = {
            color = Color3.fromRGB(97, 66, 43),
            surfaces = StuddedMapBlockTypes.WOOD
        },
        [ItemType.COBBLESTONE] = {
            color = Color3.fromRGB(168, 168, 168)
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
