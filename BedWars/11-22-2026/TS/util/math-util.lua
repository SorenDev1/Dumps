-- https://lua.expert

local MathExtras = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MathExtras
local t1 = {}

function t1.isFiniteNumber(p1) -- line: 8
    local v1 = type(p1) == "number"

    if not v1 then
        return v1
    end

    if p1 == p1 then
        return math.abs(p1) < 1e999
    end

    return false
end

function t1.isFiniteVector3(p2) -- line: 18
    local v2 = typeof(p2) == "Vector3"

    if not v2 then
        return v2
    end

    local X = p2.X
    local v3 = type(X) == "number" and X == X and math.abs(X) < 1e999

    if not v3 then
        return v3
    end

    local Y = p2.Y
    local v4 = type(Y) == "number" and Y == Y and math.abs(Y) < 1e999

    if not v4 then
        return v4
    end

    local Z = p2.Z
    local v5 = type(Z) == "number"

    if not v5 then
        return v5
    end

    if Z == Z then
        return math.abs(Z) < 1e999
    end

    return false
end

function t1.getUnitVector3(p3, p4, p5) -- line: 28
    local v6 = if p4 == nil then 0 else p4
    local v7 = if p5 == nil then 1e999 else p5
    local v8 = typeof(p3) == "Vector3"
    local v9

    if v8 then
        local X = p3.X
        local v10 = type(X) == "number" and X == X and math.abs(X) < 1e999

        if v10 then
            local Y = p3.Y
            local v11 = type(Y) == "number" and Y == Y and math.abs(Y) < 1e999

            if v11 then
                local Z = p3.Z
                local v12 = type(Z) == "number"

                v9 = v12 and Z == Z and math.abs(Z) < 1e999
            else
                v9 = v11
            end
        else
            v9 = v10
        end
    else
        v9 = v8
    end

    if v9 then
        local Magnitude = p3.Magnitude

        if type(Magnitude) == "number" and Magnitude == Magnitude and math.abs(Magnitude) < 1e999 and Magnitude ~= 0 and not (Magnitude < v6) and not (v7 < Magnitude) then
            return p3 / Magnitude
        end
    end

    return nil
end

function t1.roundToDecimalPlaces(p6, p7) -- line: 45
    local v13 = math.pow(10, p7)

    return math.round(p6 * v13) / v13
end

function t1.randomFloatMaxInclusive(p8, p9, p10) -- line: 50
    -- upvalues: MathExtras (copy)
    local v15 = p10 ~= nil and p10
    local v16 = MathExtras:lerp(p8, p9, math.random())

    if not v15 then
        return v16
    end

    return v16 * (if math.random() > 0.5 then 1 else -1)
end

t1.convertRange = function(p11, p12, p13) -- line: 61
    return (p11 - p12[1]) * (p13[2] - p13[1]) / (p12[2] - p12[1]) + p13[1]
end

function t1.getRandomNumberFromNumberRange(p14) -- line: 65
    return (math.round(math.random() * (p14.Max - p14.Min) + p14.Min))
end

return {
    MathUtil = t1
}
