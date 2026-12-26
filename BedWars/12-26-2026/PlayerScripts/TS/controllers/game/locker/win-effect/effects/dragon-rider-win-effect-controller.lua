-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, AudioManager = out.AudioCategory, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2, TableUtil = src.KnitClient, src.KnitClient, src.TableUtil
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "movement", "event", "move-mount-event")
local InputActionType, MoveMountDirection = v1.InputActionType, v1.MoveMountDirection
local MoveMountUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "movement", "move-mount-ui").MoveMountUI
local MountFlightControls = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "mount", "mount-flight-controls").MountFlightControls
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "DragonRiderEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), AbilityId (copy), WinEffectType (copy), MatchState (copy), default2 (copy), GameSound (copy), EffectUtil (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.DRAGON_RIDER)
    p1.upHeld = false
    p1.downHeld = false
    p1.maid = Maid.new()
    p1.dragonEffectMap = {}
    p1.maid:GiveTask(ClientSyncEvents.MoveMountButtonChange:connect(function(p2) -- line: 62
        -- upvalues: p1 (copy), InputActionType (copy), MoveMountDirection (copy)
        local direction = p2.direction

        if direction == MoveMountDirection.UP then
            p1.upHeld = p2.inputActionType == InputActionType.PRESS
        elseif direction == MoveMountDirection.DOWN then
            p1.downHeld = p2.inputActionType == InputActionType.PRESS
        end
    end))
    p1.maid:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p3) -- line: 75
        -- upvalues: p1 (copy), AudioCategory (copy), AudioManager (copy), ClientSyncEvents (copy), AbilityId (copy), MatchState (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
        if p3.matchState == MatchState.POST then
            p1.maid:GiveTask(ClientSyncEvents.AbilityInputStateChanged:connect(function(p4) -- line: 77
                -- upvalues: AbilityId (copy), default2 (copy)
                if p4.ability.abilityId ~= AbilityId.YUZI_DRAGON_FIRE_BREATH_WIN_EFFECT then
                    return nil
                end

                default2.Client:Get("YuziDragonFireBreathWinEffectRequest"):SendToServer({
                    enabled = p4.inputState == Enum.UserInputState.Begin
                })
            end))
            default2.Client:OnEvent("YuziDragonFireBreathWinEffect", function(p5) -- line: 85
                -- upvalues: p1 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy), EffectUtil (copy)
                local v5 = p1.dragonEffectMap[p5.userId]

                if not v5 then
                    return
                end

                EffectUtil:toggleEffects(v5, p5.enabled, 0.5)

                if not p1.burnAudioPlayer then
                    p1.burnAudioPlayer = AudioManager:playAudioPlayer(GameSound.FIRE_LOOP, {
                        volumeMultiplier = 0.4,
                        looped = true,
                        category = AudioCategory.COSMETICS
                    })
                    p1.maid:GiveTask(p1.burnAudioPlayer)
                end

                p1.burnAudioPlayer.Volume = p5.enabled and 0.4 or 0

                if p5.enabled and not p1.roarAudioPlayer then
                    p1.roarAudioPlayer = AudioManager:playAudioPlayer(GameSound.DRAGON_ROAR, {
                        category = AudioCategory.COSMETICS
                    })
                    p1.roarAudioPlayer.Ended:Connect(function() -- line: 104
                        -- upvalues: p1 (copy)
                        local roarAudioPlayer = p1.roarAudioPlayer

                        if roarAudioPlayer ~= nil then
                            roarAudioPlayer:Destroy()
                        end

                        p1.roarAudioPlayer = nil
                    end)
                end
            end):andThen(function(p6) -- line: 114
                -- upvalues: p1 (copy)
                return p1.maid:GiveTask(p6)
            end)
        end
    end))
end

