-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local HalloweenUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-meta").HalloweenUpgradeMeta
local HalloweenUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-type").HalloweenUpgradeType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "HalloweenUpgradeUtil"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 19
end

function self.getAttributeName(_, p3) -- line: 21
    return "Halloween_" .. p3
end

function self.getAbilityStacks(p4, p5, p6) -- line: 24
    local Attribute = p5:GetAttribute(p4:getAttributeName(p6))

    if Attribute == nil then
        Attribute = 0
    end

    return Attribute
end

function self.getActiveAbilities(p7, p8) -- line: 32
    -- upvalues: v1 (copy), HalloweenUpgradeType (copy)
    local t4 = {}

    for _, v4 in v1.values(HalloweenUpgradeType) do
        local Attribute = p8:GetAttribute(p7:getAttributeName(v4))

        if Attribute ~= 0 and Attribute == Attribute and Attribute ~= "" and Attribute then
            table.insert(t4, v4)
        end
    end

    return t4
end

function self.isActive(p9, p10, p11) -- line: 42
    return p10:GetAttribute(p9:getAttributeName(p11)) ~= nil
end

function self.getAbilityPoolByKitAndTier(p12, p13, p14, p15) -- line: 45
    -- upvalues: v1 (copy), HalloweenKit (copy), HalloweenUpgradeMeta (copy), self (copy)
    local v5 = v1.entries(HalloweenUpgradeMeta)

    local function v6(p16) -- line: 47
        -- upvalues: p12 (copy), p13 (copy), p14 (copy), p15 (copy), HalloweenKit (copy), self (copy)
        local v7 = p16[1]
        local v8 = p16[2]

        if v8.disabled then
            return false
        end

        local v9 = (v8.halloweenKit == HalloweenKit.NONE or v8.halloweenKit == p14) and v8.upgradeTier == p15
        local v10 = v8.unique and p12:isActive(p13, v7)

        if v8.maxStacks ~= nil and self:getAbilityStacks(p13, v7) >= v8.maxStacks then
            return false
        end

        return v9 and not v10
    end

    local t5 = {}
    local n1 = 0

    for v11, v12 in v5 do
        if v6(v12, v11 - 1, v5) == true then
            n1 += 1
            t5[n1] = v12
        end
    end

    local function v13(p17) -- line: 74
        return p17[1]
    end

    local v14 = table.create(#t5)

    for v15, v16 in t5 do
        local _ = v15 - 1

        v14[v15] = v16[1]
    end

    return v14
end

function self.isHalloweenKit(_, p19, p20) -- line: 87
    return p19:GetAttribute("HalloweenKit") == p20
end

return {
    HalloweenUpgradeUtil = self
}
