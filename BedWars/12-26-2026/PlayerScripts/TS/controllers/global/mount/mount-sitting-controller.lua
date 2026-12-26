-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MountMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-meta").MountMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "MountSittingController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MountSittingController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitClient2 (copy), RunService (copy), KnitController (copy), MountMeta (copy)
    KnitController.KnitStart(p2)
    RunService.Stepped:Connect(function() -- line: 29
        -- upvalues: p2 (copy), KnitClient2 (copy), MountMeta (copy)
        for _, v3 in KnitClient2.Controllers.MountController:getActiveMounts() do
            local v4 = MountMeta[v3.mountType]

            if v4 ~= nil then
                local modelParent = v3.model.Parent

                if modelParent ~= nil then
                    p2:performStep(v3.model, v4, modelParent)
                end
            end
        end
    end)
end

function self.performStep(_, p4, p5, p6) -- line: 43
    local v5, LowerTorso, v6

    if p4.PrimaryPart and p5.controlBoneCallback then
        v5 = p5.controlBoneCallback(p4)

        if v5 then
            LowerTorso = p6:FindFirstChild("LowerTorso")

            if LowerTorso ~= nil then
                LowerTorso = LowerTorso:FindFirstChild("Root")
            end

            v6 = false
        else
            v6 = true
        end
    else
        v6 = true
    end

    if v6 then
        return
    end

    local HumanoidRootPart = p6:FindFirstChild("HumanoidRootPart")

    if not (LowerTorso and HumanoidRootPart) then
        return nil
    end

    local v7 = (HumanoidRootPart.CFrame * CFrame.new(p5.playerMountOffset or Vector3.new(0, -1.3, 0))):ToObjectSpace(v5.TransformedWorldCFrame)
    local _CFrame = CFrame
    local _math = math
    local playerMountRotationOffsetDegrees = p5.playerMountRotationOffsetDegrees

    if playerMountRotationOffsetDegrees ~= nil then
        playerMountRotationOffsetDegrees = playerMountRotationOffsetDegrees.X
    end

    if playerMountRotationOffsetDegrees == nil then
        playerMountRotationOffsetDegrees = 0
    end

    local v8 = 70 + playerMountRotationOffsetDegrees
    local v9 = _math.rad(v8)
    local playerMountRotationOffsetDegrees2 = p5.playerMountRotationOffsetDegrees

    if playerMountRotationOffsetDegrees2 ~= nil then
        playerMountRotationOffsetDegrees2 = playerMountRotationOffsetDegrees2.Y
    end

    if playerMountRotationOffsetDegrees2 == nil then
        playerMountRotationOffsetDegrees2 = 0
    end

    local playerMountRotationOffsetDegrees3 = p5.playerMountRotationOffsetDegrees

    if playerMountRotationOffsetDegrees3 ~= nil then
        playerMountRotationOffsetDegrees3 = playerMountRotationOffsetDegrees3.Z
    end

    if playerMountRotationOffsetDegrees3 == nil then
        playerMountRotationOffsetDegrees3 = 0
    end

    LowerTorso.Transform = v7 * _CFrame.Angles(v9, playerMountRotationOffsetDegrees2, playerMountRotationOffsetDegrees3)
end

KnitClient.CreateController(self.new())

return nil
