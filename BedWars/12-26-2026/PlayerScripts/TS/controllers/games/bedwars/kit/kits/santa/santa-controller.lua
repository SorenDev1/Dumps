-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, TimedProgressBar, WatchCharacter, WatchCollectionTag = out.DeviceUtil, out.TimedProgressBar, out.WatchCharacter, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local v1 = RuntimeLib.import(script, script.Parent, "santa-chimney-bar-ui")
local chimneyHealthUpdate, chimneyUpdate, selectChimney = v1.chimneyHealthUpdate, v1.chimneyUpdate, v1.selectChimney
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local SantaConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "santa", "santa-constants").SantaConstants
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local t1 = {
    Resources = {
        images.items.resources.iron_image,
        images.items.resources.diamond,
        images.items.resources.emerald_image
    },
    Heal = {
        images.ui.kits.santa.heal_tier_1,
        images.ui.kits.santa.heal_tier_2,
        images.ui.kits.santa.heal_tier_3
    },
    Defend = {
        images.ui.kits.santa.defense_tier_1,
        images.ui.kits.santa.defense_tier_2,
        images.ui.kits.santa.defense_tier_3
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 61
        return "SantaController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 67
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 71
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy), images (copy), signal (copy)
    BaseKitController.constructor(p1, BedwarsKit.SANTA, {
        sounds = {},
        imageIds = {
            images.items.resources.iron_image,
            images.items.resources.diamond,
            images.items.resources.emerald_image,
            images.ui.kits.santa.heal_tier_1,
            images.ui.kits.santa.heal_tier_2,
            images.ui.kits.santa.heal_tier_3,
            images.ui.kits.santa.defense_tier_1,
            images.ui.kits.santa.defense_tier_2,
            images.ui.kits.santa.defense_tier_3
        }
    })
    p1.Name = "SantaController"
    p1.localPlayerPresentsThrowableUpdate = signal.new()
    p1.localPlayerPresentsThrowable = false
    p1.chimneyDisplayInfos = {}
    p1.selectedChimneyId = ""
    p1.teleportChannelMaid = Maid.new()
    p1.chimneyInstances = {}
    p1.teleportMaids = {}
    p1.chimneyHealthUpdateMaids = {}
    p1.chimneysHealth = {}
end

function self.KnitStart(p2) -- line: 87
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 90
    -- upvalues: Flamework (copy), TimedProgressBar (copy), WatchCharacter (copy), WatchCollectionTag (copy), KnitClient (copy), BedwarsKit (copy), default (copy), chimneyUpdate (copy), selectChimney (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), src (copy), make (copy), SyncEventPriority (copy), SantaConstants (copy), t1 (copy)
    KnitClient.Controllers.SantaChimneyBarUiController:mountChimneyBarUi()
    p4:GiveTask(function() -- line: 92
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.SantaChimneyBarUiController:unmountChimneyBarUi()
    end)
    KnitClient.Controllers.WormholeController:disableWormHoleAbility()
    p4:GiveTask(function() -- line: 96
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.WormholeController:enableWormholeAbility()
    end)
    p4:GiveTask(WatchCharacter(function(p5) -- line: 99
        -- upvalues: KnitClient (copy), BedwarsKit (copy)
        local v5 = KnitClient.Controllers.KitController:getActiveKits(p5)
        local SANTA = BedwarsKit.SANTA

        if table.find(v5, SANTA) ~= nil then
            task.delay(0.5, function() -- line: 103
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.WormholeController:disableWormHoleAbility()
            end)
        end
    end))
    p4:GiveTask(ClientSyncEvents.BeginProjectileTargeting:setPriority(SyncEventPriority.HIGH):connect(function(p6) -- line: 108
        -- upvalues: p3 (copy), SantaConstants (copy)
        local PresentTypes = SantaConstants.PresentTypes
        local itemType = p6.handItem.itemType

        if table.find(PresentTypes, itemType) == nil then
            return nil
        end

        if not p3.localPlayerPresentsThrowable then
            p6:setCancelled(true)
        end
    end))
    p4:GiveTask(default.Client:Get("ClaimedChimneysUpdate"):Connect(function(p7) -- line: 118
        -- upvalues: p3 (copy), chimneyUpdate (copy), selectChimney (copy), SantaConstants (copy), t1 (copy)
        local claimedChimneys = p7.claimedChimneys

        local function v6(p8) -- line: 121
            -- upvalues: p3 (copy)
            local v7 = false

            for v8, v9 in p3.chimneyDisplayInfos do
                local _ = v8 - 1

                if v9.id == p8 then
                    v7 = true
                    break
                end
            end

            return not v7
        end

        local t5 = {}
        local n1 = 0

        for v10, v11 in claimedChimneys do
            if v6(v11, v10 - 1, claimedChimneys) == true then
                n1 += 1
                t5[n1] = v11
            end
        end

        local chimneyDisplayInfos = p3.chimneyDisplayInfos
        local t6 = {}
        local n2 = 0

        for v12, v13 in chimneyDisplayInfos do
            local _ = v12 - 1
            local claimedChimneys = p7.claimedChimneys
            local id = v13.id

            if table.find(claimedChimneys, id) ~= nil == true then
                n2 += 1
                t6[n2] = v13
            end
        end

        local function v14(p9) -- line: 165
            -- upvalues: p3 (copy), t1 (copy)
            local v15 = p3.chimneyInstances[p9]

            if not v15 then
                return nil
            end

            local v16 = t1[v15:GetAttribute("Effect")]

            if v16 ~= nil then
                local EffectTier = v15:GetAttribute("EffectTier")

                if EffectTier == nil then
                    EffectTier = 1
                end

                v16 = v16[EffectTier]
            end

            if v16 ~= "" and v16 then
                table.insert(p3.chimneyDisplayInfos, {
                    id = p9,
                    effectImage = v16
                })
            end
        end

        for v17, v18 in t5 do
            v14(v18, v17 - 1, t5)
        end

        local n3 = 0

        local function v19(p10) -- line: 195
            -- upvalues: n3 (ref), p3 (copy), t1 (copy)
            local v20 = p3.chimneyInstances[p10.id]

            if not v20 then
                return nil
            end

            local v21 = t1[v20:GetAttribute("Effect")]

            if v21 ~= nil then
                local EffectTier = v20:GetAttribute("EffectTier")

                if EffectTier == nil then
                    EffectTier = 1
                end

                v21 = v21[EffectTier]
            end

            local v22

            for v23, v24 in p3.chimneyDisplayInfos do
                local _ = v23 - 1

                if v24.id == p10.id == true then
                    v22 = v24
                    break
                end

                v22 = nil
            end

            if v21 ~= "" and v21 then
                v22.effectImage = v21
            end

            local v25 = n3

            n3 = v25 + (if v20:GetAttribute("Effect") == "Defend" then v20:GetAttribute("EffectTier") else 0)
        end

        for v26, v27 in t6 do
            v19(v27, v26 - 1, t6)
        end

        local v28 = SantaConstants.ExplosivePresentMinDefenseTier <= n3

        if v28 ~= p3.localPlayerPresentsThrowable then
            p3.localPlayerPresentsThrowable = v28
            p3.localPlayerPresentsThrowableUpdate:Fire(p3.localPlayerPresentsThrowable)
        end

        local chimneyDisplayInfos2 = p3.chimneyDisplayInfos
        local t8 = {}
        local n4 = 0

        for v29, v30 in chimneyDisplayInfos2 do
            local _ = v29 - 1
            local claimedChimneys = p7.claimedChimneys
            local id = v30.id

            if table.find(claimedChimneys, id) ~= nil == true then
                n4 += 1
                t8[n4] = v30
            end
        end

        p3.chimneyDisplayInfos = t8
        chimneyUpdate:Fire(p3.chimneyDisplayInfos)
        p3:hookChimneyHealthUpdates()

        if #p3.chimneyDisplayInfos == 0 then
            p3.selectedChimneyId = ""
        else
            local v31 = false

            for v32, v33 in p3.chimneyDisplayInfos do
                local _ = v32 - 1

                if v33.id == p3.selectedChimneyId then
                    v31 = true
                    break
                end
            end

            if not v31 then
                p3.selectedChimneyId = p3.chimneyDisplayInfos[1].id
            end
        end

        selectChimney:Fire(p3.selectedChimneyId)
    end))
    p4:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p11) -- line: 281
        -- upvalues: p3 (copy), selectChimney (copy), Players (copy), AbilityId (copy)
        if p11.userCharacter ~= Players.LocalPlayer.Character or p11.ability ~= AbilityId.SANTA_CHIMNEY_CYCLE or #p3.chimneyDisplayInfos == 0 then
            return nil
        end

        local n5 = -1

        for v34, v35 in p3.chimneyDisplayInfos do
            local _ = v34 - 1

            if v35.id == p3.selectedChimneyId == true then
                n5 = v34 - 1
                break
            end
        end

        p3.selectedChimneyId = p3.chimneyDisplayInfos[(n5 + 1) % #p3.chimneyDisplayInfos + 1].id
        selectChimney:Fire(p3.selectedChimneyId)
    end))

    local v36 = make("Folder", {
        Name = "ChimneyHighlight",
        Parent = Workspace
    })

    p4:GiveTask(v36)

    local v37 = make("Highlight", {
        Enabled = false,
        FillTransparency = 0.4,
        OutlineTransparency = 1,
        Parent = v36,
        FillColor = Color3.fromRGB(255, 60, 60)
    })

    p4:GiveTask(v37)

    local n6 = 0

    p4:GiveTask(selectChimney:Connect(function(p12) -- line: 319
        -- upvalues: p3 (copy), v37 (copy), n6 (ref)
        local v38 = p3.chimneyInstances[p12]

        n6 += 1
        v37.Enabled = false
        v37.Adornee = v38

        if not v38 then
            return nil
        end

        v37.Enabled = true
        v37.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

        local v39 = n6

        task.delay(10, function() -- line: 332
            -- upvalues: v39 (copy), v37 (copy), n6 (ref)
            if v37.Parent and v37.Enabled and n6 == v39 then
                v37.DepthMode = Enum.HighlightDepthMode.Occluded
            end
        end)
    end))
    p4:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p13) -- line: 338
        -- upvalues: p3 (copy), Flamework (copy), TimedProgressBar (copy), default (copy), Players (copy), Workspace (copy), AbilityId (copy), src (copy)
        if p13.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        local v40, v41

        if p13.ability ~= AbilityId.SANTA_TELEPORT or #p3.chimneyDisplayInfos == 0 or p3.selectedChimneyId == "" then
            return nil
        else
            v40 = default.Client:Get("TeleportChimney"):CallServer(p3.selectedChimneyId)
            v41 = if v40 ~= nil then v40.isSuccess else v40
        end

        if not v41 then
            return
        end

        p3.teleportChannelMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(TimedProgressBar, {
            HideOnComplete = true,
            Size = UDim2.fromScale(1, 0.05),
            StartTime = Workspace:GetServerTimeNow(),
            EndTime = v40.teleportTime,
            ProgressBarConfig = {
                Flip = true,
                GradientRotation = 0,
                Title = {
                    text = "Teleporting to chimney..."
                },
                BarGradient = ColorSequence.new(Color3.fromRGB(110, 216, 255), Color3.fromRGB(0, 170, 255))
            }
        })))
    end))
    p4:GiveTask(WatchCollectionTag("SantaChimney", function(p14) -- line: 367
        -- upvalues: p3 (copy)
        return p3:setupChimney(p14)
    end))
