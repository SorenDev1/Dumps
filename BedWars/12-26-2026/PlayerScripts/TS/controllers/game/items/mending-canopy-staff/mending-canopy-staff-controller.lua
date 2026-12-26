-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, RandomUtil, AudioManager, getAbilityMeta = out.AbilityState, out.RandomUtil, out.AudioManager, out.getAbilityMeta
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local MendingStaffChargeApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "nyoka", "ui", "mending-staff-charge-ui").MendingStaffChargeApp
local NyokaProgressApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "nyoka", "ui", "nyoka-progress-bar").NyokaProgressApp
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local getAnimation = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").getAnimation
local NyokaBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "nyoka-balance").NyokaBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local NyokaUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "nyoka", "nyoka-util").NyokaUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local v1 = Color3.fromRGB(112, 189, 92)
local v2 = Vector3.new(0, BLOCK_SIZE, 0)
local v3 = Vector3.new(0, BLOCK_SIZE, 0)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 47
        return "MendingCanopyStaffController"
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
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "MendingCanopyStaffController"
    p1.chargeEnabledMaid = Maid.new()
    p1.chargeDisabledMaid = Maid.new()
    p1.glideMaid = Maid.new()
    p1.overchargeMaid = Maid.new()
    p1.equippedStaffsMap = {}
    p1.allyStaffMap = {}
    p1.chargedStaffs = {}
    p1.glidePhysicsEnabled = false
end

function self.KnitStart(p2) -- line: 69
    -- upvalues: RandomUtil (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), NyokaUtil (copy), InventoryUtil (copy), default (copy), GameSound (copy), StatusEffectType (copy)
    HandKnitController.KnitStart(p2)
    default.Client:OnEvent("MendingCanopyStaffEquippedEvent", function(p3, p4) -- line: 71
        -- upvalues: p2 (copy), Players (copy), NyokaUtil (copy), InventoryUtil (copy)
        local v6

        if not p3 or p3 == Players.LocalPlayer then
            return nil
        elseif p4 ~= nil then
            v6 = p4
        else
            v6 = InventoryUtil.getHandItem(p3)

            if v6 ~= nil then
                v6 = v6.tool
            end
        end

        if v6 and NyokaUtil:isMendingCanopyStaff(v6.Name) then
            p2:staffEquipped(p3, v6)
        end
    end)
    default.Client:OnEvent("MendingCanopyStaffUnequippedEvent", function(p5) -- line: 88
        -- upvalues: p2 (copy), Players (copy)
        if p5 == Players.LocalPlayer then
            return nil
        end

        local v8 = p2.equippedStaffsMap[p5]

        if v8 ~= nil then
            v8.staffMaid:DoCleaning()
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p6) -- line: 100
        -- upvalues: Players (copy)
        local LocalPlayer = Players.LocalPlayer

        if p6.userCharacter == LocalPlayer.Character then
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p7) -- line: 106
        -- upvalues: p2 (copy), AudioManager (copy), AbilityId (copy), GameSound (copy)
        local userCharacter = p7.userCharacter

        if userCharacter == nil then
            return nil
        end

        if p7.ability == AbilityId.MENDING_CANOPY_STAFF_CHARGE_ENABLED then
        end

        if p7.ability == AbilityId.MENDING_CANOPY_STAFF_CHARGE_DISABLED then
        end

        if p7.ability ~= AbilityId.MENDING_CANOPY_STAFF_OVERCHARGE then
            return
        end

        local NYOKA_MENDING_STAFF_OVERCHARGE = GameSound.NYOKA_MENDING_STAFF_OVERCHARGE
        local t4 = {
            volumeMultiplier = 0.7
        }
        local PrimaryPart = userCharacter.PrimaryPart

        t4.position = if PrimaryPart ~= nil then PrimaryPart.Position else PrimaryPart
        AudioManager:playAudio(NYOKA_MENDING_STAFF_OVERCHARGE, t4)

        local n1 = 0

        for _ in p2.chargedStaffs do
            n1 += 1
        end

        if n1 > 0 and p2.chargedStaffsConnection == nil then
            p2.chargedStaffsConnection = p2:watchChargedStaffs()
        end
    end)
    default.Client:OnEvent("MendingCanopyStaffHealEvent", function(p8) -- line: 143
        -- upvalues: p2 (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
        local Character = p8.targetPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local v9 = if Character == nil then Character else Character.Position
        local v10 = p2.equippedStaffsMap[p8.fromPlayer]

        if v10 ~= nil then
            v10 = v10.staff
        end

        if v10 ~= nil then
            p2:createHealEffects(p8.fromPlayer, p8.targetPlayer)
        end

        if v9 == nil then
            return nil
        end

        AudioManager:playAudio(RandomUtil.fromList(GameSound.NYOKA_HEAL_APPLIED_0, GameSound.NYOKA_HEAL_APPLIED_1, GameSound.NYOKA_HEAL_APPLIED_2, GameSound.NYOKA_HEAL_APPLIED_3), {
            rollOffMaxDistance = 180,
            volumeMultiplier = 0.5,
            looped = false,
            parent = Character,
            position = v9
        })
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p9) -- line: 176
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), GameSound (copy), StatusEffectType (copy)
        if p9.statusEffect ~= StatusEffectType.MENDING_CANOPY_GLIDE then
            return nil
        end

        local entityInstance = p9.entityInstance

        if entityInstance == nil then
            return nil
        end

        if Players.LocalPlayer.Character ~= entityInstance then
            return
        end

        local NYOKA_MENDING_STAFF_GLIDE_AVAILABLE = GameSound.NYOKA_MENDING_STAFF_GLIDE_AVAILABLE
        local PrimaryPart = p9.entityInstance.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local t5 = {
            position = PrimaryPart
        }

        t5.volumeMultiplier = 0.8
        AudioManager:playAudio(NYOKA_MENDING_STAFF_GLIDE_AVAILABLE, t5)
        p2:enableGlidePhysics(entityInstance, entityInstance.Humanoid.Animator)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p10) -- line: 202
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p10.statusEffect ~= StatusEffectType.MENDING_CANOPY_GLIDE then
            return nil
        end

        if Players.LocalPlayer.Character == p10.entityInstance then
            local glideMaid = p2.glideMaid

            if glideMaid ~= nil then
                glideMaid:DoCleaning()
            end
        end
    end)
