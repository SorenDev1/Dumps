-- https://lua.expert

return {
    isPositionWithinBoundsOfPart = function(p1, p2) -- isPositionWithinBoundsOfPart | line: 3
        local v1 = p2.CFrame:PointToObjectSpace(p1)
        local v2 = p2.Size / 2

        if v1.X >= -v2.X and v1.X <= v2.X and v1.Y >= -v2.Y and v1.Y <= v2.Y and v1.Z >= -v2.Z then
            return v1.Z <= v2.Z
        end

        return false
    end
}