function self.onWin(p7, p8) -- line: 121
    -- upvalues: default (copy), src2 (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), EffectUtil (copy)
    local Character = p8.Character

    if Character then
        local Humanoid = Character:FindFirstChild("Humanoid")

        if Humanoid then
            local PrimaryPart = Character.PrimaryPart

            if PrimaryPart then
                local v6 = EntityUtil:getEntity(p8)

                if v6 then
                    local v7 = make("Folder", {
                        Parent = Workspace,
                        Name = "Dragon_" .. tostring(p8.UserId)
                    })

                    p7.maid:GiveTask(v7)

                    local t5 = {
                        Name = "DragonPart_Start"
                    }
                    local Character2 = p8.Character

                    t5.CFrame = if Character2 ~= nil then Character2:GetPivot() else Character2
                    t5.Size = Vector3.new(4.525, 5.648, 7.5)
                    t5.Anchored = true
                    t5.CanCollide = false
                    t5.CanQuery = false
                    t5.CanTouch = false
                    t5.Transparency = 1
                    t5.Parent = v7

                    local v8 = make("Part", t5)

                    p7.maid:GiveTask(v8)

                    if Players.LocalPlayer == p8 then
                        p7:mountUi(p8)
                        p7:bindControls()
                        p7:orientCamera(PrimaryPart)
                        p7:setupFireBreathAbility()
                    end

                    local v9 = make("Attachment", {
                        Parent = Character.PrimaryPart
                    })

                    p7.maid:GiveTask(v9)

                    local v10 = make("AngularVelocity", {
                        MaxTorque = 5000,
                        RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                        Attachment0 = v9,
                        Parent = Character.PrimaryPart
                    })

                    p7.maid:GiveTask(v10)

                    local v11 = p7:makeDragonSegments(v8, 7, 5, v7)
                    local v12 = v11[#v11 - 1 + 1]
                    local clone = ReplicatedStorage.Assets.Effects.DragonEffect:Clone()
                    local Pivot = v12:GetPivot()
                    local v13 = CFrame.new((Vector3.new(0, -2, -8)))
                    local v14 = CFrame.Angles(0, 1.5707963267948966, 0)

                    clone:PivotTo(Pivot * v13 * v14)
                    clone.Anchored = false
                    clone.Parent = v12
                    EffectUtil:toggleEffects(clone, false)
                    p7.dragonEffectMap[p8.UserId] = clone
                    p7.maid:GiveTask(function() -- line: 194
                        -- upvalues: p7 (copy), p8 (copy)
                        local v15 = p7.dragonEffectMap[p8.UserId]

                        if v15 ~= nil then
                            v15:Destroy()
                        end

                        p7.dragonEffectMap[p8.UserId] = nil
                    end)

                    local v16 = make("WeldConstraint", {
                        Part0 = v12,
                        Part1 = clone,
                        Parent = v12
                    })

                    p7.maid:GiveTask(v16)
                    Character.Archivable = true

                    local clone2 = Character:Clone()

                    clone2.Parent = v7
                    clone2.Name = "Conductor"

                    local Descendants = clone2:GetDescendants()

                    local function v17(p9) -- line: 217
                        if not p9:IsA("Part") then
                            return
                        end

                        p9.CanCollide = false
                        p9.CanQuery = false
                        p9.CanTouch = false
                    end

                    for v18, v19 in Descendants do
                        local _ = v18 - 1

                        if v19:IsA("Part") then
                            v19.CanCollide = false
                            v19.CanQuery = false
                            v19.CanTouch = false
                        end
                    end

                    clone2:PivotTo(v12:GetPivot() + Vector3.new(0, 3, 0))
                    p7.maid:GiveTask(clone2)

                    local v20 = make("WeldConstraint", {
                        Parent = v12,
                        Part0 = v12,
                        Part1 = clone2.PrimaryPart
                    })

                    p7.maid:GiveTask(v20)

                    local v21 = clone2:WaitForChild("Humanoid", 5)

                    if v21 ~= nil then
                        v21 = v21:WaitForChild("Animator", 5)
                    end

                    if v21 then
                        local track = v21:LoadAnimation((make("Animation", {
                            AnimationId = GameAnimationUtil:getAssetId(AnimationType.R15_SIT)
                        })))

                        track:Play()
                        p7.maid:GiveTask(function() -- line: 254
                            -- upvalues: track (copy)
                            track:Stop()
                            track:Destroy()
                        end)
                        v6:getInstance():SetAttribute("Transparency", 1)
                        v6:hideNametag()
                        p7.maid:GiveTask(function() -- line: 260
                            -- upvalues: v6 (copy)
                            v6:getInstance():SetAttribute("Transparency", 0)
                            v6:showNametag()
                        end)

                        local n1 = 0
                        local v22 = src2.SingleMotor.new(0)

                        RunService.Heartbeat:Connect(function(p10) -- line: 266
                            -- upvalues: p7 (copy), p8 (copy), Humanoid (copy), PrimaryPart (copy), v8 (copy), v11 (copy), n1 (ref), v22 (copy), src2 (copy), Players (copy)
                            n1 += p10

                            local Character = p8.Character

                            if Character then
                                v8.CFrame = Character:GetPivot() + Vector3.new(0, math.sin(math.rad(n1) * 150) * 5, 0)
                                p7:solveIK(v11, v8)
                            end

                            if Players.LocalPlayer ~= p8 or not PrimaryPart then
                                return
                            end

                            PrimaryPart.CFrame = PrimaryPart.CFrame * CFrame.new(0, 0, -20 * p10)

                            if not p7.upHeld or p7.downHeld then
                                if not p7.downHeld or p7.upHeld then
                                    v22:setGoal(src2.Spring.new(0, {
                                        frequency = 1
                                    }))
                                else
                                    v22:setGoal(src2.Spring.new(-938))
                                end
                            else
                                v22:setGoal(src2.Spring.new(938))
                            end

                            PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, v22:getValue() * p10, 0)
                            Humanoid:Move((Vector3.new(0, 0, 0)))
                        end)

                        return
                    end

                    default.Warn("[DragonRiderWinEffectController] Timed out waiting for cloned character Animator")
                end
            end
        end
    end

    return nil