end

function self.isRelevantItem(_, p12) -- line: 215
    -- upvalues: NyokaUtil (copy)
    return NyokaUtil:isMendingCanopyStaff(p12.itemType)
end

function self.onEnable(p13, p14) -- line: 218
    -- upvalues: Players (copy)
    if p14.tool then
        p13:staffEquipped(Players.LocalPlayer, p14.tool)
    end
end

function self.onDisable(p15) -- line: 223
    -- upvalues: Players (copy)
    local v11 = p15.equippedStaffsMap[Players.LocalPlayer]

    if v11 ~= nil then
        v11.staffMaid:DoCleaning()
    end
end

function self.onStartCharging(_) -- line: 231
end

function self.onStopCharging(_) -- line: 233
end

function self.onLaunch(_) -- line: 235
end

function self.onStartReload(_) -- line: 237
end

function self.staffEquipped(p20, p21, p22) -- line: 239
    -- upvalues: Flamework (copy), AudioManager (copy), getAbilityMeta (copy), Maid (copy), src (copy), Players (copy), RunService (copy), MendingStaffChargeApp (copy), NyokaProgressApp (copy), AnimationType (copy), getAnimation (copy), NyokaBalance (copy), EntityUtil (copy), NyokaUtil (copy), getItemMeta (copy), GamePlayerUtil (copy), GameSound (copy), v2 (copy), v3 (copy)
    local v12 = p20.equippedStaffsMap[p21]

    if v12 ~= nil then
        v12.staffMaid:DoCleaning()
    end

    local Character = p21.Character
    local v13 = if Character == nil then Character else Character.PrimaryPart
    local v14 = not Character or not v13

    if not v14 then
        v14 = not (if p22 == nil then p22 else p22.Parent)
    end

    if v14 then
        return nil
    end

    local v15 = Maid.new()
    local v16 = Maid.new()

    p20.equippedStaffsMap[p21] = {
        staff = p22,
        staffMaid = v15
    }
    v15:GiveTask(p21.CharacterRemoving:Connect(function() -- line: 272
        -- upvalues: v15 (copy)
        return v15:DoCleaning()
    end))
    v15:GiveTask(p22.Destroying:Connect(function() -- line: 275
        -- upvalues: v15 (copy)
        return v15:DoCleaning()
    end))
    v15:GiveTask(v13.Destroying:Connect(function() -- line: 278
        -- upvalues: v15 (copy)
        return v15:DoCleaning()
    end))
    v15:GiveTask(function() -- line: 281
        -- upvalues: p20 (copy), p21 (copy), v15 (copy), v16 (copy)
        v16:DoCleaning()

        local v17 = p20.equippedStaffsMap[p21]

        if v17 ~= nil then
            v17 = v17.staffMaid
        end

        if v17 ~= v15 then
            return nil
        end

        p20.chargedStaffs[p21] = nil
        p20.equippedStaffsMap[p21] = nil
        p20.allyStaffMap[p21] = nil
    end)

    if GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId() == GamePlayerUtil.getGamePlayer(p21):getTeamId() then
        local v18 = p20:createRadius(v13)
        local connection = RunService.Heartbeat:Connect(function() -- line: 307
            -- upvalues: v13 (copy), v18 (copy), v2 (copy)
            local v19 = v13.Position - v2
            local v20 = CFrame.new(v19)

            if v18 ~= nil then
                v18.CFrame = v20
                v18.Orientation = Vector3.new(0, 0, 90)
            end
        end)
        local v21 = p20:createHealIndicatorTween(p21, v18, 0, p22)

        v21:Play()

        local v22 = AudioManager:playAudio(GameSound.NYOKA_MENDING_RADIUS_LOOP, {
            rollOffMaxDistance = 180,
            volumeMultiplier = 0.2,
            looped = true,
            parent = v18,
            position = v13.Position
        })

        p20.allyStaffMap[p21] = {
            staff = p22,
            allyMaid = v16,
            healIndicator = v18,
            healIndicatorTween = v21
        }

        if v16 ~= nil then
            v16:GiveTask(function() -- line: 337
                -- upvalues: v18 (copy), connection (copy), v21 (copy), v22 (copy)
                if v18 ~= nil then
                    v18:Destroy()
                end

                if connection ~= nil then
                    connection:Disconnect()
                end

                if v21 ~= nil then
                    v21:Cancel()
                end

                if v21 ~= nil then
                    v21:Destroy()
                end

                if v22 ~= nil then
                    v22:Stop()
                end

                if v22 ~= nil then
                    v22:Destroy()
                end
            end)
        end
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChildOfClass("Animator")
    end

    local v23 = getAnimation(AnimationType.MENDING_CANOPY_CHARGE)

    v15:GiveTask(v23)

    if Humanoid ~= nil then
        Humanoid = Humanoid:LoadAnimation(v23)
    end

    if Humanoid then
        Humanoid.Looped = false

        local ChargingAnimationEnd = Humanoid:GetMarkerReachedSignal("ChargingAnimationEnd")
        local Humanoid2 = Humanoid

        v15:GiveTask(ChargingAnimationEnd:Connect(function() -- line: 379
            -- upvalues: Humanoid2 (copy)
            if Humanoid2.IsPlaying then
                Humanoid2:AdjustSpeed(0)
            end
        end))
        v15:GiveTask(function() -- line: 384
            -- upvalues: Humanoid2 (copy)
            Humanoid2:Stop()
            Humanoid2:Destroy()
        end)
    end

    local v24 = AudioManager:createAudioPlayer(GameSound.NYOKA_MENDING_STAFF_CHARGING, {
        looping = true,
        volume = 0.4
    })

    v15:GiveTask(v24)
    v24.Parent = v13

    local function v25() -- line: 395
        -- upvalues: p20 (copy), p21 (copy), p22 (copy), v15 (copy), Humanoid (ref), v24 (copy), NyokaBalance (copy)
        local v26 = p20.equippedStaffsMap[p21]

        if v26 ~= nil then
            v26 = v26.staffMaid
        end

        if v26 ~= v15 then
            return nil
        end

        local StaffCharge = p22:GetAttribute("StaffCharge")

        if StaffCharge == nil then
            StaffCharge = 0
        end

        if StaffCharge > 0 then
            if p20.chargedStaffs[p21] == nil then
                p20.chargedStaffs[p21] = p22
            end

            local v27 = 0.6 + 0.8 * (StaffCharge / NyokaBalance.STAFF_MAX_CHARGE)

            if v24.IsPlaying then
                v24.PlaybackSpeed = v27
            else
                v24:Play()
            end

            if Humanoid and not Humanoid.IsPlaying then
                Humanoid:Play()
            end
        else
            if Humanoid ~= nil then
                Humanoid:Stop()
            end

            local v28 = v24

            if v24 ~= nil then
                v28 = v24.IsPlaying
            end

            if v28 and v24 ~= nil then
                v24:Stop()
            end
        end

        local n2 = 0

        for _ in p20.chargedStaffs do
            n2 += 1
        end

        if n2 > 0 and p20.chargedStaffsConnection == nil then
            p20.chargedStaffsConnection = p20:watchChargedStaffs()
        end
    end

    v15:GiveTask(p22:GetAttributeChangedSignal("StaffCharge"):Connect(v25))
    v25()

    local v29, connection

    v15:GiveTask((p21:GetAttributeChangedSignal("MendingStaffKnockbackEnabled"):Connect(function() -- line: 465
        -- upvalues: p20 (copy), p21 (copy), p22 (copy), v13 (copy), v29 (ref), connection (ref), RunService (copy), NyokaBalance (copy), EntityUtil (copy), v3 (copy)
        local MendingStaffKnockbackEnabled = p21:GetAttribute("MendingStaffKnockbackEnabled")
        local v30 = EntityUtil:getEntity(p21)

        if v30 ~= nil then
            v30 = v30:getInstance()
        end

        if MendingStaffKnockbackEnabled then
            if v30 and v29 == nil then
                v29 = p20:createKnockbackEffects(v13.CFrame, v30)
            end

            connection = RunService.Heartbeat:Connect(function() -- line: 476
                -- upvalues: p21 (copy), p22 (copy), v13 (copy), v29 (ref), NyokaBalance (copy), v3 (copy)
                local MendingStaffKnockbackEnabled = p21:GetAttribute("MendingStaffKnockbackEnabled")

                if MendingStaffKnockbackEnabled == 0 or MendingStaffKnockbackEnabled ~= MendingStaffKnockbackEnabled or MendingStaffKnockbackEnabled == "" or not MendingStaffKnockbackEnabled then
                    return
                end

                local v31 = v13.Position - v3
                local v32 = CFrame.new(v31)

                if v29 == nil then
                    return
                end

                local descendant

                for v33, descendant2 in (v29:GetDescendants()) do
                    local _ = v33 - 1

                    if descendant2:IsA("ParticleEmitter") then
                        descendant = descendant2
                    end
                end

                v29:PivotTo(v32)

                if descendant ~= nil then
                    local StaffCharge = p22:GetAttribute("StaffCharge")

                    if StaffCharge == nil then
                        StaffCharge = 0
                    end

                    local v34 = StaffCharge / NyokaBalance.STAFF_MAX_CHARGE

                    descendant.Rate = 0.3 + 2.7 * v34

                    local v35 = 3 + 7 * v34

                    descendant.Size = NumberSequence.new(0, v35)
                end
            end)
        else
            local v36 = v29

            if v36 ~= nil then
                v36:Destroy()
            end

            v29 = nil

            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end
        end
    end)))
    v15:GiveTask(function() -- line: 527
        -- upvalues: v29 (ref), connection (ref)
        local connection2 = connection

        if connection2 ~= nil then
            connection2:Disconnect()
        end

        local v37 = v29

        if v37 ~= nil then
            v37:Destroy()
        end
    end)

    if Players.LocalPlayer == p21 then
        local v38 = NyokaUtil:getMendingStaffTierData(p22.Name)

        if v38 == nil then
            return nil
        end

        local usableProgress = getAbilityMeta(v38.manaId).usableProgress

        if (if usableProgress == nil then usableProgress else usableProgress.stacks) == nil then
            return nil
        end

        local extraAbilities = v38.extraAbilities

        if extraAbilities == nil then
            extraAbilities = false
        end

        local function v39() -- line: 562
            -- upvalues: p20 (copy), p21 (copy), p22 (copy), v15 (copy)
            local v40 = p20.equippedStaffsMap[p21]

            if v40 ~= nil then
                v40 = v40.staffMaid
            end

            if v40 ~= v15 then
                return nil
            end

            local Charging = p22:GetAttribute("Charging")

            if Charging ~= 0 and Charging == Charging and Charging ~= "" and Charging then
                p20.chargeEnabledMaid:DoCleaning()
                p20:disableStaffChargeAbility()
            else
                p20.chargeDisabledMaid:DoCleaning()
                p20:enableStaffChargeAbility()
            end
        end

        v15:GiveTask(p22:GetAttributeChangedSignal("Charging"):Connect(v39))
        v15:GiveTask(function() -- line: 582
            -- upvalues: p20 (copy)
            p20.chargeEnabledMaid:DoCleaning()
            p20.chargeDisabledMaid:DoCleaning()
            p20.overchargeMaid:DoCleaning()
        end)
        v39()

        if extraAbilities then
            p20:enableOverchargeAbility()
        end

        local v41 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(NyokaProgressApp, {
            player = p21,
            maxProgress = usableProgress.stacks
        }))

        if v38 ~= nil then
            v38 = v38.itemType
        end

        local image = getItemMeta(v38).image
        local v42 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(MendingStaffChargeApp, {
            staff = p22,
            icon = image
        }))

        if v15 ~= nil then
            v15:GiveTask(function() -- line: 606
                -- upvalues: v41 (copy), v42 (copy)
                if v41 ~= nil then
                    v41:DoCleaning()
                end

                if v41 ~= nil then
                    v41:Destroy()
                end

                if v42 ~= nil then
                    v42:DoCleaning()
                end

                if v42 ~= nil then
                    v42:Destroy()
                end
            end)
        end
    end

    local NYOKA_MENDING_RADIUS_LOOP = GameSound.NYOKA_MENDING_RADIUS_LOOP
    local t6 = {
        parent = p22:FindFirstChild("Handle") or v13
    }
    local Character2 = p21.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    t6.position = Character2
    t6.rollOffMaxDistance = 180
    t6.volumeMultiplier = 0.3
    t6.looped = false

    local v43 = AudioManager:playAudio(NYOKA_MENDING_RADIUS_LOOP, t6)

    if v15 ~= nil then
        v15:GiveTask(function() -- line: 646
            -- upvalues: v43 (copy)
            if v43 ~= nil then
                v43:Destroy()
            end
        end)
    end
