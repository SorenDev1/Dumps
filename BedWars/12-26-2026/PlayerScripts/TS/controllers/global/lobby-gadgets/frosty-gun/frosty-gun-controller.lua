-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, GameQueryUtil = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.GameQueryUtil
local MobileTouchType, AudioManager, WatchCharacter = out.MobileTouchType, out.AudioManager, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent, "effect", "vignette", "vignette-meta").VignetteType
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "frosty-gun", "frosty-gun-util")
local FrostyGunMode, FrostyStaffUtil = v1.FrostyGunMode, v1.FrostyStaffUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local FrostedCircleProgressBar = RuntimeLib.import(script, script.Parent, "ui", "circle-progress-bar").FrostedCircleProgressBar
local FrostyGunUiBase = RuntimeLib.import(script, script.Parent, "ui", "frosty-gun-bar-base").FrostyGunUiBase
local calculateLookAtAngles
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 51
        return "FrostyGunController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 57
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 61
    -- upvalues: DeviceUtil (copy), Maid (copy), HandKnitController (copy), FrostyGunMode (copy), default2 (copy)
    HandKnitController.constructor(p1)
    p1.Name = "FrostyGunController"
    p1.projectileMode = FrostyGunMode.MIST
    p1.sprayingSpeedMaid = Maid.new()
    p1.sprayerModeMaid = Maid.new()
    p1.YTargetOffset = DeviceUtil.isMobileControls() and 0.25 or 0.05
    p1.userVisualEffectMap = {}
    p1.actionRequest = default2.Client:Get("FrostyGunFireActionRequest")
    p1.abilityUiMaid = Maid.new()
    p1.victimMap = {}
    p1.maid = Maid.new()
    p1.mobileConfirmMaid = Maid.new()
    p1.tickCount = 0
    p1.originalWaistPositions = {}
    p1.spraying = false
end

function self.isRelevantItem(_, p3) -- line: 78
    -- upvalues: ItemType (copy)
    if p3.itemType == ItemType.FROST_STAFF_3 or p3.itemType == ItemType.FROST_STAFF_2 then
        return true
    end

    return p3.itemType == ItemType.FROST_STAFF_1
end

