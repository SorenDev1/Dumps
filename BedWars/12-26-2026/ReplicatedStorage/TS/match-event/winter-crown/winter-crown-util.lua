-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WINTER_CROWN_ANCHOR_TAG, WinterCrownAttribute, WinterCrownPlayerAttribute, WinterCrownState = v1.WINTER_CROWN_ANCHOR_TAG, v1.WinterCrownAttribute, v1.WinterCrownPlayerAttribute, v1.WinterCrownState
local t1 = {}

function t1.getAnchor() -- line: 14
    -- upvalues: CollectionService (copy), WINTER_CROWN_ANCHOR_TAG (copy)
    local v2 = CollectionService:GetTagged(WINTER_CROWN_ANCHOR_TAG)[1]

    return if v2 ~= nil and v2:IsA("BasePart") then v2 else nil
end

function t1.getState() -- line: 20
    -- upvalues: CollectionService (copy), WINTER_CROWN_ANCHOR_TAG (copy), WinterCrownAttribute (copy), WinterCrownState (copy)
    local v3 = CollectionService:GetTagged(WINTER_CROWN_ANCHOR_TAG)[1]

    if v3 == nil or not v3:IsA("BasePart") then
        v3 = nil
    end

    if v3 ~= nil then
        v3 = v3:GetAttribute(WinterCrownAttribute.WINTER_CROWN_STATE)
    end

    if type(v3) == "string" then
        return v3
    end

    return WinterCrownState.INACTIVE
end

function t1.getKingUserId() -- line: 29
    -- upvalues: CollectionService (copy), WINTER_CROWN_ANCHOR_TAG (copy), WinterCrownAttribute (copy)
    local v4 = CollectionService:GetTagged(WINTER_CROWN_ANCHOR_TAG)[1]

    if v4 == nil or not v4:IsA("BasePart") then
        v4 = nil
    end

    if v4 ~= nil then
        v4 = v4:GetAttribute(WinterCrownAttribute.WINTER_CROWN_HOLDER)
    end

    return if type(v4) == "number" and v4 ~= 0 then v4 else nil
end

function t1.getKing() -- line: 38
    -- upvalues: CollectionService (copy), Players (copy), WINTER_CROWN_ANCHOR_TAG (copy), WinterCrownAttribute (copy)
    local v5 = CollectionService:GetTagged(WINTER_CROWN_ANCHOR_TAG)[1]

    if v5 == nil or not v5:IsA("BasePart") then
        v5 = nil
    end

    if v5 ~= nil then
        v5 = v5:GetAttribute(WinterCrownAttribute.WINTER_CROWN_HOLDER)
    end

    if type(v5) ~= "number" or v5 == 0 then
        v5 = nil
    end

    return if v5 ~= nil then Players:GetPlayerByUserId(v5) else nil
end

function t1.isKing(p1) -- line: 43
    -- upvalues: WinterCrownPlayerAttribute (copy)
    return p1:GetAttribute(WinterCrownPlayerAttribute.WINTER_CROWN_KING) == true
end

function t1.getLockedUntil(p2) -- line: 48
    -- upvalues: WinterCrownPlayerAttribute (copy)
    local Attribute = p2:GetAttribute(WinterCrownPlayerAttribute.WINTER_CROWN_LOCKED_UNTIL)

    if type(Attribute) == "number" then
        return Attribute
    end

    return 0
end

function t1.getNumber(p3, p4) -- line: 53
    -- upvalues: CollectionService (copy), WINTER_CROWN_ANCHOR_TAG (copy)
    local v6 = if p4 == nil then 0 else p4
    local v7 = CollectionService:GetTagged(WINTER_CROWN_ANCHOR_TAG)[1]

    if v7 == nil or not v7:IsA("BasePart") then
        v7 = nil
    end

    if v7 ~= nil then
        v7 = v7:GetAttribute(p3)
    end

    if type(v7) == "number" then
        return v7
    end

    return v6
end

return {
    WinterCrownUtil = t1
}