end

function self.watchChargedStaffs(p23) -- line: 654
    -- upvalues: RunService (copy), NyokaBalance (copy)
    local STAFF_CHARGE_TICK_RATE = NyokaBalance.STAFF_CHARGE_TICK_RATE
    local v44 = tick() + STAFF_CHARGE_TICK_RATE
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 659
        -- upvalues: p23 (copy), STAFF_CHARGE_TICK_RATE (copy), v44 (ref), connection (ref)
        if tick() >= v44 then
            v44 = tick() + STAFF_CHARGE_TICK_RATE

            local chargedStaffs = p23.chargedStaffs

            local function v45(p24, p25) -- line: 663
                -- upvalues: p23 (copy)
                local StaffCharge = p24:GetAttribute("StaffCharge")

                if StaffCharge == nil then
                    StaffCharge = 0
                end

                if StaffCharge == 0 then
                    p23.chargedStaffs[p25] = nil
                end

                local v46 = p23.allyStaffMap[p25]

                if v46 == nil then
                    return nil
                end

                local healIndicatorTween = v46.healIndicatorTween

                if healIndicatorTween then
                    healIndicatorTween:Cancel()
                end

                v46.healIndicatorTween = p23:createHealIndicatorTween(p25, v46.healIndicator, StaffCharge, v46.staff)
                v46.healIndicatorTween:Play()
            end

            for v47, v48 in chargedStaffs do
                v45(v48, v47, chargedStaffs)
            end
        end

        if next(p23.chargedStaffs) ~= nil then
            return
        end

        local connection2 = connection

        if connection2 ~= nil then
            connection2:Disconnect()
        end

        p23.chargedStaffsConnection = nil

        return nil
    end)

    return connection
