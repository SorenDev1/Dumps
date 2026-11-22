-- https://lua.expert

local OctreeNode = require(script.OctreeNode)
local OctreeRegionUtils = require(script.OctreeRegionUtils)
local t1 = {
    { 0.25, 0.25, -0.25 },
    { -0.25, 0.25, -0.25 },
    { 0.25, 0.25, 0.25 },
    { -0.25, 0.25, 0.25 },
    { 0.25, -0.25, -0.25 },
    { -0.25, -0.25, -0.25 },
    { 0.25, -0.25, 0.25 },
    { -0.25, -0.25, 0.25 }
}
local t2 = {
    ClassName = "Octree"
}

t2.__index = t2

local new = OctreeNode.new
local GetNeighborsWithinRadius = OctreeRegionUtils.GetNeighborsWithinRadius

function t2.new() -- line: 28
    -- upvalues: t2 (copy)
    return (setmetatable({
        MaxDepth = 4,
        MaxRegionSize = table.create(3, 512),
        RegionHashMap = {}
    }, t2))
end

function t2.ClearNodes(p1) -- line: 36
    p1.MaxDepth = 4
    p1.MaxRegionSize = table.create(3, 512)
    table.clear(p1.RegionHashMap)
end

function t2.GetAllNodes(p2) -- line: 42
    local t4 = {}
    local n1 = 0

    for _, v1 in next, p2.RegionHashMap do
        local v2 = n1

        for _, v3 in ipairs(v1) do
            local v4 = v2

            for v5 in next, v3.Nodes do
                v4 += 1
                v2 = v4
                t4[v4] = v5
            end

            n1 = v2
        end
    end

    return t4
end

function t2.CreateNode(p3, p4, p5) -- line: 58
    -- upvalues: new (copy)
    if typeof(p4) ~= "Vector3" then
        error("Bad position value")
    end

    if not p5 then
        error("Bad object value.")
    end

    local v6 = new(p3, p5)

    v6:SetPosition(p4)

    return v6
end

function t2.RadiusSearch(p6, p7, p8) -- line: 72
    -- upvalues: GetNeighborsWithinRadius (copy)
    if typeof(p7) ~= "Vector3" then
        error("Bad position value")
    end

    if type(p8) ~= "number" then
        error("Bad radius value")
    end

    local X, Y, Z = p7.X, p7.Y, p7.Z
    local t5 = {}
    local t6 = {}
    local v7 = p8 + 0.8660254037844386 * p6.MaxRegionSize[1]
    local v8 = v7 * v7 + 1E-09
    local n2 = 0
    local n3 = 0

    for _, v9 in next, p6.RegionHashMap do
        for _, v12 in ipairs(v9) do
            local Position = v12.Position
            local v13 = Position[1]
            local v14 = Position[2]
            local v15 = Position[3]
            local v16 = X - v13
            local v17 = Y - v14
            local v18 = Z - v15

            if v16 * v16 + v17 * v17 + v18 * v18 <= v8 then
                n2, n3 = GetNeighborsWithinRadius(v12, p8, X, Y, Z, t5, t6, p6.MaxDepth, n2, n3)
            end
        end
    end

    return t5, t6
end

local function NearestNeighborSort(p9, p10) -- line: 110
    return p9.Distance2 < p10.Distance2
end

function t2.KNearestNeighborsSearch(p11, p12, p13, p14) -- line: 114
    -- upvalues: GetNeighborsWithinRadius (copy), NearestNeighborSort (copy)
    if typeof(p12) ~= "Vector3" then
        error("Bad position value")
    end

    if type(p14) ~= "number" then
        error("Bad radius value")
    end

    local X, Y, Z = p12.X, p12.Y, p12.Z
    local t7 = {}
    local t8 = {}
    local v19 = p14 + 0.8660254037844386 * p11.MaxRegionSize[1]
    local v20 = v19 * v19 + 1E-09
    local n4 = 0
    local n5 = 0

    for _, v21 in next, p11.RegionHashMap do
        for _, v24 in ipairs(v21) do
            local Position = v24.Position
            local v25 = Position[1]
            local v26 = Position[2]
            local v27 = Position[3]
            local v28 = X - v25
            local v29 = Y - v26
            local v30 = Z - v27

            if v28 * v28 + v29 * v29 + v30 * v30 <= v20 then
                n4, n5 = GetNeighborsWithinRadius(v24, p14, X, Y, Z, t7, t8, p11.MaxDepth, n4, n5)
            end
        end
    end

    local v31 = table.create(n5)

    for v32, v33 in ipairs(t8) do
        v31[v32] = {
            Distance2 = v33,
            Index = v32
        }
    end

    table.sort(v31, NearestNeighborSort)

    local v34 = math.min(n5, p13)
    local v35 = table.create(v34)
    local v36 = table.create(v34)

    for i = 1, v34 do
        local v37 = v31[i]

        v36[i] = v37.Distance2
        v35[i] = t7[v37.Index]
    end

    return v35, v36