function self.KnitStart(p4) -- line: 81
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), KnitClient2 (copy), default (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), VignetteType (copy), HandKnitController (copy), ClientStore (copy), AbilityId (copy), AnimationType (copy), EntityUtil (copy), FrostyGunMode (copy), FrostyStaffUtil (copy), ItemType (copy), default2 (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy), EffectUtil (copy), MathUtil (copy), calculateLookAtAngles (ref)
    HandKnitController.KnitStart(p4)
    WatchCharacter(function(p5, p6) -- line: 83
        -- upvalues: p4 (copy), default (copy), Players (copy), Workspace (copy)
        if Players.LocalPlayer == p5 then
            local v4 = p6:WaitForChild("UpperTorso", 3)

            if not (if v4 == nil then v4 else v4:IsA("BasePart")) then
                if p5.Character == p6 and p6:IsDescendantOf(Workspace) then
                    default.Warn("[FrostyGunController] UpperTorso was unavailable for " .. p5.Name .. ".")
                end

                return nil
            end

            local v5 = if v4 == nil then v4 else v4:WaitForChild("Waist", 3)

            if v5 and not p4.originalWaistC0 then
                local v6 = if v5 ~= nil then v5.C0 else v5

                p4.originalWaistC0 = v6
            end
        else
            local v7 = p6:WaitForChild("UpperTorso", 3)

            if not (if v7 == nil then v7 else v7:IsA("BasePart")) then
                if p5.Character == p6 and p6:IsDescendantOf(Workspace) then
                    default.Warn("[FrostyGunController] UpperTorso was unavailable for " .. p5.Name .. ".")
                end

                return nil
            end

            local v8 = if v7 == nil then v7 else v7:WaitForChild("Waist", 3)

            if v8 and p4.originalWaistPositions[p5] == nil then
                p4.originalWaistPositions[p5] = v8.C0
            end
        end
    end)
    ClientSyncEvents.ProjectileMaxCharged:connect(function(p7) -- line: 141
        -- upvalues: p4 (copy), FrostyStaffUtil (copy)
        if FrostyStaffUtil:isFrostyStaff(p7.itemType) then
            p4:maxChargeEffect()
        end
    end)
    ClientSyncEvents.ProjectileRender:connect(function(p8) -- line: 146
        if p8.projectile.Name == "frosty_snowball_1" or p8.projectile.Name == "frosty_snowball_2" or p8.projectile.Name == "frosty_snowball_3" then
            p8.cframe *= CFrame.Angles(0, p8.totalTime * 5 * 3.141592653589793, 0)
        end
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p9) -- line: 154
        -- upvalues: p4 (copy), KnitClient (copy), Players (copy), VignetteType (copy), EntityUtil (copy), FrostyStaffUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy), MathUtil (copy)
        if p9.statusEffect ~= StatusEffectType.COLD then
            return nil
        end

        if p9.entityInstance == Players.LocalPlayer.Character then
            KnitClient.Controllers.VignetteController:createVignette(VignetteType.COLD, {
                transparencyMultiplier = function() -- transparencyMultiplier | line: 160
                    -- upvalues: p9 (copy), FrostyStaffUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy), MathUtil (copy)
                    local v9 = StatusEffectUtil:getStacks(p9.entityInstance, StatusEffectType.COLD)
                    local t5 = {
                        1.5, 1
                    }

                    return MathUtil.convertRange(v9, {
                        0,
                        FrostyStaffUtil.MAX_COLD_STACK
                    }, t5)
                end
            })

            return nil
        end

        local v10 = EntityUtil:getEntity(p9.entityInstance)
        local v11 = EntityUtil:getLocalPlayerEntity()

        if not (v11 and v10 and v11:canAttack(v10)) then
            return nil
        end

        p4.victimMap[p9.entityInstance] = true
        p4:createSign(p9.entityInstance)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p10) -- line: 178
        -- upvalues: p4 (copy), KnitClient (copy), Players (copy), VignetteType (copy), StatusEffectType (copy)
        if p10.statusEffect ~= StatusEffectType.COLD then
            return nil
        end

        p4.victimMap[p10.entityInstance] = nil
        p4:removeSign(p10.entityInstance)

        if p10.entityInstance ~= Players.LocalPlayer.Character then
            return
        end

        KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.COLD)

        if p4.slowedSpeedMaid then
            p4.slowedSpeedMaid:Destroy()
            p4.slowedSpeedMaid = nil
        end

        return nil
    end)
    ClientSyncEvents.StatusEffectChanged:connect(function(p11) -- line: 198
        -- upvalues: p4 (copy), KnitClient (copy), Players (copy), EntityUtil (copy), FrostyStaffUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p11.statusEffect ~= StatusEffectType.COLD then
            return nil
        end

        local v12 = EntityUtil:getPlayerFromEntityInstance(p11.entityInstance)
        local v13 = StatusEffectUtil:getStacks(p11.entityInstance, StatusEffectType.COLD) / FrostyStaffUtil.MAX_COLD_STACK * FrostyStaffUtil.MAX_SLOW

        if Players.LocalPlayer ~= v12 then
            return
        end

        local slowedSpeedMaid = p4.slowedSpeedMaid

        if slowedSpeedMaid ~= nil then
            slowedSpeedMaid:Destroy()
        end

        p4.slowedSpeedMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            blockSprint = false,
            moveSpeedMultiplier = 1 - v13
        })
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p12) -- line: 218
        -- upvalues: AudioManager (copy), GameSound (copy), StatusEffectType (copy)
        if p12.statusEffect ~= StatusEffectType.FROZEN then
            return nil
        end

        local PrimaryPart = p12.entityInstance.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart then
            AudioManager:playAudio(GameSound.FROST_STAFF_FREEZE, {
                position = PrimaryPart
            })
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p13) -- line: 233
        -- upvalues: GameQueryUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), StatusEffectType (copy), EffectUtil (copy)
        if p13.statusEffect ~= StatusEffectType.FROZEN then
            return nil
        end

        local PrimaryPart = p13.entityInstance.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.SmallIceBreakEffect:Clone()

        clone.Position = PrimaryPart
        clone.Transparency = 1
        clone.CanCollide = false
        GameQueryUtil:setQueryIgnored(clone, true)
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 0.75
        })
        task.delay(1, function() -- line: 252
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        AudioManager:playAudio(GameSound.WINTER_MINER_ICE_BREAK, {
            position = PrimaryPart
        })
    end)
    KnitClient2.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.TORNADO_LAUNCHER_HOLD,
            AnimationType.SPEAR_STAB_1,
            AnimationType.ICE_MAGE_CHARGE
        },
        sounds = {
            GameSound.FROST_STAFF_FREEZE,
            GameSound.FROST_STAFF_CHARGE,
            GameSound.FROST_STAFF_SHOOT,
            GameSound.FROST_STAFF_LOOP,
            GameSound.WINTER_MINER_ICE_BREAK
        }
    })
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p14) -- line: 291
        -- upvalues: p4 (copy), ItemType (copy)
        if p14.handItem.itemType ~= ItemType.FROST_STAFF_3 and p14.handItem.itemType ~= ItemType.FROST_STAFF_2 and p14.handItem.itemType ~= ItemType.FROST_STAFF_1 then
            return nil
        end

        local projectileMode = p4.projectileMode

        if projectileMode == 0 or projectileMode ~= projectileMode then
            projectileMode = false
        end

        if not projectileMode or p14.handItem.itemType == ItemType.FROST_STAFF_1 then
            p14:setCancelled(true)
        end
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p15) -- line: 305
        -- upvalues: p4 (copy)
        if p15.projectileType ~= "frosty_snowball_1" and p15.projectileType ~= "frosty_snowball_2" and p15.projectileType ~= "frosty_snowball_3" then
            return nil
        end

        local projectileMode = p4.projectileMode

        if projectileMode == 0 or projectileMode ~= projectileMode or not projectileMode then
            p15:setCancelled(true)
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p16) -- line: 314
        -- upvalues: p4 (copy), Players (copy), ClientStore (copy), AbilityId (copy), FrostyGunMode (copy)
        if p16.ability ~= AbilityId.FROSTY_GUN_SWAP or p16.userCharacter ~= Players.LocalPlayer.Character then
            return
        end

        if p4.projectileMode == FrostyGunMode.MIST then
            p4.projectileMode = FrostyGunMode.PROJECTILE
            ClientStore:dispatch({
                type = "FrostyGunSetMode",
                frostyGunMode = p4.projectileMode
            })
            p4:disableSprayerMode()
        else
            p4.projectileMode = FrostyGunMode.MIST
            p4:enableSprayerMode()
            ClientStore:dispatch({
                type = "FrostyGunSetMode",
                frostyGunMode = p4.projectileMode
            })
        end
    end)
    default2.Client:Get("FrostyGunFireEffect"):Connect(function(p17) -- line: 334
        -- upvalues: p4 (copy), Players (copy), TweenService (copy), EntityUtil (copy), calculateLookAtAngles (ref)
        if p17.user == Players.LocalPlayer then
            return nil
        end

        local v14 = p4.userVisualEffectMap[p17.user]

        if not (if v14 == nil then v14 else v14.maid) or not v14 then
            return nil
        end

        local v15 = EntityUtil:getEntity(p17.user)

        if v15 ~= nil then
            v15 = v15:getHandItemInstanceFromCharacter()
        end

        if v15 ~= nil then
            v15 = v15:WaitForChild("Handle", 1)

            if v15 ~= nil then
                v15 = v15:WaitForChild("EffectParticle", 1)
            end
        end

        if not v15 then
            return
        end

        local Character = p17.user.Character
        local v16 = if Character == nil then Character else Character:FindFirstChild("UpperTorso")
        local v17 = if v16 == nil then v16 else v16:FindFirstChild("Waist")

        if v16 and v17 then
            local v18, v19 = calculateLookAtAngles(Character.PrimaryPart.CFrame, p17.targetPoint)
            local v20 = CFrame.new(0, 0, 0) * CFrame.Angles(v18, -3.141592653589793 + v19, 0)
            local t6 = { v17.C0:ToEulerAnglesXYZ() }

            local function v21(p18, p19) -- line: 380
                return p18 + p19
            end

            if #t6 == 0 then
                error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
            end

            local v22 = t6[1]

            for i = 2, #t6 do
                local v23 = t6[i]
                local _ = i - 1

                v22 += v23
            end

            local t7 = { v20:ToEulerAnglesXYZ() }

            local function v24(p20, p21) -- line: 395
                return p20 + p21
            end

            if #t7 == 0 then
                error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
            end

            local v25 = t7[1]

            for i = 2, #t7 do
                local v26 = t7[i]
                local _ = i - 1

                v25 += v26
            end

            if math.abs(v22 - v25) > 1E-06 and v14.originalWaist then
                TweenService:Create(v17, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                    Transform = v14.originalWaist * v20
                }):Play()
            end
        end

        v15.WorldCFrame = CFrame.new(v15.WorldPosition, p17.targetPoint)
    end)
    default2.Client:Get("FrostyGunFireAction"):Connect(function(p22) -- line: 419
        -- upvalues: p4 (copy), AudioManager (copy), Maid (copy), Players (copy), TweenService (copy), EntityUtil (copy), GameSound (copy)
        if p22.user == Players.LocalPlayer then
            return nil
        end

        if p22.keyHold then
            local v28 = p4.userVisualEffectMap[p22.user]

            if v28 ~= nil then
                local maid = v28.maid

                if maid ~= nil then
                    maid:DoCleaning()
                end
            end

            local v29 = Maid.new()
            local user = p22.user

            if user ~= nil then
                user = user.Character

                if user ~= nil then
                    user = user:FindFirstChild("UpperTorso")
                end
            end

            if user ~= nil then
                user = user:FindFirstChild("Waist")
            end

            if user then
                local v30 = p4.originalWaistPositions[p22.user]

                if v30 == nil then
                    v30 = user.C0
                end

                local user2 = user

                v29:GiveTask(function() -- line: 456
                    -- upvalues: v30 (ref), user2 (copy), TweenService (copy)
                    TweenService:Create(user2, TweenInfo.new(0.085, Enum.EasingStyle.Linear), {
                        Transform = v30
                    }):Play()
                end)
                p4.userVisualEffectMap[p22.user] = {
                    maid = v29,
                    originalWaist = v30
                }
            end

            local v31 = EntityUtil:getEntity(p22.user)

            if v31 ~= nil then
                v31 = v31:getHandItemInstanceFromCharacter()
            end

            local v32 = if v31 == nil then v31 else v31:FindFirstChild("Handle")

            if v32 then
                v29:GiveTask((AudioManager:createAudioPlayer(GameSound.FROST_STAFF_LOOP, {
                    rollOffMinDistance = 20,
                    rollOffMaxDistance = 40,
                    volume = 0.5,
                    play = true,
                    looping = true,
                    parent = v32
                })))
            end

            if v31 ~= nil then
                v31 = v31:WaitForChild("Handle", 1)

                if v31 ~= nil then
                    v31 = v31:WaitForChild("EffectParticle", 1)
                end
            end

            if v31 then
                local Children = v31:GetChildren()

                local function v33(p23) -- line: 501
                    if p23:IsA("ParticleEmitter") then
                        p23.Enabled = true
                    end
                end

                for v34, v35 in Children do
                    local _ = v34 - 1

                    if v35:IsA("ParticleEmitter") then
                        v35.Enabled = true
                    end
                end

                local v36 = v31

                v29:GiveTask(function() -- line: 509
                    -- upvalues: v36 (copy)
                    local Children = v36:GetChildren()

                    local function v37(p24) -- line: 511
                        if p24:IsA("ParticleEmitter") then
                            p24.Enabled = false
                        end
                    end

                    for v38, v39 in Children do
                        local _ = v38 - 1

                        if v39:IsA("ParticleEmitter") then
                            v39.Enabled = false
                        end
                    end
                end)
            end
        else
            local v40 = p4.userVisualEffectMap[p22.user]

            if v40 ~= nil then
                v40.maid:DoCleaning()
            end

            p4.userVisualEffectMap[p22.user] = nil
        end
    end)
