-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCollectionTag = out.AudioCategory, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "WeightMinigameEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WeightMinigameEffectController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), OutQuad (copy), default2 (copy), KnitController (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("HWWeightGame", function(p3) -- line: 33
        -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), default2 (copy), GameSound (copy)
        KnitClient.Controllers.PoisonFogEffectController:enablePoisonCountdownSound()

        if not p3:WaitForChild("FinishedSetup", 3) then
            default.Warn("Timed out waiting for " .. p3:GetFullName() .. ".FinishedSetup")

            return nil
        end

        if not p3.PrimaryPart then
            p3:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        local PrimaryPartCFrame = p3:GetPrimaryPartCFrame()
        local v3 = p3:GetPrimaryPartCFrame() + Vector3.new(0, -10, 0)

        default2(2.5, OutQuad, function(p4) -- line: 47
            -- upvalues: p3 (copy), PrimaryPartCFrame (copy), v3 (copy)
            p3:PivotTo(v3:Lerp(PrimaryPartCFrame, p4))
        end)

        for _, child in p3:GetChildren() do
            local FloatingRock3 = child:FindFirstChild("FloatingRock3")

            if if FloatingRock3 == nil then FloatingRock3 else FloatingRock3:IsA("BasePart") then
                local FloatingRock3Position = FloatingRock3.Position

                FloatingRock3.AncestryChanged:Connect(function() -- line: 60
                    -- upvalues: FloatingRock3Position (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.MINER_STONE_BREAK, {
                        rollOffMaxDistance = 80,
                        rollOffMinDistance = 60,
                        position = FloatingRock3Position,
                        category = AudioCategory.EFFECTS
                    })
                end)

                local v4 = AudioManager:playAudio(GameSound.ROCK_RUMBLE, {
                    volumeMultiplier = 1.3,
                    rollOffMaxDistance = 420,
                    rollOffMinDistance = 90,
                    fadeInTime = 0.1,
                    parent = FloatingRock3,
                    category = AudioCategory.EFFECTS
                })

                task.delay(3, function() -- line: 76
                    -- upvalues: v4 (copy), AudioManager (copy)
                    if not v4 then
                        return
                    end

                    local v5 = AudioManager:tweenAudioVolume(v4, 0, 0.5)

                    v5.Completed:Connect(function() -- line: 79
                        -- upvalues: v5 (copy), v4 (copy)
                        v4:Stop()
                        v4:Destroy()
                        v5:Destroy()
                    end)
                end)
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