end

function self.onKitLocalDeactivated(_) -- line: 371
end

function self.onKitReplicationActivated(p16, p17) -- line: 373
    -- upvalues: default (copy), Workspace (copy)
    p17:GiveTask(default.Client:Get("PlayTeleportChimneyEffects"):Connect(function(p18) -- line: 374
        -- upvalues: p16 (copy)
        p16:playChimneyTeleportEffect(p18.player)
    end))
    p17:GiveTask(default.Client:Get("TeleportChimneyCancel"):Connect(function(p19) -- line: 377
        -- upvalues: p16 (copy)
        local v43 = p16.teleportMaids[p19.player.UserId]

        if v43 ~= nil then
            v43:DoCleaning()
        end

        p16.teleportChannelMaid:DoCleaning()
    end))
    p17:GiveTask(default.Client:Get("PlayChimneyActivationEffect"):Connect(function(p20) -- line: 386
        -- upvalues: p16 (copy), Workspace (copy)
        if not p20.chimneyBlock then
            return nil
        end

        local v45 = math.max(0, p20.activationTime - Workspace:GetServerTimeNow())

        task.delay(v45, function() -- line: 391
            -- upvalues: p20 (copy), p16 (copy)
            return p16:playChimneyActivationEffect(p20.chimneyBlock)
        end)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 396
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 398
end

function self.onAbilityUsed(_, _, _) -- line: 400
end

function self.setupChimney(p28, p29) -- line: 402
    -- upvalues: DeviceUtil (copy), KnitClient (copy), BLOCK_SIZE (copy), ItemType (copy), default (copy), chimneyUpdate (copy), selectChimney (copy), Players (copy), SantaConstants (copy), t1 (copy)
    if not p29 then
        return
    end

    local ChimneyID = p29:GetAttribute("ChimneyID")

    p28.chimneyInstances[ChimneyID] = p29

    if ChimneyID == p28.selectedChimneyId then
        selectChimney:Fire(ChimneyID)
    end

    p29.Destroying:Connect(function() -- line: 410
        -- upvalues: p28 (copy), p29 (copy), ChimneyID (copy), selectChimney (copy)
        if p28.chimneyInstances[ChimneyID] ~= p29 then
            return nil
        end

        p28.chimneyInstances[ChimneyID] = nil

        if ChimneyID == p28.selectedChimneyId then
            selectChimney:Fire(ChimneyID)
        end
    end)

    if not p29:GetAttribute("IsClaimed") then
        local ClaimPresent = p29:GetAttribute("ClaimPresent")
        local v46 = if ClaimPresent == ItemType.GREEN_PRESENT then "Green" elseif ClaimPresent == ItemType.RED_PRESENT then "Red" else "Silver"
        local v62 = KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
            Enabled = true,
            HoldDuration = 0.5,
            RequiresLineOfSight = false,
            ActionText = "Give " .. v46 .. " present",
            ClickablePrompt = DeviceUtil.isMobileControls(),
            MaxActivationDistance = BLOCK_SIZE * 3,
            Parent = p29,
            Triggered = function() -- Triggered | line: 430
                -- upvalues: p28 (copy), p29 (copy), default (copy), chimneyUpdate (copy), selectChimney (copy), SantaConstants (copy), t1 (copy)
                local ChimneyID = p29:GetAttribute("ChimneyID")
                local v47 = default.Client:Get("ClaimChimney"):CallServer(ChimneyID)

                if v47 ~= nil then
                    v47 = v47.isSuccess
                end

                if not v47 then
                    return
                end

                local v48 = t1[p29:GetAttribute("Effect")]

                if v48 ~= nil then
                    local EffectTier = p29:GetAttribute("EffectTier")

                    if EffectTier == nil then
                        EffectTier = 1
                    end

                    v48 = v48[EffectTier]
                end

                if v48 ~= "" and v48 then
                    table.insert(p28.chimneyDisplayInfos, {
                        id = ChimneyID,
                        effectImage = v48
                    })
                    chimneyUpdate:Fire(p28.chimneyDisplayInfos)
                    p28:hookChimneyHealthUpdates()

                    local v49 = false

                    for v50, v51 in p28.chimneyDisplayInfos do
                        local _ = v50 - 1

                        if v51.id == p28.selectedChimneyId then
                            v49 = true
                            break
                        end
                    end

                    if not v49 then
                        p28.selectedChimneyId = p28.chimneyDisplayInfos[1].id
                    end

                    selectChimney:Fire(p28.selectedChimneyId)
                end

                if p28.localPlayerPresentsThrowable or p29:GetAttribute("Effect") ~= "Defend" then
                    return
                end

                local chimneyDisplayInfos = p28.chimneyDisplayInfos
                local t11 = {}
                local n7 = 0

                for v52, v53 in chimneyDisplayInfos do
                    local _ = v52 - 1
                    local v54 = p28.chimneyInstances[v53.id]

                    if v54 ~= nil then
                        n7 += 1
                        t11[n7] = v54
                    end
                end

                local function v55(p30) -- line: 493
                    return p30:GetAttribute("Effect") == "Defend"
                end

                local t12 = {}
                local n8 = 0

                for v56, v57 in t11 do
                    local _ = v56 - 1

                    if v57:GetAttribute("Effect") == "Defend" == true then
                        n8 += 1
                        t12[n8] = v57
                    end
                end

                local function v58(p31, p32) -- line: 506
                    return p31 + p32:GetAttribute("EffectTier")
                end

                local n9 = 0

                for i = 1, #t12 do
                    local v60 = t12[i]
                    local _ = i - 1

                    n9 += v60:GetAttribute("EffectTier")
                end

                local v61 = SantaConstants.ExplosivePresentMinDefenseTier <= n9

                if v61 ~= p28.localPlayerPresentsThrowable then
                    p28.localPlayerPresentsThrowable = v61
                    p28.localPlayerPresentsThrowableUpdate:Fire(p28.localPlayerPresentsThrowable)
                end
            end
        })

        p29:GetAttributeChangedSignal("IsClaimed"):Connect(function() -- line: 526
            -- upvalues: p28 (copy), p29 (copy), v62 (copy), Players (copy)
            if p29:GetAttribute("IsClaimed") then
                v62:Destroy()

                if p29:GetAttribute("ClaimPlayerId") == Players.LocalPlayer.UserId then
                    p28:createUpgradePrompt(p29)
                end
            end
        end)
    else
        local v63 = p29:GetAttribute("ClaimPlayerId") == Players.LocalPlayer.UserId

        if v63 then
            local v64 = false

            for v65, v66 in p28.chimneyDisplayInfos do
                local _ = v65 - 1

                if v66.id == ChimneyID then
                    v64 = true
                    break
                end
            end

            v63 = not v64
        end

        if v63 then
            p28:restoreClaimedChimney(p29)
        end
    end