end

function self.enableStaffChargeAbility(p26) -- line: 705
    -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy), images (copy)
    local chargeEnabledMaid = p26.chargeEnabledMaid

    if chargeEnabledMaid ~= nil then
        chargeEnabledMaid:DoCleaning()
    end

    local v49 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.MENDING_CANOPY_STAFF_CHARGE_ENABLED, {
        abilityType = "KitPrimary",
        abilityButton = {
            layoutOrder = -1,
            icon = images.kits.nyoka.abilities.mending_canopy_staff_charge_icon,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(255, 243, 1)
            }
        }
    }):expect()

    p26.chargeEnabledMaid:GiveTask(function() -- line: 720
        -- upvalues: v49 (copy)
        v49.Destroy()
    end)
end

function self.disableStaffChargeAbility(p27) -- line: 724
    -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy), images (copy)
    local chargeDisabledMaid = p27.chargeDisabledMaid

    if chargeDisabledMaid ~= nil then
        chargeDisabledMaid:DoCleaning()
    end

    local v50 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.MENDING_CANOPY_STAFF_CHARGE_DISABLED, {
        abilityType = "KitPrimary",
        abilityButton = {
            layoutOrder = 0,
            icon = images.ui.abilities.ability_cancel_icon,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(255, 243, 1)
            }
        }
    }):expect()

    p27.chargeDisabledMaid:GiveTask(function() -- line: 739
        -- upvalues: v50 (copy)
        v50.Destroy()
    end)