end

function self.onStartCharging(_) -- line: 534
end

function self.onStopCharging(_) -- line: 536
end

function self.onLaunch(_, _) -- line: 538
end

function self.onStartReload(_, _) -- line: 540
end

function self.onEnable(p31, p32, p33) -- line: 542
    -- upvalues: Flamework (copy), Maid (copy), ClientStore (copy), CooldownId (copy), FrostyGunMode (copy), ItemType (copy), FrostyGunUiBase (copy)
    local v41 = p32.itemType == ItemType.FROST_STAFF_2 or p32.itemType == ItemType.FROST_STAFF_3

    p31.stillEnable = p33
    p31:setupYield(function() -- line: 546
        -- upvalues: p31 (copy), v41 (copy), Flamework (copy), Maid (copy), CooldownId (copy)
        local v42 = Maid.new()

        v42:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.TORNADO_LAUNCHER))

        if v41 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
                action = "ItemPrimary",
                actionId = "frosty-gun-swap",
                boundFunction = function(_, p35, _) -- boundFunction | line: 553
                    -- upvalues: p31 (copy)
                    if p35 == Enum.UserInputState.Begin then
                        p31:swap()
                    end
                end
            })
        end

        return function() -- line: 560
            -- upvalues: v42 (copy)
            v42:DoCleaning()
        end
    end)

    if v41 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "FrostyGunBar",
            app = FrostyGunUiBase
        }, {
            ChangeAbility = function(_) -- ChangeAbility | line: 569
                -- upvalues: p31 (copy)
                return p31:swap()
            end,
            Modes = {
                FrostyGunMode.MIST,
                FrostyGunMode.PROJECTILE
            }
        })
    end

    p31.abilityUiMaid:GiveTask(function() -- line: 575
        -- upvalues: Flamework (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("FrostyGunBar")
    end)

    if p32.itemType == ItemType.FROST_STAFF_1 then
        p31.projectileMode = FrostyGunMode.MIST
        p31:enableSprayerMode()
        ClientStore:dispatch({
            type = "FrostyGunSetMode",
            frostyGunMode = p31.projectileMode
        })
    elseif p31.projectileMode == FrostyGunMode.MIST then
        p31:enableSprayerMode()
    else
        p31:disableSprayerMode()
    end

    p31:enableStacksIndicator()
    p31.maid:GiveTask(p31.sprayerModeMaid)
    p31.maid:GiveTask(p31.sprayingSpeedMaid)
end

function self.onDisable(p38) -- line: 596
    p38:setupYield(function() -- line: 597
        -- upvalues: p38 (copy)
        p38:cleanUp()

        return function() -- line: 599
        end
    end)
    p38.stillEnable = nil
    p38:clearIndicators()
    p38.abilityUiMaid:DoCleaning()
end

function self.beginSprayHolding(p39, p40) -- line: 612
    -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), FrostyStaffUtil (copy), default2 (copy), GameSound (copy)
    if p39.spraying then
        return nil
    end

    p39.spraying = true
    default2.Client:Get("FrostyGunFireActionRequest"):SendToServer({
        keyHold = true
    })

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("UpperTorso")
    end

    if Character ~= nil then
        Character:FindFirstChild("Waist")
    end

    p39.sprayingSpeedMaid:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 0.5,
        blockSprint = true
    }))

    local v44 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.TORNADO_LAUNCHER_HOLD))
    local v45 = EntityUtil:getEntity(Players.LocalPlayer)

    if v45 ~= nil then
        v45 = v45:getHandItemInstanceFromCharacter()
    end

    local v46 = if v45 == nil then v45 else v45:FindFirstChild("Handle")

    if v46 then
        local v47 = AudioManager:createAudioPlayer(GameSound.FROST_STAFF_LOOP, {
            rollOffMinDistance = 20,
            rollOffMaxDistance = 40,
            volume = 0.5,
            play = true,
            looping = true,
            parent = v46
        })

        p39.sprayingSpeedMaid:GiveTask(v47)
    end

    local v48

    if v45 ~= nil then
        v48 = v45:WaitForChild("Handle", 1)

        if v48 ~= nil then
            v48 = v48:WaitForChild("EffectParticle", 1)
        end
    else
        v48 = v45
    end

    if v48 then
        local Children = v48:GetChildren()

        local function v49(p41) -- line: 672
            if p41:IsA("ParticleEmitter") then
                p41.Enabled = true
            end
        end

        for v50, v51 in Children do
            local _ = v50 - 1

            if v51:IsA("ParticleEmitter") then
                v51.Enabled = true
            end
        end

        local sprayingSpeedMaid = p39.sprayingSpeedMaid
        local v52 = v48

        sprayingSpeedMaid:GiveTask(function() -- line: 680
            -- upvalues: v52 (copy)
            local Children = v52:GetChildren()

            local function v53(p42) -- line: 682
                if p42:IsA("ParticleEmitter") then
                    p42.Enabled = false
                end
            end

            for v54, v55 in Children do
                local _ = v54 - 1

                if v55:IsA("ParticleEmitter") then
                    v55.Enabled = false
                end
            end
        end)
    end

    p39:hookAimDirection(p40)

    local v56 = if v45 then FrostyStaffUtil:getWeaponMistDamageCooldown(v45.Name) else 0.25
    local tickDelay = ClientSyncEvents.AbilityTickDelayModifierCheck:fire(v56).tickDelay

    p39.sprayingSpeedMaid:GiveTask(task.spawn(function() -- line: 697
        -- upvalues: p39 (copy), p40 (copy), tickDelay (copy), Players (copy), default2 (copy)
        repeat
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            local v57 = p39:getDirection(p40)

            if Character then
                default2.Client:Get("FrostyGunFire"):SendToServer({
                    userPosition = Character,
                    direction = v57
                })
                p39.tickCount += 1
            end

            local v58 = task.wait(tickDelay + 0.02)
        until v58 == 0 or v58 ~= v58 or not v58
    end))
    p39.sprayingSpeedMaid:GiveTask(function() -- line: 720
        -- upvalues: v44 (copy)
        if v44 ~= nil then
            v44:Stop()
        end

        if v44 ~= nil then
            v44:Destroy()
        end
    end)

    local v59 = KnitClient.Controllers.ViewmodelController:getFirstPersonHandItem()

    if v59 ~= nil then
        v59 = v59:WaitForChild("Handle", 1)

        if v59 ~= nil then
            v59 = v59:WaitForChild("EffectParticle", 1)
        end
    end

    if not v59 then
        return
    end

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.LookVector
    end

    if CurrentCamera then
        local _ = (Players.LocalPlayer.Character:GetPrimaryPartCFrame().Position + CurrentCamera) * 15
    end

    local Children = v59:GetChildren()

    local function v60(p43) -- line: 754
        if p43:IsA("ParticleEmitter") then
            p43.Enabled = true
        end
    end

    for v61, v62 in Children do
        local _ = v61 - 1

        if v62:IsA("ParticleEmitter") then
            v62.Enabled = true
        end
    end

    p39.sprayingSpeedMaid:GiveTask(function() -- line: 762
        -- upvalues: v59 (ref)
        local Children = v59:GetChildren()

        local function v63(p44) -- line: 764
            if p44:IsA("ParticleEmitter") then
                p44.Enabled = false
            end
        end

        for v64, v65 in Children do
            local _ = v64 - 1

            if v65:IsA("ParticleEmitter") then
                v65.Enabled = false
            end
        end
    end)