end

function self.createUpgradePrompt(p33, p34) -- line: 558
    -- upvalues: DeviceUtil (copy), KnitClient (copy), BLOCK_SIZE (copy), ItemType (copy), default (copy), chimneyUpdate (copy), t1 (copy)
    local ClaimPresent = p34:GetAttribute("ClaimPresent")
    local v67 = if ClaimPresent == ItemType.GREEN_PRESENT then "Green" elseif ClaimPresent == ItemType.RED_PRESENT then "Red" else "Silver"

    KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
        Enabled = true,
        HoldDuration = 0.5,
        RequiresLineOfSight = false,
        ActionText = "Upgrade (" .. v67 .. " Present)",
        ClickablePrompt = DeviceUtil.isMobileControls(),
        MaxActivationDistance = BLOCK_SIZE * 3,
        Parent = p34,
        Triggered = function() -- Triggered | line: 569
            -- upvalues: p33 (copy), p34 (copy), default (copy), chimneyUpdate (copy), t1 (copy)
            local ChimneyID = p34:GetAttribute("ChimneyID")
            local v68 = default.Client:Get("UpgradeChimney"):CallServer(ChimneyID)

            if v68 ~= nil then
                v68 = v68.isSuccess
            end

            if not v68 then
                return
            end

            local v69 = t1[p34:GetAttribute("Effect")]

            if v69 ~= nil then
                local EffectTier = p34:GetAttribute("EffectTier")

                if EffectTier == nil then
                    EffectTier = 1
                end

                v69 = v69[EffectTier]
            end

            local v70

            for v71, v72 in p33.chimneyDisplayInfos do
                local _ = v71 - 1

                if v72.id == ChimneyID == true then
                    v70 = v72
                    break
                end

                v70 = nil
            end

            local v73 = v70 and v69

            if v73 ~= "" and v73 then
                v70.effectImage = v69
                chimneyUpdate:Fire(p33.chimneyDisplayInfos)
                p33:hookChimneyHealthUpdates()
            end
        end
    })
