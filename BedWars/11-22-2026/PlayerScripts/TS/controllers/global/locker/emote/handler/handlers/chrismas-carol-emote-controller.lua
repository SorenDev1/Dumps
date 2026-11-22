-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "ChrismasCarolEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ChrismasCarolEmoteController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: AnimationUtil (copy), KnitClient (copy), InQuad (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local CHRISTMAS_CAROL = EmoteType.CHRISTMAS_CAROL
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 42
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 48
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 52
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, _, p6, _, p8) -- line: 55
        -- upvalues: AnimationUtil (copy), InQuad (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.Book:Clone()

        p8:GiveTask(clone)
        clone.Parent = Workspace
        p4:setupInstance(clone)
        p8:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 61
            -- upvalues: p6 (copy), clone (copy), Workspace (copy)
            if p6.Parent ~= Workspace then
                return nil
            end

            local PrimaryPart = p6.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.CFrame
            end

            if not PrimaryPart then
                return nil
            end

            clone:PivotTo(PrimaryPart + PrimaryPart.LookVector * 1.5)
        end))

        local left = clone.PrimaryPart:FindFirstChild("left")
        local right = clone.PrimaryPart:FindFirstChild("right")
        local leftTarget = clone.PrimaryPart:FindFirstChild("leftTarget")
        local rightTarget = clone.PrimaryPart:FindFirstChild("rightTarget")

        if left and right then
            left.PivotOffset = CFrame.new((Vector3.new(-0.5, 0, 0)))

            local _ = left.CFrame
            local _ = right.CFrame

            default(2, InQuad, function(p10) -- line: 96
                -- upvalues: left (copy), right (copy), leftTarget (copy), rightTarget (copy)
                left.CFrame = left.CFrame:Lerp(leftTarget.CFrame, p10)
                right.CFrame = right.CFrame:Lerp(rightTarget.CFrame, p10)
            end, 0, 1)
        end

        local v5 = AnimationUtil:playAnimation(p6, GameAnimationUtil:getAssetId(AnimationType.BOOK_OPEN))
        local v6 = v5

        if not v5 then
            return nil
        end

        p8:GiveTask(task.delay(v5.Length - 0.1, function() -- line: 106
            -- upvalues: v6 (ref), p6 (copy), p8 (copy), AnimationUtil (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy)
            v6 = AnimationUtil:playAnimation(p6, GameAnimationUtil:getAssetId(AnimationType.SING_ALONG))

            for v8, child in (ReplicatedStorage.Assets.Effects.MusicParticles:Clone():GetChildren()) do
                local _ = v8 - 1

                if child:IsA("ParticleEmitter") then
                    child.Parent = p6.PrimaryPart
                    p8:GiveTask(child)
                end
            end
        end))
        p8:GiveTask(function() -- line: 120
            -- upvalues: v6 (ref)
            local v9 = v6

            if v9 ~= nil then
                v9:Stop()
            end

            local v10 = v6

            if v10 ~= nil then
                v10:Destroy()
            end
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 132
    end

    EmoteHandlerController:registerHandler(CHRISTMAS_CAROL, self)
end

KnitClient.CreateController(self.new())

return nil
