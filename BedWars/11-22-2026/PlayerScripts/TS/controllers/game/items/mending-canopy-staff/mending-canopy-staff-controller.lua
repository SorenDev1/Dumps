-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AnimationUtil, RandomUtil, AudioManager = out.AbilityState, out.AnimationUtil, out.RandomUtil, out.AudioManager
local getAbilityMeta = out.getAbilityMeta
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
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local NyokaBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "nyoka-balance").NyokaBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local NyokaUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "nyoka", "nyoka-util").NyokaUtil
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
    -- upvalues: RandomUtil (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), default (copy), GameSound (copy), StatusEffectType (copy)
    HandKnitController.KnitStart(p2)
    default.Client:OnEvent("MendingCanopyStaffEquippedEvent", function(p3, p4) -- line: 71
        -- upvalues: p2 (copy)
        local v6 = p2.equippedStaffsMap[p3]

        if v6 ~= nil then
            local staffMaid = v6.staffMaid

            if staffMaid ~= nil then
                staffMaid:DoCleaning()
            end
        end

        p2:staffEquipped(p3, p4)
    end)
    default.Client:OnEvent("MendingCanopyStaffUnequippedEvent", function(p5) -- line: 83
        -- upvalues: p2 (copy)
        local v7 = p2.equippedStaffsMap[p5]

        if v7 ~= nil then
            local staffMaid = v7.staffMaid

            if staffMaid ~= nil then
                staffMaid:DoCleaning()
            end
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p6) -- line: 95
        -- upvalues: Players (copy)
        local LocalPlayer = Players.LocalPlayer

        if p6.userCharacter == LocalPlayer.Character then
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p7) -- line: 101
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
    default.Client:OnEvent("MendingCanopyStaffHealEvent", function(p8) -- line: 138
        -- upvalues: p2 (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
        local Character = p8.targetPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local v8 = if Character == nil then Character else Character.Position
        local v9 = p2.equippedStaffsMap[p8.fromPlayer]

        if v9 ~= nil then
            v9 = v9.staff
        end

        if v9 ~= nil then
            p2:createHealEffects(p8.fromPlayer, p8.targetPlayer)
        end

        if v8 == nil then
            return nil
        end

        AudioManager:playAudio(RandomUtil.fromList(GameSound.NYOKA_HEAL_APPLIED_0, GameSound.NYOKA_HEAL_APPLIED_1, GameSound.NYOKA_HEAL_APPLIED_2, GameSound.NYOKA_HEAL_APPLIED_3), {
            rollOffMaxDistance = 180,
            volumeMultiplier = 0.5,
            looped = false,
            parent = Character,
            position = v8
        })
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p9) -- line: 171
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
    ClientSyncEvents.StatusEffectRemoved:connect(function(p10) -- line: 197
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

function self.isRelevantItem(_, p12) -- line: 210
    -- upvalues: NyokaUtil (copy)
    return NyokaUtil:isMendingCanopyStaff(p12.itemType)
end

function self.onEnable(_, _, _) -- line: 213
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character:FindFirstChild("MendingCanopyStaffGlideForce")
        end
    end
end

function self.onDisable(_) -- line: 223
end

function self.onStartCharging(_) -- line: 225
end

function self.onStopCharging(_) -- line: 227
end

function self.onLaunch(_) -- line: 229
end

function self.onStartReload(_) -- line: 231
end

function self.staffEquipped(p21, p22, p23) -- line: 233
    -- upvalues: Flamework (copy), AnimationUtil (copy), AudioManager (copy), getAbilityMeta (copy), Maid (copy), src (copy), Players (copy), RunService (copy), MendingStaffChargeApp (copy), NyokaProgressApp (copy), AnimationType (copy), GameAnimationUtil (copy), NyokaBalance (copy), EntityUtil (copy), NyokaUtil (copy), getItemMeta (copy), GamePlayerUtil (copy), GameSound (copy), v2 (copy), v3 (copy)
    local v10 = Maid.new()
    local v11 = Maid.new()
    local Character = p22.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local v12 = GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()
    local v13 = GamePlayerUtil.getGamePlayer(p22):getTeamId()

    if Character == nil then
        return nil
    end

    if v12 == v13 then
        local v14 = p21:createRadius(Character)
        local Heartbeat = RunService.Heartbeat
        local Character2 = Character
        local connection = Heartbeat:Connect(function() -- line: 249
            -- upvalues: v14 (copy), Character2 (copy), v2 (copy)
            local v15 = Character2.Position - v2
            local v16 = CFrame.new(v15)

            if v14 ~= nil then
                v14.CFrame = v16
                v14.Orientation = Vector3.new(0, 0, 90)
            end
        end)
        local v17 = p21:createHealIndicatorTween(p22, v14, 0, p23)

        v17:Play()

        local v18 = AudioManager:playAudio(GameSound.NYOKA_MENDING_RADIUS_LOOP, {
            rollOffMaxDistance = 180,
            volumeMultiplier = 0.2,
            looped = true,
            parent = v14,
            position = Character.Position
        })

        p21.allyStaffMap[p22] = {
            staff = p23,
            allyMaid = v11,
            healIndicator = v14,
            healIndicatorTween = v17
        }

        if v11 ~= nil then
            v11:GiveTask(function() -- line: 279
                -- upvalues: v14 (copy), connection (copy), v17 (copy), v18 (copy)
                if v14 ~= nil then
                    v14:Destroy()
                end

                if connection ~= nil then
                    connection:Disconnect()
                end

                if v17 ~= nil then
                    v17:Cancel()
                end

                if v17 ~= nil then
                    v17:Destroy()
                end

                if v18 ~= nil then
                    v18:Stop()
                end

                if v18 ~= nil then
                    v18:Destroy()
                end
            end)
        end
    end

    p21.equippedStaffsMap[p22] = {
        staff = p23,
        staffMaid = v10
    }

    local Character2 = p22.Character
    local v19 = if Character2 == nil then Character2 else Character2.Humanoid.Animator
    local v20 = AnimationUtil:playAnimation(v19, GameAnimationUtil:getAssetId(AnimationType.MENDING_CANOPY_CHARGE), {
        looped = false
    })

    if v20 ~= nil then
        v20:Stop()
    end

    GameAnimationUtil:getAssetId(AnimationType.MENDING_CANOPY_CHARGE)
    GameAnimationUtil:getAnimation(AnimationType.MENDING_CANOPY_CHARGE)

    local v21 = AudioManager:createAudioPlayer(GameSound.NYOKA_MENDING_STAFF_CHARGING, {
        looping = true,
        volume = 0.4
    })
    local connection = p23:GetAttributeChangedSignal("StaffCharge"):Connect(function() -- line: 337
        -- upvalues: p21 (copy), p22 (copy), p23 (copy), Character2 (copy), v19 (copy), v20 (copy), v21 (copy), NyokaBalance (copy)
        local StaffCharge = p23:GetAttribute("StaffCharge")

        if v21.Parent ~= Character2 then
            v21.Parent = Character2.PrimaryPart
        end

        if StaffCharge > 0 then
            if p21.chargedStaffs[p22] == nil then
                p21.chargedStaffs[p22] = p23
            end

            local v22 = 0.6 + 0.8 * (StaffCharge / NyokaBalance.STAFF_MAX_CHARGE)

            if v21.IsPlaying then
                v21.PlaybackSpeed = v22
            else
                v21:Play()
            end

            local v23

            if v19 then
                local v24 = v20

                if v20 ~= nil then
                    v24 = v20.IsPlaying
                end

                local v25 = not v24

                if v25 then
                    local v26 = v20

                    if v20 ~= nil then
                        v26 = v20.Speed
                    end

                    v23 = v26 ~= 0
                else
                    v23 = v25
                end
            else
                v23 = v19
            end

            if v23 then
                if v20 ~= nil then
                    v20:Play()
                end

                if v20 ~= nil then
                    v20:GetMarkerReachedSignal("ChargingAnimationEnd"):Connect(function() -- line: 382
                        -- upvalues: v20 (copy)
                        print("ChargingAnimationEnd")

                        if v20 ~= nil then
                            v20:AdjustSpeed(0)
                        end
                    end)
                end
            end
        else
            if v20 ~= nil then
                v20:Stop()
            end

            if v20 ~= nil then
                v20:AdjustSpeed(1)
            end

            local v27 = v21

            if v21 ~= nil then
                v27 = v21.IsPlaying
            end

            if v27 and v21 ~= nil then
                v21:Stop()
            end
        end

        local n2 = 0

        for _ in p21.chargedStaffs do
            n2 += 1
        end

        if n2 > 0 and p21.chargedStaffsConnection == nil then
            p21.chargedStaffsConnection = p21:watchChargedStaffs()
        end
    end)
    local v28, connection2
    local connection3 = p22:GetAttributeChangedSignal("MendingStaffKnockbackEnabled"):Connect(function() -- line: 432
        -- upvalues: p21 (copy), p22 (copy), p23 (copy), Character (ref), v28 (ref), connection2 (ref), RunService (copy), NyokaBalance (copy), EntityUtil (copy), v3 (copy)
        local MendingStaffKnockbackEnabled = p22:GetAttribute("MendingStaffKnockbackEnabled")
        local v29 = EntityUtil:getEntity(p22)

        if v29 ~= nil then
            v29 = v29:getInstance()
        end

        EntityUtil:getEntity(p22)

        if MendingStaffKnockbackEnabled then
            if v29 and v28 == nil then
                v28 = p21:createKnockbackEffects(Character.CFrame, v29)
            end

            connection2 = RunService.Heartbeat:Connect(function() -- line: 445
                -- upvalues: p22 (copy), p23 (copy), Character (ref), v28 (ref), NyokaBalance (copy), v3 (copy)
                local MendingStaffKnockbackEnabled = p22:GetAttribute("MendingStaffKnockbackEnabled")

                if MendingStaffKnockbackEnabled == 0 or MendingStaffKnockbackEnabled ~= MendingStaffKnockbackEnabled or MendingStaffKnockbackEnabled == "" or not MendingStaffKnockbackEnabled then
                    return
                end

                local v30 = Character.Position - v3
                local v31 = CFrame.new(v30)

                if v28 == nil then
                    return
                end

                local descendant

                for v32, descendant2 in (v28:GetDescendants()) do
                    local _ = v32 - 1

                    if descendant2:IsA("ParticleEmitter") then
                        descendant = descendant2
                    end
                end

                v28:PivotTo(v31)

                if descendant ~= nil then
                    local v33 = p23:GetAttribute("StaffCharge") / NyokaBalance.STAFF_MAX_CHARGE

                    descendant.Rate = 0.3 + 2.7 * v33

                    local v34 = 3 + 7 * v33

                    descendant.Size = NumberSequence.new(0, v34)
                end
            end)
        else
            local v35 = v28

            if v35 ~= nil then
                v35:Destroy()
            end

            v28 = nil

            local connection = connection2

            if connection ~= nil then
                connection:Disconnect()
            end
        end
    end)

    if Players.LocalPlayer == p22 then
        p21:enableStaffChargeAbility()

        local v36 = NyokaUtil:getMendingStaffTierData(p23.Name)

        if v36 == nil then
            return nil
        end

        local usableProgress = getAbilityMeta(v36.manaId).usableProgress

        if (if usableProgress == nil then usableProgress else usableProgress.stacks) == nil then
            return nil
        end

        local extraAbilities = v36.extraAbilities

        if extraAbilities == nil then
            extraAbilities = false
        end

        if extraAbilities then
            p21:enableOverchargeAbility()
        end

        local connection = p23:GetAttributeChangedSignal("Charging"):Connect(function() -- line: 521
            -- upvalues: p21 (copy), p22 (copy), p23 (copy), extraAbilities (ref), Players (copy)
            if Players.LocalPlayer ~= p22 then
                return
            end

            local Charging = p23:GetAttribute("Charging")

            if Charging == 0 then
                local chargeDisabledMaid = p21.chargeDisabledMaid

                if chargeDisabledMaid ~= nil then
                    chargeDisabledMaid:DoCleaning()
                end

                p21:enableStaffChargeAbility()
            elseif Charging ~= Charging or Charging == "" then
                local chargeDisabledMaid = p21.chargeDisabledMaid

                if chargeDisabledMaid ~= nil then
                    chargeDisabledMaid:DoCleaning()
                end

                p21:enableStaffChargeAbility()
            elseif Charging then
                local chargeEnabledMaid = p21.chargeEnabledMaid

                if chargeEnabledMaid ~= nil then
                    chargeEnabledMaid:DoCleaning()
                end

                p21:disableStaffChargeAbility()
            else
                local chargeDisabledMaid = p21.chargeDisabledMaid

                if chargeDisabledMaid ~= nil then
                    chargeDisabledMaid:DoCleaning()
                end

                p21:enableStaffChargeAbility()
            end

            if extraAbilities then
                p21:enableOverchargeAbility()
            end
        end)
        local v37 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(NyokaProgressApp, {
            player = p22,
            maxProgress = usableProgress.stacks
        }))

        if v36 ~= nil then
            v36 = v36.itemType
        end

        local image = getItemMeta(v36).image
        local v38 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(MendingStaffChargeApp, {
            staff = p23,
            icon = image
        }))

        if v10 ~= nil then
            v10:GiveTask(function() -- line: 559
                -- upvalues: p21 (copy), connection (copy), v37 (copy), v38 (copy)
                if v37 ~= nil then
                    v37:DoCleaning()
                end

                if v37 ~= nil then
                    v37:Destroy()
                end

                if v38 ~= nil then
                    v38:DoCleaning()
                end

                if v38 ~= nil then
                    v38:Destroy()
                end

                if connection ~= nil then
                    connection:Disconnect()
                end

                local chargeEnabledMaid = p21.chargeEnabledMaid

                if chargeEnabledMaid ~= nil then
                    chargeEnabledMaid:DoCleaning()
                end

                local chargeDisabledMaid = p21.chargeDisabledMaid

                if chargeDisabledMaid ~= nil then
                    chargeDisabledMaid:DoCleaning()
                end

                local overchargeMaid = p21.overchargeMaid

                if overchargeMaid ~= nil then
                    overchargeMaid:DoCleaning()
                end
            end)
        end
    end

    local NYOKA_MENDING_RADIUS_LOOP = GameSound.NYOKA_MENDING_RADIUS_LOOP
    local t6 = {
        parent = p23.Handle
    }
    local Character3 = p22.Character

    if Character3 ~= nil then
        Character3 = Character3.PrimaryPart

        if Character3 ~= nil then
            Character3 = Character3.Position
        end
    end

    t6.position = Character3
    t6.rollOffMaxDistance = 180
    t6.volumeMultiplier = 0.3
    t6.looped = false

    local v39 = AudioManager:playAudio(NYOKA_MENDING_RADIUS_LOOP, t6)

    if v10 ~= nil then
        v10:GiveTask(function() -- line: 615
            -- upvalues: p21 (copy), p22 (copy), connection (copy), v28 (ref), connection2 (ref), connection3 (copy), v39 (copy)
            if v39 ~= nil then
                v39:Destroy()
            end

            if p21.chargedStaffs[p22] then
                p21.chargedStaffs[p22] = nil
            end

            if connection ~= nil then
                connection:Disconnect()
            end

            if connection3 ~= nil then
                connection3:Disconnect()
            end

            local connection4 = connection2

            if connection4 ~= nil then
                connection4:Disconnect()
            end

            local v40 = v28

            if v40 ~= nil then
                v40:Destroy()
            end

            v28 = nil
            p21.equippedStaffsMap[p22] = nil

            local v41 = p21.allyStaffMap[p22]

            if v41 ~= nil then
                v41.allyMaid:DoCleaning()
            end

            p21.allyStaffMap[p22] = nil
        end)
    end
