-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioCategory, AudioManager, WatchCharacter = out.AnimationUtil, out.AudioCategory, out.AudioManager, out.WatchCharacter
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "random-util").RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Lighting, Players, ReplicatedStorage = services.CollectionService, services.Lighting, services.Players, services.ReplicatedStorage
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local ViewmodelMode = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "viewmodel", "viewmodel-mode").ViewmodelMode
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "weapons", "gauntlets-util")
local GAUNTLETS_ATTACK_COOLDOWN, GAUNTLETS_ATTACK_INDEX, GAUNTLETS_CHARGE_TIME, GAUNTLETS_COMBO_TOTAL = v1.GAUNTLETS_ATTACK_COOLDOWN, v1.GAUNTLETS_ATTACK_INDEX, v1.GAUNTLETS_CHARGE_TIME, v1.GAUNTLETS_COMBO_TOTAL
local GauntletsUtil = v1.GauntletsUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "GauntletsController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: Maid (copy), HandKnitController (copy), ItemType (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GauntletsController"
    p1.readyTime = -1
    p1.animationMaid = Maid.new()
    p1.leftHandMap = {}
    p1.handsMap = {}
    p1.nonPunchableBlocks = {
        [ItemType.BED] = true,
        [ItemType.FLAG] = true,
        [ItemType.PINATA] = true,
        [ItemType.DAMAGE_BANNER] = true,
        [ItemType.DEFENSE_BANNER] = true,
        [ItemType.HEAL_BANNER] = true,
        [ItemType.FORGE] = true,
        [ItemType.ENCHANT_TABLE] = true,
        [ItemType.VENDING_MACHINE] = true,
        [ItemType.MERCHANT_REGION] = true,
        [ItemType.BEEHIVE] = true,
        [ItemType.PUMPKIN] = true,
        [ItemType.CARROT] = true,
        [ItemType.MELON] = true,
        [ItemType.BREWING_CAULDRON] = true,
        [ItemType.ALTAR_BLOCK_ONE] = true,
        [ItemType.ALTAR_BLOCK_TWO] = true,
        [ItemType.ALTAR_BLOCK_THREE] = true
    }
end

