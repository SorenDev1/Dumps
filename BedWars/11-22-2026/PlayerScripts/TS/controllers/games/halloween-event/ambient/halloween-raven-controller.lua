-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "HalloweenRavenController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, {
        GameType.HALLOWEEN_2024_EVENT,
        GameType.HALLOWEEN_EVENT,
        GameType.HALLOWEEN_2025_EVENT_PVE
    })
    p1.Name = "HalloweenRavenController"
end

function self.onGameInit(_) -- line: 35
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), default2 (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = { AnimationType.HALLOWEEN_RAVEN_FLIGHT_LOOP },
        sounds = {
            GameSound.HALLOWEEN_RAVENS_1,
            GameSound.HALLOWEEN_RAVENS_2
        }
    })
    default2.Client:Get("PlayRavenAmbient"):Connect(function(p3) -- line: 40
        -- upvalues: RandomUtil (copy), AudioManager (copy), Linear (copy), Maid (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), GameSound (copy)
        AudioManager:playAudio(RandomUtil.fromList(GameSound.HALLOWEEN_RAVENS_1, GameSound.HALLOWEEN_RAVENS_2), {
            rollOffMinDistance = 30,
            rollOffMaxDistance = 350,
            position = p3.ravenModel:GetPivot().Position
        })

        local ravenModelParent = p3.ravenModel.Parent

        if not ravenModelParent then
            return nil
        end

        for _, child in ravenModelParent:GetChildren() do
            if child:IsA("Model") then
                local v3 = Maid.new()

                v3:GiveTask(task.delay(2.5, function() -- line: 57
                    -- upvalues: v3 (copy)
                    v3:Destroy()
                end))

                local AnimationController = child:FindFirstChildWhichIsA("AnimationController")

                if AnimationController ~= nil then
                    AnimationController = AnimationController:FindFirstChild("Animator")
                end

                local v4 = GameAnimationUtil:playAnimation(AnimationController, AnimationType.HALLOWEEN_RAVEN_FLIGHT_LOOP)

                if v4 then
                    v4:Play()
                    v3:GiveTask(function() -- line: 68
                        -- upvalues: v4 (copy)
                        v4:Stop()
                        v4:Destroy()
                    end)
                end

                local Pivot = child:GetPivot()
                local PivotPosition = Pivot.Position
                local v5 = Pivot.LookVector * ((35 + math.random() * 15) * BLOCK_SIZE)
                local v7 = Vector3.new(0, 35 + math.random() * 15, 0)
                local v8 = PivotPosition + v5 + v7
                local LookVector = Pivot.LookVector
                local v9 = CFrame.new(v8, v8 + LookVector)
                local v10 = default(2.5, Linear, function(p4) -- line: 82
                    -- upvalues: child (copy), Pivot (copy), v9 (copy)
                    child:PivotTo(Pivot:Lerp(v9, p4))
                end)

                v10:Play()
                v3:GiveTask(function() -- line: 86
                    -- upvalues: v10 (copy)
                    v10:Cancel()
                end)
                v3:GiveTask(task.delay(2, function() -- line: 89
                    -- upvalues: child (copy), v3 (copy), Linear (copy), default (copy)
                    local Descendants = child:GetDescendants()

                    local function v11(p5) -- line: 91
                        -- upvalues: v3 (copy), Linear (copy), default (copy)
                        if not p5:IsA("BasePart") then
                            return nil
                        end

                        local Transparency = p5.Transparency

                        if Transparency == 1 then
                            return nil
                        end

                        local v12 = default(0.5, Linear, function(p6) -- line: 99
                            -- upvalues: p5 (copy), Transparency (copy)
                            if p5.Parent ~= nil then
                                p5.Transparency = p6 * 1 + (1 - p6) * Transparency
                            end
                        end)

                        v12:Play()
                        v3:GiveTask(function() -- line: 105
                            -- upvalues: v12 (copy)
                            v12:Cancel()
                        end)
                    end

                    for v13, v14 in Descendants do
                        v11(v14, v13 - 1, Descendants)
                    end
                end))
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
