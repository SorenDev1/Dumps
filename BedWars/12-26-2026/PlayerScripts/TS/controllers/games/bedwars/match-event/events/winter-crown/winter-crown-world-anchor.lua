-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WinterCrownAttribute, WinterCrownState = v1.WinterCrownAttribute, v1.WinterCrownState
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "WinterCrownWorldAnchor"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 19
    p1.part = p2
    p1.cache = {}
    p1.stateSeenLive = false
end

function self.invalidate(p3, p4) -- line: 24
    -- upvalues: WinterCrownAttribute (copy)
    p3.cache[p4] = nil

    if p4 == WinterCrownAttribute.WINTER_CROWN_STATE then
        p3.stateSeenLive = true
    end
end

function self.get(p5, p6) -- line: 32
    local v4 = p5.cache[p6]

    if v4 == nil then
        v4 = {
            value = p5.part:GetAttribute(p6)
        }
        p5.cache[p6] = v4
    end

    return v4.value
end

function self.getState(p7) -- line: 47
    -- upvalues: WinterCrownAttribute (copy), WinterCrownState (copy)
    local v5 = p7:get(WinterCrownAttribute.WINTER_CROWN_STATE)

    if type(v5) == "string" then
        return v5
    end

    return WinterCrownState.INACTIVE
end

function self.getNumber(p8, p9, p10) -- line: 51
    local v6 = if p10 == nil then 0 else p10
    local v7 = p8:get(p9)

    if type(v7) == "number" then
        return v7
    end

    return v6
end

function self.getTime(p11, p12, p13) -- line: 58
    local v8 = if p13 == nil then 0 else p13
    local v9 = p11:get(p12)

    if type(v9) == "number" and v9 > 0 then
        return v9
    end

    return v8
end

function self.getVector(p14, p15) -- line: 65
    local v10 = p14:get(p15)

    return if typeof(v10) == "Vector3" then v10 else nil
end

function self.getString(p16, p17) -- line: 69
    local v11 = p16:get(p17)

    if type(v11) == "string" then
        return v11
    end

    return ""
end

function self.getBoolean(p18, p19) -- line: 73
    return p18:get(p19) == true
end

function self.getFloor(p20) -- line: 76
    -- upvalues: WinterCrownAttribute (copy)
    return p20:getVector(WinterCrownAttribute.WINTER_CROWN_FLOOR) or p20:getVector(WinterCrownAttribute.WINTER_CROWN_CENTER)
end

function self.getHolderUserId(p21) -- line: 79
    -- upvalues: WinterCrownAttribute (copy)
    return p21:getNumber(WinterCrownAttribute.WINTER_CROWN_HOLDER)
end

function self.isStateFresh(p22, p23, p24) -- line: 82
    -- upvalues: WinterCrownAttribute (copy)
    if not p22.stateSeenLive then
        return false
    end

    local v12 = p22:getTime(WinterCrownAttribute.WINTER_CROWN_STATE_CHANGED_AT)

    if v12 == 0 then
        return true
    end

    return p23 - v12 <= p24
end

return {
    WinterCrownWorldAnchor = self
}
