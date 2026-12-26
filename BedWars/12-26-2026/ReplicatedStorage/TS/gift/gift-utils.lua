-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local t1 = {}

function t1.isKitGift(p1) -- line: 11
    -- upvalues: BedwarsKit (copy)
    return BedwarsKit[p1] ~= nil
end

function t1.isKitSkinGift(p2) -- line: 15
    -- upvalues: BedwarsKitSkin (copy)
    return BedwarsKitSkin[p2] ~= nil
end

function t1.isBundleGift(p3) -- line: 19
    -- upvalues: BundleType (copy)
    return BundleType[p3] ~= nil
end

function t1.getKitKeyFromValue(p4) -- line: 24
    -- upvalues: v1 (copy), BedwarsKit (copy)
    local v2

    for v3, v4 in (v1.entries(BedwarsKit)) do
        local _ = v3 - 1
        local _ = v4[1]

        if (v4[2] == p4 or nil) == true then
            v2 = v4
            break
        end

        v2 = nil
    end

    return v2[1]
end

local v5 = v1.values(GiftType)

function t1.isAGiftType(p5) -- line: 47
    -- upvalues: v5 (copy)
    return table.find(v5, p5) ~= nil
end

function t1.getKitSkinKeyFromValue(p6) -- line: 53
    -- upvalues: v1 (copy), BedwarsKitSkin (copy)
    local v6

    for v7, v8 in (v1.entries(BedwarsKitSkin)) do
        local _ = v7 - 1
        local _ = v8[1]

        if (v8[2] == p6 or nil) == true then
            v6 = v8
            break
        end

        v6 = nil
    end

    return v6[1]
end

return {
    GiftUtils = t1
}
