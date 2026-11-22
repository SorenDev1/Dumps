-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AnimationUtil, AudioCategory, AudioManager = out.AbilityState, out.AnimationUtil, out.AudioCategory, out.AudioManager
local DeviceUtil, MobileTouchType, RandomUtil = out.DeviceUtil, out.MobileTouchType, out.RandomUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, ReplicatedStorage, RunService = services.ContextActionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local AbilityIndicatorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "ability-indicator", "ability-indicator-util").AbilityIndicatorUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local RavenKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "raven", "raven-balance").RavenKitBalance
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local RavenEnergyBar = RuntimeLib.import(script, script.Parent, "ui", "raven-energy-bar").RavenEnergyBar
local RavenTimerApp = RuntimeLib.import(script, script.Parent, "ui", "raven-timer-app").RavenTimerApp
local v1 = Color3.fromRGB(0, 161, 28)
local v2 = Color3.fromRGB(219, 97, 99)
local t1 = {
    GameSound.RAVEN_SINGLE_SPAWN_1,
    GameSound.RAVEN_SINGLE_SPAWN_2,
    GameSound.RAVEN_SINGLE_SPAWN_3,
    GameSound.RAVEN_SINGLE_SPAWN_4
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "RavenKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: Maid (copy), Workspace (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.RAVEN)
    p1.Name = "RavenKitController"
    p1.isPreloaded = false
    p1.energy = 0
    p1.indicatorMaid = Maid.new()
    p1.indicatorShown = false
    p1.camera = Workspace.CurrentCamera
    p1.ravenStormMap = {}
end

function self.onKitLocalActivated(p2, p3) -- line: 66
    -- upvalues: Flamework (copy), AbilityState (copy), KnitClient (copy), src2 (copy), Players (copy), images (copy), CooldownId (copy), RavenKitBalance (copy), RavenEnergyBar (copy), RavenTimerApp (copy)
    if not p2.isPreloaded then
        KnitClient.Controllers.PreloadController:runPreload({
            imageIds = { images.kits.raven.raven_cluster_bomb_icon }
        })
        p2.isPreloaded = true
    end

    local v5 = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src2.createElement(RavenTimerApp))

    p3:GiveTask(function() -- line: 74
        -- upvalues: v5 (copy), src2 (copy)
        src2.unmount(v5)
    end)
    p3:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createFragment({
        RavenEnergyBar = src2.createElement(RavenEnergyBar)
    })))
    p3:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(RavenKitBalance.RESOURCE_ATTR_NAME):Connect(function() -- line: 80
        -- upvalues: p2 (copy), Flamework (copy), AbilityState (copy), Players (copy), CooldownId (copy), RavenKitBalance (copy)
        local _ = p2.energy
        local Attribute = Players.LocalPlayer:GetAttribute(RavenKitBalance.RESOURCE_ATTR_NAME)

        p2.energy = if Attribute == nil then 0 else Attribute

        if p2.enabledAbility then
            local v6 = p2.energy >= 25

            if v6 then
                local enabledAbility = p2.enabledAbility

                if enabledAbility ~= nil then
                    enabledAbility = enabledAbility.abilityState
                end

                v6 = enabledAbility == AbilityState.DISABLED
            end

            if v6 then
                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.RAVEN_BASIC) > 0 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.enabledAbility, AbilityState.ON_COOLDOWN)
                else
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.enabledAbility, AbilityState.READY)
                end
            else
                local v7 = p2.energy < 25

                if v7 then
                    local enabledAbility = p2.enabledAbility

                    if enabledAbility ~= nil then
                        enabledAbility = enabledAbility.abilityState
                    end

                    v7 = enabledAbility ~= AbilityState.DISABLED
                end

                if v7 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.enabledAbility, AbilityState.DISABLED)
                end
            end
        end

        if p2.enabledUltAbility then
            local v8 = p2.energy >= 100

            if v8 then
                local enabledUltAbility = p2.enabledUltAbility

                if enabledUltAbility ~= nil then
                    enabledUltAbility = enabledUltAbility.abilityState
                end

                v8 = enabledUltAbility == AbilityState.DISABLED
            end

            if v8 then
                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.RAVEN_BASIC) > 0 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.enabledUltAbility, AbilityState.ON_COOLDOWN)
                else
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.enabledUltAbility, AbilityState.READY)
                end
            else
                local v9 = p2.energy < 100

                if v9 then
                    local enabledUltAbility = p2.enabledUltAbility

                    if enabledUltAbility ~= nil then
                        enabledUltAbility = enabledUltAbility.abilityState
                    end

                    v9 = enabledUltAbility ~= AbilityState.DISABLED
                end

                if v9 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.enabledUltAbility, AbilityState.DISABLED)

                    if p2.indicatorShown then
                        local Character = Players.LocalPlayer.Character

                        if Character ~= nil then
                            Character:SetAttribute("Transparency", 0)
                        end

                        p2:setIndicatorTransparency(1)
                        p2.indicatorMaid:DoCleaning()
                        p2:disableIndicator(true)
                    end
                end
            end
        end
    end))
