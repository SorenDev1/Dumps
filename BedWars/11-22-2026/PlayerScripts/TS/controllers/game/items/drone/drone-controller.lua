-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local EngineerFilmEffect = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "watcher", "ui", "engineer-film-effect").EngineerFilmEffect
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "player-control-module")
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local DroneHealth = RuntimeLib.import(script, script.Parent, "ui", "drone-health-ui").DroneHealth
local DroneItemUi = RuntimeLib.import(script, script.Parent, "ui", "drone-item-ui").DroneItemUi
local DroneTntUi = RuntimeLib.import(script, script.Parent, "ui", "drone-tnt-ui").DroneTntUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "DroneController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: src2 (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DroneController"
    p1.speedMotor = src2.SingleMotor.new(0)
    p1.velocityMotor = src2.GroupMotor.new({
        x = 0,
        y = 0,
        z = 0
    })
    p1.preloaded = false
end

function self.KnitStart(p2) -- line: 62
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), Maid (copy), src3 (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), EngineerFilmEffect (copy), KnitController (copy), v1 (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), EntityUtil (copy), InventoryUtil (copy), ItemType (copy), default (copy), GameSound (copy), DroneTntUi (copy)
    KnitController.KnitStart(p2)

    local v4 = Maid.new()

    ClientSyncEvents.GuidedProjectileRemoved:connect(function(p3) -- line: 65
        -- upvalues: v4 (copy)
        if p3.guidedProjectileType == "drone" then
            v4:DoCleaning()
        end
    end)
    ClientSyncEvents.GuidedProjectileEnabling:connect(function(p4) -- line: 70
        -- upvalues: p2 (copy), v4 (copy), Flamework (copy), AudioManager (copy), src3 (copy), Players (copy), EngineerFilmEffect (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), DroneTntUi (copy)
        if p4.guidedProjectileType ~= "drone" then
            return nil
        end

        v4:DoCleaning()
        v4:GiveTask(p2:hidePilotedDrone(p4.model))
        AudioManager:playAudio(GameSound.DRONE_DEPLOY)
        p2:updateReleaseUi(p4.model:GetAttribute("HeldItem"), p4.model:GetAttribute("HeldItemAmount"), p4.model)
        p2:updateHealthUi(p4.model)
        v4:GiveTask(function() -- line: 79
            -- upvalues: p4 (copy), p2 (copy)
            p2:updateReleaseUi(nil, nil, p4.model)
            p2:updateHealthUi(nil)
        end)
        p2.filmTree = src3.mount(src3.createElement("ScreenGui", {
            ResetOnSpawn = false,
            IgnoreGuiInset = true
        }, {
            src3.createElement(EngineerFilmEffect, {
                transparency = 0.95,
                color = Color3.fromRGB(84, 138, 99)
            })
        }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))
        v4:GiveTask(function() -- line: 92
            -- upvalues: p2 (copy), src3 (copy)
            if p2.filmTree then
                src3.unmount(p2.filmTree)
                p2.filmTree = nil
            end
        end)

        local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src3.createElement(DroneTntUi, {
            Drone = p4.model
        }))

        if v5 then
            v4:GiveTask(v5)
        end

        v4:GiveTask(p4.model:GetAttributeChangedSignal("HeldItemAmount"):Connect(function() -- line: 104
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.BEEHIVE_PRODUCE)
        end))

        local v6 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.USE_TABLET, {
            looped = true
        })

        v4:GiveTask(function() -- line: 110
            -- upvalues: v6 (copy)
            if v6 ~= nil then
                v6:Stop()
            end
        end)

        local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local DRONE_SPEED_BOOST = AbilityId.DRONE_SPEED_BOOST
        local t4 = {}

        for v8, v9 in AbilityMeta[AbilityId.DRONE_SPEED_BOOST].triggerConfig do
            t4[v8] = v9
        end

        t4.getExtraData = function() -- line: 123
            -- upvalues: p4 (copy)
            return {
                drone = p4.model
            }
        end

        local v10 = v7:enableAbility(DRONE_SPEED_BOOST, t4):expect()

        v4:GiveTask(function() -- line: 129
            -- upvalues: v10 (copy)
            v10.Destroy()
        end)
    end)
    ClientSyncEvents.GuidedProjectileDisabling:connect(function(p5) -- line: 133
        -- upvalues: AudioManager (copy), GameSound (copy)
        if p5.guidedProjectileType ~= "drone" then
            return nil
        end

        AudioManager:playAudio(GameSound.DRONE_DEPLOY)

        for _, descendant in p5.model:GetDescendants() do
            if descendant:IsA("AudioPlayer") then
                descendant.Volume = 0
            end
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p6) -- line: 144
        -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AbilityId (copy), BalanceFile (copy), EntityUtil (copy), GameSound (copy)
        if p6.ability ~= AbilityId.DRONE_SPEED_BOOST then
            return nil
        end

        local drone = p6.extra.drone
        local v11 = Maid.new()

        task.delay(BalanceFile.CyberDrone.SPEED_BOOST_DURATION, function() -- line: 151
            -- upvalues: v11 (copy)
            v11:DoCleaning()
        end)
        AudioManager:playAudio(GameSound.SEAHORSE_SPEEDUP, {
            parent = drone.PrimaryPart
        })

        local clone = ReplicatedStorage.Assets.Effects.WindTunnelParticles:Clone()

        clone.EmissionDirection = Enum.NormalId.Back
        clone.Parent = drone.PrimaryPart
        clone.Size = NumberSequence.new(0.5)
        clone.Lifetime = NumberRange.new(1)
        v11:GiveTask(clone)

        local connection

        connection = drone:GetAttributeChangedSignal("SpeedBoost"):Once(function() -- line: 166
            -- upvalues: drone (copy), v11 (copy), connection (ref)
            v11:GiveTask(connection)

            if not drone:GetAttribute("SpeedBoost") then
                v11:DoCleaning()
            end
        end)

        local connection2

        connection2 = drone.Destroying:Once(function() -- line: 174
            -- upvalues: v11 (copy), connection2 (ref)
            v11:GiveTask(connection2)
            v11:DoCleaning()
        end)

        local v12 = EntityUtil:getEntity(p6.userCharacter)

        if v12 ~= nil then
            v12 = v12:getPlayer()
        end

        local CurrentCamera, v13

        if v12 == Players.LocalPlayer then
            v11:GiveTask((KnitClient.Controllers.ScreenParticlesController:emitParticlesOnScreen({
                keepEnabled = true,
                particleEmitter = { ReplicatedStorage.Assets.Effects.WindTunnelParticles }
            })))

            if Workspace.CurrentCamera then
                CurrentCamera = Workspace.CurrentCamera

                if CurrentCamera ~= nil then
                    CurrentCamera = CurrentCamera.FieldOfView
                end

                v13 = false
            else
                v13 = true
            end
        else
            v13 = true
        end

        if v13 then
            return
        end

        local CurrentCamera2 = Workspace.CurrentCamera
        local v14 = TweenInfo.new(0.1, Enum.EasingStyle.Linear)
        local CurrentCamera3 = Workspace.CurrentCamera

        if CurrentCamera3 ~= nil then
            CurrentCamera3 = CurrentCamera3.FieldOfView
        end

        TweenService:Create(CurrentCamera2, v14, {
            FieldOfView = CurrentCamera3 + 20
        }):Play()
        v11:GiveTask(function() -- line: 208
            -- upvalues: CurrentCamera (ref), TweenService (copy), Workspace (copy)
            if Workspace.CurrentCamera then
                TweenService:Create(Workspace.CurrentCamera, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                    FieldOfView = CurrentCamera
                }):Play()
            end
        end)
    end)
    CollectionService:GetInstanceAddedSignal("Drone"):Connect(function(p7) -- line: 218
        -- upvalues: p2 (copy), Flamework (copy), KnitClient2 (copy), Players (copy), BalanceFile (copy), InventoryUtil (copy), ItemType (copy), default (copy)
        p2:preloadDroneAssets()

        if p7:GetAttribute("PlayerUserId") ~= Players.LocalPlayer.UserId then
            return nil
        end

        p7:GetAttributeChangedSignal("HeldItem"):Connect(function() -- line: 225
            -- upvalues: p7 (copy), p2 (copy)
            p2:updateReleaseUi(p7:GetAttribute("HeldItem"), p7:GetAttribute("HeldItemAmount"), p7)
        end)
        p7:GetAttributeChangedSignal("HeldItemAmount"):Connect(function() -- line: 228
            -- upvalues: p7 (copy), p2 (copy)
            p2:updateReleaseUi(p7:GetAttribute("HeldItem"), p7:GetAttribute("HeldItemAmount"), p7)
        end)
        p7:GetAttributeChangedSignal("Health"):Connect(function() -- line: 231
            -- upvalues: p7 (copy), p2 (copy)
            p2:updateHealthUi(p7)
        end)
        p7:GetAttributeChangedSignal("MaxHealth"):Connect(function() -- line: 234
            -- upvalues: p7 (copy), p2 (copy)
            p2:updateHealthUi(p7)
        end)
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "StoreTNTPrompt",
            RequiresLineOfSight = true,
            MaxActivationDistance = 6,
            HoldDuration = 0,
            ActionText = "Store TNT",
            ObjectText = "Drone",
            Parent = p7
        }).Triggered:Connect(function(p8) -- line: 246
            -- upvalues: p7 (copy), p2 (copy), Flamework (copy), Players (copy), BalanceFile (copy), InventoryUtil (copy), ItemType (copy), default (copy)
            if p8 ~= Players.LocalPlayer or not InventoryUtil.getToolFromInventory(Players.LocalPlayer, ItemType.TNT) then
                return nil
            end

            if p2:getDroneNumStoredTnt(p7) >= BalanceFile.CyberDrone.TNT_CAPACITY then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "This drone has reached the max capacity of " .. tostring(BalanceFile.CyberDrone.TNT_CAPACITY) .. " TNT"
                })
            end

            default.Client:Get("DroneAddTNT"):SendToServer()
        end)
    end)
    RunService.Heartbeat:Connect(function() -- line: 263
        -- upvalues: p2 (copy), KnitClient2 (copy), src2 (copy), Workspace (copy), v1 (copy), BalanceFile (copy)
        local v16 = KnitClient2.Controllers.GuidedProjectileController:getCurrentGuidedProjectile()

        if not v16 or v16.type ~= "drone" or v16.enabled ~= true then
            return
        end

        if v16.disabling then
            return nil
        end

        local MoveVector = v1:GetMoveVector()
        local SpeedBoost = v16.model:GetAttribute("SpeedBoost")
        local BASE_SPEED = if SpeedBoost == 0 then BalanceFile.CyberDrone.BASE_SPEED
            elseif SpeedBoost ~= SpeedBoost then BalanceFile.CyberDrone.BASE_SPEED
            elseif SpeedBoost == "" then BalanceFile.CyberDrone.BASE_SPEED
            elseif SpeedBoost then BalanceFile.CyberDrone.BOOSTED_SPEED
            else BalanceFile.CyberDrone.BASE_SPEED

        if MoveVector.Magnitude > 0.5 then
            p2.speedMotor:setGoal(src2.Spring.new(20 * BASE_SPEED, {
                frequency = 1,
                dampingRatio = 0.5
            }))

            local v17 = Workspace.CurrentCamera.CFrame:Inverse():VectorToObjectSpace(MoveVector.Unit) * p2.speedMotor:getValue()

            p2.velocityMotor:setGoal({
                x = src2.Spring.new(v17.X, {
                    frequency = 4,
                    dampingRatio = 0.7
                }),
                y = src2.Spring.new(v17.Y, {
                    frequency = 4,
                    dampingRatio = 0.7
                }),
                z = src2.Spring.new(v17.Z, {
                    frequency = 4,
                    dampingRatio = 0.7
                })
            })
        else
            p2.speedMotor:setGoal(src2.Spring.new(0, {
                frequency = 1,
                dampingRatio = 0.5
            }))
            p2.velocityMotor:setGoal({
                x = src2.Spring.new(0, {
                    frequency = 1,
                    dampingRatio = 0.75
                }),
                y = src2.Spring.new(0, {
                    frequency = 1,
                    dampingRatio = 0.75
                }),
                z = src2.Spring.new(0, {
                    frequency = 1,
                    dampingRatio = 0.75
                })
            })
        end

        for _, v18 in v16.audioPlayers do
            v18.Volume = p2.speedMotor:getValue() / 60 / 2 + 0.5
        end

        local v19 = p2.velocityMotor:getValue()

        v16.model.PrimaryPart.AssemblyLinearVelocity = Vector3.new(v19.x, v19.y, v19.z)
        v16.model.PrimaryPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
    end)