end

function self.cleanUp(p45) -- line: 775
    -- upvalues: Flamework (copy), Players (copy), TweenService (copy), CooldownId (copy)
    p45.spraying = false
    p45.sprayingSpeedMaid:DoCleaning()
    p45.mobileConfirmMaid:DoCleaning()

    if p45.tickCount > 0 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.FROSTY_GUN, 0.5, {
            cooldownBar = {
                color = Color3.new(0.92, 0.22, 0.18)
            }
        })
    end

    p45.tickCount = 0

    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    local UpperTorso = Character:FindFirstChild("UpperTorso")

    if not UpperTorso then
        return nil
    end

    local Waist = UpperTorso:FindFirstChild("Waist")

    p45.actionRequest:SendToServer({
        keyHold = false
    })

    if Waist and p45.originalWaistC0 then
        TweenService:Create(Waist, TweenInfo.new(0.085, Enum.EasingStyle.Linear), {
            Transform = p45.originalWaistC0
        }):Play()
    end
end

function self.getDirection(p46, p47) -- line: 806
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy)
    local LookVector = Workspace.CurrentCamera.CFrame.LookVector
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character or KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 and LookVector then
        return LookVector
    end

    local Mouse = Players.LocalPlayer:GetMouse()
    local v66 = Vector2.new(Mouse.X, Mouse.Y)

    if p47 and Workspace.CurrentCamera then
        v66 = Workspace.CurrentCamera.ViewportSize / 2 - Vector2.new(0, game:GetService("GuiService"):GetGuiInset().Y / 2)
    end

    local CFrame = Workspace.CurrentCamera.CFrame
    local Unit = (Workspace.CurrentCamera:ScreenPointToRay(v66.X, v66.Y).Unit.Direction + Vector3.new(0, p46.YTargetOffset, 0)).Unit
    local v67 = CFrame.Position + Unit * ((CFrame.Position - Character).Magnitude * 10)
    local Unit2 = (v67 - Character).Unit
    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.CFrame.LookVector
        end
    end

    if not Character2 or p46:isInFront(v67, Character2, Character) then
        return Unit2
    end

    return Character2
