-- https://lua.expert

local t1 = {
    ClassName = "OctreeNode"
}

t1.__index = t1

function t1.new(p1, p2) -- line: 7
    -- upvalues: t1 (copy)
    return (setmetatable({
        CurrentLowestRegion = nil,
        Position = nil,
        PositionX = nil,
        PositionY = nil,
        PositionZ = nil,
        Octree = p1 or error("No octree"),
        Object = p2 or error("No object")
    }, t1))
end

function t1.KNearestNeighborsSearch(p3, p4, p5) -- line: 20
    return p3.Octree:KNearestNeighborsSearch(p3.Position, p4, p5)
end

function t1.GetObject(p6) -- line: 24
    warn("OctreeNode:GetObject is deprecated.")

    return p6.Object
end

function t1.RadiusSearch(p7, p8) -- line: 29
    return p7.Octree:RadiusSearch(p7.Position, p8)
end

function t1.GetPosition(p9) -- line: 33
    warn("OctreeNode:GetPosition is deprecated.")

    return p9.Position
end

function t1.GetRawPosition(p10) -- line: 38
    return p10.PositionX, p10.PositionY, p10.PositionZ
end

function t1.SetPosition(p11, p12) -- line: 42
    if p11.Position == p12 then
        return
    end

    local X, Y, Z = p12.X, p12.Y, p12.Z

    p11.PositionX = X
    p11.PositionY = Y
    p11.PositionZ = Z
    p11.Position = p12

    if p11.CurrentLowestRegion then
        local CurrentLowestRegion = p11.CurrentLowestRegion
        local LowerBounds, UpperBounds = CurrentLowestRegion.LowerBounds, CurrentLowestRegion.UpperBounds

        if LowerBounds[1] <= X and X <= UpperBounds[1] and LowerBounds[2] <= Y and Y <= UpperBounds[2] and LowerBounds[3] <= Z and Z <= UpperBounds[3] then
            return
        end
    end

    local OrCreateLowestSubRegion = p11.Octree:GetOrCreateLowestSubRegion(X, Y, Z)

    if p11.CurrentLowestRegion then
        local CurrentLowestRegion = p11.CurrentLowestRegion

        if CurrentLowestRegion.Depth ~= OrCreateLowestSubRegion.Depth then
            error("fromLowest.Depth ~= toLowest.Depth")
        end

        if CurrentLowestRegion == OrCreateLowestSubRegion then
            error("fromLowest == toLowest")
        end

        local v1 = OrCreateLowestSubRegion

        while CurrentLowestRegion ~= v1 do
            local Nodes = CurrentLowestRegion.Nodes

            if not Nodes[p11] then
                error("CurrentFrom.Nodes doesn't have a node here.")
            end

            local NodeCount = CurrentLowestRegion.NodeCount

            if NodeCount <= 0 then
                error("NodeCount is <= 0.")
            end

            local v2 = NodeCount - 1

            Nodes[p11] = nil
            CurrentLowestRegion.NodeCount = v2

            local ParentIndex = CurrentLowestRegion.ParentIndex

            if v2 <= 0 and ParentIndex then
                local CurrentLowestRegionParent = CurrentLowestRegion.Parent

                if not CurrentLowestRegionParent then
                    error("CurrentFrom.Parent doesn't exist.")
                end

                local SubRegions = CurrentLowestRegionParent.SubRegions

                if SubRegions[ParentIndex] ~= CurrentLowestRegion then
                    error("Failed equality check.")
                end

                SubRegions[ParentIndex] = nil
            end

            local Nodes2 = v1.Nodes

            if Nodes2[p11] then
                error("CurrentTo.Nodes already has a node here.")
            end

            Nodes2[p11] = p11
            v1.NodeCount += 1
            CurrentLowestRegion = CurrentLowestRegion.Parent
            v1 = v1.Parent
        end
    else
        local v3 = OrCreateLowestSubRegion

        while v3 do
            local Nodes = v3.Nodes

            if not Nodes[p11] then
                Nodes[p11] = p11
                v3.NodeCount += 1
            end

            v3 = v3.Parent
        end
    end

    p11.CurrentLowestRegion = OrCreateLowestSubRegion
end

function t1.Destroy(p13) -- line: 137
    local CurrentLowestRegion = p13.CurrentLowestRegion

    if CurrentLowestRegion then
        while CurrentLowestRegion do
            local Nodes = CurrentLowestRegion.Nodes

            if not Nodes[p13] then
                error("CurrentFrom.Nodes doesn't have a node here.")
            end

            local NodeCount = CurrentLowestRegion.NodeCount

            if NodeCount <= 0 then
                error("NodeCount is <= 0.")
            end

            local v4 = NodeCount - 1

            Nodes[p13] = nil
            CurrentLowestRegion.NodeCount = v4

            local CurrentLowestRegionParent, ParentIndex = CurrentLowestRegion.Parent, CurrentLowestRegion.ParentIndex

            if v4 <= 0 and ParentIndex then
                if not CurrentLowestRegionParent then
                    error("Current.Parent doesn't exist.")
                end

                local SubRegions = CurrentLowestRegionParent.SubRegions

                if SubRegions[ParentIndex] ~= CurrentLowestRegion then
                    error("Failed equality check.")
                end

                SubRegions[ParentIndex] = nil
            end

            CurrentLowestRegion = CurrentLowestRegionParent
        end
    end
end

return t1