end

function self.hidePilotedDrone(_, p10) -- line: 323
    -- upvalues: Maid (copy)
    local v20 = Maid.new()
    local t7 = {}

    local function v21(p11) -- line: 326
        -- upvalues: t7 (copy)
        if not (p11:IsA("BasePart") or p11:IsA("Decal")) or t7[p11] ~= nil then
            return nil
        end

        t7[p11] = p11.LocalTransparencyModifier
        p11.LocalTransparencyModifier = 1
    end

    local function v22(p12) -- line: 339
        -- upvalues: t7 (copy)
        if not (p12:IsA("BasePart") or p12:IsA("Decal")) then
            return nil
        end

        local v23 = t7[p12]

        if v23 == nil then
            return nil
        end

        t7[p12] = nil
        p12.LocalTransparencyModifier = v23
    end

    local connection = p10.DescendantAdded:Connect(v21)
    local connection2 = p10.DescendantRemoving:Connect(v22)

    for _, descendant in p10:GetDescendants() do
        if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and t7[descendant] == nil then
            t7[descendant] = descendant.LocalTransparencyModifier
            descendant.LocalTransparencyModifier = 1
        end
    end

    v20:GiveTask(function() -- line: 357
        -- upvalues: t7 (copy), connection (copy), connection2 (copy)
        connection:Disconnect()
        connection2:Disconnect()

        for v24, v25 in t7 do
            v24.LocalTransparencyModifier = v25
        end

        table.clear(t7)
    end)

    return v20