end

function self.hookAimDirection(p48, p49) -- line: 856
    -- upvalues: Players (copy), RunService (copy), TweenService (copy), Workspace (copy), EntityUtil (copy), calculateLookAtAngles (ref)
    local v68 = EntityUtil:getEntity(Players.LocalPlayer)

    if v68 ~= nil then
        v68 = v68:getHandItemInstanceFromCharacter()
    end

    if v68 ~= nil then
        local v69 = v68:WaitForChild("Handle", 1)

        if v69 ~= nil then
            v69:WaitForChild("EffectParticle", 1)
        end
    end

    p48.sprayingSpeedMaid:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 870
        -- upvalues: p48 (copy), p49 (copy), v68 (ref), Players (copy), TweenService (copy), Workspace (copy), calculateLookAtAngles (ref)
        local v70 = not Players.LocalPlayer.Character

        if not v70 then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.Parent
            end

            v70 = Character ~= Workspace
        end

        if v70 then
            return nil
        end

        local Mouse = Players.LocalPlayer:GetMouse()
        local v71 = Vector2.new(Mouse.X, Mouse.Y)
        local Position = Players.LocalPlayer.Character:GetPrimaryPartCFrame().Position
        local _ = Workspace.CurrentCamera.CFrame
        local _ = (Workspace.CurrentCamera:ScreenPointToRay(v71.X, v71.Y).Unit.Direction + Vector3.new(0, p48.YTargetOffset, 0)).Unit
        local v72 = Position + p48:getDirection(p49).Unit * 20
        local v73 = v68

        if v68 ~= nil then
            v73 = v68:WaitForChild("Handle", 1)

            if v73 ~= nil then
                v73 = v73:WaitForChild("EffectParticle", 1)
            end
        end

        if not v73 then
            return
        end

        local Character = Players.LocalPlayer.Character
        local v74 = if Character == nil then Character else Character:FindFirstChild("UpperTorso")
        local v75 = if v74 == nil then v74 else v74:FindFirstChild("Waist")

        if v74 and v75 then
            local v76, v77 = calculateLookAtAngles(Character.PrimaryPart.CFrame, v72)
            local v78 = CFrame.new(0, 0, 0) * CFrame.Angles(v76, -3.141592653589793 + v77, 0)
            local t10 = { v75.C0:ToEulerAnglesXYZ() }

            local function v79(p51, p52) -- line: 925
                return p51 + p52
            end

            if #t10 == 0 then
                error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
            end

            local v80 = t10[1]

            for i = 2, #t10 do
                local v81 = t10[i]
                local _ = i - 1

                v80 += v81
            end

            local t11 = { v78:ToEulerAnglesXYZ() }

            local function v82(p53, p54) -- line: 940
                return p53 + p54
            end

            if #t11 == 0 then
                error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
            end

            local v83 = t11[1]

            for i = 2, #t11 do
                local v84 = t11[i]
                local _ = i - 1

                v83 += v84
            end

            if math.abs(v80 - v83) > 1E-06 and p48.originalWaistC0 then
                TweenService:Create(v75, TweenInfo.new(0.085, Enum.EasingStyle.Linear), {
                    Transform = p48.originalWaistC0 * v78
                }):Play()
            end
        end

        v73.WorldCFrame = CFrame.new(v73.WorldPosition, v72)
    end))