end

function self.restoreClaimedChimney(p35, p36) -- line: 611
    -- upvalues: chimneyUpdate (copy), selectChimney (copy), SantaConstants (copy), t1 (copy)
    local v74 = t1[p36:GetAttribute("Effect")]

    if v74 ~= nil then
        local EffectTier = p36:GetAttribute("EffectTier")

        if EffectTier == nil then
            EffectTier = 1
        end

        v74 = v74[EffectTier]
    end

    if v74 == "" or not v74 then
        return nil
    end

    table.insert(p35.chimneyDisplayInfos, {
        id = p36:GetAttribute("ChimneyID"),
        effectImage = v74
    })

    local v75 = false

    for v76, v77 in p35.chimneyDisplayInfos do
        local _ = v76 - 1

        if v77.id == p35.selectedChimneyId then
            v75 = true
            break
        end
    end

    if not v75 then
        p35.selectedChimneyId = p35.chimneyDisplayInfos[1].id
    end

    local chimneyDisplayInfos2 = p35.chimneyDisplayInfos
    local t15 = {}
    local n10 = 0

    for v78, v79 in chimneyDisplayInfos2 do
        local _ = v78 - 1
        local v80 = p35.chimneyInstances[v79.id]

        if v80 ~= nil then
            n10 += 1
            t15[n10] = v80
        end
    end

    local function v81(p37) -- line: 664
        return p37:GetAttribute("Effect") == "Defend"
    end

    local t16 = {}
    local n11 = 0

    for v82, v83 in t15 do
        local _ = v82 - 1

        if v83:GetAttribute("Effect") == "Defend" == true then
            n11 += 1
            t16[n11] = v83
        end
    end

    local function v84(p38, p39) -- line: 677
        return p38 + p39:GetAttribute("EffectTier")
    end

    local n12 = 0

    for i = 1, #t16 do
        local v86 = t16[i]
        local _ = i - 1

        n12 += v86:GetAttribute("EffectTier")
    end

    local v87 = SantaConstants.ExplosivePresentMinDefenseTier <= n12

    if v87 ~= p35.localPlayerPresentsThrowable then
        p35.localPlayerPresentsThrowable = v87
        p35.localPlayerPresentsThrowableUpdate:Fire(p35.localPlayerPresentsThrowable)
    end

    p35:createUpgradePrompt(p36)
    task.defer(function() -- line: 694
        -- upvalues: p35 (copy), chimneyUpdate (copy), selectChimney (copy)
        chimneyUpdate:Fire(p35.chimneyDisplayInfos)
        p35:hookChimneyHealthUpdates()
        selectChimney:Fire(p35.selectedChimneyId)
    end)
