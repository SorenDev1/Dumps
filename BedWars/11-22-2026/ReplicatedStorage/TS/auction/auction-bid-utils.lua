-- https://lua.expert

local MathUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local t1 = {}

function t1.isValidAmount(p1) -- line: 7
    -- upvalues: MathUtil (copy)
    return MathUtil.isFiniteNumber(p1) and p1 > 0 and math.floor(p1) == p1
end

function t1.formatAmount(p2) -- line: 11
    local v1 = tostring(p2)
    local v2, v3, v4 = string.match(v1, "^(-?)(%d+)(.*)$")

    if type(v3) ~= "string" then
        return v1
    end

    local v5 = string.reverse(v3)
    local v7 = math.floor((#v3 - 1) / 3)
    local v8 = string.gsub(v5, "...", "%0,", v7)

    return tostring(v2) .. string.reverse(v8) .. tostring(v4)
end

return {
    AuctionBidUtils = t1
}
