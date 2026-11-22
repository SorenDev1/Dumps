-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "JumpPadBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 20
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, ...)
end

function self.createNewInstance(p2, p3) -- line: 23
    -- upvalues: PrefabBlockHandler (copy)
    return (PrefabBlockHandler.createNewInstance(p2, p3))
end

function self.place(p4, p5, p6, p7) -- line: 27
    -- upvalues: BlockEngine (copy), PrefabBlockHandler (copy)
    local t4 = {}

    if type(p7) == "table" then
        for v3, v4 in p7 do
            t4[v3] = v4
        end
    end

    local rotation

    if p7 ~= nil then
        rotation = p7.rotation

        if rotation ~= nil then
            rotation = rotation.Y
        end
    else
        rotation = p7
    end

    t4.yRot = if rotation == nil then 0 else rotation

    local v5 = PrefabBlockHandler.place(p4, p5, p6, t4)
    local player

    if p7 ~= nil then
        player = p7.player

        if player ~= nil then
            player = player.Character

            if player ~= nil then
                player = player:GetPivot()
            end
        end
    else
        player = p7
    end

    if player then
        local v6 = (p5 - BlockEngine:getBlockPosition(player.Position)).Unit * Vector3.new(1, 0, 1)

        if v6 ~= v6 or v6.Magnitude == 0 then
            v6 = player.LookVector
        end

        local Position, Position2 = v5.Position, v5.Position
        local v7 = v6 * 5

        v5.CFrame = CFrame.new(Position, Position2 + v7)
        v5:SetAttribute("Direction", (Vector3.new(v6.X, 0.5, v6.Z)))
        v5:SetAttribute("IgnoreTeam", true)
    elseif (if p7 == nil then p7 else p7.rotation) ~= nil then
        local Unit = (v5.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit

        v5:SetAttribute("Direction", (Vector3.new(Unit.X, 0.5, Unit.Z)))
        v5:SetAttribute("IgnoreTeam", true)
    end

    return v5
end

function self.getContainedPositions(_, p9) -- line: 94
    -- upvalues: BlockEngine (copy)
    return { (BlockEngine:getBlockPosition(p9.Position)) }
end

return {
    JumpPadBlockHandler = self
}