end

function self.enableOverchargeAbility(p28) -- line: 743
    -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy), images (copy)
    local overchargeMaid = p28.overchargeMaid

    if overchargeMaid ~= nil then
        overchargeMaid:DoCleaning()
    end

    local v51 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.MENDING_CANOPY_STAFF_OVERCHARGE, {
        abilityType = "ItemSecondary",
        abilityButton = {
            layoutOrder = 100,
            icon = images.kits.nyoka.abilities.mending_canopy_staff_overcharge_icon,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(0, 0, 0)
            }
        }
    }):expect()

    p28.overchargeMaid:GiveTask(function() -- line: 758
        -- upvalues: v51 (copy)
        v51.Destroy()
    end)
end

function self.enableGlidePhysics(p29, p30, _) -- line: 762
    -- upvalues: make (copy), RunService (copy), Workspace (copy), NyokaBalance (copy)
    local glideMaid = p29.glideMaid

    if glideMaid ~= nil then
        glideMaid:DoCleaning()
    end

    p29.glidePhysicsEnabled = true

    local connection = RunService.Stepped:Connect(function(_) -- line: 768
        -- upvalues: p29 (copy), p30 (copy), make (copy), Workspace (copy), NyokaBalance (copy)
        if not p29.glidePhysicsEnabled then
            return nil
        end

        local v52 = p30

        if p30 ~= nil then
            v52 = p30.PrimaryPart
        end

        if not v52 then
            return nil
        end

        local v54 = math.pow((p30.PrimaryPart.AssemblyLinearVelocity * Vector3.new(0, 1, 0)).Magnitude, 2) / 2 * 4.5 * math.sign(p30.PrimaryPart.AssemblyLinearVelocity.Y) / 13
        local AssemblyMass = p30.PrimaryPart.AssemblyMass
        local v57 = Vector3.new(0, math.max(0, (Workspace.Gravity * NyokaBalance.STAFF_GLIDE_GRAVITY_MULTIPLIER - v54) * AssemblyMass), 0)

        if v57.Y > 5000 then
            v57 = Vector3.new(0, 5000, 0)
        end

        local PrimaryPart = p30.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart:FindFirstChild("MendingCanopyStaffGlideForce")
        end

        if PrimaryPart then
            PrimaryPart.Force = v57
        else
            make("BodyForce", {
                Name = "MendingCanopyStaffGlideForce",
                Force = v57,
                Parent = p30.PrimaryPart
            })
        end
    end)
    local glideMaid2 = p29.glideMaid

    if glideMaid2 ~= nil then
        glideMaid2:GiveTask(function() -- line: 818
            -- upvalues: p29 (copy), p30 (copy), connection (copy)
            p29.glidePhysicsEnabled = false

            if connection ~= nil then
                connection:Disconnect()
            end

            if p30.Parent then
                local PrimaryPart = p30.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart:FindFirstChild("MendingCanopyStaffGlideForce")
                end

                if PrimaryPart then
                    PrimaryPart:Destroy()
                end
            end
        end)
    end
