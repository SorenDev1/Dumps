-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EnchantPopUp = RuntimeLib.import(script, script.Parent, "enchant-pop-up").EnchantPopUp

return function(p1) -- line: 7
    -- upvalues: src (copy), BedwarsImageId (copy), ItemType (copy), EnchantPopUp (copy)
    local v1 = src.mount(src.createElement(EnchantPopUp, {
        EnchantName = "Static",
        EnchantImage = BedwarsImageId.STATIC_ENCHANT,
        EnchantTableType = ItemType.ENCHANT_TABLE
    }), p1)

    return function() -- line: 13
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
