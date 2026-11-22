-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, GameQueryUtil, MobileTouchType = out.AudioCategory, out.DeviceUtil, out.GameQueryUtil, out.MobileTouchType
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, HttpService, Players, RunService = services.CollectionService, services.HttpService, services.Players, services.RunService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "combat-constant")
local CombatConstant, SwordsConstants = v1.CombatConstant, v1.SwordsConstants
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local BaseWeaponBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "base-weapon", "base-weapon-balance").BaseWeaponBalance
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local IdUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "id-util").IdUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 47
        return "SwordController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 53
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 57
    -- upvalues: Maid (copy), HandKnitController (copy), IdUtil (copy)
    HandKnitController.constructor(p1)
    p1.Name = "SwordController"
    p1.maid = Maid.new()
    p1.lastAttack = 0
    p1.lastSwing = 0
    p1.disableSwingState = false
    p1.holdAutoSwingMaid = Maid.new()
    p1.holdAutoSwingDisabled = false
    p1.swordActionIdHandler = IdUtil.IncrementingId.new(0, 65535, true)
    p1.activeSwordActionId = p1.swordActionIdHandler:getCurrId()
    p1.swingCounter = 0
    p1.lastChargedAttackTimeMap = {}
end

function self.KnitStart(p2) -- line: 71
    -- upvalues: SyncEventPriority (copy), UserInputService (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), SwordsConstants (copy), getItemMeta (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.NORMAL - 1):connect(function(p3) -- line: 74
        -- upvalues: p2 (copy), Workspace (copy), SwordsConstants (copy), getItemMeta (copy)
        if p3:isCancelled() then
            return nil
        end

        local v4 = getItemMeta(p3.swordType)
        local sword = getItemMeta(p3.swordType).sword
        local attackSpeed = p3.attackSpeed
        local v5 = Workspace:GetServerTimeNow() - p2.lastAttack

        if not (v5 < attackSpeed) then
            return
        end

        local v6 = (attackSpeed - v5) * 1.01
        local v8 = v6 < math.min(attackSpeed * SwordsConstants.swordSwingBufferMultiplier, 0.2)
        local v9 = not sword.respectAttackSpeedForEffects and not sword.applyCooldownOnMiss and sword.skipSwingEffects ~= true

        if v9 then
            local config = p3.config

            if config ~= nil then
                config = config.respectAttackSpeedOverride
            end

            v9 = not config
        end

        if v9 then
            local chargedAttack = p3.chargedAttack

            if chargedAttack ~= nil then
                chargedAttack = chargedAttack.chargeRatio
            end

            if chargedAttack == nil then
                chargedAttack = 0
            end

            local v10 = chargedAttack >= 1
            local config = p3.config

            if config ~= nil then
                config = config.itemSkin
            end

            p2:playSwordEffect(v4, v10, {
                itemSkin = config
            })
        end

        if v8 then
            p3:bufferAttack(v6)
        end

        p3:setCancelled(true)
    end)
    UserInputService.GamepadDisconnected:Connect(function() -- line: 123
        -- upvalues: p2 (copy)
        print("[Sword-Gamepad] Disconnected")
        p2:stopHoldAutoSwing()
    end)
end

function self.isRelevantItem(_, p5) -- line: 128
    -- upvalues: getItemMeta (copy)
    return getItemMeta(p5.itemType).sword ~= nil
end

function self.bufferMobileAttack(p6, p7) -- line: 132
    p6.bufferedMobileAttack = p7
end

function self.mobileSwingPressed(p8, p9) -- line: 135
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy)
    local v11 = p9 ~= nil and p9

    if p8.disableSwingState or p8.holdAutoSwingDisabled then
        return nil
    end

    local IsCasting = Players.LocalPlayer:GetAttribute("IsCasting")

    if IsCasting ~= 0 and IsCasting == IsCasting and IsCasting ~= "" and IsCasting then
        return nil
    end

    if v11 then
        ClientSyncEvents.SwordSwingDown:fire()
    end

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 or KnitClient.Controllers.MobileShiftLockController:isEnabled() then
        p8:swingSwordAtViewportPoint(Workspace.CurrentCamera.ViewportSize / 2)
    else
        p8:swingSwordAtMouse()
    end
end