end

function self.onAbilityUsed(p4, p5, p6) -- line: 158
    -- upvalues: Flamework (copy), AnimationUtil (copy), KnitClient (copy), Players (copy), Workspace (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), CooldownId (copy), EntityUtil (copy), default (copy)
    local v10 = EntityUtil:getPlayerFromEntityInstance(p6.userCharacter)

    if not v10 then
        return nil
    end

    if p6.ability == AbilityId.RAVEN_PROJECTILE and v10 == Players.LocalPlayer then
        AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.RAVEN_THROW))

        local PrimaryPartPosition = p5.PrimaryPart.Position

        if not PrimaryPartPosition then
            return nil
        end

        local LookVector = Workspace.CurrentCamera.CFrame.LookVector

        if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
            LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.35, LookVector.Z)
        end

        if not LookVector then
            return nil
        end

        default.Client:Get("RavenProjectile"):SendToServer({
            originPosition = PrimaryPartPosition,
            direction = LookVector
        })
    elseif p6.ability ~= AbilityId.RAVEN_TRANSFORM or v10 ~= Players.LocalPlayer then
        if p6.ability == AbilityId.RAVEN_ULT_SEND_REQUEST and v10 == Players.LocalPlayer then
            AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HALLOWEEN_BOSS_CAST))

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character:SetAttribute("Transparency", 0)
            end

            p4:setIndicatorTransparency(1)
            p4.indicatorMaid:DoCleaning()
            p4:disableIndicator(true)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.RAVEN_ULT_INDICATOR, 30)
        end
    elseif p4.indicator then
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character:SetAttribute("Transparency", 0)
        end

        p4:setIndicatorTransparency(1)
        p4.indicatorMaid:DoCleaning()
        p4:disableIndicator(true)
    else
        p4:activateIndicator()
    end
end

function self.onKitLocalDeactivated(_) -- line: 205
end

function self.onKitReplicationActivated(p8, _) -- line: 207
    -- upvalues: default (copy)
    default.Client:Get("RavenSent"):Connect(function(p10) -- line: 208
        -- upvalues: p8 (copy)
        p8:useRavenBasicAbility(p10.userPlayer, p10.originPosition, p10.direction, p10.startTime, p10.uuid, p10.targetEntityInstance)
    end)
    default.Client:Get("RavenUltEffect"):Connect(function(p11) -- line: 211
        -- upvalues: p8 (copy)
        p8:ultEffect(p11.user, p11.position)
    end)
    default.Client:Get("RavenTargetUpdate"):Connect(function(p12) -- line: 214
        -- upvalues: p8 (copy)
        p8.ravenStormMap[p12.originPosition] = p12.targets
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 221
end

function self.onInnateAbilityEnabled(p14, _, _) -- line: 223
    -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy)
    p14.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.RAVEN_PROJECTILE)
    p14.enabledUltAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.RAVEN_TRANSFORM)

    if p14.enabledUltAbility then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p14.enabledUltAbility, AbilityState.DISABLED)
    end

    if p14.enabledAbility then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p14.enabledAbility, AbilityState.DISABLED)
    end
