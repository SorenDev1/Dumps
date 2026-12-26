-- https://lua.expert

local _ = {
    { 0.25, 0.25, -0.25 },
    { -0.25, 0.25, -0.25 },
    { 0.25, 0.25, 0.25 },
    { -0.25, 0.25, 0.25 },
    { 0.25, -0.25, -0.25 },
    { -0.25, -0.25, -0.25 },
    { 0.25, -0.25, 0.25 },
    { -0.25, -0.25, 0.25 }
}

return {
    GetNeighborsWithinRadius = (function()
        local GetNeighborsWithinRadius

        function GetNeighborsWithinRadius(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) -- line: 23
            -- upvalues: GetNeighborsWithinRadius (ref)
            if not p8 then
                error("Missing MaxDepth.")
            end

            local v1 = p2 + 0.8660254037844386 * (p1.Size[1] / 2)
            local v2 = v1 * v1 + 1E-06
            local v3 = p2 * p2
            local v4 = p9
            local v5 = p10

            for _, v6 in next, p1.SubRegions do
                local Position = v6.Position
                local v7 = Position[1]
                local v8 = Position[2]
                local v9 = Position[3]
                local v10 = p3 - v7
                local v11 = p4 - v8
                local v12 = p5 - v9

                if v10 * v10 + v11 * v11 + v12 * v12 <= v2 then
                    if v6.Depth == p8 then
                        for v15 in next, v6.Nodes do
                            local PositionX, PositionY, PositionZ = v15.PositionX, v15.PositionY, v15.PositionZ
                            local v16 = PositionX - p3
                            local v17 = PositionY - p4
                            local v18 = PositionZ - p5
                            local v19 = v16 * v16 + v17 * v17 + v18 * v18

                            if v19 <= v3 then
                                v4 += 1
                                v5 += 1
                                p6[v4] = v15.Object
                                p7[v5] = v19
                            end
                        end
                    else
                        v4, v5 = GetNeighborsWithinRadius(v6, p2, p3, p4, p5, p6, p7, p8, v4, v5)
                    end
                end
            end

            return v4, v5
        end

        return GetNeighborsWithinRadius
    end)()
}