function self.canSee(_, p11) -- line: 159
    -- upvalues: GameQueryUtil (copy), CollectionService (copy), Players (copy)
    local Character = Players.LocalPlayer.Character

    if not Character or not p11 then
        return false
    end

    local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("BodyHeightScale")
    end

    if Humanoid ~= nil then
        Humanoid = Humanoid.Value
    end

    if Humanoid == nil then
        Humanoid = 1
    end

    local v12 = 5 * Humanoid

    local function getBottomPosition(p12) -- line: 181
        if not p12.PrimaryPart then
            return nil
        end

        local Humanoid = p12:FindFirstChildWhichIsA("Humanoid")
        local v13 = if Humanoid then Humanoid.HipHeight else 0

        return p12.PrimaryPart.Position + Vector3.new(0, -1 * (v13 + p12.PrimaryPart.Size.Y / 2), 0)
    end

    local v15

    if Character.PrimaryPart then
        local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
        local v16 = if Humanoid then Humanoid.HipHeight else 0

        v15 = Character.PrimaryPart.Position + Vector3.new(0, -1 * (v16 + Character.PrimaryPart.Size.Y / 2), 0)
    end

    local v18 = p11:getInstance()
    local v19

    if v18.PrimaryPart then
        local Humanoid = v18:FindFirstChildWhichIsA("Humanoid")
        local v20 = if Humanoid then Humanoid.HipHeight else 0

        v19 = v18.PrimaryPart.Position + Vector3.new(0, -1 * (v20 + v18.PrimaryPart.Size.Y / 2), 0)
    end

    if not (v15 and v19) then
        return false
    end

    local v22 = v15 + Vector3.new(0, v12, 0)
    local v23 = v19 + Vector3.new(0, v12, 0)

    local function isRayBlocked(p13, p14, p15) -- line: 203
        -- upvalues: GameQueryUtil (copy)
        local v24 = RaycastParams.new()

        v24.FilterDescendantsInstances = p15
        v24.FilterType = Enum.RaycastFilterType.Blacklist

        return GameQueryUtil:raycast(p13, p14 - p13, v24) ~= nil
    end

    local function isLineSegmentBlocked(p16, p17, p18) -- line: 214
        -- upvalues: GameQueryUtil (copy)
        local v25 = RaycastParams.new()

        v25.FilterDescendantsInstances = p18
        v25.FilterType = Enum.RaycastFilterType.Blacklist

        local v26 = GameQueryUtil:raycast(p16, p17 - p16, v25) ~= nil

        if not v26 then
            local v27 = RaycastParams.new()

            v27.FilterDescendantsInstances = p18
            v27.FilterType = Enum.RaycastFilterType.Blacklist
            v26 = GameQueryUtil:raycast(p17, p16 - p17, v27) ~= nil
        end

        return v26
    end

    local t5 = {
        Character,
        p11:getInstance()
    }
    local v28 = #t5
    local DontBlockSwordRaycast = CollectionService:GetTagged("DontBlockSwordRaycast")

    table.move(DontBlockSwordRaycast, 1, #DontBlockSwordRaycast, v28 + 1, t5)

    local v29 = RaycastParams.new()

    v29.FilterDescendantsInstances = t5
    v29.FilterType = Enum.RaycastFilterType.Blacklist

    local v30 = GameQueryUtil:raycast(v15, v19 - v15, v29) ~= nil

    if not v30 then
        local v31 = RaycastParams.new()

        v31.FilterDescendantsInstances = t5
        v31.FilterType = Enum.RaycastFilterType.Blacklist
        v30 = GameQueryUtil:raycast(v19, v15 - v19, v31) ~= nil
    end

    local v32 = not v30

    if v32 then
        return v32
    end

    local v33 = RaycastParams.new()

    v33.FilterDescendantsInstances = t5
    v33.FilterType = Enum.RaycastFilterType.Blacklist

    local v34 = GameQueryUtil:raycast(v22, v23 - v22, v33) ~= nil

    if not v34 then
        local v35 = RaycastParams.new()

        v35.FilterDescendantsInstances = t5
        v35.FilterType = Enum.RaycastFilterType.Blacklist
        v34 = GameQueryUtil:raycast(v23, v22 - v23, v35) ~= nil
    end

    local v36 = not v34

    if v36 then
        return v36
    end

    local v37 = (v15 + v22) / 2
    local v38 = (v19 + v23) / 2
    local v39 = RaycastParams.new()

    v39.FilterDescendantsInstances = t5
    v39.FilterType = Enum.RaycastFilterType.Blacklist

    local v40 = GameQueryUtil:raycast(v37, v38 - v37, v39) ~= nil

    if not v40 then
        local v41 = RaycastParams.new()

        v41.FilterDescendantsInstances = t5
        v41.FilterType = Enum.RaycastFilterType.Blacklist
        v40 = GameQueryUtil:raycast(v38, v37 - v38, v41) ~= nil
    end

    return not v40
end

function self.attackEntity(p19, p20, p21, p22, p23) -- line: 225
    -- upvalues: Flamework (copy), Maid (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), CombatConstant (copy), CooldownId (copy), getItemMeta (copy), default (copy)
    if p19.disableSwingState or p19:getRemainingCastingTime() > 0 then
        return false
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character or not Workspace.CurrentCamera then
        return false
    end

    local v42 = p19:getHandItem()

    if v42 ~= nil then
        v42 = v42.tool
    end

    if not v42 then
        return false
    end

    local v43 = getItemMeta(v42.Name)
    local weaponMetaClone = ClientSyncEvents.BeforeSwordSwing:fire(v42.Name, v43).weaponMetaClone

    if weaponMetaClone ~= nil then
        weaponMetaClone = weaponMetaClone.sword
    end

    local ItemSkin = v42:GetAttribute("ItemSkin")

    if ItemSkin == "" then
        ItemSkin = nil
    end

    if not weaponMetaClone then
        return false
    end

    if p20 then
        local v44 = p20:getInstance()

        if not (v44.Parent and v44.PrimaryPart) then
            return false
        end

        local Magnitude = (Players.LocalPlayer.Character.PrimaryPart.Position - v44.PrimaryPart.Position).Magnitude
        local attackRange = weaponMetaClone.attackRange

        if (if attackRange ~= 0 and attackRange == attackRange and attackRange then weaponMetaClone.attackRange else CombatConstant.RAYCAST_SWORD_CHARACTER_DISTANCE) + 2 <= Magnitude then
            return false
        end
    end

    local v45 = weaponMetaClone.chargedAttack and (if p22 == nil then p22 else p22.chargeTime)
    local n1 = 0

    if v45 == 0 then
    elseif v45 == v45 and v45 then
        local maxChargeTime = ClientSyncEvents.SwordChargeTimeModifierCheck:fire(weaponMetaClone.chargedAttack.maxChargeTimeSec, weaponMetaClone.chargedAttack.minChargeTimeSec).maxChargeTime

        n1 = math.clamp(p22.chargeTime / maxChargeTime, 0, 1)
    end

    local v47 = ClientSyncEvents.SwordSwing:fire(p20, v42.Name, weaponMetaClone.attackSpeed, if n1 ~= 0 and n1 == n1 and n1 then {
        chargeRatio = n1
    } else nil, {
        itemSkin = ItemSkin
    })

    if v47.bufferTime ~= nil then
        local v48 = true

        p19.maid:GiveTask(function() -- line: 297
            -- upvalues: v48 (ref)
            v48 = false
        end)
        task.delay(v47.bufferTime, function() -- line: 300
            -- upvalues: p19 (copy), p20 (copy), p21 (copy), v47 (copy), v48 (ref)
            if not v48 then
                return nil
            end

            if p20 then
                local config = v47.config

                if config ~= nil then
                    config = config.respectAttackSpeedOverride
                end

                local v49 = config == true

                if p19:attackEntity(p20, p21, nil, {
                    playAnimation = v49,
                    playSound = v49
                }) then
                    return nil
                end
            end

            p19:swingSwordInRegion()
        end)
    end

    if v47:isCancelled() or ClientSyncEvents.PerformCombat:fire():isCancelled() then
        return false
    end

    local sword = v43.sword

    if sword ~= nil then
        sword = sword.skipSwingEffects
    end

    if not sword then
        local v50 = n1 >= 1
        local t7 = {
            playAnimation = if p23 == nil then p23 else p23.playAnimation
        }

        t7.playSound = if p23 == nil then p23 else p23.playSound
        t7.itemSkin = ItemSkin
        p19:playSwordEffect(v43, v50, t7)
    end

    if weaponMetaClone.cooldown ~= nil then
        if p19.cooldownMaid ~= nil then
            p19.cooldownMaid:DoCleaning()
        end

        p19.cooldownMaid = Maid.new()
        p19.cooldownMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.SWORD))
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.SWORD, getItemMeta(v42.Name).sword.attackSpeed, weaponMetaClone.cooldown)
        p19.cooldownMaid:GiveTask(function() -- line: 356
            -- upvalues: Flamework (copy), CooldownId (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):removeCooldown(CooldownId.SWORD)
        end)
    end

    if n1 == 1 then
        p19.lastChargedAttackTimeMap[v42.Name] = Workspace:GetServerTimeNow()
    end

    if p20 then
        p19.lastAttack = Workspace:GetServerTimeNow()
        p19:sendServerRequest(p20, n1, {
            rayDirection = p21
        })
    else
        if weaponMetaClone.applyCooldownOnMiss == true then
            p19.lastAttack = Workspace:GetServerTimeNow()
        end

        local multiHitCheckDurationSec = weaponMetaClone.multiHitCheckDurationSec

        if multiHitCheckDurationSec == 0 or multiHitCheckDurationSec ~= multiHitCheckDurationSec or not multiHitCheckDurationSec then
            default.Client:Get("SwordSwingMiss"):SendToServer({
                weapon = v42,
                chargeRatio = n1
            })
        end
    end

    return true
