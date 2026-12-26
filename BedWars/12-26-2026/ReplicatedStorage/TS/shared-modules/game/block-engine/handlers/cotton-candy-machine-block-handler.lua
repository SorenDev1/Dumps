-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local snapBlockRotation = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").snapBlockRotation
local CottonCandyMachineConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "cotton-candy-machine", "cotton-candy-machine-config").CottonCandyMachineConfig
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "CottonCandyMachineBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, ...)
end

function self.getContainedBlockPositions(p2, p3, p4) -- line: 25
    -- upvalues: snapBlockRotation (copy), CottonCandyMachineConfig (copy)
    local t4 = {}
    local v3 = snapBlockRotation(p4)
    local v4 = p2:getWidthDirection(v3)
    local v5 = p2:getDepthDirection(v3)
    local n1 = 0
    local v6 = false

    while true do
        if v6 then
            n1 += 1
        else
            v6 = true
        end

        if n1 < CottonCandyMachineConfig.WIDTH_BLOCKS then
            local n2 = 0
            local v7 = false

            while true do
                if v7 then
                    n2 += 1
                else
                    v7 = true
                end

                if n2 < CottonCandyMachineConfig.HEIGHT_BLOCKS then
                    local n3 = 0
                    local v8 = false

                    while true do
                        if v8 then
                            n3 += 1
                        else
                            v8 = true
                        end

                        if n3 < CottonCandyMachineConfig.DEPTH_BLOCKS then
                            local v9 = v4 * n1
                            local v10 = Vector3.new(0, n2, 0)
                            local v11 = v5 * n3

                            table.insert(t4, p3 + v9 + v10 + v11)
                            continue
                        end

                        break
                    end

                    continue
                end

                break
            end

            continue
        end

        break
    end

    return t4
end

function self.getWidthDirection(_, p6) -- line: 81
    if p6 == 90 then
        return (Vector3.new(0, 0, 1))
    end

    if p6 == 180 then
        return (Vector3.new(-1, 0, 0))
    end

    if p6 == 270 then
        return (Vector3.new(0, 0, -1))
    end

    return (Vector3.new(1, 0, 0))
end

function self.getDepthDirection(_, p8) -- line: 95
    if p8 == 90 then
        return (Vector3.new(1, 0, 0))
    end

    if p8 == 180 then
        return (Vector3.new(0, 0, -1))
    end

    if p8 == 270 then
        return (Vector3.new(-1, 0, 0))
    end

    return (Vector3.new(0, 0, 1))
end

function self.getPlacementPositions(p9, p10, p11) -- line: 109
    return p9:getContainedBlockPositions(p10, p11)
end

function self.getContainedPositions(p12, p13) -- line: 112
    -- upvalues: BlockEngine (copy)
    local v13 = select(2, p13.CFrame:ToOrientation())

    return p12:getContainedBlockPositions(BlockEngine:getBlockPosition(p13.Position), (math.deg(v13)))
end

return {
    CottonCandyMachineBlockHandler = self
}
