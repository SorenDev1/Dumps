-- https://lua.expert

return {
    MAGNITUDE_HEURISTIC = function(p1, p2) -- line: 3
        local _math = math
        local Magnitude = (p1:getPosition() - p2).Magnitude

        return (_math.round(Magnitude))
    end,
    EUCLIDEAN_HEURISTIC = function(p3, p4) -- line: 10
        local v1 = p3:getPosition()

        return (math.sqrt(math.pow(p4.X - v1.X, 2) + math.pow(p4.Z - v1.Z, 2)))
    end,
    TAXICAB_HEURISTIC = function(p5, p6) -- line: 15
        local v6 = p5:getPosition()

        return math.abs(p6.X - v6.X) + math.abs(p6.Y - v6.Y)
    end
}