function self.KnitStart(p2) -- line: 84
    -- upvalues: AnimationUtil (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), Linear (copy), Players (copy), Workspace (copy), default (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), EntityUtil (copy), GAUNTLETS_ATTACK_COOLDOWN (copy), GAUNTLETS_CHARGE_TIME (copy), GAUNTLETS_COMBO_TOTAL (copy), GauntletsUtil (copy), ItemType (copy), default2 (copy), SharedSyncEvents (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.GAUNTLETS_JAB,
            AnimationType.GAUNTLETS_CROSS,
            AnimationType.GAUNTLETS_HOOK,
            AnimationType.GAUNTLETS_UPPERCUT,
            AnimationType.GAUNTLETS_SUPER_PUNCH,
            AnimationType.GAUNTLETS_CHARGE_SUPER_PUNCH,
            AnimationType.GAUNTLETS_IDLE,
            AnimationType.GAUNTLETS_JAB_1ST,
            AnimationType.GAUNTLETS_CROSS_1ST,
            AnimationType.GAUNTLETS_HOOK_1ST,
            AnimationType.GAUNTLETS_UPPERCUT_1ST,
            AnimationType.GAUNTLETS_SUPER_PUNCH_1ST,
            AnimationType.GAUNTLETS_CHARGE_SUPER_PUNCH_1ST,
            AnimationType.GAUNTLETS_IDLE_1ST
        },
        sounds = {
            GameSound.GAUNTLETS_JAB_IMPACT_1,
            GameSound.GAUNTLETS_JAB_IMPACT_2,
            GameSound.GAUNTLETS_JAB_IMPACT_3,
            GameSound.GAUNTLETS_JAB_IMPACT_4,
            GameSound.GAUNTLETS_CROSS_IMPACT_1,
            GameSound.GAUNTLETS_CROSS_IMPACT_2,
            GameSound.GAUNTLETS_CROSS_IMPACT_3,
            GameSound.GAUNTLETS_CROSS_IMPACT_4,
            GameSound.GAUNTLETS_HOOK_IMPACT_1,
            GameSound.GAUNTLETS_HOOK_IMPACT_2,
            GameSound.GAUNTLETS_HOOK_IMPACT_3,
            GameSound.GAUNTLETS_HOOK_IMPACT_4,
            GameSound.GAUNTLETS_UPPERCUT_IMPACT_1,
            GameSound.GAUNTLETS_UPPERCUT_IMPACT_2,
            GameSound.GAUNTLETS_UPPERCUT_IMPACT_3,
            GameSound.GAUNTLETS_UPPERCUT_IMPACT_4,
            GameSound.GAUNTLETS_JAB_SWING_1,
            GameSound.GAUNTLETS_JAB_SWING_2,
            GameSound.GAUNTLETS_JAB_SWING_3,
            GameSound.GAUNTLETS_JAB_SWING_4,
            GameSound.GAUNTLETS_CROSS_SWING_1,
            GameSound.GAUNTLETS_CROSS_SWING_2,
            GameSound.GAUNTLETS_CROSS_SWING_3,
            GameSound.GAUNTLETS_CROSS_SWING_4,
            GameSound.GAUNTLETS_HOOK_SWING_1,
            GameSound.GAUNTLETS_HOOK_SWING_2,
            GameSound.GAUNTLETS_HOOK_SWING_3,
            GameSound.GAUNTLETS_HOOK_SWING_4,
            GameSound.GAUNTLETS_UPPERCUT_SWING_1,
            GameSound.GAUNTLETS_UPPERCUT_SWING_2,
            GameSound.GAUNTLETS_UPPERCUT_SWING_3,
            GameSound.GAUNTLETS_UPPERCUT_SWING_4,
            GameSound.GAUNTLETS_CHARGE_PUNCH_IMPACT,
            GameSound.GAUNTLETS_CHARGE_PUNCH_SWING,
            GameSound.GAUNTLETS_CHARGE_PUNCH_CHARGE,
            GameSound.GAUNTLETS_CHARGING_LOOP,
            GameSound.GAUNTLETS_COMBO_ACTIVATE
        }
    })
    WatchCharacter(function(p3, _, p5) -- line: 91
        -- upvalues: p2 (copy), GAUNTLETS_COMBO_TOTAL (copy)
        local function v4() -- line: 92
            -- upvalues: p3 (copy), p2 (copy), GAUNTLETS_COMBO_TOTAL (copy)
            local Attribute = p3:GetAttribute(GAUNTLETS_COMBO_TOTAL)

            if Attribute ~= 0 and Attribute == Attribute then
                Attribute = Attribute and Attribute >= 10
            end

            if Attribute ~= 0 and Attribute == Attribute and Attribute then
                p2:enableComboParticles(p3, true)
            else
                p2:enableComboParticles(p3, false)
            end
        end

        p5:GiveTask(p3:GetAttributeChangedSignal(GAUNTLETS_COMBO_TOTAL):Connect(function() -- line: 104
            -- upvalues: v4 (copy)
            v4()
        end))
        p5:GiveTask(function() -- line: 107
            -- upvalues: p3 (copy), p2 (copy)
            return p2:enableComboParticles(p3, false)
        end)
        v4()
    end)
    SharedSyncEvents.HandItemRendered:connect(function(p6) -- line: 113
        -- upvalues: p2 (copy), Players (copy), GauntletsUtil (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p6.entity)

        if not PlayerFromCharacter or PlayerFromCharacter == Players.LocalPlayer or not GauntletsUtil:hasGauntletsEquipped(PlayerFromCharacter) then
            return nil
        end

        p2:equipLeftHand(PlayerFromCharacter, p6.tool)
    end)
    ClientSyncEvents.SwordSwing:connect(function(p7) -- line: 126
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), GAUNTLETS_ATTACK_COOLDOWN (copy), GauntletsUtil (copy)
        if p7:isCancelled() or p2.readyTime > Workspace:GetServerTimeNow() or not GauntletsUtil:hasGauntletsEquipped(Players.LocalPlayer) then
            return nil
        end

        if not (p7.chargedAttack and p7.chargedAttack.chargeRatio >= 1) then
            p2.readyTime = Workspace:GetServerTimeNow() + GAUNTLETS_ATTACK_COOLDOWN
            p2:playAttackSequenceLocalAnimation()

            if p7.targetEntity == nil then
                p2:playLocalSwingSound()
            end

            return
        end

        p7:setCancelled(true)

        return nil
    end)
    default2.Client:OnEvent("GauntletsAttack", function(p8) -- line: 151
        -- upvalues: p2 (copy)
        p2:playImpactSound(p8.player, p8.index)
    end)
    ClientSyncEvents.SwordChargedSwing:connect(function(p9) -- line: 155
        -- upvalues: p2 (copy), AnimationUtil (copy), KnitClient (copy), Linear (copy), Players (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GAUNTLETS_CHARGE_TIME (copy), GauntletsUtil (copy), default2 (copy)
        if not p9.chargedAttack or p9.chargedAttack.chargeTime < GAUNTLETS_CHARGE_TIME then
            return nil
        end

        local Character = p9.fromPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character or not GauntletsUtil:hasGauntletsEquipped(p9.fromPlayer, true) then
            return nil
        end

        local v5 = AnimationUtil:playAnimation(p9.fromPlayer, GameAnimationUtil:getAssetId(AnimationType.GAUNTLETS_SUPER_PUNCH))

        v5:GetMarkerReachedSignal("impact"):Connect(function() -- line: 173
            -- upvalues: p9 (copy), v5 (copy), p2 (copy)
            p2:playImpactEffect(p9.fromPlayer)

            local Speed = v5.Speed

            v5:AdjustSpeed(0.02)
            task.delay(0.08, function() -- line: 177
                -- upvalues: Speed (copy), v5 (copy)
                v5:AdjustSpeed(Speed)
            end)
        end)

        if p9.fromPlayer == Players.LocalPlayer then
            default(0.24, Linear, function(p10) -- line: 182
                -- upvalues: p9 (copy), Workspace (copy)
                local Character = p9.fromPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart
                end

                if not Character then
                    return nil
                end

                local CurrentCamera = Workspace.CurrentCamera

                if CurrentCamera ~= nil then
                    CurrentCamera = CurrentCamera.CFrame.LookVector
                end

                if not CurrentCamera then
                    return nil
                end

                local v6 = CFrame.new(p9.fromPlayer.Character:GetPivot().Position) * CFrame.lookAt(Vector3.new(0, 0, 0), CurrentCamera)

                p9.fromPlayer.Character:PivotTo(p9.fromPlayer.Character:GetPivot():Lerp(v6, p10))
            end)
        end

        task.delay(0, function() -- line: 206
            -- upvalues: p9 (copy), p2 (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), EntityUtil (copy), GauntletsUtil (copy), default2 (copy)
            local Character = p9.fromPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if not Character then
                return nil
            end

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame.LookVector
            end

            if not CurrentCamera then
                return nil
            end

            local Pivot = p9.fromPlayer.Character.PrimaryPart:GetPivot()
            local v7 = GauntletsUtil:getRegionInFrontOfPlayer(p9.fromPlayer.Character, Pivot.Position, CurrentCamera)

            if not v7 then
                return nil
            end

            for _, v8 in (p2:predictDamagedBlocks(p9.fromPlayer, v7)) do
                p2:addCrackToBlock(p2:calculateNormalId(Pivot.Position, v8.blockPosition), v8)
            end

            if p9.fromPlayer ~= Players.LocalPlayer then
                return
            end

            local Character2 = Players.LocalPlayer.Character

            if Character2 ~= nil then
                Character2 = Character2.PrimaryPart
            end

            if not Character2 or not EntityUtil:getEntity(Players.LocalPlayer) or not GauntletsUtil:hasGauntletsEquipped(Players.LocalPlayer, true) then
                return nil
            end

            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.GAUNTLETS_SUPER_PUNCH_1ST)
            default2.Client:Get("RequestGauntletsChargedAttack"):SendToServer({
                blockDestroyTime = Workspace:GetServerTimeNow() + 0.5,
                unitLookVector = CurrentCamera
            })
        end)
    end)
    ClientSyncEvents.SwordCharge:connect(function(p11) -- line: 257
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), EntityUtil (copy), GAUNTLETS_CHARGE_TIME (copy), ItemType (copy), GameSound (copy)
        if p11.itemType ~= ItemType.MYTHIC_GAUNTLETS or p11:isCancelled() then
            return nil
        end

        local v10 = EntityUtil:getEntity(Players.LocalPlayer)

        if v10 ~= nil then
            v10 = v10:getHandItemInstanceFromCharacter()
        end

        if not v10 or v10.Name ~= ItemType.MYTHIC_GAUNTLETS then
            return nil
        end

        local v11 = KnitClient.Controllers.ViewmodelController:getViewModel()

        if v11 ~= nil then
            v11 = v11:WaitForChild(ItemType.MYTHIC_GAUNTLETS, 1)
        end

        if not v11 then
            return nil
        end

        local track, v12
        local chargeState = p11.chargeState

        if chargeState ~= ChargeState.Charged then
            if chargeState == ChargeState.Charging then
                local ServerTimeNow = Workspace:GetServerTimeNow()

                p2.chargingStartTime = ServerTimeNow

                local delay = task.delay
                local v13 = v10

                delay(GAUNTLETS_CHARGE_TIME, function() -- line: 291
                    -- upvalues: ServerTimeNow (copy), v13 (copy), p2 (copy)
                    if ServerTimeNow == p2.chargingStartTime then
                        v13.Handle.Effect.Attachment.Pulse.Enabled = true
                    end
                end)
                task.delay(0.2, function() -- line: 296
                    -- upvalues: track (ref), v12 (ref), ServerTimeNow (copy), v13 (copy), p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
                    if ServerTimeNow ~= p2.chargingStartTime then
                        return nil
                    end

                    local Character = Players.LocalPlayer.Character

                    if Character ~= nil then
                        Character = Character:FindFirstChild("Humanoid")

                        if Character ~= nil then
                            Character = Character:FindFirstChild("Animator")
                        end
                    end

                    if not Character then
                        return nil
                    end

                    AudioManager:playAudio(GameSound.GAUNTLETS_CHARGE_PUNCH_CHARGE, {
                        volumeMultiplier = 1.1,
                        playbackSpeedMultiplier = 1.25
                    })
                    p2:setEffectEnabled(v13, true)
                    track = Character:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GAUNTLETS_CHARGE_SUPER_PUNCH))
                    track:Play()
                    track:GetMarkerReachedSignal("end"):Connect(function() -- line: 319
                        -- upvalues: track (ref)
                        local track2 = track

                        if track2 ~= nil then
                            track2:AdjustSpeed(0)
                        end
                    end)
                    v12 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.GAUNTLETS_CHARGE_SUPER_PUNCH_1ST)

                    if v12 then
                        v12:GetMarkerReachedSignal("end"):Connect(function() -- line: 328
                            -- upvalues: v12 (ref)
                            local v14 = v12

                            if v14 ~= nil then
                                v14:AdjustSpeed(0)
                            end
                        end)
                    end
                end)
                p2.animationMaid:GiveTask(function() -- line: 336
                    -- upvalues: track (ref), v12 (ref), v13 (copy), p2 (copy)
                    local track2 = track

                    if track2 ~= nil then
                        track2:Stop()
                    end

                    local track3 = track

                    if track3 ~= nil then
                        track3:Destroy()
                    end

                    local v15 = v12

                    if v15 ~= nil then
                        v15:Stop()
                    end

                    local v16 = v12

                    if v16 ~= nil then
                        v16:Destroy()
                    end

                    p2:setEffectEnabled(v13, false)
                    v13.Handle.Effect.Attachment.Pulse.Enabled = false
                end)
            elseif chargeState == ChargeState.Idle then
                p2.chargingStartTime = nil
                p2.animationMaid:DoCleaning()
            end
        end
    end)