end

function self.playChimneyTeleportEffect(p40, p41) -- line: 700
    -- upvalues: Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameAnimationUtil (copy), AnimationType (copy), MapUtil (copy)
    if not p41.Character then
        return nil
    end

    local v88 = MapUtil.getOrCreate(p40.teleportMaids, p41.UserId, Maid.new())
    local v89 = GameAnimationUtil:playAnimation(p41, AnimationType.RIFT_REVIVE, {
        looped = true
    })
    local clone = ReplicatedStorage.Assets.Misc.SantaTeleportParticles:Clone()
    local n13 = 0

    v88:GiveTask(RunService.Heartbeat:Connect(function(p42) -- line: 710
        -- upvalues: p41 (copy), v88 (copy), clone (copy), n13 (ref), Workspace (copy)
        n13 += p42

        local v90 = 18.84955592153876 * n13 / 3

        clone.Parent = Workspace
        clone:PivotTo(p41.Character:GetPivot() + Vector3.new(math.cos(v90) * 3, 0, math.sin(v90) * 3))

        if n13 > 3 then
            v88:DoCleaning()
        end
    end))
    v88:GiveTask(function() -- line: 722
        -- upvalues: v89 (copy), clone (copy)
        if v89 ~= nil then
            v89:Stop()
        end

        if v89 ~= nil then
            v89:Destroy()
        end

        clone:Destroy()
    end)
