-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ExpireList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ExpireList
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "SlowClapEmoteController"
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
    p1.Name = "SlowClapEmoteController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: ExpireList (copy), KnitClient (copy), Players (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local SLOW_CLAP = EmoteType.SLOW_CLAP
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 38
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 44
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 48
        -- upvalues: ExpireList (copy), EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
        p3.clapCooldowns = ExpireList.new(1)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 52
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        p8:GiveTask((p6.Humanoid.Animator.AnimationPlayed:Connect(function(p9) -- line: 54
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
            local Animation = p9.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation ~= GameAnimationUtil:getAssetId(AnimationType.SLOW_CLAP) then
                return
            end

            if p4.clapCooldowns:has(p5) and p5 ~= Players.LocalPlayer.UserId then
                return nil
            end

            p4.clapCooldowns:add(p5)
            p8:GiveTask((p9:GetMarkerReachedSignal("Clap"):Connect(function() -- line: 64
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), GameSound (copy)
                p4:playAudio(GameSound.HAND_CLAP, p5, {
                    rollOffMaxDistance = 50,
                    volumeMultiplier = 0.25,
                    position = p6:GetPivot().Position
                })
            end)))
        end)))
    end

    function self.onDisable(_, _, _, _) -- line: 76
    end

    EmoteHandlerController:registerHandler(SLOW_CLAP, self)
end

KnitClient.CreateController(self.new())

return nil