end

function self.enableComboParticles(p12, p13, p14) -- line: 366
    -- upvalues: KnitClient (copy), CollectionService (copy), Players (copy), EntityUtil (copy), GauntletsUtil (copy)
    local v17 = p13 == Players.LocalPlayer
    local v18 = EntityUtil:getEntity(p13)

    if not v18 or KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 and p14 then
        return nil
    end

    local v19 = v18:getHandItemInstanceFromCharacter()

    if not (v19 and GauntletsUtil:hasGauntletsEquipped(p13)) then
        return nil
    end

    local v20 = v19:WaitForChild("Handle", 5)

    if v20 ~= nil then
        v20 = v20:WaitForChild("ComboAttachment", 5)

        if v20 ~= nil then
            v20 = v20:WaitForChild("Fire", 5)
        end
    end

    if not v20 then
        return nil
    end

    if v17 then
        CollectionService:AddTag(v20, "FirstPersonHidden")
    end

    v20.Enabled = p14

    local v21 = p12.handsMap[v19]

    if not v21 then
        return nil
    end

    local v22 = v21:WaitForChild("Handle", 5)

    if v22 ~= nil then
        v22 = v22:WaitForChild("ComboAttachment", 5)

        if v22 ~= nil then
            v22 = v22:WaitForChild("Fire", 5)
        end
    end

    if not v22 then
        return nil
    end

    if v17 then
        CollectionService:AddTag(v22, "FirstPersonHidden")
    end

    v22.Enabled = p14