end

function self.createRadius(_, p34) -- line: 846
    -- upvalues: make (copy), Workspace (copy), NyokaBalance (copy), v1 (copy), v2 (copy)
    return (make("Part", {
        Name = "NyokaHealAOE",
        Orientation = Vector3.new(0, 0, 90),
        Transparency = 0.88,
        CastShadow = false,
        Reflectance = 0,
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        Parent = Workspace,
        Size = Vector3.new(NyokaBalance.MIN_HEAL_RADIUS, 0, 0),
        CFrame = CFrame.new(p34.Position) - v2,
        Shape = Enum.PartType.Cylinder,
        Color = v1,
        Material = Enum.Material.ForceField
    }))
end

function self.createHealIndicatorTween(p35, p36, p37, p38, p39) -- line: 866
    -- upvalues: TweenService (copy), NyokaBalance (copy), NyokaUtil (copy)
    local v58 = p35.allyStaffMap[p36]

    if v58 ~= nil then
        v58 = v58.healIndicatorTween
    end

    if v58 ~= nil then
        v58:Cancel()
    end

    local v59 = NyokaUtil:getMendingStaffTierData(p39.Name)
    local v60 = if v59 == nil then v59 else v59.minHealRadius

    if v60 == nil then
        v60 = NyokaBalance.MIN_HEAL_RADIUS
    end

    if v59 ~= nil then
        v59 = v59.maxHealRadius
    end

    if v59 == nil then
        v59 = NyokaBalance.MAX_HEAL_RADIUS
    end

    local v61 = v60 + (v59 - v60) * (p38 / NyokaBalance.STAFF_MAX_CHARGE)

    return (TweenService:Create(p37, TweenInfo.new(0.1, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
        Size = Vector3.new(0.7, v61 * 2, v61 * 2)
    }))
