-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, Workspace = services.Players, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "TweenTeleportController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TweenTeleportController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("TweenTeleport"):Connect(function(p3) -- line: 32
        -- upvalues: p2 (copy)
        p2:tweenEffect(p3.player, p3.oldPosition, p3.targetPosition, p3.time, p3.animation, p3.cFrame, p3.invisible, p3.animationMultiplier)
    end)
end

function self.tweenEffect(_, p5, _, p7, p8, p9, p10, p11, p12) -- line: 36
    -- upvalues: Players (copy), TweenService (copy), Workspace (copy), GameAnimationUtil (copy), EntityUtil (copy)
    local v3 = EntityUtil:getEntity(p5)
    local Character = p5.Character

    Character.Archivable = true

    local Character2 = p5.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.CFrame
        end
    end

    if not Character2 then
        return nil
    end

    local clone = Character:Clone()

    if p11 then
        clone:SetAttribute("Transparency", 1)
    end

    local Animator = clone.Humanoid.Animator

    if v3 ~= nil then
        v3:hideNametag()
    end

    p5.Character:SetAttribute("Transparency", 1)
    clone.PrimaryPart.CFrame = Character2
    clone.Parent = Workspace

    if p5 == Players.LocalPlayer then
        Workspace.CurrentCamera.CameraSubject = clone.Humanoid
        task.delay(p8, function() -- line: 65
            -- upvalues: Players (copy), Workspace (copy)
            local Character = Players.LocalPlayer.Character

            if Character then
                Workspace.CurrentCamera.CameraSubject = Character.Humanoid
            end
        end)
    end

    local v4 = TweenInfo.new(p8)
    local v5 = TweenService:Create(clone.PrimaryPart, v4, {
        CFrame = p10 or CFrame.new(p7)
    })

    v5:Play()

    if p9 ~= 0 and p9 == p9 and p9 then
        local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(p9))

        if p12 ~= nil then
            track:AdjustSpeed(p12)
        end

        track:Play()
        GameAnimationUtil:playAnimation(Character, p9)
    end

    v5.Completed:Connect(function() -- line: 85
        -- upvalues: p5 (copy), v3 (copy), clone (copy)
        clone:Destroy()

        local Character = p5.Character

        if Character ~= nil then
            Character:SetAttribute("Transparency", 0)
        end

        if v3 ~= nil then
            v3:showNametag()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
