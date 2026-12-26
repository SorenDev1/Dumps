-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MinPriorityQueue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "datastructures", "out").MinPriorityQueue
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "VoxelPathfinder"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 19
end

function self.generatePath(p2, p3, p4, p5, p6) -- line: 21
    -- upvalues: RuntimeLib (copy), MinPriorityQueue (copy)
    return RuntimeLib.Promise.new(function(p7) -- line: 22
        -- upvalues: p2 (copy), p3 (copy), p4 (copy), p5 (copy), p6 (copy), MinPriorityQueue (copy)
        task.spawn(function() -- line: 23
            -- upvalues: p7 (copy), p2 (copy), p3 (copy), p4 (copy), p5 (copy), p6 (copy), MinPriorityQueue (copy)
            local t4 = {}
            local v3 = MinPriorityQueue.new()
            local t5 = {}
            local v4 = p5:getVoxelNodeAt(p3)

            if v4 then
                local v5 = p2:CreateComputedVoxelNode(v4, p4, 10, p6)
                local v6 = v4:getNodeUniqueId()

                t4[v6] = v5
                v3:InsertWithPriority(v6, v5.f)

                while not v3:IsEmpty() do
                    local Value = v3:PopElement().Value
                    local v7 = t4[Value]

                    t5[Value] = true

                    local v8 = p5:getVoxelNodeById(Value)

                    if v8 then
                        if v8:getPosition() == p4 then
                            local t6 = { v7.adjacencyRef:getPosition() }
                            local v9 = v7

                            while true do
                                v9 = v9.parent

                                if v9 then
                                    table.insert(t6, (v9.adjacencyRef:getPosition()))
                                    continue
                                end

                                break
                            end

                            p7(t6)

                            return nil
                        end

                        local v11 = v8:getConnectedNodes()

                        local function v12(p8) -- line: 67
                            -- upvalues: t4 (copy), v3 (copy), t5 (copy), v7 (copy), p2 (copy), p4 (copy), p5 (copy), p6 (copy)
                            local v13 = p5:getVoxelNodeAt(p8)

                            if not v13 then
                                return nil
                            end

                            local v14 = v13:getNodeUniqueId()

                            if t5[v14] ~= nil then
                                return
                            end

                            local v15 = v7.g + 10

                            if not v3:Contains(v14) then
                                local v16 = p2:CreateComputedVoxelNode(v13, p4, v15, p6)

                                v16.parent = v7
                                t4[v14] = v16
                                v3:InsertWithPriority(v14, v16.f)
                            else
                                local v17 = t4[v14]

                                if v15 < v17.g then
                                    v17.g = v15
                                    v17.h = p6(v13, p4)
                                    v17.f = v17.g + v17.h
                                    v17.parent = v7
                                    v3:ChangePriority(v14, v17.f)
                                end
                            end
                        end

                        for v18 in v11 do
                            v12(v18, v18, v11)
                        end
                    end
                end

                return {}
            end

            p7({})

            return nil
        end)
    end)
end

function self.CreateComputedVoxelNode(_, p10, p11, p12, p13) -- line: 104
    local v19 = p13(p10, p11)

    return {
        adjacencyRef = p10,
        g = p12,
        h = v19,
        f = p12 + v19
    }
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 118
        return "AdjacencyVoxelNode"
    end
})

self2.__index = self2

function self2.new(...) -- line: 123
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p14, p15, p16, p17) -- line: 127
    p14.position = p15
    p14.connectedNodes = p16
    p14.uniqueNodeId = p17
end

function self2.getPosition(p18) -- line: 132
    return p18.position
end

function self2.getConnectedNodes(p19) -- line: 135
    return p19.connectedNodes
end

function self2.getNodeUniqueId(p20) -- line: 138
    return p20.uniqueNodeId
end

return {
    VoxelPathfinder = self,
    AdjacencyVoxelNode = self2
}