end

function self.createKnockbackEffects(_, p41, p42) -- line: 903
    -- upvalues: ReplicatedStorage (copy), EffectUtil (copy), v3 (copy)
    local clone = ReplicatedStorage.Assets.Effects.MendingStaffKnockback:Clone()

    clone:PivotTo(p41 - v3)
    clone.Parent = p42
    clone.Anchored = true
    EffectUtil:playEffects({
        clone
    }, p42, {})

    return clone
end

function self.staffSpinnablesConnection(p43, p44) -- line: 911
    -- upvalues: RunService (copy), NyokaBalance (copy)
    local Handle = p44:FindFirstChild("Handle")

    if Handle ~= nil then
        Handle = Handle:FindFirstChild("StaffPivot")
    end

    local Handle2 = p44:FindFirstChild("Handle")

    if Handle2 ~= nil then
        Handle2 = Handle2:FindFirstChild("StaffPivotAttachment")
    end

    if Handle == nil or Handle2 == nil then
        return nil
    end

    local Handle3 = p44:FindFirstChild("Handle")

    if Handle3 ~= nil then
        Handle3 = Handle3:FindFirstChild("StaffSpinnables")
    end

    if Handle3 == nil then
        return nil
    end

    local CenterSphere = Handle3:FindFirstChild("CenterSphere")
    local Size = CenterSphere.Size

    if Handle2 ~= nil then
        Handle2:FindFirstChild("FinLeftTopInitialAttachment")
    end

    if Handle2 ~= nil then
        Handle2:FindFirstChild("FinRightTopInitialAttachment")
    end

    local _ = Handle2.WorldCFrame

    return (RunService.Heartbeat:Connect(function() -- line: 947
        -- upvalues: p43 (copy), p44 (copy), Handle (ref), Handle2 (ref), CenterSphere (copy), Size (copy), NyokaBalance (copy)
        local StaffCharge = p44:GetAttribute("StaffCharge")

        if StaffCharge == nil then
            return nil
        end

        if StaffCharge == 0 and Handle2 and Handle then
            local WorldCFrame = Handle2.WorldCFrame

            Handle.CFrame = WorldCFrame

            return nil
        end

        local v65 = 0 + 16 * (StaffCharge / NyokaBalance.STAFF_MAX_CHARGE)
        local _CFrame = CenterSphere.CFrame
        local v66 = 0 + 3 * (StaffCharge / NyokaBalance.STAFF_MAX_CHARGE)
        local _ = _CFrame + Vector3.new(_CFrame.X, _CFrame.Y + v66, _CFrame.Z)
        local v68 = Size.X * 0.2
        local v69 = Size.X + v68 * p43:quadraticEaseInOut(StaffCharge / NyokaBalance.STAFF_MAX_CHARGE)

        if not (Handle2 and Handle) then
            return
        end

        local _CFrame2 = Handle2.CFrame
        local v70 = CFrame.Angles(0, math.rad(v65), 0)

        Handle2.CFrame = _CFrame2 * v70
        Handle.CFrame = Handle2.WorldCFrame
        CenterSphere.Size = Vector3.new(v69, v69, v69)
    end))