end

local function GetOrCreateRegion(p15, p16, p17, p18) -- line: 171
    local RegionHashMap, MaxRegionSize = p15.RegionHashMap, p15.MaxRegionSize
    local v38 = MaxRegionSize[1]
    local v39 = MaxRegionSize[2]
    local v40 = MaxRegionSize[3]
    local v42 = math.floor(p16 / v38 + 0.5)
    local v44 = math.floor(p17 / v39 + 0.5)
    local v46 = math.floor(p18 / v40 + 0.5)
    local v47 = v42 * 73856093 + v44 * 19351301 + v46 * 83492791
    local v48 = RegionHashMap[v47]

    if not v48 then
        v48 = {}
        RegionHashMap[v47] = v48
    end

    local v49 = v38 * v42
    local v50 = v39 * v44
    local v51 = v40 * v46

    for _, v52 in ipairs(v48) do
        local Position = v52.Position

        if Position[1] == v49 and Position[2] == v50 and Position[3] == v51 then
            return v52
        end
    end

    local v53 = v38 / 2
    local v54 = v39 / 2
    local v55 = v40 / 2
    local t9 = {
        v49 - v53,
        v50 - v54,
        v51 - v55
    }
    local t10 = {
        v49,
        v50,
        v51
    }
    local t11 = {
        v38,
        v39,
        v40
    }
    local t12 = {
        v49 + v53,
        v50 + v54,
        v51 + v55
    }
    local t13 = {
        Depth = 1,
        NodeCount = 0,
        Parent = nil,
        ParentIndex = nil,
        LowerBounds = t9,
        Nodes = {},
        Position = t10,
        Size = t11,
        SubRegions = {},
        UpperBounds = t12
    }

    table.insert(v48, t13)

    return t13
end

function t2.GetOrCreateLowestSubRegion(p19, p20, p21, p22) -- line: 216
    -- upvalues: t1 (copy), GetOrCreateRegion (copy)
    local v56 = GetOrCreateRegion(p19, p20, p21, p22)
    local MaxDepth = p19.MaxDepth

    for _ = v56.Depth, MaxDepth do
        local Position = v56.Position
        local v57 = if Position[1] < p20 then 1 else 2

        if p21 <= Position[2] then
            v57 += 4
        end

        if Position[3] <= p22 then
            v57 += 2
        end

        local SubRegions = v56.SubRegions
        local v58 = SubRegions[v57]

        if v58 then
            v56 = v58
        else
            local Size = v56.Size
            local v59 = t1[v57]
            local v60 = Size[1]
            local v61 = Size[2]
            local v62 = Size[3]
            local v63 = Position[1] + v59[1] * v60
            local v64 = Position[2] + v59[2] * v61
            local v65 = Position[3] + v59[3] * v62
            local v66 = v60 / 2
            local v67 = v61 / 2
            local v68 = v62 / 2
            local v69 = v66 / 2
            local v70 = v67 / 2
            local v71 = v68 / 2
            local t14 = {
                v63 - v69,
                v64 - v70,
                v65 - v71
            }
            local t15 = {
                v63,
                v64,
                v65
            }
            local t16 = {
                v66,
                v67,
                v68
            }
            local t17 = {
                v63 + v69,
                v64 + v70,
                v65 + v71
            }
            local t18 = {
                NodeCount = 0
            }

            t18.Depth = v56 and v56.Depth + 1 or 1
            t18.LowerBounds = t14
            t18.Nodes = {}
            t18.Parent = v56
            v56 = t18
            t18.ParentIndex = v57
            t18.Position = t15
            t18.Size = t16
            t18.SubRegions = {}
            t18.UpperBounds = t17
            SubRegions[v57] = t18
        end
    end

    return v56
end

return t2
