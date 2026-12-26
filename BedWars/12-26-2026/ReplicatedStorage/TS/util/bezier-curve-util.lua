-- https://lua.expert

local t1 = {}

local function getForwardDirectionFromPoint(p1, p2) -- line: 5
    local v1 = p1:calculate(p2)
    local v2 = p2 + 0.01

    if v2 > 1 then
        local v3 = p1:calculate(p2 - 0.01)

        return (v1 - Vector3.new(v3.X, v1.Y, v3.Z)).Unit
    end

    local v4 = p1:calculate(v2)

    return (Vector3.new(v4.X, v1.Y, v4.Z) - v1).Unit
end

t1.getForwardDirectionFromPoint = getForwardDirectionFromPoint

function t1.getPerpendicularDirectionFromPoint(p3, p4) -- line: 26
    -- upvalues: getForwardDirectionFromPoint (copy)
    local v5 = getForwardDirectionFromPoint(p3, p4)

    return if v5 then Vector3.new(-v5.Z, 0, v5.X) else nil
end

return {
    BezierCurveUtil = t1
}