end

function self.playChimneyActivationEffect(_, p44) -- line: 734
    -- upvalues: ReplicatedStorage (copy), TweenService (copy)
    local clone = ReplicatedStorage.Assets.Misc.ChimneyEffectIndicator:Clone()

    clone.Parent = p44

    local Effect = p44:GetAttribute("Effect")

    if Effect == "Resources" then
        clone.Inner.Color = Color3.fromRGB(255, 216, 97)
        clone.Outer.Color = Color3.fromRGB(255, 170, 0)
    elseif Effect == "Heal" then
        clone.Inner.Color = Color3.fromRGB(0, 255, 0)
        clone.Outer.Color = Color3.fromRGB(85, 170, 0)
    elseif Effect == "Defend" then
        clone.Inner.Color = Color3.fromRGB(255, 0, 0)
        clone.Outer.Color = Color3.fromRGB(170, 0, 0)
    end

    local v93 = clone.Inner.Size * Vector3.new(1, 2, 2)
    local v94 = v93 / Vector3.new(1, 20, 20)
    local v95 = clone.Outer.Size * Vector3.new(1, 2, 2)
    local v96 = v95 / Vector3.new(1, 20, 20)

    clone.Inner.Size = v94
    TweenService:Create(clone.Inner, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
        Size = v93
    }):Play()
    clone.Outer.Size = v96
    TweenService:Create(clone.Outer, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
        Size = v95
    }):Play()
    clone:PivotTo(p44:GetPivot() + Vector3.new(0, 3, 0))
    task.delay(0.5, function() -- line: 777
        -- upvalues: clone (copy)
        return clone:Destroy()
    end)
