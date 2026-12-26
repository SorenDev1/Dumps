-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimatorAdded, AudioManager, WatchCollectionTag = out.AnimatorAdded, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "HalloweenLaserController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HalloweenLaserController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: AnimatorAdded (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Maid (copy), default (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KnitController (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    KnitController.KnitStart(p2)

    local v3

    EntityDamageEventZap.On(function(p3, _, _, _, _, _, _, p10, _, _, _, _, _, _) -- line: 41
        -- upvalues: v3 (ref), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), GameSound (copy)
        local v4 = p3 == Players.LocalPlayer.Character
        local PrimaryPart = p3.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if if p10 == nil then p10 else p10.halloweenLaser then
            if v4 then
                AudioManager:playAudio(GameSound.BURN_HIT, {
                    rollOffMaxDistance = 60,
                    rollOffMinDistance = 30,
                    position = nil
                })
            elseif PrimaryPart then
                AudioManager:playAudio(GameSound.BURN_HIT, {
                    rollOffMaxDistance = 60,
                    rollOffMinDistance = 30,
                    position = PrimaryPart
                })
            end

            if v4 and not v3 then
                v3 = Maid.new()
                v3:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                    moveSpeedMultiplier = 0.75
                }))
                task.delay(5, function() -- line: 65
                    -- upvalues: v3 (ref)
                    local v6 = v3

                    if v6 ~= nil then
                        v6:DoCleaning()
                    end

                    v3 = nil
                end)
            end
        end
    end)
    WatchCollectionTag("CryptBoss", function(p17) -- line: 75
        -- upvalues: AnimatorAdded (copy), AudioManager (copy), Maid (copy), default (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v7 = p17:WaitForChild("BeamTarget", 3)

        if not v7 then
            default.Warn("Timed out waiting for " .. p17:GetFullName() .. ".BeamTarget")

            return nil
        end

        local v8 = p17:WaitForChild("Humanoid", 5)

        if not v8 then
            default.Warn("Timed out waiting for " .. p17:GetFullName() .. ".Humanoid")

            return nil
        end

        local v9 = p17:WaitForChild("staff", 5)

        if not v9 then
            default.Warn("Timed out waiting for " .. p17:GetFullName() .. ".staff")

            return nil
        end

        local v10 = v9:WaitForChild("Handle", 5)

        if not v10 then
            default.Warn("Timed out waiting for " .. v9:GetFullName() .. ".Handle")

            return nil
        end

        local v11 = v10:WaitForChild("Neon", 3)

        if not v11 then
            default.Warn("Timed out waiting for " .. v10:GetFullName() .. ".Neon")

            return nil
        end

        local v12 = v11:WaitForChild("LaserSource", 5)

        if v12 then
            AnimatorAdded(v8, function(p18) -- line: 109
                -- upvalues: v7 (copy), v12 (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
                p18.AnimationPlayed:Connect(function(p19) -- line: 110
                    -- upvalues: v7 (copy), v12 (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
                    local Animation = p19.Animation

                    if Animation ~= nil then
                        Animation = Animation.AnimationId
                    end

                    local v13 = Maid.new()

                    v13:GiveTask(p19.Stopped:Connect(function() -- line: 117
                        -- upvalues: v13 (copy)
                        v13:DoCleaning()
                    end))
                    v13:GiveTask(p19)

                    if Animation ~= GameAnimationUtil:getAssetId(AnimationType.HALLOWEEN_BOSS_CAST_BEAM) then
                        return
                    end

                    v13:GiveTask(p19:GetMarkerReachedSignal("BeamEnd"):Connect(function() -- line: 122
                        -- upvalues: v13 (copy)
                        v13:DoCleaning()
                    end))
                    v13:GiveTask(p19:GetMarkerReachedSignal("BeamBegin"):Connect(function() -- line: 125
                        -- upvalues: v13 (copy), v7 (copy), v12 (copy), AudioManager (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy)
                        local function handleTarget(p20) -- line: 126
                            -- upvalues: v13 (copy), v12 (copy), AudioManager (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy)
                            local UpperTorso

                            if p20 ~= nil then
                                UpperTorso = p20:FindFirstChild("UpperTorso")

                                if UpperTorso ~= nil then
                                    UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
                                end
                            else
                                UpperTorso = p20
                            end

                            if not UpperTorso then
                                return nil
                            end

                            local clone = ReplicatedStorage.Assets.Effects.HwBossLaser:Clone()

                            clone.CanCollide = false
                            clone.CanQuery = false
                            clone.Parent = Workspace
                            AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_BEAM, {
                                rollOffMaxDistance = 400,
                                parent = clone
                            })
                            v13:GiveTask(clone)
                            v13:GiveTask(RunService.Heartbeat:Connect(function() -- line: 147
                                -- upvalues: UpperTorso (ref), clone (copy), v12 (copy)
                                local v14 = UpperTorso.WorldPosition - v12.WorldPosition
                                local v15 = CFrame.lookAt(Vector3.new(0, 0, 0), v14)
                                local Magnitude = v14.Magnitude
                                local v16 = Vector3.new(Magnitude, 3, 3)
                                local v18 = v15 * Vector3.new(0, 0, -Magnitude / 2)
                                local WorldCFramePosition = v12.WorldCFrame.Position
                                local v19 = CFrame.new(v18 + WorldCFramePosition) * (v15 * CFrame.Angles(0, -1.5707963267948966, 0))

                                clone.Size = v16
                                clone.CFrame = v19
                            end))
                        end

                        handleTarget(v7.Value)
                        v13:GiveTask(v7.Changed:Connect(function() -- line: 166
                            -- upvalues: handleTarget (copy), v7 (copy)
                            handleTarget(v7.Value)
                        end))
                    end))
                end)
            end)

            return
        end

        default.Warn("Timed out waiting for " .. v11:GetFullName() .. ".LaserSource")

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
