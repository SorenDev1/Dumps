-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}

t1.getThemeColor = function(p1) -- line: 7
    -- upvalues: ItemType (copy)
    local v1 = Color3.fromRGB(255, 173, 69)

    if p1 == ItemType.ENCHANT_TABLE_GLITCHED then
        v1 = Color3.fromRGB(64, 255, 255)
    end

    return v1
end

t1.convertToRoman = function(p2) -- line: 15
    local t2 = {
        M = 1000,
        CM = 900,
        D = 500,
        CD = 400,
        C = 100,
        XC = 90,
        L = 50,
        XL = 40,
        X = 10,
        IX = 9,
        V = 5,
        IV = 4,
        I = 1
    }
    local v2 = p2
    local v3 = ""

    for _, v4 in {
            "M",
            "CM",
            "D",
            "CD",
            "C",
            "XC",
            "L",
            "XL",
            "X",
            "IX",
            "V",
            "IV",
            "I"
        } do
        local v6 = math.floor(v2 / t2[v4])

        v2 -= v6 * t2[v4]
        v3 ..= string.rep(v4, v6)
    end

    return v3
end

return {
    EnchantTableUIUtil = t1
}