end

function self.useRavenBasicAbility(p17, p18, p19, p20, p21, p22, p23) -- line: 233
    -- upvalues: AnimationUtil (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), KnitClient2 (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), RavenKitBalance (copy), default (copy), GameSound (copy), t1 (copy)
    local v12 = Maid.new()
    local v13 = Maid.new()

    v13:GiveTask(v12)
    task.delay(7.5, function() -- line: 238
        -- upvalues: v13 (copy)
        v13:DoCleaning()
    end)

    local Crow = ReplicatedStorage.Assets.Misc.Crow
    local _ = GameSound.RAVEN_CAW
    local Character = p18.Character
    local RAVEN_SINGLE_LOOP = GameSound.RAVEN_SINGLE_LOOP
    local v14, v15, v16

    if Character then
        local v17 = KnitClient2.Controllers.KitSkinController:getKitSkin(Character)
        local raven = BedwarsKitSkinMeta[v17].raven

        if raven ~= nil then
            raven = raven.raven
        end

        v15 = raven or Crow

        local raven2 = BedwarsKitSkinMeta[v17].raven

        if raven2 ~= nil then
            raven2 = raven2.spawnSounds
        end

        v14 = raven2 or t1

        local raven3 = BedwarsKitSkinMeta[v17].raven

        if raven3 ~= nil then
            raven3 = raven3.singleLoopSound
        end

        v16 = raven3 ~= "" and raven3 or RAVEN_SINGLE_LOOP
    else
        v16 = RAVEN_SINGLE_LOOP
        v15 = Crow
        v14 = t1
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(v14)), {
        position = p19,
        category = AudioCategory.GAMEPLAY
    })

    local clone = v15:Clone()

    clone:PivotTo(CFrame.new(p19, p19 + p20))
    clone.Parent = Workspace

    if clone.PrimaryPart then
        AudioManager:playAudio(v16, {
            looped = true,
            parent = clone.PrimaryPart
        })
    end

    v13:GiveTask(function() -- line: 292
        -- upvalues: p17 (copy), p19 (copy), clone (copy)
        clone:Destroy()
        p17.ravenStormMap[p19] = nil
    end)
    AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.RAVEN_LOOP), {
        looped = true
    })

    local connection = default.Client:Get("RavenTargetFound"):Connect(function(p24) -- line: 311
        -- upvalues: p22 (copy), p23 (ref)
        if p24.uuid ~= p22 then
            return nil
        end

        p23 = p24.targetEntityInstance
    end)

    v12:GiveTask(function() -- line: 317
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)

    local connection2 = RunService.Heartbeat:Connect(function(p25) -- line: 322
        -- upvalues: p21 (copy), p23 (ref), v12 (copy), clone (copy), Workspace (copy), RavenKitBalance (copy)
        if Workspace:GetServerTimeNow() - p21 > RavenKitBalance.RAVEN_FLY_DURATION then
            v12:DoCleaning()

            return nil
        end

        local _ = clone:GetPivot().Position
        local Unit = clone:GetPivot().LookVector.Unit
        local v18 = p23

        if v18 ~= nil then
            v18 = v18.PrimaryPart
        end

        if v18 then
            local Unit2 = (v18.Position + Vector3.new(0, 5, -2) - clone:GetPivot().Position).Unit
            local v21 = math.deg((math.acos((Unit:Dot(Unit2)))))
            local v23 = math.min(v21, RavenKitBalance.RAVEN_ANGLE_LIMIT_DEGREES_PER_SECOND * p25)

            if Unit ~= Unit2 and v21 > 1 then
                Unit = Unit:Lerp(Unit2, v23 / v21).Unit
            end
        end

        local v24 = RavenKitBalance.RAVEN_SPEED * p25
        local v25 = clone:GetPivot().Position + Unit * v24
        local v26 = v25 + Unit * v24

        clone:PivotTo(CFrame.new(v25, v26))
    end)

    v12:GiveTask(function() -- line: 366
        -- upvalues: connection2 (copy)
        connection2:Disconnect()
    end)

    local connection3 = default.Client:Get("RavenAttach"):Connect(function(p26) -- line: 370
        -- upvalues: p17 (copy), p22 (copy), p23 (ref), v12 (copy), v13 (copy), clone (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), RunService (copy), TweenService (copy), RavenKitBalance (copy), GameSound (copy)
        if p26.uuid ~= p22 then
            return nil
        end

        local _ = clone:GetPivot().Position
        local hitEntityInstance = p26.hitEntityInstance

        if hitEntityInstance ~= nil then
            hitEntityInstance = hitEntityInstance.PrimaryPart
        end

        if hitEntityInstance then
            local _ = p26.hitEntityInstance.PrimaryPart.Position
        end

        v12:DoCleaning()

        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local n1 = 0
        local v27 = p23

        if v27 ~= nil then
            v27 = v27.PrimaryPart
        end

        if not PrimaryPart then
            return
        end

        local v28 = "Chasing"
        local n2 = 0
        local v29 = PrimaryPart
        local v30 = p17:getRandomOffset()

        v13:GiveTask(RunService.Heartbeat:Connect(function(p27) -- line: 406
            -- upvalues: n1 (ref), v27 (ref), v28 (ref), n2 (ref), v29 (ref), v30 (ref), p17 (copy), v13 (copy), clone (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), TweenService (copy), RavenKitBalance (copy), GameSound (copy)
            local Pivot = clone:GetPivot()
            local PivotPosition = Pivot.Position

            if not (v27 and v27.Parent) then
                v13:DoCleaning()

                return nil
            end

            local Position = v27.Position
            local v31 = v27.CFrame:PointToWorldSpace(v30)

            if v28 == "Chasing" then
                n2 += p27

                if n2 >= 0.19999999999999996 then
                    AudioManager:playAudio(RandomUtil.fromList(GameSound.RAVEN_SINGLE_SPAWN_1, GameSound.RAVEN_SINGLE_SPAWN_2, GameSound.RAVEN_SINGLE_SPAWN_3, GameSound.RAVEN_SINGLE_SPAWN_4), {
                        position = PivotPosition,
                        category = AudioCategory.GAMEPLAY
                    })
                    v28 = "Diving"
                    n2 = 0
                    v29 = PivotPosition
                end
            elseif v28 == "Diving" then
                n2 += p27

                local v33 = math.clamp(n2 / 0.1, 0, 1)
                local Value = TweenService:GetValue(v33, Enum.EasingStyle.Cubic, Enum.EasingDirection.In)

                v31 = v29:Lerp(Position, Value)

                if v33 >= 1 then
                    v28 = "Recovering"
                    n2 = 0
                    v29 = Position
                    v30 = p17:getRandomOffset()
                end
            elseif v28 == "Recovering" then
                n2 += p27

                local v35 = math.clamp(n2 / 0.2, 0, 1)
                local Value = TweenService:GetValue(v35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                v31 = v29:Lerp(v31, Value)

                if v35 >= 1 then
                    v28 = "Chasing"
                    n2 = 0
                end
            end

            local v36 = v31 - PivotPosition
            local Magnitude = v36.Magnitude

            if v28 ~= "Diving" and v28 ~= "Recovering" then
                local Magnitude2 = v27.AssemblyLinearVelocity.Magnitude
                local v39 = math.min(math.max(RavenKitBalance.RAVEN_SPEED, Magnitude2 * 1.5 + Magnitude * 5) * p27, Magnitude)

                v31 = if Magnitude > 0.05 then PivotPosition + v36.Unit * v39 else PivotPosition
            end

            local v40 = v31 - PivotPosition

            if v28 ~= "Diving" then
                Position = if v40.Magnitude > 0.05 then v31 + v40 else v31 + Pivot.LookVector
            end

            clone:PivotTo(Pivot:Lerp(CFrame.new(v31, Position), (math.min(p27 * 18, 1))))
            n1 += p27

            if n1 > 4 then
                v13:DoCleaning()

                return nil
            end
        end))
    end)

    v12:GiveTask(function() -- line: 500
        -- upvalues: connection3 (copy)
        connection3:Disconnect()
    end)
end

function self.ultEffect(p28, p29, p30, p31) -- line: 504
    -- upvalues: AnimationUtil (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), RavenKitBalance (copy), GameSound (copy), t1 (copy)
    local v43 = p31

    if p31 == nil then
        v43 = RavenKitBalance.ULT_DURATION
    end

    local v44 = Maid.new()
    local RAVEN_ULT_RANGE = RavenKitBalance.RAVEN_ULT_RANGE
    local t5 = {}
    local t6 = {}

    p28.ravenStormMap[p30] = {}

    local RavenCircle = ReplicatedStorage.Assets.Effects.RavenCircle
    local v45, RAVEN_CROWD_SPAWN = GameSound.RAVEN_CROWD_LOOP, GameSound.RAVEN_CROWD_SPAWN
    local v46 = t1
    local Character = p29.Character
    local v47, v48

    if Character then
        local v49 = KnitClient2.Controllers.KitSkinController:getKitSkin(Character)
        local raven = BedwarsKitSkinMeta[v49].raven

        if raven ~= nil then
            raven = raven.circle
        end

        v48 = raven or RavenCircle

        local raven2 = BedwarsKitSkinMeta[v49].raven

        if raven2 ~= nil then
            raven2 = raven2.crowdLoopSound
        end

        if raven2 ~= "" and raven2 then
            v45 = raven2
        end

        local raven3 = BedwarsKitSkinMeta[v49].raven

        if raven3 ~= nil then
            raven3 = raven3.crowdSpawnSound
        end

        v47 = raven3 ~= "" and raven3 or RAVEN_CROWD_SPAWN

        local raven4 = BedwarsKitSkinMeta[v49].raven

        if raven4 ~= nil then
            raven4 = raven4.spawnSounds
        end

        if raven4 then
            v46 = raven4
        end
    else
        v47 = RAVEN_CROWD_SPAWN
        v48 = RavenCircle
    end

    if p29 == Players.LocalPlayer then
        AudioManager:playAudio(v47)
    else
        AudioManager:playAudio(v47, {
            position = p30
        })
    end

    local clone = v48:Clone()

    clone:PivotTo(CFrame.new(p30))
    clone.Size = Vector3.new(RAVEN_ULT_RANGE * 2, 2, RAVEN_ULT_RANGE * 2)
    clone.Parent = Workspace

    if p29.Team ~= Players.LocalPlayer.Team then
        local SurfaceGui = clone:FindFirstChildOfClass("SurfaceGui")

        if SurfaceGui ~= nil then
            local Children = SurfaceGui:GetChildren()

            local function v52(p32) -- line: 576
                if p32:IsA("ImageLabel") then
                    p32.ImageColor3 = Color3.fromRGB(255, 0, 0)
                end
            end

            for v53, v54 in Children do
                local _ = v53 - 1

                if v54:IsA("ImageLabel") then
                    v54.ImageColor3 = Color3.fromRGB(255, 0, 0)
                end
            end
        end
    end

    local Character2 = p29.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.CFrame
        end
    end

    if Character2 == nil then
        Character2 = CFrame.new(p30)
    end

    task.delay(1, function() -- line: 598
        -- upvalues: p30 (copy), v45 (ref), clone (copy), AudioManager (copy)
        AudioManager:playAudio(v45, {
            looped = true,
            rollOffMinDistance = 110,
            position = p30,
            parent = clone
        })
    end)

    local n3 = 0
    local v56 = false

    while true do
        if v56 then
            n3 += 1
        else
            v56 = true
        end

        if not (n3 < 7) then
            break
        end

        local Crow = ReplicatedStorage.Assets.Misc.Crow
        local Character = p29.Character

        if Character then
            local raven = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character)].raven

            if raven ~= nil then
                raven = raven.raven
            end

            Crow = raven or Crow
        end

        local clone = Crow:Clone()

        clone.Parent = Workspace
        clone:PivotTo(Character2)
        table.insert(t5, clone)
        AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.RAVEN_LOOP), {
            looped = true
        })
        table.insert(t6, {
            attackState = "Stalking",
            attackElapsed = 0,
            attackDuration = 0.2,
            diveStartPos = Vector3.new(0, 0, 0),
            baseAngle = n3 / 7 * 3.141592653589793 * 2,
            orbitSpeed = (math.random() > 0.5 and 1 or -1) * (2.2 + math.random() * 0.8),
            baseHeight = n3 / 7 * 5 + 7 + math.random() * 1.5,
            seedY = math.random(1, 5000),
            seedR = math.random(1, 5000),
            nextAttackTime = math.random() * 0.4
        })
    end

    local n4 = 0
    local v58 = false
    local v59 = "Spawning"
    local n5 = 0
    local t8 = {}
    local n6 = 1
    local v60
    local connection = RunService.Heartbeat:Connect(function(p33) -- line: 660
        -- upvalues: v43 (ref), p28 (copy), p29 (copy), p30 (copy), RAVEN_ULT_RANGE (copy), t5 (copy), t6 (copy), v46 (ref), n4 (ref), v59 (ref), n5 (ref), t8 (copy), n6 (ref), v60 (ref), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), TweenService (copy)
        n4 += p33

        if n4 > n6 then
            n6 += math.random(0.5, 1)

            local v64 = RandomUtil.fromList(unpack(v46))
            local t9 = {
                position = p30 + Vector3.new(math.random(-40, 40), 0, math.random(-40, 40)),
                category = AudioCategory.GAMEPLAY
            }

            t9.rollOffMinDistance = 70
            AudioManager:playAudio(v64, t9)
        end

        if v59 ~= "Spawning" or not (n4 >= 1.2) then
            local v66 = v59 == "Orbiting"

            v66 = v66 and n4 >= v43 - 1

            if v66 then
                v59 = "Returning"

                local n7 = 0
                local v68 = false

                while true do
                    if v68 then
                        n7 += 1
                    else
                        v68 = true
                    end

                    if n7 < #t5 then
                        t8[n7 + 1] = t5[n7 + 1]:GetPivot().Position
                        continue
                    end

                    break
                end
            end
        else
            v59 = "Orbiting"
        end

        if v59 == "Spawning" or v59 == "Orbiting" then
            local v69 = if v59 == "Spawning" then TweenService:GetValue(n4 / 1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) else 1
            local v71 = p28.ravenStormMap[p30]

            if v71 == nil then
                v71 = {}
            end

            local t10 = {}
            local n8 = 7

            for _, v72 in v71 do
                local v73 = if v72 == nil then v72 else v72:FindFirstChild("HumanoidRootPart")

                if v73 and v73.Parent then
                    local v74 = math.min(3, n8)
                    local n9 = 0
                    local v75 = false

                    while true do
                        if v75 then
                            n9 += 1
                        else
                            v75 = true
                        end

                        if n9 < v74 then
                            table.insert(t10, v73)
                            continue
                        end

                        break
                    end

                    n8 -= v74
                end
            end

            local v76 = false
            local n10 = 0

            while true do
                if v76 then
                    n10 += 1
                else
                    v76 = true
                end

                if not (n10 < #t5) then
                    break
                end

                local v77 = t5[n10 + 1]
                local v78 = t6[n10 + 1]
                local Pivot = v77:GetPivot()
                local v79 = t10[n10 + 1]
                local v80 = v79 ~= nil and v79.Parent ~= nil

                if v78.lastAssignedTarget ~= v79 then
                    v78.lastAssignedTarget = v79

                    if not v80 and v78.attackState == "Diving" then
                        v78.attackState = "Stalking"
                        v78.attackElapsed = 0
                    end
                end

                local v81

                if v80 then
                    local Position = v79.Position
                    local v82 = v78.baseAngle + n4 * v78.orbitSpeed
                    local v84 = v78.baseHeight + math.noise(n4 * 0.8, v78.seedY, 0) * 2.5

                    v81 = Position + Vector3.new(math.cos(v82) * 8, v84, math.sin(v82) * 8)

                    if v59 == "Orbiting" then
                        v78.attackElapsed += p33

                        if v78.attackState == "Stalking" then
                            if v78.attackElapsed >= v78.nextAttackTime then
                                v78.attackState = "Diving"
                                v78.attackElapsed = 0
                                v78.diveStartPos = Pivot.Position
                            end
                        elseif v78.attackState == "Diving" then
                            local v88 = math.clamp(v78.attackElapsed / v78.attackDuration, 0, 1)
                            local Value = TweenService:GetValue(v88, Enum.EasingStyle.Cubic, Enum.EasingDirection.In)

                            v81 = v78.diveStartPos:Lerp(Position, Value)

                            if v88 >= 1 then
                                v78.attackState = "Recovering"
                                v78.attackElapsed = 0
                                v78.diveStartPos = Position
                            end
                        elseif v78.attackState == "Recovering" then
                            local v90 = math.clamp(v78.attackElapsed / 0.25, 0, 1)
                            local Value = TweenService:GetValue(v90, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                            v81 = v78.diveStartPos:Lerp(v81, Value)

                            if v90 >= 1 then
                                v78.attackState = "Stalking"
                                v78.attackElapsed = 0
                                v78.nextAttackTime = 0.35 + math.random() * 0.45
                            end
                        end
                    end
                else
                    local v91 = v78.baseAngle + n4 * v78.orbitSpeed
                    local v94 = math.clamp(0.85 + (math.noise(n4 * 0.6, v78.seedR, 0) + 0.5) * 0.15000000000000002, 0.85, 1) * RAVEN_ULT_RANGE * v69
                    local v95 = math.cos(v91) * v94
                    local v96 = math.sin(v91) * v94
                    local v97 = math.noise(v78.seedY, n4 * 0.7, 0) * 3

                    v81 = p30 + Vector3.new(v95, v78.baseHeight + v97, v96)
                end

                local v99 = v81 - Pivot.Position

                if v99.Magnitude > 0.05 then
                    v77:PivotTo(Pivot:Lerp(CFrame.new(v81, v81 + v99), (math.min(p33 * 7, 1))))
                else
                    v77:PivotTo(CFrame.new(v81))
                end
            end
        elseif v59 == "Returning" then
            n5 += p33

            local v103 = math.clamp(n5 / 1, 0, 1)
            local Value = TweenService:GetValue(v103, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            local Character = p29.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if Character == nil then
                Character = p30 + Vector3.new(math.random(-50, 50), 40, math.random(-50, 50))
            end

            local n11 = 0
            local v105 = false

            while true do
                if v105 then
                    n11 += 1
                else
                    v105 = true
                end

                if not (n11 < #t5) then
                    break
                end

                local v106 = t5[n11 + 1]
                local v107 = (t8[n11 + 1] or v106:GetPivot().Position):Lerp(Character, Value)

                v106:PivotTo(if (Character - v106:GetPivot().Position).Magnitude > 0.1 then CFrame.new(v107, Character) else CFrame.new(v107))
            end

            if v103 >= 1 then
                v60()
            end
        end
    end)

    v60 = function() -- line: 871
        -- upvalues: p28 (copy), p30 (copy), t5 (copy), clone (copy), v58 (ref), connection (copy)
        if v58 then
            return nil
        end

        v58 = true
        p28.ravenStormMap[p30] = nil
        connection:Disconnect()

        local function v108(p34) -- line: 880
            return p34:Destroy()
        end

        for v109, v110 in t5 do
            local _ = v109 - 1

            v110:Destroy()
        end

        clone:Destroy()
    end

    v44:GiveTask(function() -- line: 888
        -- upvalues: v60 (ref)
        v60()
    end)

    return v44
end

function self.activateIndicator(p35) -- line: 893
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileTouchType (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AbilityId (copy), AbilityIndicatorUtil (copy), BedwarsKitSkinMeta (copy), RavenKitBalance (copy), v1 (copy), v2 (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character:SetAttribute("Transparency", 0.9)
    end

    if p35.indicator then
        return nil
    end

    p35.indicator = ReplicatedStorage.Assets.Misc.RavenIndicator:Clone()

    local Character2 = Players.LocalPlayer.Character
    local v111 = v1

    if Character2 then
        local raven = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character2)].raven

        if raven ~= nil then
            raven = raven.indicatorColor
        end

        if raven then
            v111 = raven
        end
    end

    p35.indicator.Parent = Workspace

    local v113 = Vector3.new()
    local v114 = false
    local v115 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Send-Ravens",
        boundFunction = function(_, p37, p38) -- boundFunction | line: 922
            -- upvalues: v113 (ref), v114 (ref), Flamework (copy), AbilityId (copy)
            if p37 ~= Enum.UserInputState.Begin then
                return nil
            end

            if v113 and v114 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.RAVEN_ULT_SEND_REQUEST, p38, {
                    target = v113
                })

                return Enum.ContextActionResult.Sink
            end

            return nil
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 936
                -- upvalues: v113 (ref), v114 (ref), Flamework (copy), AbilityId (copy)
                if v113 and v114 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.RAVEN_ULT_SEND_REQUEST, nil, {
                        target = v113
                    })

                    return Enum.ContextActionResult.Sink
                end

                return nil
            end
        },
        priority = Enum.ContextActionPriority.High.Value
    })

    p35.indicatorMaid:GiveTask(v115)

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 950
        -- upvalues: p35 (copy), v111 (ref), v113 (ref), v114 (ref), connection (ref), DeviceUtil (copy), Players (copy), AbilityIndicatorUtil (copy), RavenKitBalance (copy), v2 (copy)
        if not p35.camera then
            return nil
        end

        if not p35.indicator then
            connection:Disconnect()

            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if Character then
            local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
            local v116 = if DeviceUtil.isMobileControls() then p35.camera.CFrame.LookVector.Unit else UnitRay.Direction

            v113 = AbilityIndicatorUtil:calculateBlockTargetPoint(p35.camera.CFrame.Position, v116, RavenKitBalance.MAX_ULT_ZONE_DISTANCE, Character)

            if v113 then
                local v117 = Vector3.new(p35.camera.CFrame.Position.X, v113.Y, p35.camera.CFrame.Position.Z)

                p35.indicator:PivotTo(CFrame.lookAt(v113, v117) * CFrame.Angles(0, 3.141592653589793, 0))

                if not p35.indicatorShown then
                    p35:setIndicatorTransparency(0)
                    p35.indicatorShown = true
                end

                v114 = (v113 - Character).Magnitude <= RavenKitBalance.MAX_ULT_ZONE_DISTANCE - 55

                local v118 = if v114 then v111 else v2

                for v119, child in (p35.indicator:GetChildren()) do
                    local _ = v119 - 1

                    if child:IsA("BasePart") then
                        child.Color = v118
                    end
                end
            else
                v114 = false

                if p35.indicatorShown then
                    p35:setIndicatorTransparency(1)
                    p35.indicatorShown = false
                end
            end

            return
        end

        v114 = false

        return nil
    end)
end

function self.disableIndicator(p39, p40) -- line: 1001
    -- upvalues: ContextActionService (copy), Players (copy)
    local indicator = p39.indicator

    if indicator ~= nil then
        indicator:Destroy()
    end

    p39.indicator = nil
    ContextActionService:UnbindAction("Send Falcon")

    if p40 then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character:SetAttribute("Transparency", 0)
    end
end

function self.setIndicatorTransparency(p41, p42) -- line: 1016
    if not p41.indicator then
        return nil
    end

    for v120, child in (p41.indicator:GetChildren()) do
        local _ = v120 - 1

        if child:IsA("Part") or child:IsA("MeshPart") or child:IsA("UnionOperation") then
            child.Transparency = p42
        end
    end
end

function self.getRandomOffset(_) -- line: 1030
    local v121 = math.random() * 3.141592653589793 * 2
    local v122 = 2 + math.random() * 2.5
    local v123 = 1.5 + math.random() * 2.5

    return (Vector3.new(math.cos(v121) * v122, v123, math.sin(v121) * v122))
end

KnitClient.CreateController(self.new())

return nil