end

function self.playSwordEffect(p24, p25, p26, p27) -- line: 387
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), getItemSkinMeta (copy), getItemMeta (copy), GameSound (copy)
    local sword = p25.sword

    if sword ~= nil then
        sword = sword.swingAnimations
    end

    if sword == nil then
        sword = { AnimationType.SWORD_SWING }
    end

    local v51 = sword
    local sword2 = p25.sword

    if sword2 ~= nil then
        sword2 = sword2.firstPersonSwingAnimations
    end

    if sword2 == nil then
        sword2 = { AnimationType.FP_SWING_SWORD }
    end

    local v52 = sword2
    local sword3 = p25.sword

    if sword3 ~= nil then
        sword3 = sword3.swingSounds
    end

    if sword3 == nil then
        sword3 = {
            GameSound.SWORD_SWING_1,
            GameSound.SWORD_SWING_2
        }
    end

    local v53 = sword3

    if if p27 == nil then p27 else p27.itemSkin then
        local v54 = getItemSkinMeta(p27.itemSkin)

        if v54 ~= nil then
            v54 = v54.sword

            if v54 ~= nil then
                v54 = v54.swingSounds
            end
        end

        if v54 then
            v53 = v54
        end
    end

    if p26 then
        v51 = { AnimationType.NEW_SWORD_SWING }
        v52 = { AnimationType.NEW_SWORD_SWING_FP }
    end

    local sword4 = p25.sword

    if sword4 ~= nil then
        sword4 = sword4.chargedAttack
    end

    if sword4 then
        if p26 and sword4.chargedSwingAnimations then
            v51 = sword4.chargedSwingAnimations
        end

        if p26 and sword4.firstPersonChargedSwingAnimations then
            v52 = sword4.firstPersonChargedSwingAnimations
        end

        if p26 and sword4.chargedSwingSounds then
            v53 = sword4.chargedSwingSounds
        end
    end

    local function v55(_) -- line: 455
        -- upvalues: p24 (copy), p25 (copy), p27 (copy), v51 (ref), v52 (ref), v53 (ref), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), GameAnimationUtil (copy)
        local sword = p25.sword

        if sword ~= nil then
            sword = sword.randomizeSwingAnimations
        end

        if sword == nil then
            sword = false
        end

        local _ = v51[1]
        local v56

        if sword then
            v56 = RandomUtil.fromList(unpack(v51))
        else
            local v58 = v51

            v56 = v58[math.min(p24.swingCounter, #v51 - 1) + 1]
        end

        local sword2 = p25.sword

        if sword2 ~= nil then
            sword2 = sword2.swingAnimations
        end

        if sword2 and #p25.sword.swingAnimations == 0 then
            return nil
        end

        local v60 = p27

        if p27 ~= nil then
            v60 = p27.playAnimation
        end

        if v60 ~= false then
            local thirdPersonSwingTrack = p24.thirdPersonSwingTrack

            if thirdPersonSwingTrack ~= nil then
                thirdPersonSwingTrack:Stop(0)
            end

            local t8 = {
                fadeSamePriorityTracks = false
            }
            local v61 = p27

            if p27 ~= nil then
                v61 = p27.character
            end

            local v62 = if v61 then GameAnimationUtil:playAnimation(p27.character, v56, t8) else GameAnimationUtil:playAnimation(Players.LocalPlayer, v56, t8)

            p24.thirdPersonSwingTrack = v62

            if v62 ~= nil then
                v62.Stopped:Once(function() -- line: 504
                    -- upvalues: v62 (copy), p24 (copy)
                    if p24.thirdPersonSwingTrack == v62 then
                        p24.thirdPersonSwingTrack = nil
                    end
                end)
            end
        end

        if KnitClient.Controllers.ViewmodelController:isVisible() then
            local _ = v52[1]
            local v63

            if sword then
                v63 = RandomUtil.fromList(unpack(v52))
            else
                local v65 = v52

                v63 = v65[math.min(p24.swingCounter, #v52 - 1) + 1]
            end

            local v67 = p27

            if p27 ~= nil then
                v67 = p27.playAnimation
            end

            if v67 ~= false then
                KnitClient.Controllers.ViewmodelController:playAnimation(v63)
            end
        end

        if p24.swingCounter + 1 < #v51 then
            p24.swingCounter += 1
        else
            p24.swingCounter = 0
        end

        local v68 = #v53 ~= 0

        if v68 then
            local v69 = p27

            if p27 ~= nil then
                v69 = p27.playSound
            end

            v68 = v69 ~= false
        end

        if not v68 then
            return
        end

        AudioManager:playAudio(RandomUtil.fromList(unpack(v53)), {
            category = AudioCategory.GAMEPLAY
        })
    end

    local v71 = p24:getHandItem()

    if v71 ~= nil then
        v71 = v71.tool
    end

    if not v71 then
        return nil
    end

    local chargedAttack = getItemMeta(v71.Name).sword.chargedAttack

    if chargedAttack ~= nil then
        chargedAttack = chargedAttack.ignoreEffectsOnFullyCharged
    end

    if chargedAttack == true and p26 then
        return nil
    end

    v55(v71)
end

function self.swingSwordAtViewportPoint(p29, p30) -- line: 572
    -- upvalues: Players (copy), Workspace (copy), CombatConstant (copy), EntityUtil (copy), getItemMeta (copy)
    if p29:isClickingTooFast() then
        return nil
    end

    local v72 = p29:getHandItem()

    if not v72 then
        return nil
    end

    local v73 = EntityUtil:getEntity(Players.LocalPlayer)

    if not v73 then
        return nil
    end

    local sword = getItemMeta(v72.itemType).sword
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v74 = Workspace.CurrentCamera:ViewportPointToRay(p30.X, p30.Y)
    local v75 = RaycastParams.new()

    v75.FilterDescendantsInstances = { Players.LocalPlayer.Character }
    v75.FilterType = Enum.RaycastFilterType.Exclude

    local v76 = Workspace:Raycast(v74.Origin, v74.Direction * 200, v75)

    if if v76 == nil then v76 else v76.Instance then
        local Magnitude = (Players.LocalPlayer.Character.PrimaryPart.Position - v76.Instance.Position).Magnitude
        local v77 = sword and sword.attackRange

        if Magnitude <= (if v77 ~= 0 and v77 == v77 and v77 then sword.attackRange else CombatConstant.RAYCAST_SWORD_CHARACTER_DISTANCE) then
            local v78 = EntityUtil:getEntity(v76.Instance)

            if v78 and v73:canAttack(v78) and p29:canSee(v78) then
                p29:attackEntity(v78, v74.Direction)

                return nil
            end
        end
    end

    p29:swingSwordInRegion()
end

function self.swingSwordAtMouse(p31, p32) -- line: 621
    -- upvalues: Players (copy), Workspace (copy), CombatConstant (copy), EntityUtil (copy), getItemMeta (copy)
    if p31:isClickingTooFast() then
        return nil
    end

    local v79 = p31:getHandItem()

    if not v79 then
        return nil
    end

    local v80 = EntityUtil:getEntity(Players.LocalPlayer)

    if not v80 then
        return nil
    end

    local sword = getItemMeta(v79.itemType).sword
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v81 = RaycastParams.new()

    v81.FilterDescendantsInstances = { Players.LocalPlayer.Character }
    v81.FilterType = Enum.RaycastFilterType.Blacklist

    local Mouse = Players.LocalPlayer:GetMouse()
    local Direction = Mouse.UnitRay.Direction
    local v82 = Workspace:Raycast(Mouse.UnitRay.Origin, Direction * 200, v81)

    if if v82 == nil then v82 else v82.Instance then
        local Magnitude = (Players.LocalPlayer.Character.PrimaryPart.Position - v82.Instance.Position).Magnitude
        local v83 = sword and sword.attackRange
        local v84 = if v83 ~= 0 and v83 == v83 and v83 then sword.attackRange else CombatConstant.RAYCAST_SWORD_CHARACTER_DISTANCE
        local v85, t9

        if Magnitude <= v84 then
            v85 = EntityUtil:getEntity(v82.Instance)

            if v85 and v80:canAttack(v85) and p31:canSee(v85) then
                if p32 ~= 0 and p32 == p32 and p32 then
                    t9 = {
                        chargeTime = p32
                    }
                end

                p31:attackEntity(v85, Direction, t9)

                return nil
            end
        end
    end

    p31:swingSwordInRegion(p32)
end

function self.swingSwordInRegion(p33, p34) -- line: 671
    -- upvalues: DeviceUtil (copy), Workspace (copy), ClientSyncEvents (copy), BLOCK_SIZE (copy), CombatConstant (copy), EntityUtil (copy), getItemMeta (copy)
    if not EntityUtil:getLocalPlayerEntity() then
        return nil
    end

    local v86 = p33:getHandItem()

    if v86 ~= nil then
        v86 = v86.tool
    end

    if not v86 then
        return nil
    end

    local sword = getItemMeta(v86.Name).sword
    local v87 = 3.8 * BLOCK_SIZE
    local attackRange = sword.attackRange

    if attackRange ~= 0 and attackRange == attackRange and attackRange then
        v87 = sword.attackRange
    elseif DeviceUtil.isMobileControls() then
        v87 = CombatConstant.REGION_SWORD_CHARACTER_DISTANCE
    end

    local multiHitCheckDurationSec = sword.multiHitCheckDurationSec

    if multiHitCheckDurationSec == nil then
        multiHitCheckDurationSec = 0
    end

    local v88 = p33:getTargetInRegion(v87, p34)

    if not p33:attackEntity(v88, nil, if p34 ~= 0 and p34 == p34 and p34 then {
        chargeTime = p34
    } else nil) or v88 or multiHitCheckDurationSec == 0 then
        return nil
    end

    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v90 = math.ceil(multiHitCheckDurationSec / 0.1)
    local n2 = 0
    local v91 = false
    local v92, v93

    while true do
        if v91 then
            n2 += 1
        else
            v91 = true
        end

        if n2 < v90 then
            task.wait((math.min(0.1, multiHitCheckDurationSec)))
            multiHitCheckDurationSec -= 0.1
            v92 = p33:getTargetInRegion(v87, p34)

            local v94 = sword.chargedAttack and p34

            v93 = if v94 == 0 then 0 elseif v94 == v94 and v94 then math.clamp(p34 / ClientSyncEvents.SwordChargeTimeModifierCheck:fire(sword.chargedAttack.maxChargeTimeSec, sword.chargedAttack.minChargeTimeSec).maxChargeTime, 0, 1) else 0

            if v92 then
                break
            end

            continue
        end

        return
    end

    p33:sendServerRequest(v92, v93, {
        swingStartTime = ServerTimeNow
    })
end

function self.onEnable(p35, p36) -- line: 744
    -- upvalues: Flamework (copy), MobileTouchType (copy), KnitClient (copy), HttpService (copy), Players (copy), RunService (copy), UserInputService (copy), ClientSyncEvents (copy), GameAnimationUtil (copy), BaseWeaponBalance (copy), getItemMeta (copy)
    local v96 = getItemMeta(p36.itemType)
    local sword = v96.sword

    if sword ~= nil then
        sword = sword.idleAnimation
    end

    if sword ~= 0 and sword == sword and sword then
        local sword2 = sword

        p35:setupYield(function() -- line: 752
            -- upvalues: sword2 (copy), Players (copy), GameAnimationUtil (copy)
            local v97 = GameAnimationUtil:playAnimation(Players.LocalPlayer, sword2, {
                looped = true
            })

            return function() -- line: 756
                -- upvalues: v97 (copy)
                if v97 ~= nil then
                    v97:Stop()
                end

                if v97 ~= nil then
                    v97:Destroy()
                end
            end
        end)
    end

    if UserInputService.TouchEnabled then
        p35.maid:GiveTask(ClientSyncEvents.MobileSwordButtonPressed:connect(function(p37) -- line: 769
            -- upvalues: p35 (copy), v96 (copy)
            if p37.state == "up" then
                local sword = v96.sword

                if sword ~= nil then
                    sword = sword.chargedAttack
                end

                local v98 = sword == nil

                if v98 then
                    local sword = v96.sword

                    if sword ~= nil then
                        sword = sword.daoDash
                    end

                    v98 = not sword
                end

                if v98 then
                    p35:mobileSwingPressed()
                end
            end
        end))
    end

    local v99 = "swing-sword-" .. HttpService:GenerateGUID(false)
    local v103 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = v99,
        boundFunction = function(_, p39, p40) -- boundFunction | line: 795
            -- upvalues: p35 (copy), v96 (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), BaseWeaponBalance (copy)
            if p39 == Enum.UserInputState.Begin then
                local v101 = p35.swordActionIdHandler:getNextId()

                p35.activeSwordActionId = v101
                p35.holdAutoSwingMaid:DoCleaning()

                if p35.disableSwingState then
                    return nil
                end

                local IsCasting = Players.LocalPlayer:GetAttribute("IsCasting")

                if IsCasting ~= 0 and IsCasting == IsCasting and IsCasting ~= "" and IsCasting then
                    return nil
                end

                local sword = v96.sword

                if sword ~= nil then
                    sword = sword.chargedAttack
                end

                if sword == nil then
                    p35:swingSwordAtMouse()

                    local sword2

                    if p40.UserInputType == Enum.UserInputType.Gamepad1 and not p35.holdAutoSwingDisabled then
                        sword2 = v96.sword

                        if sword2 ~= nil then
                            sword2 = sword2.attackSpeed
                        end

                        if sword2 == nil then
                            sword2 = BaseWeaponBalance.SWORD_SWING_COOLDOWN
                        end

                        local v102 = sword2 * 0.5

                        task.delay(v102, function() -- line: 827
                            -- upvalues: v101 (copy), v102 (copy), p35 (copy), RunService (copy)
                            if p35.activeSwordActionId ~= v101 or p35.disableSwingState or p35.holdAutoSwingDisabled then
                                return nil
                            end

                            p35.holdAutoSwingMaid:DoCleaning()

                            local n3 = 0

                            p35.holdAutoSwingMaid:GiveTask(RunService.Heartbeat:Connect(function(p41) -- line: 833
                                -- upvalues: n3 (ref), v102 (copy), p35 (copy)
                                if p35.disableSwingState or p35.holdAutoSwingDisabled then
                                    p35:stopHoldAutoSwing()

                                    return nil
                                end

                                if n3 > v102 then
                                    p35:swingSwordAtMouse()
                                    n3 = 0
                                else
                                    n3 += p41
                                end
                            end))
                            p35:swingSwordAtMouse()
                        end)
                    end
                end

                ClientSyncEvents.SwordSwingDown:fire()
            elseif p39 == Enum.UserInputState.End or p39 == Enum.UserInputState.Cancel then
                ClientSyncEvents.SwordSwingUp:fire()
                p35:stopHoldAutoSwing()
            end

            return Enum.ContextActionResult.Pass
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function(_) -- mobileBoundFunction | line: 860
                -- upvalues: p35 (copy), p36 (copy), KnitClient (copy)
                if KnitClient.Controllers.SwordChargeController:isWeaponCharging(p36.itemType) then
                    return nil
                end

                p35:mobileSwingPressed()
            end
        }
    })

    p35.maid:GiveTask(v103)

    if p35.bufferedMobileAttack then
        local bufferedMobileAttack = p35.bufferedMobileAttack

        p35.bufferedMobileAttack = nil
        p35:setupYield(function() -- line: 873
            -- upvalues: p35 (copy), bufferedMobileAttack (copy)
            p35:mobileSwingPressed(bufferedMobileAttack.UserInputState == Enum.UserInputState.Begin or bufferedMobileAttack.UserInputState == Enum.UserInputState.Change)

            return function() -- line: 875
            end
        end)
    end
end

function self.onDisable(p43) -- line: 879
    p43:stopHoldAutoSwing()
    p43.maid:DoCleaning()
end

function self.toggleSwordSwing(p44, p45) -- line: 883
    p44.disableSwingState = p45

    if p45 then
        p44:stopHoldAutoSwing()
    end
end

function self.getSwordSwingDisabled(p46) -- line: 889
    return p46.disableSwingState
end

function self.isClickingTooFast(p47) -- line: 892
    if tick() - p47.lastSwing < 0.1111111111111111 then
        return true
    end

    p47.lastSwing = tick()

    return false
end

function self.isOnChargeAttackCooldown(p48, p49) -- line: 899
    -- upvalues: getItemMeta (copy)
    local sword = getItemMeta(p49).sword

    if sword ~= nil then
        sword = sword.chargedAttack
    end

    if not sword then
        return false
    end

    if p48:getRemainingCastingTime() > 0 then
        return true
    end

    if sword.attackCooldown == nil then
        return false
    end

    local v105 = p48:getRemainingSwingCooldown(p49) > 0
    local v106 = p48:getRemainingChargeCooldown(p49) > 0

    return v105 or v106
end

function self.getRemainingChargeCooldown(p50, p51) -- line: 921
    -- upvalues: MapUtil (copy), Workspace (copy), getItemMeta (copy)
    local sword = getItemMeta(p51).sword

    if sword ~= nil then
        sword = sword.chargedAttack
    end

    if not sword or sword.attackCooldown == nil then
        return 0
    end

    local v107 = MapUtil.getOrCreate(p50.lastChargedAttackTimeMap, p51, 0)

    if v107 == 0 then
        return 0
    end

    return (math.max(v107 + sword.attackCooldown - Workspace:GetServerTimeNow(), 0))
end

function self.getRemainingCastingTime(_) -- line: 938
    -- upvalues: Players (copy), Workspace (copy)
    local IsCasting = Players.LocalPlayer:GetAttribute("IsCasting")

    if IsCasting == 0 or IsCasting ~= IsCasting or not IsCasting then
        return 0
    end

    if IsCasting == true then
        return 0.3
    end

    local v109 = IsCasting - Workspace:GetServerTimeNow()
    local v110 = if v109 == 0 then v109 elseif v109 == v109 then v109 and v109 > 0 else v109

    if v110 ~= 0 and v110 == v110 and v110 then
        return v109
    end

    return 0
end

function self.getRemainingSwingCooldown(p53, p54) -- line: 956
    -- upvalues: Workspace (copy), getItemMeta (copy)
    local sword = getItemMeta(p54).sword

    if not sword or p53.lastAttack == 0 then
        return 0
    end

    return (math.max(p53.lastAttack + sword.attackSpeed - Workspace:GetServerTimeNow(), 0))
end

function self.getTargetInRegion(p55, p56, _) -- line: 969
    -- upvalues: KnitClient (copy), Players (copy), EntityUtil (copy), MatchState (copy), GameWorldUtil (copy), PlaceUtil (copy)
    if not PlaceUtil.isGameServer() or KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.RUNNING then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local Humanoid = Players.LocalPlayer.Character:FindFirstChild("Humanoid")
    local v112 = if Humanoid then Humanoid.HipHeight else 1.5
    local v113 = EntityUtil:getLocalPlayerEntity()

    if not v113 then
        return nil
    end

    local v114 = Players.LocalPlayer.Character.PrimaryPart.Position + Players.LocalPlayer.Character.PrimaryPart.CFrame.LookVector.Unit * (p56 / 2)
    local v118 = v114 - Vector3.new(p56 / 2, math.max(3, v112), p56 / 2)
    local v122 = Vector3.new(p56 / 2, math.max(3, v112), p56 / 2)
    local v123 = Region3.new(v118, v114 + v122)

    for _, v124 in (GameWorldUtil.getEntitiesWithinBox(v123.CFrame, v123.Size)) do
        local v125 = v124:getInstance()
        local PrimaryPart = v125.PrimaryPart

        if PrimaryPart and v125 ~= Players.LocalPlayer.Character and v113:canAttack(v124) and not (p56 < (PrimaryPart.Position - Players.LocalPlayer.Character.PrimaryPart.Position).Magnitude) and p55:canSee(v124) then
            return v124
        end
    end
end

function self.sendServerRequest(p58, p59, p60, p61) -- line: 1021
    -- upvalues: Players (copy), Workspace (copy), default (copy)
    if p58.disableSwingState then
        return false
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character or not Workspace.CurrentCamera then
        return false
    end

    local v126 = p58:getHandItem()

    if v126 ~= nil then
        v126 = v126.tool
    end

    if not v126 then
        return false
    end

    local CFramePosition = Workspace.CurrentCamera.CFrame.Position
    local Position = p59:getInstance():GetPivot().Position
    local Position2 = Players.LocalPlayer.Character:GetPivot().Position
    local t12 = if if p61 == nil then p61 else p61.rayDirection then {
        cameraPosition = {
            value = CFramePosition
        },
        cursorDirection = {
            value = p61.rayDirection
        }
    } else nil
    local SwordHit = default.Client:Get("SwordHit")
    local t13 = {
        weapon = v126,
        entityInstance = p59:getInstance(),
        validate = {
            raycast = t12,
            targetPosition = {
                value = Position
            },
            selfPosition = {
                value = Position2
            }
        },
        chargedAttack = {
            chargeRatio = p60
        }
    }
    local v127 = if p61 == nil then p61 else p61.swingStartTime

    t13.timeSinceSwingStart = if v127 ~= 0 and v127 == v127 and v127 then Workspace:GetServerTimeNow() - p61.swingStartTime else nil
    SwordHit:SendToServer(t13)
end

function self.enableHoldAutoSwing(p62) -- line: 1084
    p62.holdAutoSwingDisabled = false
end

function self.disableHoldAutoSwing(p63) -- line: 1087
    p63.holdAutoSwingDisabled = true
    p63:stopHoldAutoSwing()
end

function self.stopHoldAutoSwing(p64) -- line: 1091
    p64.activeSwordActionId = -1
    p64.holdAutoSwingMaid:DoCleaning()
end

function self.isHoldAutoSwingDisabled(p65) -- line: 1095
    return p65.holdAutoSwingDisabled
end

return {
    SwordController = KnitClient.CreateController(self.new())
}
