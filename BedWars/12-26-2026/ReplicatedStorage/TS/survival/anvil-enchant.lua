-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-meta")
local ArmorEnchantMeta, EnchantMeta = v1.ArmorEnchantMeta, v1.EnchantMeta
local ArmorEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").ArmorEnchantType

return {
    getAnvilEnchant = function(p1) -- getAnvilEnchant | line: 7
        -- upvalues: ArmorEnchantMeta (copy), EnchantMeta (copy), ArmorEnchantType (copy)
        if p1 == ArmorEnchantType.ABSORPTION or p1 == ArmorEnchantType.SAFEGUARD then
            return ArmorEnchantMeta[p1]
        end

        return EnchantMeta[p1]
    end
}