end

function self.predictDamagedBlocks(p15, p16, p17) -- line: 418
    -- upvalues: BlockEngine (copy), getItemMeta (copy)
    local v23 = BlockEngine:getStore():getBlocksInRegion3(p17)
    local t4 = {}
    local t5 = {}

    local function v24(p18) -- line: 422
        -- upvalues: p15 (copy), p16 (copy), t4 (copy), t5 (copy), BlockEngine (copy), getItemMeta (copy)
        local Name = p18.Name
        local v25 = getItemMeta(Name)
        local block = v25.block

        if block ~= nil then
            block = block.unbreakable
        end

        local block2

        if block then
            block2 = block
        else
            local block = v25.block

            if block ~= nil then
                block = block.unbreakableByTeammates
            end

            if block then
                block2 = block
            else
                local block = v25.block

                if block ~= nil then
                    block = block.breakableOnlyByOwner
                end

                block2 = block
            end
        end

        if block2 then
            return nil
        end

        local Health = p18:GetAttribute("Health")
        local Data = p18:GetAttribute("Data")

        if Data == nil then
            Data = 0
        end

        local t6 = {
            blockPosition = BlockEngine:getBlockPosition(p18.Position)
        }

        if p15.nonPunchableBlocks[Name] ~= nil or not BlockEngine:isBlockBreakable(t6, p16) then
            return nil
        end

        table.insert(t5, {
            blockPosition = t6.blockPosition,
            blockType = Name,
            blockData = Data
        })

        if Health <= 30 then
            table.insert(t4, {
                blockPosition = t6.blockPosition,
                blockType = Name,
                blockData = Data
            })
        else
            local Health = p18:GetAttribute("Health")

            if Health == nil then
                return nil
            end

            if not (Health - 29 > 0) then
                table.insert(t4, {
                    blockPosition = t6.blockPosition,
                    blockType = Name,
                    blockData = Data
                })
            end
        end
    end

    for v26 in v23 do
        v24(v26, v26, v23)
    end

    return t5
