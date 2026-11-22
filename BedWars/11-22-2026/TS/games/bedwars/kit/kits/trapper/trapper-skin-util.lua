-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local getKitSkinMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").getKitSkinMetadata
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    getTrapSkinConfig = function(p1, p2) -- getTrapSkinConfig | line: 6
        -- upvalues: BedwarsKitSkin (copy), getKitSkinMetadata (copy), ItemType (copy)
        local v2 = getKitSkinMetadata(if p2 == nil then BedwarsKitSkin.DEFAULT else p2)

        if v2 ~= nil then
            v2 = v2.trapper
        end

        if p1 == ItemType.SNAP_TRAP then
            if v2 ~= nil then
                v2 = v2.snapTrap
            end

            return v2
        end

        if p1 == ItemType.VENOM_TRAP then
            if v2 ~= nil then
                v2 = v2.venomTrap
            end
        elseif v2 ~= nil then
            v2 = v2.explosiveTrap
        end

        return v2
    end
}