end

function self.enableSprayerMode(p55) -- line: 964
    -- upvalues: Flamework (copy), MobileTouchType (copy), KnitClient2 (copy), Players (copy), RunService (copy), UserInputService (copy), CooldownId (copy), FrostyGunMode (copy)
    KnitClient2.Controllers.ProjectileController:disableTargeting()

    local v86

    p55.sprayerModeMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Frosty-Gun",
        boundFunction = function(_, p57, p58) -- boundFunction | line: 972
            -- upvalues: p55 (copy), v86 (ref), Flamework (copy), RunService (copy), CooldownId (copy), FrostyGunMode (copy)
            if p55.projectileMode == FrostyGunMode.PROJECTILE then
                return nil
            end

            if p57 == Enum.UserInputState.Begin then
                if p58.UserInputType == Enum.UserInputType.Touch then
                    v86 = p58
                end

                local function v88() -- line: 988
                    -- upvalues: p58 (copy), p55 (copy), RunService (copy), FrostyGunMode (copy)
                    if not (p55.stillEnable and p55.stillEnable()) or p55.projectileMode == FrostyGunMode.PROJECTILE or p58.UserInputState == Enum.UserInputState.End or p58.UserInputState == Enum.UserInputState.Cancel then
                        return nil
                    end

                    if p58.UserInputType == Enum.UserInputType.Touch then
                        local n1 = 0

                        p55.mobileConfirmMaid:DoCleaning()
                        RunService:BindToRenderStep("frost-staff-mobile-confirm", 250, function(p59) -- line: 1002
                            -- upvalues: n1 (ref), p55 (copy)
                            n1 += p59

                            if not (n1 >= 0.3) then
                                return
                            end

                            p55.mobileConfirmMaid:DoCleaning()

                            if p55.spraying then
                                return nil
                            end

                            p55:beginSprayHolding()
                        end)
                        p55.mobileConfirmMaid:GiveTask(function() -- line: 1012
                            -- upvalues: RunService (copy)
                            RunService:UnbindFromRenderStep("frost-staff-mobile-confirm")
                        end)

                        return nil
                    end

                    p55:beginSprayHolding()
                end

                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.FROSTY_GUN) then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(CooldownId.FROSTY_GUN, "callback", function() -- line: 1020
                        -- upvalues: v88 (copy)
                        v88()
                    end)

                    return nil
                end

                v88()
            elseif p57 == Enum.UserInputState.End then
                if v86 and p58 ~= v86 then
                    return nil
                end

                v86 = nil
                p55:cleanUp()
            end

            return Enum.ContextActionResult.Pass
        end,
        mobile = {
            touchType = MobileTouchType.TouchBeginEnd
        },
        priority = Enum.ContextActionPriority.Medium.Value
    })
    p55.sprayerModeMaid:GiveTask(UserInputService.TouchMoved:Connect(function(p60, _) -- line: 1041
        -- upvalues: p55 (copy), v86 (ref), Players (copy)
        if p60 ~= v86 then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildWhichIsA("Humanoid")

            if Character ~= nil then
                Character = Character.MoveDirection
            end
        end

        if Character ~= nil and Character ~= Vector3.new() then
            p55.mobileConfirmMaid:DoCleaning()
        end
    end))
