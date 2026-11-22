-- https://lua.expert

local function Lerp(p1, p2, p3) -- line: 2
    return p1 + (p2 - p1) * p3
end

return {
    QuadBezier = function(p4, p5, p6, p7) -- QuadBezier | line: 7
        local v1 = p5 + (p6 - p5) * p4

        return v1 + (p6 + (p7 - p6) * p4 - v1) * p4
    end
}
