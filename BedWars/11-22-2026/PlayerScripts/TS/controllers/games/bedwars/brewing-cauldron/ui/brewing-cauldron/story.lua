-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CraftingStatus = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "crafting-entity", "crafting-entity-types").CraftingStatus
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BrewingCauldron = RuntimeLib.import(script, script.Parent, "brewing-cauldron").BrewingCauldron

return function(p1) -- line: 7
    -- upvalues: src (copy), CraftingStatus (copy), ItemType (copy), BrewingCauldron (copy)
    local t1 = {
        ItemType.WOOL_PINK,
        ItemType.WOOL_PINK
    }
    local v1 = src.mount(src.createElement(BrewingCauldron, {
        Text = "Ingredients",
        timeToCraft = 3,
        Inventory = t1,
        CraftingStatus = CraftingStatus.crafting
    }), p1)

    return function() -- line: 15
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