end

function self.hookChimneyHealthUpdates(p45) -- line: 781
    -- upvalues: Maid (copy), chimneyHealthUpdate (copy), MapUtil (copy), BlockEngine (copy)
    local chimneyDisplayInfos = p45.chimneyDisplayInfos

    local function v97(p46) -- line: 783
        -- upvalues: p45 (copy), Maid (copy), chimneyHealthUpdate (copy), MapUtil (copy), BlockEngine (copy)
        local v98 = p45.chimneyInstances[p46.id]

        if v98 then
            local v99 = BlockEngine:getStore():getBlockData(BlockEngine:getBlockPosition(v98.Position))

            if v99 then
                local v100 = MapUtil.getOrCreate(p45.chimneyHealthUpdateMaids, p46.id, Maid.new())

                v100:DoCleaning()
                v100:GiveTask(v99:GetAttributeChangedSignal("MaxHealth"):Connect(function() -- line: 792
                    -- upvalues: p46 (copy), v98 (copy), v99 (copy), p45 (copy), chimneyHealthUpdate (copy)
                    local Health = v99:GetAttribute("Health")
                    local MaxHealth = v99:GetAttribute("MaxHealth")

                    if MaxHealth == nil then
                        MaxHealth = v98:GetAttribute("MaxHealth")

                        if MaxHealth == nil then
                            MaxHealth = 1
                        end
                    end

                    local v101 = Health / MaxHealth

                    p45.chimneysHealth[p46.id] = v101
                    chimneyHealthUpdate:Fire(p45.chimneysHealth)
                end))
                v100:GiveTask(v99:GetAttributeChangedSignal("Health"):Connect(function() -- line: 808
                    -- upvalues: p46 (copy), v98 (copy), v99 (copy), p45 (copy), chimneyHealthUpdate (copy)
                    local Health = v99:GetAttribute("Health")
                    local MaxHealth = v99:GetAttribute("MaxHealth")

                    if MaxHealth == nil then
                        MaxHealth = v98:GetAttribute("MaxHealth")

                        if MaxHealth == nil then
                            MaxHealth = 1
                        end
                    end

                    local v102 = Health / MaxHealth

                    p45.chimneysHealth[p46.id] = v102
                    chimneyHealthUpdate:Fire(p45.chimneysHealth)
                end))
            end
        end
    end

    for v103, v104 in chimneyDisplayInfos do
        v97(v104, v103 - 1, chimneyDisplayInfos)
    end
end

KnitClient.CreateController(self.new())

return nil
