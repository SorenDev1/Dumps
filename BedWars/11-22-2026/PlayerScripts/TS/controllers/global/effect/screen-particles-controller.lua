-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "screen-space")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "ScreenParticlesController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ScreenParticlesController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.emitParticlesOnScreen(_, p4) -- line: 35
    -- upvalues: GameQueryUtil (copy), KnitClient2 (copy), Maid (copy), make (copy), RunService (copy), Workspace (copy), v1 (copy)
    local v4 = make("Part", {
        Size = Vector3.new(1, 1, 1),
        CanCollide = false,
        Transparency = 1,
        Anchored = true,
        Parent = Workspace.CurrentCamera
    })

    GameQueryUtil:setQueryIgnored(v4, true)

    local t4 = {}

    for _, v5 in p4.particleEmitter do
        local clone = v5:Clone()

        clone.LockedToPart = true
        clone.ZOffset = 0
        clone.EmissionDirection = Enum.NormalId.Back

        if not p4.keepEnabled then
            clone.Enabled = false
        end

        clone.Parent = v4
        table.insert(t4, clone)
    end

    local connection = RunService.Heartbeat:Connect(function() -- line: 56
        -- upvalues: p4 (copy), v4 (copy), KnitClient2 (copy), Workspace (copy), v1 (copy)
        local depth = p4.depth

        if depth == nil then
            depth = 0.5
        end

        local v8 = Vector3.new(v1.ScreenWidthToWorldWidth(v1.ViewSizeX(), -depth, KnitClient2.Controllers.FovController:getBaseFOV()) * 1.2, v1.ScreenHeightToWorldHeight(v1.ViewSizeY(), -depth, KnitClient2.Controllers.FovController:getBaseFOV()) * 1.2, 1)

        v4.CFrame = Workspace.CurrentCamera.CFrame * CFrame.new(0, 0, -depth - 0.5)
        v4.Size = v8
    end)

    for _, v10 in t4 do
        local EmitCount = v10:GetAttribute("EmitCount")

        if EmitCount == nil then
            EmitCount = 30
        end

        v10:Emit(EmitCount)
    end

    local v11 = Maid.new()

    v11:GiveTask(v4)
    v11:GiveTask(connection)

    local cleanupAfter = p4.cleanupAfter

    if cleanupAfter ~= 0 and cleanupAfter == cleanupAfter and cleanupAfter then
        task.delay(p4.cleanupAfter, function() -- line: 82
            -- upvalues: v11 (copy)
            v11:DoCleaning()
        end)
    end

    return v11
end

KnitClient.CreateController(self.new())

return nil
