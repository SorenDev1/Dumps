-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, RandomUtil = out.GameQueryUtil, out.RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService = services.ReplicatedStorage, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local t1 = {
    GameSound.OWL_HOOT,
    GameSound.OWL_HOOT_1,
    GameSound.OWL_HOOT_2,
    GameSound.OWL_HOOT_3,
    GameSound.OWL_HOOT_4
}
local t2 = {
    GameSound.OWL_CUTE_1,
    GameSound.OWL_CUTE_2
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "WhisperOwlEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WhisperOwlEmoteController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: GameQueryUtil (copy), RandomUtil (copy), KnitClient (copy), ReplicatedStorage (copy), RunService (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), CFrameUtil (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy), t1 (copy), t2 (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local SPIRIT_OWL = EmoteType.SPIRIT_OWL
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 45
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 51
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 55
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 58
        -- upvalues: GameQueryUtil (copy), RandomUtil (copy), ReplicatedStorage (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), CFrameUtil (copy), GameSound (copy), t1 (copy), t2 (copy)
        local v5 = true

        p8:GiveTask(function() -- line: 60
            -- upvalues: v5 (ref)
            v5 = false
        end)

        local clone = ReplicatedStorage.Assets.Pets.Owl:Clone()

        if not (if clone == nil then clone else clone.PrimaryPart) then
            return nil
        end

        p8:GiveTask(clone)
        clone.PrimaryPart.Anchored = true

        local Descendants = clone:GetDescendants()

        local function v6(p9) -- line: 74
            -- upvalues: GameQueryUtil (copy)
            if not p9:IsA("BasePart") then
                return
            end

            GameQueryUtil:setQueryIgnored(p9, true)
            p9.CanCollide = false
            p9.CanQuery = false
            p9.CanTouch = false
        end

        for v7, v8 in Descendants do
            local _ = v7 - 1

            if v8:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v8, true)
                v8.CanCollide = false
                v8.CanQuery = false
                v8.CanTouch = false
            end
        end

        p4:setupInstance(clone)

        local Unit = Vector3.new(p6:GetPivot().RightVector.X, 0, p6:GetPivot().RightVector.Z).Unit
        local Unit2 = Vector3.new(p6:GetPivot().LookVector.X, 0, p6:GetPivot().LookVector.Z).Unit

        clone:PivotTo(p6:GetPivot() + (Unit * 1.5 + (Unit2 * -1 + Vector3.new(0, -2.5, 0))))
        CFrameUtil.rotateLocalDegrees(clone, (Vector3.new(0, 180, 0)))

        local RightHand = p6:FindFirstChild("RightHand")

        if RightHand then
            local v9 = clone:GetPivot().Position - RightHand:GetPivot().Position

            RunService.Heartbeat:Connect(function() -- line: 100
                -- upvalues: clone (copy), RightHand (copy), v9 (copy), CFrameUtil (copy)
                local v10 = RightHand.Position + v9
                local v11 = Vector3.new(v10.X, clone:GetPivot().Y, v10.Z)

                clone:PivotTo(CFrameUtil.setCframePositionWithoutChangingRotation(clone:GetPivot(), v11))
            end)
        end

        clone.Parent = p6
        GameAnimationUtil:playAnimation(clone, AnimationType.SPIRIT_OWL_EMOTE_OWL)
        task.delay(2, function() -- line: 120
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), v5 (ref), RandomUtil (copy), t1 (copy)
            if not v5 then
                return nil
            end

            p4:playAudio(RandomUtil.fromList(unpack(t1)), p5, {
                position = p6:GetPivot().Position
            })
        end)

        local v13

        p8:GiveTask((p4:watchEmoteAnimation(p5, p6, AnimationType.SPIRIT_OWL_EMOTE_CHARACTER, function(p10) -- line: 129
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), v5 (ref), v13 (ref), RandomUtil (copy), GameSound (copy), t2 (copy)
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("fly_start"):Connect(function() -- line: 133
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), v5 (ref), v13 (ref), GameSound (copy)
                if not v5 then
                    return nil
                end

                if v13 ~= nil then
                    v13:Stop()
                end

                v13 = p4:playAudio(GameSound.OWL_FLY, p5, {
                    looped = true,
                    position = p6:GetPivot().Position
                })
            end))
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("fly_end"):Connect(function() -- line: 150
                -- upvalues: v5 (ref), v13 (ref)
                if not v5 then
                    return nil
                end

                if v13 ~= nil then
                    v13:Stop()
                end
            end))
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("owl_sound"):Connect(function() -- line: 163
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), v5 (ref), RandomUtil (copy), t2 (copy)
                if not v5 then
                    return nil
                end

                p4:playAudio(RandomUtil.fromList(unpack(t2)), p5, {
                    position = p6:GetPivot().Position
                })
            end))
        end)))
    end

    function self.onDisable(_, _, _, _) -- line: 176
    end

    EmoteHandlerController:registerHandler(SPIRIT_OWL, self)
end

KnitClient.CreateController(self.new())

return nil
