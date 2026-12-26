-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local CrateRewardTitle = RuntimeLib.import(script, script.Parent, "crate-reward-title").CrateRewardTitle

return function(p1) -- line: 6
    -- upvalues: src (copy), CrateItemRarity (copy), CrateRewardTitle (copy)
    local v1 = src.mount(src.createElement(CrateRewardTitle, {
        itemDisplayName = "Wood Sword",
        itemRarity = CrateItemRarity.THREE_STAR
    }), p1)

    return function() -- line: 11
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