end

function self.playImpactEffect(_, p20) -- line: 498
    -- upvalues: AudioManager (copy), Linear (copy), make (copy), Lighting (copy), Players (copy), Workspace (copy), default (copy), ScreenShakeUtil (copy), GameSound (copy)
    local v27 = p20 == Players.LocalPlayer
    local Character = p20.Character

    if Character ~= nil then
        Character = Character:GetPivot()
    end

    if not Character then
        return nil
    end

    AudioManager:playAudio(GameSound.GAUNTLETS_CHARGE_PUNCH_IMPACT, {
        rollOffMaxDistance = 100,
        rollOffMinDistance = 40,
        volumeMultiplier = 1.25,
        position = if v27 then nil else Character.Position
    })

    if v27 then
        ScreenShakeUtil.shakeScreenDirection(Vector2.new(-0.2, 1), {
            magnitude = 0.75,
            duration = 0.25,
            cycles = 2
        })

        local v28 = make("DepthOfFieldEffect", {
            Name = "GauntletsDepthOfField",
            InFocusRadius = 20,
            FocusDistance = 0,
            FarIntensity = 0,
            Parent = Lighting
        })
        local v29 = default(0.14, Linear, function(p21) -- line: 527
            -- upvalues: v28 (copy)
            v28.FarIntensity = (math.sqrt(p21) - p21) / 1.2 * 0.8
        end)

        task.spawn(function() -- line: 531
            -- upvalues: v28 (copy), v29 (copy)
            v29:Wait()
            v28:Destroy()
        end)
    end

    local v31 = make("Part", {
        CanCollide = false,
        CanQuery = false,
        Anchored = true,
        Transparency = 1,
        CFrame = Character + Character.LookVector.Unit * 5,
        Parent = Workspace
    })
    local v32 = make("PointLight", {
        Name = "GauntletsPunchPointLight",
        Range = 12,
        Brightness = 0,
        Color = Color3.fromRGB(240, 26, 69),
        Parent = v31
    })
    local v33 = default(0.24, Linear, function(p22) -- line: 554
        -- upvalues: v32 (copy)
        v32.Brightness = (math.sqrt(p22) - p22) / 1.2 * 4 * 8
    end)

    task.spawn(function() -- line: 558
        -- upvalues: v31 (copy), v32 (copy), v33 (copy)
        v33:Wait()
        v32.Brightness = 0
        v32.Enabled = false
        v31:Destroy()
    end)
