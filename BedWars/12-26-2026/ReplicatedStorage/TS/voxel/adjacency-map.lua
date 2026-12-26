-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local Stack = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "datastructures", "out").Stack
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local AdjacencyVoxelNode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "voxel", "voxel-pathfinder").AdjacencyVoxelNode
local t1 = {
    (Vector3.new(2, 0, 0)),
    (Vector3.new(-2, 0, 0)),
    (Vector3.new(0, 0, 2)),
    (Vector3.new(0, 0, -2)),
    (Vector3.new(2, 0, 2)),
    (Vector3.new(-2, 0, 2)),
    (Vector3.new(2, 0, -2)),
    (Vector3.new(-2, 0, -2))
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "AdjacencyMap"
    end
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 32
    -- upvalues: make (copy), Workspace (copy)
    local v3 = p3 ~= nil and p3

    p1.positionMap = {}
    p1.idMap = {}
    p1.debugPartMap = {}
    p1.uniqueIdCounter = 0
    p1.visitedVoxelPositions = {}
    p1.debugMode = true
    p1.rootPosition = p2
    p1.debugMode = v3

    if p1.debugMode then
        p1.debugFolder = make("Folder", {
            Name = "VoxelDebugFolder",
            Parent = Workspace
        })
    end
end

function self.populate(p4) -- line: 52
    -- upvalues: RuntimeLib (copy), BlockEngine (copy)
    return RuntimeLib.Promise.new(function(p5) -- line: 53
        -- upvalues: p4 (copy), BlockEngine (copy)
        task.spawn(function() -- line: 54
            -- upvalues: p5 (copy), p4 (copy), BlockEngine (copy)
            if BlockEngine:getStore():getBlockAt(p4.rootPosition) then
                p5()
            end

            p4:populateMap(p4.rootPosition)
            p5()
        end)
    end)
end

function self.getVoxelNodeNearWorldPosition(p6, p7) -- line: 69
    -- upvalues: BlockEngine (copy), t1 (copy)
    local v4 = BlockEngine:getBlockPosition(p7)
    local v5 = Vector3.new(v4.X, p6.rootPosition.Y, v4.Z)
    local v6 = p6.positionMap[v5]

    for v7, v8 in t1 do
        local _ = v7 - 1

        if not v6 then
            local v9 = v5 + v8 / 2

            v6 = p6.positionMap[v9]
        end
    end

    return v6
end

function self.getVoxelNodeAt(p8, p9) -- line: 88
    return p8.positionMap[p9]
end

function self.getVoxelNodeById(p10, p11) -- line: 93
    return p10.idMap[p11]
end

function self.populateMap(p12, p13) -- line: 98
    -- upvalues: Stack (copy), AdjacencyVoxelNode (copy)
    p12.visitedVoxelPositions[p13] = true

    if p12.debugMode then
        p12:makeDebugVoxelNode(p13)
    end

    local v10 = Stack.new()
    local v11 = p12:getValidAdjacentVoxelPositions(p13)
    local v12 = v11
    local uniqueIdCounter = p12.uniqueIdCounter

    p12.uniqueIdCounter += 1

    local t5 = {}

    for _, v13 in v11 do
        t5[v13] = true
    end

    local v14 = AdjacencyVoxelNode.new(p13, t5, uniqueIdCounter)

    p12.positionMap[p13] = v14
    p12.idMap[uniqueIdCounter] = v14

    local function v15() -- line: 123
        -- upvalues: p12 (copy), v10 (copy), v12 (ref)
        for v16, v17 in v12 do
            local _ = v16 - 1

            if p12.visitedVoxelPositions[v17] == nil then
                p12.visitedVoxelPositions[v17] = true
                v10:Push(v17)
            end
        end
    end

    v15()

    while not v10:IsEmpty() do
        local v18 = v10:Pop()

        if v18 then
            if p12.debugMode then
                p12:makeDebugVoxelNode(v18)
            end

            v12 = p12:getValidAdjacentVoxelPositions(v18)

            local uniqueIdCounter = p12.uniqueIdCounter

            p12.uniqueIdCounter += 1

            local t6 = {}

            for _, v19 in v12 do
                t6[v19] = true
            end

            local v20 = AdjacencyVoxelNode.new(v18, t6, uniqueIdCounter)

            p12.positionMap[v18] = v20
            p12.idMap[uniqueIdCounter] = v20
            v15()
        end
    end
end

function self.getValidAdjacentVoxelPositions(p14, p15) -- line: 165
    -- upvalues: t1 (copy)
    local t7 = {}
    local n1 = 0

    for v21, v22 in t1 do
        local _ = v21 - 1
        local v23 = p15 + v22 / 2
        local v24 = v22 + p15

        if not (p14:isValidVoxelNodePosition(v23) and p14:isValidVoxelNodePosition(v24)) then
            v24 = nil
        end

        if v24 ~= nil then
            n1 += 1
            t7[n1] = v24
        end
    end

    return t7
end

function self.isValidVoxelNodePosition(p16, p17) -- line: 194
    return p16:isBlockAboveEmpty(p17) and not p16:isBlockBelowEmpty(p17)
end

function self.isBlockAboveEmpty(_, p19) -- line: 197
    -- upvalues: BlockEngine (copy)
    local v25 = p19 + Vector3.new(0, 1, 0)

    return BlockEngine:getStore():getBlockAt(v25) == nil
end

function self.isBlockBelowEmpty(_, p21) -- line: 202
    -- upvalues: BlockEngine (copy)
    local v26 = p21 + Vector3.new(0, -1, 0)

    return BlockEngine:getStore():getBlockAt(v26) == nil
end

function self.makeDebugVoxelNode(p22, p23) -- line: 207
    -- upvalues: BlockEngine (copy), make (copy), Workspace (copy)
    local v27 = make("Part", {
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        Anchored = true,
        CastShadow = false,
        Size = Vector3.new(0.5, 0.5, 0.5),
        Name = "VoxelNode@" .. tostring(p23),
        Color = Color3.fromRGB(0, 255, 0),
        Shape = Enum.PartType.Ball,
        Material = Enum.Material.SmoothPlastic,
        Position = BlockEngine:getWorldPosition(p23),
        Parent = p22.debugFolder or Workspace
    })

    p22.debugPartMap[p23] = v27
end

function self.highlightDebugVoxelNodePath(p24, p25, p26) -- line: 226
    local v28 = p26

    if p26 == nil then
        v28 = 1
    end

    if not p24.debugMode then
        return nil
    end

    local function v29(p27) -- line: 234
        -- upvalues: v28 (ref), p24 (copy)
        local v30 = p24.debugPartMap[p27]

        if not v30 then
            return nil
        end

        local Color, Size = v30.Color, v30.Size

        v30.Color = Color3.fromRGB(255, 0, 0)
        v30.Size *= 3
        task.delay(v28, function() -- line: 245
            -- upvalues: v30 (copy), Color (copy), Size (copy)
            v30.Color = Color
            v30.Size = Size
        end)
    end

    for v31, v32 in p25 do
        v29(v32, v31 - 1, p25)
    end
end

return {
    AdjacencyMap = self
}