end

function self.quadraticEaseInOut(_, p46) -- line: 1025
    if p46 < 0.5 then
        return 2 * p46 * p46
    end

    return -1 + (4 - 2 * p46) * p46
end

function self.createHealEffects(_, p48, p49) -- line: 1028
    -- upvalues: make (copy), TweenService (copy), EntityUtil (copy)
    local v71 = EntityUtil:getEntity(p48)

    if v71 ~= nil then
        v71 = v71:getHandItemInstanceFromCharacter()
    end

    if v71 ~= nil then
        local Handle = v71:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle:FindFirstChild("StaffPivotAttachment")
        end

        local Character = p49.Character

        if Character ~= nil then
            local UpperTorso = Character:FindFirstChild("UpperTorso")

            if UpperTorso ~= nil then
                UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
            end

            if UpperTorso ~= nil and Handle ~= nil then
                local v72 = make("Beam", {
                    Name = "MendingBeam",
                    Width0 = 0.1,
                    Width1 = 0.25,
                    FaceCamera = true,
                    TextureLength = 3,
                    Segments = 1,
                    Brightness = 2,
                    LightEmission = 1,
                    Attachment0 = Handle,
                    Attachment1 = UpperTorso,
                    Color = ColorSequence.new(Color3.fromRGB(255, 243, 1)),
                    Parent = Handle,
                    Transparency = NumberSequence.new(0.5, 0.25)
                })

                TweenService:Create(v72, TweenInfo.new(0.27999999999999997), {
                    Width0 = 0.13,
                    Width1 = 0.5,
                    Brightness = 4
                }):Play()
                task.delay(0.29, function() -- line: 1077
                    -- upvalues: v72 (copy)
                    if v72 ~= nil then
                        v72:Destroy()
                    end
                end)

                return
            end
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
