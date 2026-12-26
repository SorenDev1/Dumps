-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "BeachVolleyBallEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BeachVolleyBallEmoteController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: BedWarsAudioBuses (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local BEACH_VOLLEY_BALL = EmoteType.BEACH_VOLLEY_BALL
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 43
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 49
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 53
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, _, p6, _, p8) -- line: 56
        -- upvalues: BedWarsAudioBuses (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if not p6.PrimaryPart then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Misc.BeachVolleyBall:Clone()

        for v5, descendant in (clone:GetDescendants()) do
            local _ = v5 - 1

            if descendant:IsA("BasePart") then
                descendant.Transparency = 1
                clone.ball.Anchored = true
            end
        end

        clone.Parent = Workspace

        local Descendants = clone:GetDescendants()

        local function v6(p9) -- line: 73
            if p9:IsA("BasePart") then
                p9.Transparency = 0
            end
        end

        for v7, v8 in Descendants do
            local _ = v7 - 1

            if v8:IsA("BasePart") then
                v8.Transparency = 0
            end
        end

        local Pivot = p6:GetPivot()
        local v10 = Vector3.new(0, p6.Humanoid.HipHeight + p6.PrimaryPart.Size.Y / 2, 0)
        local v11 = CFrame.Angles(0, 3.141592653589793, 0)

        clone:PivotTo((Pivot - v10) * v11)

        local track = clone.AnimationController.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.BEACH_VOLLEY_BALL_BALL))
        local t7 = {
            GameSound.BEACH_VOLLEY_BALL_HIT_1,
            GameSound.BEACH_VOLLEY_BALL_HIT_2,
            GameSound.BEACH_VOLLEY_BALL_HIT_3,
            GameSound.BEACH_VOLLEY_BALL_HIT_4
        }

        p8:GiveTask(track:GetMarkerReachedSignal("bounce"):Connect(function() -- line: 89
            -- upvalues: clone (copy), t7 (copy), BedWarsAudioBuses (copy), RandomUtil (copy), AudioManager (copy)
            AudioManager:playAudio(RandomUtil.fromList(unpack(t7)), {
                volumeMultiplier = 0.7,
                position = clone:GetPivot().Position,
                bus = BedWarsAudioBuses.EMOTE_MUSIC
            })
        end))
        track:Play()
        p8:GiveTask(function() -- line: 98
            -- upvalues: track (copy)
            track:Stop()
            track:Destroy()
        end)
        p8:GiveTask(clone)
    end

    function self.onDisable(_, _, _, _) -- line: 104
    end

    EmoteHandlerController:registerHandler(BEACH_VOLLEY_BALL, self)
end

KnitClient.CreateController(self.new())

return nil
