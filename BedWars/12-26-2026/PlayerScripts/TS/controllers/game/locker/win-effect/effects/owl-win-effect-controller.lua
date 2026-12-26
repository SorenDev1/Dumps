-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory, AnimationUtil = out.AudioManager, out.AudioCategory, out.AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local MountFlightControls = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "mount", "mount-flight-controls").MountFlightControls
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "OwlWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: Maid (copy), WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.OWL)
    p1.Name = "OwlWinEffectController"
    p1.maid = Maid.new()
    p1.upHeld = false
    p1.downHeld = false
end

function self.KnitStart(p2) -- line: 47
    -- upvalues: default (copy), AudioManager (copy), AudioCategory (copy), AnimationUtil (copy), src (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), default2 (copy), GameSound (copy), WinEffect (copy)
    WinEffect.KnitStart(p2)
    default2.Client:Get("OwlWinEffectSetupComplete"):Connect(function(p3) -- line: 49
        -- upvalues: p2 (copy), default (copy), AudioManager (copy), AudioCategory (copy), AnimationUtil (copy), src (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        local winningPlayer = p3.winningPlayer
        local Character = winningPlayer.Character

        if Character and Character.PrimaryPart then
            local PrimaryPart = Character.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.CFrame
            end

            if PrimaryPart then
                local Humanoid = Character:FindFirstChild("Humanoid")

                if Humanoid then
                    local PrimaryPart2 = Character.PrimaryPart

                    if PrimaryPart2 then
                        local v3 = EntityUtil:getEntity(winningPlayer)

                        if v3 then
                            local v4 = make("Folder", {
                                Parent = Workspace,
                                Name = "Owl_" .. winningPlayer.Name
                            })

                            p2.maid:GiveTask(v4)

                            local clone = ReplicatedStorage.Assets.Pets.Owl:Clone()

                            if clone.PrimaryPart then
                                clone:PivotTo(PrimaryPart)

                                local Descendants = clone:GetDescendants()

                                local function v5(p4) -- line: 90
                                    if not p4:IsA("Part") then
                                        return
                                    end

                                    p4.CanCollide = false
                                    p4.CanQuery = false
                                    p4.CanTouch = false
                                end

                                for v6, v7 in Descendants do
                                    local _ = v6 - 1

                                    if v7:IsA("Part") then
                                        v7.CanCollide = false
                                        v7.CanQuery = false
                                        v7.CanTouch = false
                                    end
                                end

                                clone.PrimaryPart.Anchored = true
                                clone:ScaleTo(5)
                                clone.Parent = v4

                                local RootPart = clone:FindFirstChild("RootPart")

                                if RootPart ~= nil then
                                    RootPart = RootPart:FindFirstChild("master_bone")

                                    if RootPart ~= nil then
                                        RootPart = RootPart:FindFirstChild("torso")
                                    end
                                end

                                if RootPart then
                                    AudioManager:createAudioPlayer(GameSound.OWL_FLY, {
                                        name = "OwlWinEffectSound",
                                        looping = true,
                                        play = true,
                                        category = AudioCategory.COSMETICS,
                                        parent = Character.PrimaryPart
                                    })
                                    AnimationUtil:playAnimation(clone.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.OWL_FLY_STEADY_HEIGHT), {
                                        looped = true
                                    })

                                    if Players.LocalPlayer == winningPlayer then
                                        p2:bindFlightControls()
                                        p2:orientCamera(Character.PrimaryPart)
                                    end

                                    Character.Archivable = true

                                    local clone2 = Character:Clone()

                                    clone2.Parent = v4
                                    clone2.Name = "Pilot"

                                    local Descendants = clone2:GetDescendants()

                                    local function v8(p5) -- line: 137
                                        if not p5:IsA("Part") then
                                            return
                                        end

                                        p5.CanCollide = false
                                        p5.CanQuery = false
                                        p5.CanTouch = false
                                    end

                                    for v9, v10 in Descendants do
                                        local _ = v9 - 1

                                        if v10:IsA("Part") then
                                            v10.CanCollide = false
                                            v10.CanQuery = false
                                            v10.CanTouch = false
                                        end
                                    end

                                    clone2.PrimaryPart.Anchored = true
                                    clone2:PivotTo(clone:GetPivot() + Vector3.new(0, 10, 0))
                                    p2.maid:GiveTask(clone2)

                                    local v11 = clone2:WaitForChild("Humanoid", 5)

                                    if v11 ~= nil then
                                        v11 = v11:WaitForChild("Animator", 5)
                                    end

                                    if v11 then
                                        local track = v11:LoadAnimation((make("Animation", {
                                            AnimationId = GameAnimationUtil:getAssetId(AnimationType.R15_SIT)
                                        })))

                                        track:Play()
                                        p2.maid:GiveTask(function() -- line: 169
                                            -- upvalues: track (copy)
                                            track:Stop()
                                            track:Destroy()
                                        end)
                                        v3:getInstance():SetAttribute("Transparency", 1)
                                        v3:hideNametag()
                                        p2.maid:GiveTask(function() -- line: 176
                                            -- upvalues: v3 (copy)
                                            v3:getInstance():SetAttribute("Transparency", 0)
                                            v3:showNametag()
                                        end)
                                        Character.PrimaryPart.CanCollide = false

                                        local AssemblyMass = PrimaryPart2.AssemblyMass

                                        make("BodyForce", {
                                            Name = "AntiGrav",
                                            Force = Vector3.new(0, Workspace.Gravity * AssemblyMass, 0),
                                            Parent = PrimaryPart2
                                        })

                                        local v13 = make("Attachment", {
                                            Parent = Character.PrimaryPart
                                        })

                                        make("AngularVelocity", {
                                            MaxTorque = 5000,
                                            RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                                            Attachment0 = v13,
                                            Parent = Character.PrimaryPart
                                        })

                                        local v14 = src.SingleMotor.new(0)

                                        RunService.Heartbeat:Connect(function(p6) -- line: 201
                                            -- upvalues: Character (copy), Humanoid (copy), clone (copy), clone2 (copy), v14 (copy), p2 (copy), src (copy)
                                            if not Character.PrimaryPart or not clone2.PrimaryPart then
                                                return nil
                                            end

                                            local _CFrame = Character.PrimaryPart.CFrame
                                            local v15 = CFrame.new(0, 0, -35 * p6)

                                            Character.PrimaryPart.CFrame = _CFrame * v15

                                            if not p2.upHeld or p2.downHeld then
                                                if not p2.downHeld or p2.upHeld then
                                                    v14:setGoal(src.Spring.new(0, {
                                                        frequency = 1
                                                    }))
                                                else
                                                    v14:setGoal(src.Spring.new(-10))
                                                end
                                            else
                                                v14:setGoal(src.Spring.new(10))
                                            end

                                            Character.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, v14:getValue(), 0)
                                            Humanoid:Move((Vector3.new(0, 0, 0)))
                                            clone:PivotTo(Character.PrimaryPart.CFrame)
                                            clone2:PivotTo(Character.PrimaryPart.CFrame + Vector3.new(0, 4, 0))
                                        end)

                                        return
                                    end

                                    default.Warn("[OwlWinEffectController] Timed out waiting for cloned character Animator")
                                end
                            end
                        end
                    end
                end
            end
        end

        return nil
    end)
end

function self.onWin(_, _) -- line: 234
end

function self.orientCamera(_, p10) -- line: 236
    -- upvalues: Players (copy), Workspace (copy)
    if Workspace.CurrentCamera then
        Workspace.CurrentCamera.CameraSubject = p10
        Players.LocalPlayer.CameraMaxZoomDistance = 30
        Players.LocalPlayer.CameraMinZoomDistance = 30
    end
end

function self.bindFlightControls(p11) -- line: 243
    -- upvalues: MountFlightControls (copy)
    local v17 = MountFlightControls.bindUpDownControls()

    p11.maid:GiveTask(v17.bindActionMaid)
    p11.maid:GiveTask(v17.shouldFlyUpRef.Changed:Connect(function(p12) -- line: 246
        -- upvalues: p11 (copy)
        p11.upHeld = p12

        return p11.upHeld
    end))
    p11.maid:GiveTask(v17.shouldFlyDownRef.Changed:Connect(function(p13) -- line: 250
        -- upvalues: p11 (copy)
        p11.downHeld = p13

        return p11.downHeld
    end))
end

KnitClient.CreateController(self.new())

return nil