end

function self.watchChargedStaffs(p24) -- line: 661
    -- upvalues: RunService (copy), NyokaBalance (copy)
    local STAFF_CHARGE_TICK_RATE = NyokaBalance.STAFF_CHARGE_TICK_RATE
    local v42 = tick() + STAFF_CHARGE_TICK_RATE
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 666
        -- upvalues: p24 (copy), STAFF_CHARGE_TICK_RATE (copy), v42 (ref), connection (ref)
        if tick() >= v42 then
            v42 = tick() + STAFF_CHARGE_TICK_RATE

            local chargedStaffs = p24.chargedStaffs

            local function v43(p25, p26) -- line: 670
                -- upvalues: p24 (copy)
                local StaffCharge = p25:GetAttribute("StaffCharge")
                local v44 = p24.allyStaffMap[p26]

                if v44 == nil then
                    return nil
                end

                local healIndicatorTween = v44.healIndicatorTween

                if healIndicatorTween then
                    healIndicatorTween:Cancel()
                end

                v44.healIndicatorTween = p24:createHealIndicatorTween(p26, v44.healIndicator, StaffCharge, v44.staff)
                v44.healIndicatorTween:Play()

                if StaffCharge == nil or StaffCharge == 0 then
                    p24.chargedStaffs[p26] = nil
                end
            end

            for v45, v46 in chargedStaffs do
                v43(v46, v45, chargedStaffs)
            end
        end

        if next(p24.chargedStaffs) ~= nil then
            return
        end

        local connection2 = connection

        if connection2 ~= nil then
            connection2:Disconnect()
        end

        p24.chargedStaffsConnection = nil

        return nil
    end)

    return connection
