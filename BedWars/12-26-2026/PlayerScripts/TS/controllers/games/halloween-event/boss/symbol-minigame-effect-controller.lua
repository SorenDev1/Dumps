-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, OutQuad = v1.InQuad, v1.OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService, Workspace = services.CollectionService, services.ReplicatedStorage, services.RunService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "SymbolMinigameEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SymbolMinigameEffectController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: MapUtil (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), OutQuad (copy), Maid (copy), default (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), KnitController (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("HWSymbolGame"):Connect(function(p3) -- line: 42
        -- upvalues: MapUtil (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), OutQuad (copy), Maid (copy), default (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
        KnitClient.Controllers.PoisonFogEffectController:enablePoisonCountdownSound()

        if p3:IsA("Model") then
            if p3:WaitForChild("FinishedSetup", 3) then
                if not p3.PrimaryPart then
                    p3:GetPropertyChangedSignal("PrimaryPart"):Wait()
                end

                local v4 = Maid.new()
                local PrimaryPartCFrame = p3:GetPrimaryPartCFrame()
                local v5 = p3:GetPrimaryPartCFrame() + Vector3.new(0, -20, 0)
                local v6 = AudioManager:playAudio(GameSound.ROCK_RUMBLE, {
                    volumeMultiplier = 1.1,
                    rollOffMaxDistance = 400,
                    rollOffMinDistance = 80,
                    fadeInTime = 0.1,
                    position = PrimaryPartCFrame.Position,
                    category = AudioCategory.EFFECTS
                })

                task.delay(3, function() -- line: 68
                    -- upvalues: v6 (copy), AudioManager (copy)
                    if not v6 then
                        return
                    end

                    local v7 = AudioManager:tweenAudioVolume(v6, 0, 0.5)

                    v7.Completed:Connect(function() -- line: 71
                        -- upvalues: v7 (copy), v6 (copy)
                        v6:Stop()
                        v6:Destroy()
                        v7:Destroy()
                    end)
                end)
                task.delay(9.65, function() -- line: 78
                    -- upvalues: p3 (copy), AudioManager (copy), InQuad (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
                    local WinningClue = p3:GetAttribute("WinningClue")

                    for _, child in p3:GetChildren() do
                        if child:IsA("Model") then
                            if child:GetAttribute("ClueType") == WinningClue then
                                task.delay(4, function() -- line: 86
                                    -- upvalues: child (copy)
                                    local Descendants = child:GetDescendants()

                                    local function v8(p4) -- line: 88
                                        if not p4:IsA("BasePart") then
                                            return
                                        end

                                        p4.Anchored = false
                                        p4.CanCollide = false
                                        p4.CanQuery = false

                                        local v9 = math.random() * 3.141592653589793 * 2

                                        p4:ApplyImpulse(Vector3.new(math.sin(v9) * 10, 10, math.cos(v9) * 10) * p4.Mass)
                                        task.delay(1, function() -- line: 98
                                            -- upvalues: p4 (copy)
                                            p4:Destroy()
                                        end)
                                    end

                                    for v12, v13 in Descendants do
                                        v8(v13, v12 - 1, Descendants)
                                    end
                                end)
                            else
                                for _, child in child:GetChildren() do
                                    if child.Name == "Clue" then
                                        child:Destroy()
                                    end
                                end

                                local Pillar = child:FindFirstChild("Pillar")

                                if if Pillar == nil then Pillar else Pillar:IsA("BasePart") then
                                    local CFrame = Pillar.CFrame
                                    local v14 = CFrame + Vector3.new(0, -9.643, 0)

                                    default2(0.2, InQuad, function(p5) -- line: 123
                                        -- upvalues: Pillar (copy), CFrame (copy), v14 (copy)
                                        Pillar.CFrame = CFrame:Lerp(v14, p5)
                                    end)
                                    task.delay(0.25, function() -- line: 127
                                        -- upvalues: child (copy), v14 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                                        AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_ROCK_CRUMBLE, {
                                            rollOffMinDistance = 50,
                                            rollOffMaxDistance = 120,
                                            volumeMultiplier = 0.2,
                                            position = v14.Position
                                        })

                                        local clone = ReplicatedStorage.Assets.Effects.HalloweenExplosion:Clone()

                                        clone.Position = v14.Position
                                        clone.Parent = Workspace
                                        EffectUtil:playEffects({
                                            clone
                                        }, nil, {
                                            destroyAfterSec = 4,
                                            sizeMultiplier = 0.39999999999999997
                                        })
                                        child:Destroy()
                                    end)
                                else
                                    task.delay(0.35, function() -- line: 144
                                        -- upvalues: child (copy)
                                        child:Destroy()
                                    end)
                                end
                            end
                        end
                    end
                end)

                local v15 = default2(3.5, OutQuad, function(p6) -- line: 150
                    -- upvalues: p3 (copy), PrimaryPartCFrame (copy), v5 (copy)
                    p3:PivotTo(v5:Lerp(PrimaryPartCFrame, p6))
                end)

                v4:GiveTask(function() -- line: 153
                    -- upvalues: v15 (copy)
                    return v15:Cancel()
                end)

                local t4 = {}
                local n1 = 0

                RunService:BindToRenderStep("pillar-pre-camera", Enum.RenderPriority.Camera.Value - 1, function(p7) -- line: 158
                    -- upvalues: p3 (copy), t4 (copy), n1 (ref), MapUtil (copy)
                    n1 += p7

                    for _, child in p3:GetChildren() do
                        for _, child in child:GetChildren() do
                            if child.Name == "Pillar" and child:IsA("BasePart") then
                                local v17 = MapUtil.getOrCreate(t4, child, {
                                    offset = math.random()
                                })

                                v17.lastFrame = child.CFrame

                                local CFrame = child.CFrame
                                local v19 = n1

                                child.CFrame = CFrame + Vector3.new(0, math.sin(v19 + v17.offset * 3.141592653589793 * 2) * 1.4, 0)
                            end
                        end
                    end
                end)
                v4:GiveTask(function() -- line: 174
                    -- upvalues: RunService (copy)
                    return RunService:UnbindFromRenderStep("pillar-pre-camera")
                end)
                RunService:BindToRenderStep("pillar-post-camera", Enum.RenderPriority.Camera.Value - 1, function(_) -- line: 177
                    -- upvalues: t4 (copy)
                    for v22, v23 in t4 do
                        if v23.lastFrame then
                            v22.CFrame = v23.lastFrame
                        end
                    end
                end)
                v4:GiveTask(function() -- line: 184
                    -- upvalues: RunService (copy)
                    return RunService:UnbindFromRenderStep("pillar-post-camera")
                end)
                v4:GiveTask(p3.AncestryChanged:Connect(function() -- line: 187
                    -- upvalues: p3 (copy), v4 (copy)
                    if not p3.Parent then
                        v4:DoCleaning()
                    end
                end))

                return
            end

            default.Warn("Timed out waiting for " .. p3:GetFullName() .. ".FinishedSetup")
        end

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