end

function self.playImpactSound(_, p24, p25) -- line: 565
    -- upvalues: AudioCategory (copy), AudioManager (copy), RandomUtil (copy), Players (copy), GauntletsUtil (copy)
    local Character = p24.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local v34 = GauntletsUtil:getAnimation(p25)

    if v34 ~= nil then
        v34 = v34.impactSound
    end

    if not v34 or #v34 == 0 then
        return nil
    end

    local v35 = RandomUtil.fromList(unpack(v34))

    if v35 == "" or not v35 then
        return nil
    end

    if p24 == Players.LocalPlayer then
        AudioManager:playAudio(v35, {
            volumeMultiplier = 0.85,
            category = AudioCategory.EFFECTS
        })
    else
        AudioManager:playAudio(v35, {
            rollOffMaxDistance = 25,
            volumeMultiplier = 0.85,
            position = Character,
            category = AudioCategory.EFFECTS
        })
    end
end

function self.playLocalSwingSound(_) -- line: 603
    -- upvalues: AudioCategory (copy), AudioManager (copy), RandomUtil (copy), Players (copy), GAUNTLETS_ATTACK_INDEX (copy), GauntletsUtil (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(GAUNTLETS_ATTACK_INDEX)

    if Attribute == nil then
        Attribute = 0
    end

    local v37 = GauntletsUtil:getAnimation(Attribute % #GauntletsUtil:getGauntletsAttackSequence())

    if v37 ~= nil then
        v37 = v37.swingSound
    end

    if not v37 or #v37 == 0 then
        return nil
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(v37)), {
        volumeMultiplier = 1,
        category = AudioCategory.EFFECTS
    })
end