end

function self.makeDragonSegments(_, p12, p13, p14, p15) -- line: 295
    -- upvalues: TableUtil (copy), make (copy), ReplicatedStorage (copy), ModelUtil (copy)
    local t6 = {}
    local self = setmetatable({}, {
        __index = t6
    })

    self.HEAD = "headSegment"
    t6.headSegment = "HEAD"
    self.LEG = "legSegment"
    t6.legSegment = "LEG"
    self.TORSO = "torsoSegment"
    t6.torsoSegment = "TORSO"

    local t9 = {}
    local t10 = {}
    local HEAD, LEG = self.HEAD, self.LEG

    table.insert(t10, HEAD)
    table.insert(t10, LEG)

    local v30 = false
    local n2 = 0

    while true do
        if v30 then
            n2 += 1
        else
            v30 = true
        end

        if n2 < p13 then
            table.insert(t10, self.TORSO)
            continue
        end

        break
    end

    table.insert(t10, self.LEG)

    local n3 = 0
    local v31 = false

    while true do
        if v31 then
            n3 += 1
        else
            v31 = true
        end

        if n3 < p14 then
            table.insert(t10, self.TORSO)
            continue
        end

        break
    end

    local n4 = 0
    local v32 = false

    while true do
        if v32 then
            n4 += 1
        else
            v32 = true
        end

        if not (n4 < #t10) then
            break
        end

        local clone = ReplicatedStorage.Assets.Misc.PaperDragon[t10[n4 + 1]]:Clone()

        table.insert(t9, clone)
        clone.Size = p12.Size
        clone.CFrame = p12.CFrame * CFrame.new(0, 0, p12.Size.Z + p12.Size.Z)

        local v33 = make("Model", {
            Children = { clone },
            Parent = p15,
            PrimaryPart = clone
        })

        if #t10 - p14 <= n4 then
            ModelUtil.scaleModel(v33, 1 / (n4 + 1 - (#t10 - p14)))
        end

        clone.Parent = p15
        v33:Destroy()
    end

    return TableUtil.Reverse(t9)
end

function self.makeSegments(_, p17, p18, p19, p20) -- line: 384
    -- upvalues: make (copy)
    local t11 = {}
    local v34 = p19 / p18
    local n5 = 0
    local v35 = false

    while true do
        if v35 then
            n5 += 1
        else
            v35 = true
        end

        if n5 < p18 then
            local t12 = {
                Anchored = true,
                CanCollide = false,
                CanQuery = false,
                CanTouch = false,
                Name = "DragonPart" .. tostring(n5),
                Size = Vector3.new(5 - (p18 - n5) * 5 / p18 + 1, 5 - (p18 - n5) * 5 / p18 + 1, v34),
                Color = Color3.fromRGB(255, 255, 255),
                CFrame = p17.CFrame * CFrame.new(0, 0, p17.Size.Z + v34 * (n5 - 1))
            }

            t12.Parent = p20
            table.insert(t11, (make("Part", t12)))
            continue
        end

        break
    end

    return t11
end

function self.solveIK(_, p22, p23) -- line: 419
    local v39 = nil
    local v40 = #p22 - 1
    local v41 = false

    while true do
        if v41 then
            v40 -= 1
        else
            v41 = true
        end

        if not (v40 >= 0) then
            break
        end

        local v42 = p22[v40 + 1]
        local Position = if v39 then (v39.CFrame * CFrame.new(0, 0, v39.Size.Z / 2)).Position else p23.Position

        v39 = v42

        local Position2 = (v42.CFrame * CFrame.new(0, 0, v42.Size.Z / 2)).Position
        local v43 = CFrame.new(Position, Position2)
        local v44 = CFrame.new(0, 0, -v42.Size.Z / 2)
        local v45 = CFrame.Angles(0, 3.141592653589793, 0)

        v42.CFrame = v43 * v44 * v45
    end
end

function self.mountUi(p24, p25) -- line: 453
    -- upvalues: default (copy), DeviceUtil (copy), KnitClient2 (copy), src3 (copy), MoveMountUI (copy)
    if DeviceUtil.isMobileControls() then
        KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(true)
        p24.maid:GiveTask(function() -- line: 456
            -- upvalues: KnitClient2 (copy)
            KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(false)
        end)
    else
        local v46 = p25:WaitForChild("PlayerGui", 5)

        if not v46 then
            default.Warn("[DragonRiderWinEffectController] Timed out waiting for PlayerGui for " .. p25.Name)

            return nil
        end

        local v47 = src3.mount(src3.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, { src3.createElement(MoveMountUI) }), v46)

        p24.maid:GiveTask(function() -- line: 470
            -- upvalues: v47 (copy), src3 (copy)
            src3.unmount(v47)
        end)
    end
end

function self.orientCamera(_, p27) -- line: 475
    -- upvalues: Players (copy), Workspace (copy)
    if Workspace.CurrentCamera then
        Workspace.CurrentCamera.CameraSubject = p27
        Players.LocalPlayer.CameraMaxZoomDistance = 100
        Players.LocalPlayer.CameraMinZoomDistance = 60
    end
end

function self.bindControls(p28) -- line: 482
    -- upvalues: MountFlightControls (copy)
    local v48 = MountFlightControls.bindUpDownControls()

    p28.maid:GiveTask(v48.bindActionMaid)
    p28.maid:GiveTask(v48.shouldFlyUpRef.Changed:Connect(function(p29) -- line: 485
        -- upvalues: p28 (copy)
        p28.upHeld = p29

        return p28.upHeld
    end))
    p28.maid:GiveTask(v48.shouldFlyDownRef.Changed:Connect(function(p30) -- line: 489
        -- upvalues: p28 (copy)
        p28.downHeld = p30

        return p28.downHeld
    end))
end

function self.setupFireBreathAbility(_) -- line: 494
    -- upvalues: Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.YUZI_DRAGON_FIRE_BREATH_WIN_EFFECT, {
        abilityType = "MiscPrimary",
        abilityButton = {
            icon = BedwarsImageId.FIRE_ENCHANT
        }
    })
end

KnitClient.CreateController(self.new())

return nil