end

function self.disableSprayerMode(p62) -- line: 1058
    p62.sprayerModeMaid:DoCleaning()
    p62:cleanUp()
end

function self.swap(p63) -- line: 1062
    -- upvalues: Flamework (copy), AbilityId (copy)
    if not p63:isEnabled() then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.FROSTY_GUN_SWAP)
end

function self.isInFront(_, p65, p66, p67, _) -- line: 1068
    return p66:Dot((p65 - p67).Unit) > 0
end

function self.enableStacksIndicator(p69) -- line: 1081
    for v89 in p69.victimMap do
        p69:createSign(v89)
    end
end

function self.clearIndicators(p70) -- line: 1091
    for v90 in p70.victimMap do
        p70:removeSign(v90)
    end
end

function self.maxChargeEffect(_) -- line: 1100
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), default (copy), ReplicatedStorage (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
    local v91 = EntityUtil:getLocalPlayerEntity()

    if v91 ~= nil then
        v91 = v91:getHandItemInstanceFromCharacter()

        if v91 ~= nil then
            v91 = v91:WaitForChild("Handle", 3)
        end
    end

    if v91 then
        local v92 = v91:WaitForChild("EffectParticle", 1)

        if if v92 == nil then v92 else v92:IsA("Attachment") then
            AudioManager:playAudio(GameSound.JUGG_BARB_COOLDOWN_COMPLETE, {
                volumeMultiplier = 1.3,
                playbackSpeedMultiplier = 1.25,
                category = AudioCategory.COSMETICS
            })

            local clone = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

            clone.Pulse.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
            })
            clone.Pulse.Orientation = Enum.ParticleOrientation.FacingCamera
            clone.Position = v92.WorldCFrame.Position
            clone.CanQuery = false

            if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
                local v93 = KnitClient.Controllers.ViewmodelController:getFirstPersonHandItem()

                clone.Parent = if v93 ~= nil then v93:FindFirstChild("Handle") else v93

                local Keypoints = clone.Pulse.Size.Keypoints

                local function v94(p72) -- line: 1144
                    return NumberSequenceKeypoint.new(p72.Time, p72.Value / 4)
                end

                local v96 = table.create(#Keypoints)

                for v97, v98 in Keypoints do
                    local _ = v97 - 1

                    v96[v97] = v94(v98)
                end

                clone.Pulse.Size = NumberSequence.new(v96)
            else
                clone.Parent = v91
            end

            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 1
            })

            return
        end

        default.Warn("[FrostyGunController] EffectParticle attachment was unavailable for the equipped Frosty Gun.")
    end

    return nil