function self.playAttackSequenceLocalAnimation(_) -- line: 624
    -- upvalues: AnimationUtil (copy), KnitClient (copy), Players (copy), GameAnimationUtil (copy), GAUNTLETS_ATTACK_INDEX (copy), GauntletsUtil (copy), getItemMeta (copy), ItemType (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(GAUNTLETS_ATTACK_INDEX)

    if Attribute == nil then
        Attribute = 0
    end

    local v40 = GauntletsUtil:getAnimation(Attribute % #GauntletsUtil:getGauntletsAttackSequence())

    if not v40 then
        return nil
    end

    local fpAnimation = v40.fpAnimation

    if fpAnimation ~= 0 and fpAnimation == fpAnimation and fpAnimation then
        KnitClient.Controllers.ViewmodelController:playAnimation(v40.fpAnimation)
    end

    local v41 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(v40.animation))
    local sword = getItemMeta(ItemType.WOOD_GAUNTLETS).sword

    if sword ~= nil then
        sword = sword.attackSpeed
    end

    local v42 = if v41 == nil then v41 else v41.Length
    local v43 = if v42 == 0 then v42 elseif v42 == v42 then v42 and sword else v42

    if v43 ~= 0 and v43 == v43 and v43 and v41 ~= nil then
        v41:AdjustSpeed(v42 / sword)
    end
end

function self.equipLeftHand(p28, p29, p30) -- line: 661
    -- upvalues: Players (copy), ReplicatedStorage (copy), EntityUtil (copy), ItemType (copy), WeldUtil (copy)
    if not EntityUtil:getEntity(p29) then
        return nil
    end

    local Character = p29.Character

    if Character then
        local v44 = ReplicatedStorage.Assets.GauntletsModels:FindFirstChild(p30.Name .. "_left")

        if v44 ~= nil then
            v44 = v44:Clone()
        end

        if v44 then
            v44.Parent = Character
            WeldUtil:weldCharacterAccessories(Character)
            p28.leftHandMap[Players.LocalPlayer] = v44
            p28.handsMap[p30] = v44
            p28:enableComboParticles(p29, false)

            if p30.Name == ItemType.MYTHIC_GAUNTLETS then
                p28:setEffectEnabled(p30, false)
            end

            local Descendants = v44:GetDescendants()

            local function v45(p31) -- line: 692
                p31:SetAttribute("VisibleInViewmodel", true)
            end

            for v46, v47 in Descendants do
                local _ = v46 - 1

                v47:SetAttribute("VisibleInViewmodel", true)
            end

            local Destroying = p30.Destroying
            local v48 = v44

            Destroying:Connect(function() -- line: 698
                -- upvalues: p28 (copy), p30 (copy), v48 (copy)
                if v48 ~= nil then
                    v48:Destroy()
                end

                p28.handsMap[p30] = nil
            end)

            return
        end

        print("LEFT HAND MODEL NOT FOUND")
    end

    return nil
end

function self.calculateNormalId(_, p33, p34) -- line: 706
    -- upvalues: BlockEngine (copy)
    local Unit = (p33 - BlockEngine:getWorldPosition(p34)).Unit
    local v49 = 1.1
    local v50 = 1.1
    local v51 = Enum.NormalId.Right

    for _, v52 in Enum.NormalId:GetEnumItems() do
        if v52 ~= Enum.NormalId.Top and v52 ~= Enum.NormalId.Bottom then
            local v53 = Vector3.FromNormalId(v52) - Unit

            if math.abs(v53.X) < v49 and math.abs(v53.Z) < v50 then
                v51 = v52
                v49 = math.abs(v53.X)
                v50 = math.abs(v53.Z)
            end
        end
    end

    return v51
end

function self.addCrackToBlock(_, p36, p37) -- line: 727
    -- upvalues: BlockEngine (copy), Linear (copy), ReplicatedStorage (copy), default (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.GauntletsPunchCrack:Clone()

    clone.Crack.SurfaceGui.Face = p36

    local v54 = BlockEngine:getWorldPosition(p37.blockPosition)
    local v55 = BlockEngine:getStore():getBlockAt(p37.blockPosition)

    if not v55 then
        return nil
    end

    clone:PivotTo(CFrame.new(v54))
    clone.Parent = v55
    EffectUtil:playEffects({
        clone
    }, nil)
    task.delay(0.1, function() -- line: 738
        -- upvalues: clone (copy), Linear (copy), default (copy)
        local ImageLabel, Brightness = clone.Crack.SurfaceGui.ImageLabel, clone.Crack.SurfaceGui.Brightness

        default(0.2, Linear, function(p38) -- line: 741
            -- upvalues: ImageLabel (copy), Brightness (copy), clone (copy)
            clone.Crack.SurfaceGui.Brightness = Brightness * (1 - p38)
            ImageLabel.ImageTransparency = 0.4 + p38 * 0.6
        end):Wait()
        task.delay(0.5, function() -- line: 746
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

function self.setEffectEnabled(_, p40, p41) -- line: 751
    -- upvalues: KnitClient (copy)
    if not p40.Handle or KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 and p41 then
        return nil
    end

    p40.Handle.Effect.Attachment.Ball.Enabled = p41
    p40.Handle.Effect.Attachment.Waves.Enabled = p41
    p40.Handle.Effect.Bits.Enabled = p41
    p40.Handle.Effect.Charge.Enabled = p41
    p40.Handle.Effect.SmallCharge.Enabled = p41
    p40.Handle.Effect.Trail.Enabled = p41

    if not p41 then
        p40.Handle.Effect.Attachment.Pulse.Enabled = p41
    end
end

function self.isRelevantItem(_, p43) -- line: 769
    -- upvalues: GauntletsUtil (copy)
    return GauntletsUtil:isGauntlets(p43.itemType)
end

function self.onEnable(p44, p45, _) -- line: 772
    -- upvalues: KnitClient (copy), Players (copy), ViewmodelMode (copy)
    p44:onHandItemModel(p45, function(p47) -- line: 773
        -- upvalues: p44 (copy), Players (copy)
        return p44:equipLeftHand(Players.LocalPlayer, p47)
    end)
    KnitClient.Controllers.ViewmodelController:setViewModelMode(ViewmodelMode.SHOW_ARMS)
end

function self.onDisable(p48) -- line: 778
    -- upvalues: KnitClient (copy), Players (copy), ViewmodelMode (copy)
    local v56 = p48.leftHandMap[Players.LocalPlayer]

    if v56 ~= nil then
        v56:Destroy()
    end

    p48.leftHandMap[Players.LocalPlayer] = nil
    KnitClient.Controllers.ViewmodelController:setViewModelMode(ViewmodelMode.DEFAULT)
end

KnitClient.CreateController(self.new())

return nil