end

function self.updateReleaseUi(p13, p14, p15, p16) -- line: 367
    -- upvalues: Flamework (copy), src3 (copy), ItemUtil (copy), WeldUtil (copy), DroneItemUi (copy)
    local v26 = if p15 == nil then 1 else p15

    if p14 ~= nil then
        local Humanoid = p16:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            local v27 = ItemUtil.createItemInstance(p14, 1)

            v27:SetAttribute("DroneAccessory", true)
            Humanoid:AddAccessory(v27)
            WeldUtil:weldCharacterAccessories(p16)
        end

        if p13.heldItemUIMaid then
            p13.heldItemUIMaid:DoCleaning()
        end

        p13.heldItemUIMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src3.createElement(DroneItemUi, {
            drone = p16,
            amount = v26
        }))
    else
        if p13.heldItemUIMaid then
            p13.heldItemUIMaid:DoCleaning()
            p13.heldItemUIMaid = nil
        end

        for _, child in p16:GetChildren() do
            if child:IsA("Accessory") and child:GetAttribute("DroneAccessory") == true then
                child:Destroy()
            end
        end
    end
end

function self.updateHealthUi(p17, p18) -- line: 398
    -- upvalues: Flamework (copy), src3 (copy), DroneHealth (copy)
    if p18 then
        local Health = p18:GetAttribute("Health")
        local MaxHealth = p18:GetAttribute("MaxHealth")

        if p17.healthUIMaid then
            p17.healthUIMaid:DoCleaning()
        end

        p17.healthUIMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src3.createElement(DroneHealth, {
            health = Health,
            maxHealth = MaxHealth
        }))
    elseif p17.healthUIMaid then
        p17.healthUIMaid:DoCleaning()
        p17.healthUIMaid = nil
    end
end

function self.getDroneNumStoredTnt(_, p20) -- line: 414
    local AmountStoredTNT = p20:GetAttribute("AmountStoredTNT")

    if AmountStoredTNT == nil then
        AmountStoredTNT = 0
    end

    return AmountStoredTNT
end

function self.preloadDroneAssets(p21) -- line: 421
    -- upvalues: KnitClient (copy), GameSound (copy)
    if p21.preloaded then
        return nil
    end

    p21.preloaded = true
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.SEAHORSE_SPEEDUP,
            GameSound.DRONE_DEPLOY,
            GameSound.BEEHIVE_PRODUCE
        }
    })
end

KnitClient.CreateController(self.new())

return nil
