-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GreedyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").GreedyBlockHandler
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TopSurface = "TopSurface"
t1.TopSurface = "TopSurface"
self.BottomSurface = "BottomSurface"
t1.BottomSurface = "BottomSurface"
self.LeftSurface = "LeftSurface"
t1.LeftSurface = "LeftSurface"
self.RightSurface = "RightSurface"
t1.RightSurface = "RightSurface"
self.FrontSurface = "FrontSurface"
t1.FrontSurface = "FrontSurface"
self.BackSurface = "BackSurface"
t1.BackSurface = "BackSurface"

local t4 = {
    [Enum.NormalId.Top] = self.TopSurface,
    [Enum.NormalId.Bottom] = self.BottomSurface,
    [Enum.NormalId.Left] = self.LeftSurface,
    [Enum.NormalId.Right] = self.RightSurface,
    [Enum.NormalId.Front] = self.FrontSurface,
    [Enum.NormalId.Back] = self.BackSurface
}
local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "StuddedBlockHandler"
    end,
    __index = GreedyBlockHandler
})

self2.__index = self2

function self2.new(...) -- line: 44
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1, p2, p3, p4, p5, p6) -- line: 48
    -- upvalues: GreedyBlockHandler (copy)
    GreedyBlockHandler.constructor(p1, p2, p3, p4)
    p1.color = p5
    p1.surfaces = p6
end

function self2.createNewInstance(p7, _) -- line: 53
    -- upvalues: make (copy), RunService (copy), BLOCK_SIZE (copy), self (copy)
    local t8 = {
        Anchored = true,
        CanCollide = true,
        CastShadow = true,
        Name = p7:getBlockType(),
        Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE),
        Material = Enum.Material.Plastic,
        Color = p7.color
    }

    for v4, v5 in p7.surfaces or {
            [self.TopSurface] = Enum.SurfaceType.Studs,
            [self.BottomSurface] = Enum.SurfaceType.Inlet
        } do
        t8[v4] = v5
    end

    local v6 = make("Part", t8)

    if RunService:IsServer() and RunService:IsRunning() then
        v6.CollisionGroup = "Blocks"
    end

    return v6
end

function self2.createFace(p9, p10, _, p12) -- line: 75
    -- upvalues: GreedyBlockHandler (copy), make (copy), t4 (copy)
    if p10.MaterialVariant ~= "" then
        return nil
    end

    local v7 = if p9.surfaces then p9.surfaces[t4[p12]] elseif p12 == Enum.NormalId.Top then Enum.SurfaceType.Studs else nil
    local v8 = if p9.surfaces then p9.surfaces[t4[p12]] elseif p12 == Enum.NormalId.Top then Enum.SurfaceType.Studs else nil

    debug.profilebegin("create-face")

    local v9 = make("CornerWedgePart", {
        Size = Vector3.new(3, 0, 3),
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Color = p9.color,
        TopSurface = v7,
        BottomSurface = v8,
        Material = Enum.Material.Plastic
    })

    if v9 then
        v9.Name = p12.Name
    end

    GreedyBlockHandler.updateFacePositionSize(p9, v9, p10, p12)
    debug.profileend()

    return v9
end

return {
    Surfaces = self,
    StuddedBlockHandler = self2
}
