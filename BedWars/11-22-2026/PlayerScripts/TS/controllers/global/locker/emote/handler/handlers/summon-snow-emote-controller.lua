-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutBack = v1.Linear, v1.OutBack
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scalePart = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "SummonSnowEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SummonSnowEmoteController"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: KnitClient (copy), Linear (copy), OutBack (copy), make (copy), scalePart (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local SUMMON_SNOW = EmoteType.SUMMON_SNOW
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 47
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 53
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 57
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 60
        -- upvalues: Linear (copy), OutBack (copy), make (copy), scalePart (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.ChristmasTreeOrb.Spirit:Clone()

        clone.Name = "Handle"
        clone.Anchored = false

        local v6 = make("Attachment", {
            Name = "LeftGripAttachment",
            Orientation = Vector3.new(0, 130, 0),
            Position = Vector3.new(1, 0, 0),
            Parent = clone
        })

        scalePart(clone, 0.5)

        local v7 = make("Accessory", {
            Children = { clone }
        })

        v7.Parent = p6
        p8:GiveTask(v7)
        WeldUtil:weldCharacterAccessories(p6)

        local v8 = GameAnimationUtil:getAssetId(AnimationType.SUMMON_SNOW)

        p8:GiveTask((p6.Humanoid.Animator.AnimationPlayed:Connect(function(p9) -- line: 81
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (copy), v6 (copy), v7 (copy), v8 (copy), Linear (copy), OutBack (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
            local Animation = p9.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation ~= v8 then
                return nil
            end

            local clone2 = ReplicatedStorage.Assets.Effects.SnowflakeFallPart:Clone()
            local clone3 = ReplicatedStorage.Assets.Effects.SnowBlast:Clone()

            p8:GiveTask(clone2)
            p8:GiveTask(clone3)
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("LeaveHand"):Connect(function() -- line: 96
                -- upvalues: clone2 (copy), clone3 (copy), p4 (copy), p5 (copy), p6 (copy), clone (copy), v6 (copy), v7 (copy), Linear (copy), OutBack (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
                clone.Anchored = true
                v6:Destroy()
                v7.Parent = Workspace

                local _CFrame, _CFrame2 = clone.CFrame, clone.CFrame
                local v10 = CFrame.Angles(41252.96124941927, 0, 0)
                local v11 = (_CFrame2 + Vector3.new(0, 1, 0)) * v10

                default(1.15, OutBack, function(p10) -- line: 106
                    -- upvalues: _CFrame (copy), v11 (copy), clone (copy)
                    clone:PivotTo(_CFrame:Lerp(v11, p10))
                end)
                task.delay(0.8499999999999999, function() -- line: 109
                    -- upvalues: v11 (copy), clone2 (copy), clone3 (copy), p4 (copy), p5 (copy), p6 (copy), clone (copy), Linear (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
                    if not clone3 then
                        return nil
                    end

                    clone3:PivotTo(clone.CFrame)
                    clone3.Parent = clone
                    EffectUtil:playEffects({
                        clone
                    }, nil, {
                        destroyAfterSec = 1
                    })
                    p4:playAudio(GameSound.CHRISTMAS_ELDERTREE_PICKUP_5, p5, {
                        position = v11.Position
                    })
                    default(0.7, Linear, function(p11) -- line: 123
                        -- upvalues: clone (copy)
                        clone.Transparency = p11
                    end)
                    clone2.Size = Vector3.new(10, 0.5, 10)
                    clone2.Anchored = true
                    clone2.Parent = Workspace
                    clone2:PivotTo(p6:GetPivot() + Vector3.new(0, 6, 0))
                end)
            end))
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("Summon"):Connect(function() -- line: 140
            end))
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("End"):Connect(function() -- line: 146
                -- upvalues: clone2 (copy), p8 (copy)
                if clone2 then
                    local Descendants = clone2:GetDescendants()

                    local function v14(p12) -- line: 150
                        if p12:IsA("ParticleEmitter") then
                            p12.Enabled = false
                        end
                    end

                    for v15, v16 in Descendants do
                        local _ = v15 - 1

                        if v16:IsA("ParticleEmitter") then
                            v16.Enabled = false
                        end
                    end
                end

                task.delay(2, function() -- line: 159
                    -- upvalues: p8 (copy)
                    p8:DoCleaning()
                end)
            end))
        end)))
    end

    function self.onDisable(_, _, _, _) -- line: 168
    end

    EmoteHandlerController:registerHandler(SUMMON_SNOW, self)
end

KnitClient.CreateController(self.new())

return nil