end

function self.enableStaffChargeAbility(p27) -- line: 708
    -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy), images (copy)
    local chargeEnabledMaid = p27.chargeEnabledMaid

    if chargeEnabledMaid ~= nil then
        chargeEnabledMaid:DoCleaning()
    end

    local v47 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.MENDING_CANOPY_STAFF_CHARGE_ENABLED, {
        abilityType = "KitPrimary",
        abilityButton = {
            layoutOrder = -1,
            icon = images.kits.nyoka.abilities.mending_canopy_staff_charge_icon,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(255, 243, 1)
            }
        }
    }):expect()

    p27.chargeEnabledMaid:GiveTask(function() -- line: 723
        -- upvalues: v47 (copy)
        v47.Destroy()
    end)
end

function self.disableStaffChargeAbility(p28) -- line: 727
    -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy), images (copy)
    local chargeDisabledMaid = p28.chargeDisabledMaid

    if chargeDisabledMaid ~= nil then
        chargeDisabledMaid:DoCleaning()
    end

    local v48 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.MENDING_CANOPY_STAFF_CHARGE_DISABLED, {
        abilityType = "KitPrimary",
        abilityButton = {
            layoutOrder = 0,
            icon = images.ui.abilities.ability_cancel_icon,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(255, 243, 1)
            }
        }
    }):expect()

    p28.chargeDisabledMaid:GiveTask(function() -- line: 742
        -- upvalues: v48 (copy)
        v48.Destroy()
    end)
