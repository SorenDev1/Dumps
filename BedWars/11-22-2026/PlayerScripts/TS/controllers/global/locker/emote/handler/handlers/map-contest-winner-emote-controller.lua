-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "MapContestWinnerEmoteController"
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
    p1.Name = "MapContestWinnerEmoteController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: KnitClient (copy), Linear (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local MAP_CONTEST_WINNER = EmoteType.MAP_CONTEST_WINNER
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

    function self.onEnable(p4, p5, p6, _, p8) -- line: 56
        -- upvalues: Linear (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        math.random(10, 15)

        local clone = ReplicatedStorage.Assets.Misc.trophy:Clone()

        clone.Parent = p6

        local v5 = make("Motor6D", {
            Name = "trophy",
            Enabled = true,
            Parent = p6.RightHand,
            C0 = CFrame.new(Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))),
            C1 = CFrame.new(Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))),
            Part0 = p6.RightHand,
            Part1 = clone
        })
        local t7 = {
            Name = "EmotePart",
            Transparency = 1,
            Size = Vector3.new(1, 1, 1),
            Parent = Workspace
        }

        t7.Position = p6.Head.Position + Vector3.new(0, 6, 0)
        t7.Anchored = true
        t7.CanCollide = false

        local v6 = make("Part", t7)
        local clone2 = ReplicatedStorage.Assets.Misc.TrophyParticles:Clone()

        clone2.Parent = v6
        clone2.Enabled = false

        local v7 = make("PointLight", {
            Name = "EmotePointLight",
            Brightness = 0,
            Range = 10,
            Enabled = true,
            Parent = v6,
            Color = Color3.fromRGB(255, 184, 74)
        })
        local v8 = default(1, Linear, function(p9) -- line: 93
            -- upvalues: v7 (copy)
            v7.Brightness = p9
        end, 0, 2.5)
        local Animator = p6.Humanoid.Animator
        local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.MAP_TROPHY_THROW))
        local track2 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.MAP_TROPHY_HOLD))

        track:Play()
        v8:Play()

        if p5 == Players.LocalPlayer.UserId then
            clone2.Enabled = true
        end

        local v9 = p4:playAudio(GameSound.TROPHY_SPARKLES, p5, {
            position = nil,
            looped = true,
            volumeMultiplier = 0.4
        })

        p8:GiveTask(function() -- line: 109
            -- upvalues: clone (copy), v5 (copy), v6 (copy), clone2 (copy), v7 (copy), v8 (copy), track (copy), v9 (copy)
            clone:Destroy()
            v5:Destroy()
            v6:Destroy()
            clone2:Destroy()
            v7:Destroy()
            v8:Cancel()
            track:Stop()
            track:Destroy()
            v9:Destroy()
        end)
        track:GetMarkerReachedSignal("freeze"):Connect(function() -- line: 120
            -- upvalues: p8 (copy), track (copy), track2 (copy)
            track:AdjustSpeed(0)
            track2:Play()
            track:Stop(1)
            p8:GiveTask(function() -- line: 124
                -- upvalues: track2 (copy)
                track2:Stop()
                track2:Destroy()
            end)
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 130
    end

    EmoteHandlerController:registerHandler(MAP_CONTEST_WINNER, self)
end

KnitClient.CreateController(self.new())

return nil