end

function self.createSign(p73, p74) -- line: 1162
    -- upvalues: src2 (copy), FrostyStaffUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy), FrostedCircleProgressBar (copy)
    p73:removeSign(p74)

    if not p74:FindFirstChild("Head") then
        return nil
    end

    local v99 = StatusEffectUtil:getActive(p74, StatusEffectType.COLD)

    if not v99 then
        return nil
    end

    local v100 = v99.stacks * 100 / FrostyStaffUtil.MAX_COLD_STACK

    return (src2.mount(src2.createFragment({
        FrostStackSign = src2.createElement("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(0, -2, 0),
            ResetOnSpawn = false,
            MaxDistance = 300,
            AlwaysOnTop = true,
            Adornee = p74.Head,
            Size = UDim2.fromScale(2, 2)
        }, {
            src2.createElement(FrostedCircleProgressBar, {
                progress = v100,
                color = Color3.fromRGB(3, 255, 255),
                entityInstance = p74
            })
        })
    }), p74))
end

function self.removeSign(_, p76) -- line: 1190
    local FrostStackSign = p76:FindFirstChild("FrostStackSign")

    if FrostStackSign ~= nil then
        FrostStackSign:Destroy()
    end
end

function self.canSpray(p77) -- line: 1196
    -- upvalues: FrostyGunMode (copy)
    if p77.projectileMode ~= FrostyGunMode.PROJECTILE and p77:isEnabled() then
        return not p77.spraying
    end

    return false
end

function calculateLookAtAngles(p78, p79) -- line: 1211
    local v101 = p79 - p78.Position
    local v103 = -(math.atan(v101.Z / v101.X) + (if v101.X > 0 then 3.141592653589793 else 0)) + 1.5707963267948966
    local Position = p78.Position
    local v104 = (v103 - select(2, (p78 - Position):ToEulerAnglesYXZ()) + 1.5707963267948966) % 6.283185307179586 - 1.5707963267948966

    if math.abs(v104) > 1.7278759594743864 then
        return 0, 3.141592653589793
    end

    local v105 = math.clamp(v104, -1.288052987971815, 1.288052987971815) + 3.141592653589793
    local v108 = math.sqrt(math.pow(v101.X, 2) + math.pow(v101.Z, 2))

    return math.clamp(math.atan(v101.Y / v108) - (p78 - p78.Position):ToEulerAnglesYXZ(), -0.3141592653589793, 0.3141592653589793), v105
end

KnitClient.CreateController(self.new())

return nil