end

function self.enableOverchargeAbility(p29) -- line: 746
    -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy), images (copy)
    local overchargeMaid = p29.overchargeMaid

    if overchargeMaid ~= nil then
        overchargeMaid:DoCleaning()
    end

    local v49 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.MENDING_CANOPY_STAFF_OVERCHARGE, {
        abilityType = "ItemSecondary",
        abilityButton = {
            layoutOrder = 100,
            icon = images.kits.nyoka.abilities.mending_canopy_staff_overcharge_icon,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(0, 0, 0)
            }
        }
    }):expect()

    p29.overchargeMaid:GiveTask(function() -- line: 761
        -- upvalues: v49 (copy)
        v49.Destroy()
    end)
end

function self.enableGlidePhysics(p30, p31, _) -- line: 765
    -- upvalues: make (copy), RunService (copy), Workspace (copy), NyokaBalance (copy)
    local glideMaid = p30.glideMaid

    if glideMaid ~= nil then
        glideMaid:DoCleaning()
    end

    p30.glidePhysicsEnabled = true

    local connection = RunService.Stepped:Connect(function(_) -- line: 771
        -- upvalues: p30 (copy), p31 (copy), make (copy), Workspace (copy), NyokaBalance (copy)
        if not p30.glidePhysicsEnabled then
            return nil
        end

        local v50 = p31

        if p31 ~= nil then
            v50 = p31.PrimaryPart
        end

        if not v50 then
            return nil
        end

        local v52 = math.pow((p31.PrimaryPart.AssemblyLinearVelocity * Vector3.new(0, 1, 0)).Magnitude, 2) / 2 * 4.5 * math.sign(p31.PrimaryPart.AssemblyLinearVelocity.Y) / 13
        local AssemblyMass = p31.PrimaryPart.AssemblyMass
        local v55 = Vector3.new(0, math.max(0, (Workspace.Gravity * NyokaBalance.STAFF_GLIDE_GRAVITY_MULTIPLIER - v52) * AssemblyMass), 0)

        if v55.Y > 5000 then
            v55 = Vector3.new(0, 5000, 0)
        end

        local PrimaryPart = p31.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart:FindFirstChild("MendingCanopyStaffGlideForce")
        end

        if PrimaryPart then
            PrimaryPart.Force = v55
        else
            make("BodyForce", {
                Name = "MendingCanopyStaffGlideForce",
                Force = v55,
                Parent = p31.PrimaryPart
            })
        end
    end)
    local glideMaid2 = p30.glideMaid

    if glideMaid2 ~= nil then
        glideMaid2:GiveTask(function() -- line: 821
            -- upvalues: p30 (copy), p31 (copy), connection (copy)
            p30.glidePhysicsEnabled = false

            if connection ~= nil then
                connection:Disconnect()
            end

            if p31.Parent then
                local PrimaryPart = p31.PrimaryPart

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

function self.createRadius(_, p35) -- line: 849
    -- upvalues: make (copy), Workspace (copy), NyokaBalance (copy), v1 (copy), v2 (copy)
    return (make("Part", {
        Name = "NyokaHealAOE",
        Orientation = Vector3.new(0, 0, 90),
        Transparency = 0,
        CastShadow = false,
        Reflectance = 0,
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        Parent = Workspace,
        Size = Vector3.new(NyokaBalance.MIN_HEAL_RADIUS, 0, 0),
        CFrame = CFrame.new(p35.Position) - v2,
        Shape = Enum.PartType.Cylinder,
        Color = v1,
        Material = Enum.Material.ForceField
    }))
end

function self.createHealIndicatorTween(p36, p37, p38, p39, p40) -- line: 869
    -- upvalues: TweenService (copy), NyokaBalance (copy), NyokaUtil (copy)
    local v56 = p36.allyStaffMap[p37]

    if v56 ~= nil then
        v56 = v56.healIndicatorTween
    end

    if v56 ~= nil then
        v56:Cancel()
    end

    local v57 = NyokaUtil:getMendingStaffTierData(p40.Name)
    local v58 = if v57 == nil then v57 else v57.minHealRadius

    if v58 == nil then
        v58 = NyokaBalance.MIN_HEAL_RADIUS
    end

    if v57 ~= nil then
        v57 = v57.maxHealRadius
    end

    if v57 == nil then
        v57 = NyokaBalance.MAX_HEAL_RADIUS
    end

    local v59 = v58 + (v57 - v58) * (p39 / NyokaBalance.STAFF_MAX_CHARGE)

    return (TweenService:Create(p38, TweenInfo.new(0.1, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
        Size = Vector3.new(0.7, v59 * 2, v59 * 2)
    }))
end

function self.createKnockbackEffects(_, p42, p43) -- line: 906
    -- upvalues: ReplicatedStorage (copy), EffectUtil (copy), v3 (copy)
    local clone = ReplicatedStorage.Assets.Effects.MendingStaffKnockback:Clone()

    clone:PivotTo(p42 - v3)
    clone.Parent = p43
    clone.Anchored = true
    EffectUtil:playEffects({
        clone
    }, p43, {})

    return clone
end

function self.staffSpinnablesConnection(p44, p45) -- line: 914
    -- upvalues: RunService (copy), NyokaBalance (copy)
    local Handle = p45:FindFirstChild("Handle")

    if Handle ~= nil then
        Handle = Handle:FindFirstChild("StaffPivot")
    end

    local Handle2 = p45:FindFirstChild("Handle")

    if Handle2 ~= nil then
        Handle2 = Handle2:FindFirstChild("StaffPivotAttachment")
    end

    if Handle == nil or Handle2 == nil then
        return nil
    end

    local Handle3 = p45:FindFirstChild("Handle")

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

    return (RunService.Heartbeat:Connect(function() -- line: 950
        -- upvalues: p44 (copy), p45 (copy), Handle (ref), Handle2 (ref), CenterSphere (copy), Size (copy), NyokaBalance (copy)
        local StaffCharge = p45:GetAttribute("StaffCharge")

        if StaffCharge == nil then
            return nil
        end

        if StaffCharge == 0 and Handle2 and Handle then
            local WorldCFrame = Handle2.WorldCFrame

            Handle.CFrame = WorldCFrame

            return nil
        end

        local v63 = 0 + 16 * (StaffCharge / NyokaBalance.STAFF_MAX_CHARGE)
        local _CFrame = CenterSphere.CFrame
        local v64 = 0 + 3 * (StaffCharge / NyokaBalance.STAFF_MAX_CHARGE)
        local _ = _CFrame + Vector3.new(_CFrame.X, _CFrame.Y + v64, _CFrame.Z)
        local v66 = Size.X * 0.2
        local v67 = Size.X + v66 * p44:quadraticEaseInOut(StaffCharge / NyokaBalance.STAFF_MAX_CHARGE)

        if not (Handle2 and Handle) then
            return
        end

        local _CFrame2 = Handle2.CFrame
        local v68 = CFrame.Angles(0, math.rad(v63), 0)

        Handle2.CFrame = _CFrame2 * v68
        Handle.CFrame = Handle2.WorldCFrame
        CenterSphere.Size = Vector3.new(v67, v67, v67)
    end))
end

function self.quadraticEaseInOut(_, p47) -- line: 1028
    if p47 < 0.5 then
        return 2 * p47 * p47
    end

    return -1 + (4 - 2 * p47) * p47
end

function self.createHealEffects(_, p49, p50) -- line: 1031
    -- upvalues: make (copy), TweenService (copy), EntityUtil (copy)
    local v69 = EntityUtil:getEntity(p49)

    if v69 ~= nil then
        v69 = v69:getHandItemInstanceFromCharacter()
    end

    if v69 ~= nil then
        local Handle = v69:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle:FindFirstChild("StaffPivotAttachment")
        end

        local Character = p50.Character

        if Character ~= nil then
            local UpperTorso = Character:FindFirstChild("UpperTorso")

            if UpperTorso ~= nil then
                UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
            end

            if UpperTorso ~= nil and Handle ~= nil then
                local v70 = make("Beam", {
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

                TweenService:Create(v70, TweenInfo.new(0.27999999999999997), {
                    Width0 = 0.13,
                    Width1 = 0.5,
                    Brightness = 4
                }):Play()
                task.delay(0.29, function() -- line: 1080
                    -- upvalues: v70 (copy)
                    if v70 ~= nil then
                        v70:Destroy()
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
