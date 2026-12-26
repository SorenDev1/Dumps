-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local Thanksgiving2026EventEnd = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-event-end").Thanksgiving2026EventEnd
local Thanksgiving2026CornucopiaStages = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-cornucopia-stages").Thanksgiving2026CornucopiaStages
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local CornucopiaProgressBillboard = RuntimeLib.import(script, script.Parent, "ui", "cornucopia-progress-billboard").CornucopiaProgressBillboard

local function getCornucopiaStage(p1) -- line: 45
    -- upvalues: Thanksgiving2026CornucopiaStages (copy)
    return Thanksgiving2026CornucopiaStages.getStage(p1)
end

local t1

local function getStageModelTemplate(p2) -- line: 61
    -- upvalues: ReplicatedStorage (copy), t1 (ref)
    local Effects = ReplicatedStorage.Assets.Effects

    if Effects then
        local v1 = p2
        local v2 = false

        while true do
            if v2 then
                v1 -= 1
            else
                v2 = true
            end

            if not (v1 >= 1) then
                break
            end

            local v3 = Effects:FindFirstChild("cornucopia_" .. tostring(v1))

            if not (if v3 == nil then v3 else v3:IsA("Model")) then
                continue
            end

            if v1 ~= p2 and t1[p2] == nil then
                local t2 = t1

                t2[p2] = true
                warn("[Thanksgiving2026CornucopiaController] ReplicatedStorage.Assets.Effects.cornucopia_" .. tostring(p2) .. " is missing from this place, showing cornucopia_" .. tostring(v1) .. " instead")
            end

            return v3
        end
    end

    return nil
end

t1 = {}

local function waitForStageModelTemplate(p3) -- line: 111
    -- upvalues: ReplicatedStorage (copy), getStageModelTemplate (copy)
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    local v4 = ReplicatedStorage:WaitForChild("Assets", 60)

    if v4 ~= nil then
        v4:WaitForChild("Effects", 60)
    end

    return (getStageModelTemplate(p3))
end

local t3 = {
    GameSound.CORNUCOPIA_TURN_IN_1,
    GameSound.CORNUCOPIA_TURN_IN_2,
    GameSound.CORNUCOPIA_TURN_IN_3,
    GameSound.CORNUCOPIA_TURN_IN_4,
    GameSound.CORNUCOPIA_TURN_IN_5,
    GameSound.CORNUCOPIA_TURN_IN_6,
    GameSound.CORNUCOPIA_TURN_IN_7,
    GameSound.CORNUCOPIA_TURN_IN_8,
    GameSound.CORNUCOPIA_TURN_IN_9,
    GameSound.CORNUCOPIA_TURN_IN_10
}
local v5 = Thanksgiving2026Constants.DONATE_INTERVAL + 1
local v6 = Vector2.new(5, 6)
local t4 = {
    90, -90, 45, -45, 135, -135, 0
}
local t5 = {
    0.15, 0.25, 0.4
}
local t6 = {
    GameSound.FIREWORK_EXPLODE_1,
    GameSound.FIREWORK_EXPLODE_2,
    GameSound.FIREWORK_EXPLODE_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 204
        return "Thanksgiving2026CornucopiaController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 210
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p4, ...) -- line: 214
    -- upvalues: KnitController (copy)
    KnitController.constructor(p4, ...)
    p4.Name = "Thanksgiving2026CornucopiaController"
    p4.cornucopias = {}
    p4.holding = false
    p4.donateLoopRunning = false
    p4.claimInProgress = false
    p4.turnInStreak = 0
    p4.lastTurnInTime = 0
    p4.sessionTicks = 0
    p4.lastDonateTickTime = 0
    p4.activeRewardPopUpSpots = {}
end

function self.KnitStart(p5) -- line: 227
    -- upvalues: CollectionService (copy), KnitController (copy), ClientStore (copy), CollectionTagAdded (copy), EventMeta (copy), Thanksgiving2026Constants (copy), PlaceUtil (copy)
    KnitController.KnitStart(p5)

    local v9 = EventMeta[Thanksgiving2026Constants.EVENT_TYPE]

    if not PlaceUtil.isLobbyServer() or not v9.active then
        return nil
    end

    CollectionTagAdded(Thanksgiving2026Constants.CORNUCOPIA_TAG, function(p6) -- line: 236
        -- upvalues: p5 (copy)
        p5:setupCornucopia(p6)
    end)
    CollectionService:GetInstanceRemovedSignal(Thanksgiving2026Constants.CORNUCOPIA_TAG):Connect(function(p7) -- line: 239
        -- upvalues: p5 (copy)
        p5:cleanupCornucopia(p7)
    end)
    ClientStore.changed:connect(function(p8, p9) -- line: 243
        -- upvalues: p5 (copy)
        if p8.Event == p9.Event then
            return nil
        end

        p5:refreshAll()
    end)

    local v10 = v9.endDate - os.time()

    if not (v10 >= 0) then
        return
    end

    task.delay(v10 + 1, function() -- line: 252
        -- upvalues: p5 (copy)
        p5:stopDonating()
        p5:refreshAll()
    end)
end

function self.hasEventEnded(_) -- line: 258
    -- upvalues: Thanksgiving2026EventEnd (copy)
    return Thanksgiving2026EventEnd.hasEnded()
end

function self.getPlayerState(p11) -- line: 261
    -- upvalues: ClientStore (copy), Thanksgiving2026Constants (copy), Thanksgiving2026CornucopiaStages (copy)
    local Event = ClientStore:getState().Event
    local v11 = Event.profileData.events[Thanksgiving2026Constants.EVENT_TYPE]
    local v12 = Event.profileData.currencies[Thanksgiving2026Constants.CURRENCY]
    local v13 = Event.globalTeamEventDataMap[Thanksgiving2026Constants.GLOBAL_TEAM_EVENT_KEY]

    if v13 ~= nil then
        v13 = v13.globalTeams[Thanksgiving2026Constants.GLOBAL_TEAM_KEY]
    end

    local v14 = if v11 == nil then v11 else v11.totalGlobalTeamContribution

    if v14 == nil then
        v14 = 0
    end

    local v15 = if v13 == nil then v13 else v13.score

    if v15 == nil then
        v15 = 0
    end

    local v16 = p11:hasEventEnded()

    if v11 ~= nil then
        v11 = v11.claimedGlobalTeamRewards
    end

    if v11 == nil then
        v11 = {}
    end

    local v17 = false

    for v18, v19 in (Thanksgiving2026CornucopiaStages.getCommunityRewards()) do
        local _ = v18 - 1
        local globalTeamRewardId = v19.globalTeamRewardId
        local v20 = table.find(v11, globalTeamRewardId) == nil

        if v20 then
            v20 = v19.globalTeamScoreRequired <= v15

            if v20 then
                local personalContributionScoreRequired = v19.personalContributionScoreRequired

                if personalContributionScoreRequired == nil then
                    personalContributionScoreRequired = 0
                end

                v20 = personalContributionScoreRequired <= v14
            end
        end

        if v20 then
            v17 = true
            break
        end
    end

    local t10 = {
        totalDonated = v14
    }

    if v12 ~= nil then
        v12 = v12.currAmount
    end

    t10.foodOnHand = if v12 == nil then 0 else v12
    t10.communityTotal = v15
    t10.communityKnown = v13 ~= nil
    t10.eventEnded = v16
    t10.promptVisible = not v16 or v17

    return t10
end

function self.makeBillboardProps(_, p13, p14, p15) -- line: 349
    return {
        Adornee = p13,
        StudsOffsetWorldSpace = p14,
        TotalDonated = p15.totalDonated,
        FoodOnHand = p15.foodOnHand,
        CommunityTotal = p15.communityTotal,
        EventEnded = p15.eventEnded
    }
end

function self.setupCornucopia(p16, p17) -- line: 359
    -- upvalues: KnitClient (copy), src (copy), Players (copy), Thanksgiving2026CornucopiaStages (copy), CornucopiaProgressBillboard (copy)
    if p16.cornucopias[p17] ~= nil then
        return nil
    end

    local v21, v22

    if p17:IsA("BasePart") then
        v22 = p17.Size.Y
        v21 = p17
    elseif p17:IsA("Model") then
        v21 = p17.PrimaryPart or p17:FindFirstChildWhichIsA("BasePart", true)
        v22 = p17:GetExtentsSize().Y
    else
        v22 = 0
    end

    if v21 then
        local BillboardHeight = p17:GetAttribute("BillboardHeight")

        if type(BillboardHeight) ~= "number" then
            BillboardHeight = nil
        end

        local v23 = p16:getPlayerState()
        local communityTotal = v23.communityTotal
        local v24 = Thanksgiving2026CornucopiaStages.getStage(communityTotal)
        local v25 = p16:spawnStageModel(v21, v24)

        if v25 and p17:IsA("BasePart") then
            p17.Transparency = 1
            p17.CanCollide = false
        end

        local v26 = p16:getBillboardOffset(v21, v22, v25, BillboardHeight)
        local t11 = {}

        for v27, v28 in p16:makeBillboardProps(v21, v26, v23) do
            t11[v27] = v28
        end

        local v29 = src.mount(src.createElement(CornucopiaProgressBillboard, t11), v21)
        local v30 = KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "Thanksgiving2026CornucopiaPrompt",
            RequiresLineOfSight = false,
            MaxActivationDistance = 14,
            ClickablePrompt = true,
            HoldDuration = 0,
            Parent = v21,
            ActionText = v23.eventEnded and "Claim Rewards" or "Hold to Donate"
        })

        v30.Enabled = v23.promptVisible
        v30.Triggered:Connect(function(p18) -- line: 405
            -- upvalues: p16 (copy), v30 (copy), Players (copy)
            if p18 ~= Players.LocalPlayer then
                return nil
            end

            if p16:hasEventEnded() then
                p16:claimCommunityRewards()

                return nil
            end

            p16:startDonating(v30.Parent)
        end)
        v30.TriggerEnded:Connect(function(p19) -- line: 416
            -- upvalues: p16 (copy), Players (copy)
            if p19 ~= Players.LocalPlayer then
                return nil
            end

            p16:stopDonating()
        end)
        v30.PromptHidden:Connect(function() -- line: 423
            -- upvalues: p16 (copy)
            return p16:stopDonating()
        end)

        local cornucopias = p16.cornucopias
        local t13 = {
            adornee = v21,
            studsOffsetWorldSpace = v26,
            tree = v29,
            prompt = v30,
            stage = v24,
            model = v25,
            restPivot = if v25 == nil then v25 else v25:GetPivot(),
            shakeId = 0
        }

        t13.bigShakeUntil = 0
        t13.communityKnown = v23.communityKnown
        t13.fallbackHeight = v22
        t13.heightOverride = BillboardHeight
        cornucopias[p17] = t13

        if not v25 then
            task.spawn(function() -- line: 450
                -- upvalues: p16 (copy), p17 (copy)
                return p16:loadMissingStageModel(p17)
            end)
        end

        return
    end

    warn("[Thanksgiving2026CornucopiaController] " .. p17:GetFullName() .. " is tagged as a cornucopia but has no BasePart")

    return nil
end

function self.loadMissingStageModel(p20, p21) -- line: 455
    -- upvalues: waitForStageModelTemplate (copy)
    local v31 = p20.cornucopias[p21]

    if not v31 or v31.model then
        return nil
    end

    local v32 = waitForStageModelTemplate(v31.stage)
    local v33 = p20.cornucopias[p21]
    local v34

    if not v33 or v33.model then
        return nil
    elseif v32 then
        v34 = p20:spawnStageModel(v33.adornee, v33.stage)
    end

    if not v34 then
        warn("[Thanksgiving2026CornucopiaController] Could not load the cornucopia model for stage " .. tostring(v33.stage) .. " (ReplicatedStorage.Assets.Effects.cornucopia_" .. tostring(v33.stage) .. ")")

        return nil
    end

    v33.model = v34
    v33.restPivot = v34:GetPivot()
    v33.studsOffsetWorldSpace = p20:getBillboardOffset(v33.adornee, v33.fallbackHeight, v34, v33.heightOverride)

    if p21:IsA("BasePart") then
        p21.Transparency = 1
        p21.CanCollide = false
    end

    p20:refreshAll()
end

function self.spawnStageModel(_, p23, p24) -- line: 486
    -- upvalues: Workspace (copy), getStageModelTemplate (copy)
    if not game:IsLoaded() then
        return nil
    end

    local v37 = getStageModelTemplate(p24)

    if not v37 then
        return nil
    end

    local clone = v37:Clone()

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
        end
    end

    clone:PivotTo(p23.CFrame)
    clone.Parent = Workspace

    return clone
end

function self.shakeCornucopia(_, p26, p27, p28) -- line: 505
    -- upvalues: RunService (copy)
    local model, restPivot = p26.model, p26.restPivot

    if not model or not restPivot then
        return nil
    end

    p26.shakeId += 1

    local shakeId = p26.shakeId
    local elapsed = os.clock()
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 515
        -- upvalues: p26 (copy), p27 (copy), p28 (copy), model (copy), restPivot (copy), shakeId (copy), elapsed (copy), connection (ref)
        if p26.shakeId == shakeId and p26.model == model and model:IsDescendantOf(game) then
            local v38 = os.clock() - elapsed
            local v39 = v38 / p28

            if not (v39 >= 1) then
                local v40 = p27 * (1 - v39)
                local v44 = math.rad(v40 * 8) * math.sin(v38 * 50)

                model:PivotTo(restPivot * CFrame.new(math.sin(v38 * 45) * v40, math.sin(v39 * 3.141592653589793) * p27 * 0.5, math.cos(v38 * 38) * v40) * CFrame.Angles(v44, 0, v44 * 0.6))

                return
            end

            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            model:PivotTo(restPivot)

            return nil
        end

        local connection2 = connection

        if connection2 ~= nil then
            connection2:Disconnect()
        end

        return nil
    end)
end

function self.playStageUpEffect(_, p30) -- line: 543
    -- upvalues: AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.UI_REWARD)

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Name = "CornucopiaStageUpSparkles"
    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 221, 120), Color3.fromRGB(245, 166, 35))
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1.4),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Lifetime = NumberRange.new(0.8, 1.5)
    ParticleEmitter.Speed = NumberRange.new(14, 28)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Acceleration = Vector3.new(0, -30, 0)
    ParticleEmitter.LightEmission = 0.6
    ParticleEmitter.Rate = 0
    ParticleEmitter.Parent = p30.adornee
    ParticleEmitter:Emit(60)
    task.delay(3, function() -- line: 558
        -- upvalues: ParticleEmitter (copy)
        return ParticleEmitter:Destroy()
    end)
end

function self.getBillboardOffset(_, p32, p33, p34, p35) -- line: 562
    if p35 ~= nil then
        return (Vector3.new(0, p35, 0))
    end

    if p34 then
        local BoundingBox, BoundingBox2 = p34:GetBoundingBox()

        return (Vector3.new(0, BoundingBox.Position.Y + BoundingBox2.Y / 2 - p32.Position.Y + 1, 0))
    end

    return (Vector3.new(0, p33 / 2 + 1, 0))
end

function self.cleanupCornucopia(p36, p37) -- line: 573
    -- upvalues: src (copy)
    local v53 = p36.cornucopias[p37]

    if not v53 then
        return nil
    end

    p36:stopDonating()
    src.unmount(v53.tree)
    v53.prompt:Destroy()

    local model = v53.model

    if model ~= nil then
        model:Destroy()
    end

    p36.cornucopias[p37] = nil
end

function self.refreshAll(p38) -- line: 591
    -- upvalues: src (copy), Thanksgiving2026CornucopiaStages (copy), CornucopiaProgressBillboard (copy)
    local v54 = p38:getPlayerState()
    local communityTotal = v54.communityTotal
    local v55 = Thanksgiving2026CornucopiaStages.getStage(communityTotal)
    local cornucopias = p38.cornucopias

    local function v56(p39) -- line: 595
        -- upvalues: p38 (copy), v54 (copy), v55 (copy), src (copy), CornucopiaProgressBillboard (copy)
        if v55 ~= p39.stage then
            local v57 = v55 > p39.stage
            local v58 = p38:spawnStageModel(p39.adornee, v55)

            if v58 then
                local model = p39.model

                if model ~= nil then
                    model:Destroy()
                end

                p39.model = v58
                p39.restPivot = v58:GetPivot()

                if p39.communityKnown and v57 then
                    p39.bigShakeUntil = os.clock() + 1
                    p38:shakeCornucopia(p39, 0.6, 1)
                    p38:playStageUpEffect(p39)
                end

                p39.studsOffsetWorldSpace = p38:getBillboardOffset(p39.adornee, p39.fallbackHeight, v58, p39.heightOverride)
            end

            p39.stage = v55
        end

        p39.communityKnown = v54.communityKnown
        p39.prompt.ActionText = v54.eventEnded and "Claim Rewards" or "Hold to Donate"
        p39.prompt.Enabled = v54.promptVisible

        local tree = p39.tree
        local t14 = {}

        for v59, v60 in p38:makeBillboardProps(p39.adornee, p39.studsOffsetWorldSpace, v54) do
            t14[v59] = v60
        end

        p39.tree = src.update(tree, src.createElement(CornucopiaProgressBillboard, t14))
    end

    for v61, v62 in cornucopias do
        v56(v62, v61, cornucopias)
    end
end

function self.startDonating(p40, p41) -- line: 632
    -- upvalues: Flamework (copy), AudioManager (copy), EventCurrencyMeta (copy), Thanksgiving2026Constants (copy), default (copy), GameSound (copy)
    p40.holding = true

    if p40.donateLoopRunning then
        return nil
    end

    local name = EventCurrencyMeta[Thanksgiving2026Constants.CURRENCY].name

    if p40:hasEventEnded() then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "The Cornucopia is no longer accepting donations."
        })

        return nil
    end

    if p40:getPlayerState().foodOnHand <= 0 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "You have no " .. name .. " to donate. Complete event missions and win matches to earn more!"
        })

        return nil
    end

    p40.donateLoopRunning = true
    task.spawn(function() -- line: 652
        -- upvalues: p40 (copy), p41 (copy), AudioManager (copy), Thanksgiving2026Constants (copy), default (copy), GameSound (copy)
        while true do
            if p40.holding and p41:IsDescendantOf(game) then
                local elapsed = os.clock()

                if elapsed - p40.lastDonateTickTime > Thanksgiving2026Constants.DONATE_SESSION_TIMEOUT then
                    p40.sessionTicks = 0
                end

                p40.lastDonateTickTime = elapsed

                local v64 = math.max(Thanksgiving2026Constants.getDonationAmount(p40.sessionTicks, p40:getPlayerState().foodOnHand), 1)
                local v65 = math.min(v64, 6)
                local n1 = 0
                local v66 = false

                while true do
                    if v66 then
                        n1 += 1
                    else
                        v66 = true
                    end

                    if not (n1 < v65) then
                        break
                    end

                    local v67 = n1 == 0

                    task.delay(n1 * 0.08, function() -- line: 681
                        -- upvalues: v67 (copy), p40 (copy), p41 (copy)
                        return p40:playFoodFlyEffect(p41, v67)
                    end)
                end

                local function v68() -- line: 686
                    -- upvalues: v64 (copy), default (copy)
                    return default.Client:Get("Thanksgiving2026DonateFood"):CallServer(v64)
                end

                local ok, result = pcall(v68)

                if ok and result ~= nil and result.success then
                    p40.sessionTicks += 1

                    if #result.milestonesReached > 0 then
                        AudioManager:playAudio(GameSound.CORNUCOPIA_REWARD)

                        local milestonesReached = result.milestonesReached

                        local function v69(p42, p43) -- line: 696
                            -- upvalues: p40 (copy), p41 (copy), Thanksgiving2026Constants (copy)
                            local v70

                            for v71, v72 in Thanksgiving2026Constants.MILESTONES do
                                local _ = v71 - 1

                                if v72.foodRequired == p42 == true then
                                    v70 = v72
                                    break
                                end

                                v70 = nil
                            end

                            if not v70 then
                                return nil
                            end

                            task.delay(p43 * 0.4, function() -- line: 715
                                -- upvalues: v70 (ref), p40 (copy), p41 (copy)
                                return p40:playRewardPopUp(p41, v70.reward)
                            end)
                        end

                        for v73, v74 in milestonesReached do
                            v69(v74, v73 - 1, milestonesReached)
                        end
                    end

                    if result.foodRemaining <= 0 then
                        break
                    end

                    local v75 = Thanksgiving2026Constants.DONATE_INTERVAL - (os.clock() - elapsed)

                    if v75 > 0 then
                        task.wait(v75)
                    end

                    continue
                end
            end

            break
        end

        p40.donateLoopRunning = false
    end)
end

function self.claimCommunityRewards(p44) -- line: 735
    -- upvalues: Flamework (copy), EventCurrencyMeta (copy), Thanksgiving2026Constants (copy), Thanksgiving2026CornucopiaStages (copy), default (copy)
    if p44.claimInProgress then
        return nil
    end

    p44.claimInProgress = true
    task.spawn(function() -- line: 740
        -- upvalues: p44 (copy), Flamework (copy), EventCurrencyMeta (copy), Thanksgiving2026Constants (copy), Thanksgiving2026CornucopiaStages (copy), default (copy)
        local function v76() -- line: 741
            -- upvalues: default (copy)
            return default.Client:Get("Thanksgiving2026ClaimCommunityRewards"):CallServer()
        end

        local ok, result = pcall(v76)

        task.delay(Thanksgiving2026Constants.CLAIM_COOLDOWN, function() -- line: 745
            -- upvalues: p44 (copy)
            p44.claimInProgress = false
        end)

        local v77 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")

        if not ok or result == nil then
            v77:sendErrorNotification({
                message = "Couldn't claim your rewards. Please try again."
            })

            return nil
        end

        if result.rewardsClaimed > 0 then
            local cornucopias = p44.cornucopias

            local function v78(p45) -- line: 759
                p45.prompt.Enabled = false
            end

            for _, v79 in cornucopias do
                v79.prompt.Enabled = false
            end

            local v80 = Thanksgiving2026CornucopiaStages.getCommunityRewards()
            local v81 = v80[#v80 - 1 + 1]

            if v81 ~= nil then
                v81 = v81.globalTeamRewardId
            end

            local claimedRewardIds = result.claimedRewardIds

            local function v82(p46) -- line: 774
                -- upvalues: v80 (copy)
                local v83

                for v84, v85 in v80 do
                    local _ = v84 - 1

                    if v85.globalTeamRewardId == p46 == true then
                        v83 = v85
                        break
                    end

                    v83 = nil
                end

                if v83 ~= nil then
                    v83 = v83.reward
                end

                return v83
            end

            local t15 = {}
            local n2 = 0

            for v86, v87 in claimedRewardIds do
                local v88 = v82(v87, v86 - 1, claimedRewardIds)

                if v88 ~= nil then
                    n2 += 1
                    t15[n2] = v88
                end
            end

            p44:playClaimEffect(t15, v81 ~= nil and table.find(result.claimedRewardIds, v81) ~= nil)
            v77:sendInfoNotification({
                image = EventCurrencyMeta[Thanksgiving2026Constants.CURRENCY].icon,
                message = if result.rewardsClaimed == 1 then "Claimed 1 community reward!" else "Claimed " .. tostring(result.rewardsClaimed) .. " community rewards!"
            })
        elseif result.rewardsLocked > 0 then
            v77:sendErrorNotification({
                message = "You have no community rewards to claim. See the Community tab of the event menu."
            })
        else
            v77:sendInfoNotification({
                message = "You have already claimed all of your community rewards.",
                image = EventCurrencyMeta[Thanksgiving2026Constants.CURRENCY].icon
            })
        end
    end)
end

function self.playClaimEffect(p47, p48, p49) -- line: 821
    -- upvalues: AudioManager (copy), t3 (copy), t5 (copy)
    local cornucopias = p47.cornucopias

    local function v90(p50) -- line: 823
        -- upvalues: p47 (copy), p48 (copy), p49 (copy), AudioManager (copy), t3 (copy), t5 (copy)
        local v91 = #t5 * 0.28

        p50.bigShakeUntil = os.clock() + v91 + 0.6

        for v92, v93 in t5 do
            local v94 = v92 - 1

            task.delay(v94 * 0.28, function() -- line: 829
                -- upvalues: p50 (copy), v94 (copy), v93 (copy), p47 (copy), AudioManager (copy), t3 (copy)
                p47:shakeCornucopia(p50, v93, 0.28)
                AudioManager:playAudio(t3[math.min(v94 * 3, #t3 - 1) + 1])
            end)
        end

        task.delay(v91, function() -- line: 838
            -- upvalues: p50 (copy), p47 (copy), p48 (copy), p49 (copy)
            p47:shakeCornucopia(p50, 0.8, 0.6)
            p47:playStageUpEffect(p50)

            for v97, v98 in p48 do
                local v99 = v97 - 1

                task.delay(v99 * 0.1, function() -- line: 843
                    -- upvalues: v98 (copy), p50 (copy), p47 (copy)
                    return p47:playRewardPopUp(p50.adornee, v98, true)
                end)
            end

            if p49 then
                p47:playFinalRewardCelebration(p50)
            end
        end)
    end

    for v100, v101 in cornucopias do
        v90(v101, v100, cornucopias)
    end
end

function self.playFinalRewardCelebration(_, p52) -- line: 860
    -- upvalues: AudioManager (copy), KnitClient (copy), FireworkType (copy), GameSound (copy), t6 (copy)
    AudioManager:playAudio(GameSound.CORNUCOPIA_REWARD)

    local v103 = p52.adornee.Position + Vector3.new(0, math.max(p52.studsOffsetWorldSpace.Y, 18), 0)
    local v104 = false
    local n3 = 0

    while true do
        if v104 then
            n3 += 1
        else
            v104 = true
        end

        if n3 < 5 then
            task.delay(n3 * 0.35, function() -- line: 878
                -- upvalues: v103 (copy), AudioManager (copy), KnitClient (copy), FireworkType (copy), t6 (copy)
                local v109 = v103 + Vector3.new((math.random() - 0.5) * 2 * 10, math.random() * 10, (math.random() - 0.5) * 2 * 10)

                KnitClient.Controllers.FireworkController:playFireworkEffect(v109, FireworkType.NEW_YEARS, {
                    noSound = true
                })
                AudioManager:playAudio(t6[math.random(0, #t6 - 1) + 1], {
                    rollOffMaxDistance = 200,
                    position = v109
                })
            end)
            continue
        end

        break
    end
end

function self.stopDonating(p53) -- line: 893
    p53.holding = false
end

function self.playFoodFlyEffect(p54, p55, p56) -- line: 896
    -- upvalues: Players (copy), RunService (copy), Workspace (copy), Thanksgiving2026Constants (copy)
    local v110 = p56

    if p56 == nil then
        v110 = true
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("HumanoidRootPart")
    end

    if not (Character and Character:IsA("BasePart")) then
        return nil
    end

    local v111 = p54:createFoodEffectPart()
    local part, setScale = v111.part, v111.setScale

    part.Position = Character.Position
    part.Parent = Workspace

    local v115 = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 12
    local CharacterPosition = Character.Position
    local elapsed = os.clock()
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 918
        -- upvalues: v110 (ref), p54 (copy), p55 (copy), part (copy), setScale (copy), v115 (copy), CharacterPosition (copy), elapsed (copy), connection (ref), Thanksgiving2026Constants (copy)
        local v117 = math.min((os.clock() - elapsed) / Thanksgiving2026Constants.DONATE_INTERVAL, 1)

        if v117 >= 1 or not p55:IsDescendantOf(game) then
            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            part:Destroy()

            if v117 >= 1 and v110 then
                p54:playTurnInSound()

                for _, v118 in p54.cornucopias do
                    if v118.adornee == p55 and not (os.clock() < v118.bigShakeUntil) then
                        p54:shakeCornucopia(v118, 0.12, 0.3)
                    end
                end
            end

            return nil
        end

        local Position = p55.Position
        local v119 = CharacterPosition:Lerp(Position, 0.5) + Vector3.new(0, 5, 0)
        local v120 = CharacterPosition:Lerp(v119, v117):Lerp(v119:Lerp(Position, v117), v117)
        local v121 = os.clock() - elapsed

        part.CFrame = CFrame.new(v120) * CFrame.Angles(v115.X * v121, v115.Y * v121, v115.Z * v121)
        setScale(1 - math.max(0, (v117 - 0.6) / 0.4) * 0.6)
    end)
end

function self.pickRewardPopUpPosition(p57, p58) -- line: 960
    -- upvalues: Players (copy), v6 (copy), t4 (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("HumanoidRootPart")
    end

    local Unit, v125

    if Character and Character:IsA("BasePart") then
        local v126 = (Character.Position - p58.Position) * Vector3.new(1, 0, 1)

        if v126.Magnitude > 0.5 then
            Unit = v126.Unit
            v125 = if math.random() < 0.5 then -1 else 1

            local v127 = Character.Position + Vector3.new(0, 1.5, 0)
            local n4 = 0
            local v128 = false

            while true do
                if v128 then
                    n4 += 1
                else
                    v128 = true
                end

                if not (n4 < 4) then
                    return v127 + Unit:Cross((Vector3.new(0, 1, 0))) * (v125 * 5)
                end

                for _, v129 in t4 do
                    local v133 = v127 + CFrame.Angles(0, math.rad(v129 * v125), 0):VectorToWorldSpace(Unit) * 5 + Vector3.new(0, n4 * v6.Y, 0)

                    if p57:isRewardPopUpSpotFree(v133) then
                        return v133
                    end
                end
            end
        end
    end

    local v134 = 0
    local v135 = p58.Position + Vector3.new(0, 8, 0)
    local v136 = false

    while true do
        if v136 then
            v134 += 1
        else
            v136 = true
        end

        if v134 < 4 then
            if p57:isRewardPopUpSpotFree(v135) then
                break
            end

            v135 += Vector3.new(0, v6.Y, 0)
            continue
        end

        break
    end

    return v135
end

function self.isRewardPopUpSpotFree(p59, p60) -- line: 1032
    for v137, v138 in p59.activeRewardPopUpSpots do
        local _ = v137 - 1

        if not ((v138 - p60).Magnitude >= 3.5) then
            return false
        end
    end

    return true
end

function self.playRewardPopUp(p61, p62, p63, p64) -- line: 1050
    -- upvalues: RunService (copy), TweenService (copy), Workspace (copy), RewardUtils (copy), v6 (copy)
    local v139 = p64
    local v140 = p64

    if p64 == nil then
        v139 = false
        v140 = false
    end

    local v141, v142

    if v140 then
        v142 = 0.45
        v141 = 13
    else
        v142 = 0.7
        v141 = 6
    end

    if not p62:IsDescendantOf(game) then
        return nil
    end

    local Position = p62.Position
    local v143 = p61:pickRewardPopUpPosition(p62)

    table.insert(p61.activeRewardPopUpSpots, v143)

    local v144 = Position:Lerp(v143, 0.5) + Vector3.new(0, v141, 0)
    local Part = Instance.new("Part")

    Part.Name = "CornucopiaRewardPopUp"
    Part.Size = Vector3.new(1, 1, 1)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Position = Position

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Size = UDim2.fromScale(0, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 120
    BillboardGui.ResetOnSpawn = false
    BillboardGui.Adornee = Part
    BillboardGui.Parent = Part

    local v147 = RewardUtils.getRewardName(p63) .. " " .. tostring((RewardUtils.getRewardType(p63)))
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "Title"
    TextLabel.Size = UDim2.fromScale(1, 0.22)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = v147
    TextLabel.TextColor3 = Color3.fromRGB(255, 232, 150)
    TextLabel.TextScaled = true
    TextLabel.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    TextLabel.TextStrokeTransparency = 0.2
    TextLabel.Parent = BillboardGui

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "Glow"
    ImageLabel.Size = UDim2.fromScale(1, 0.78)
    ImageLabel.Position = UDim2.fromScale(0, 0.22)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxasset://textures/particles/sparkles_main.dds"
    ImageLabel.ImageColor3 = Color3.fromRGB(255, 200, 80)
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.Parent = BillboardGui

    local v148 = RewardUtils.getRewardImageId(p63)
    local ImageLabel2 = Instance.new("ImageLabel")

    ImageLabel2.Name = "Icon"
    ImageLabel2.Size = UDim2.fromScale(0.62, 0.62)
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.61)
    ImageLabel2.BackgroundTransparency = 1
    ImageLabel2.Image = if v148 == nil then "" else v148
    ImageLabel2.ScaleType = Enum.ScaleType.Fit
    ImageLabel2.ZIndex = 2
    ImageLabel2.Parent = BillboardGui

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 221, 120), Color3.fromRGB(245, 166, 35))
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.9),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Lifetime = NumberRange.new(0.5, 1)
    ParticleEmitter.Speed = NumberRange.new(6, 14)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.LightEmission = 0.6
    ParticleEmitter.Rate = 0
    ParticleEmitter.Parent = Part
    Part.Parent = Workspace

    local v150 = v142 + 3
    local v151 = v150 + 0.6
    local v152 = false
    local elapsed = os.clock()
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 1142
        -- upvalues: v139 (ref), p61 (copy), Position (copy), v143 (copy), v144 (copy), Part (copy), BillboardGui (copy), TextLabel (copy), ImageLabel (copy), ImageLabel2 (copy), ParticleEmitter (copy), v150 (copy), v151 (copy), v152 (ref), elapsed (copy), connection (ref), v142 (ref), TweenService (copy), v6 (copy)
        local v153 = os.clock() - elapsed

        if v151 <= v153 then
            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            Part:Destroy()

            local v154 = (table.find(p61.activeRewardPopUpSpots, v143) or 0) - 1

            if v154 ~= -1 then
                table.remove(p61.activeRewardPopUpSpots, v154 + 1)
            end

            return nil
        end

        local v155, v156, v157

        if v153 < v142 then
            local v158 = v153 / v142
            local Value = TweenService:GetValue(v158, if v139 then Enum.EasingStyle.Quint else Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            v155 = Position:Lerp(v144, Value):Lerp(v144:Lerp(v143, Value), Value)
            v156 = TweenService:GetValue(v158, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            v157 = 0
        else
            if not v152 then
                v152 = true
                ParticleEmitter:Emit(25)
            end

            v155 = v143 + Vector3.new(0, math.sin((v153 - v142) * 3) * 0.25, 0)

            if v150 < v153 then
                v157 = (v153 - v150) / 0.6
                v155 += Vector3.new(0, v157 * 1.5, 0)
                v156 = 1
            else
                v156 = 1
                v157 = 0
            end
        end

        Part.Position = v155
        BillboardGui.Size = UDim2.fromScale(v6.X * v156, v6.Y * v156)
        ImageLabel.Rotation = v153 * 40
        ImageLabel.ImageTransparency = v157 * 0.65 + 0.35
        ImageLabel2.ImageTransparency = v157
        TextLabel.TextTransparency = v157
        TextLabel.TextStrokeTransparency = v157 * 0.8 + 0.2
    end)
end

function self.playTurnInSound(p65) -- line: 1192
    -- upvalues: AudioManager (copy), t3 (copy), v5 (copy)
    local elapsed = os.clock()

    if elapsed - p65.lastTurnInTime > v5 then
        p65.turnInStreak = 0
    end

    p65.lastTurnInTime = elapsed
    AudioManager:playAudio(t3[math.min(p65.turnInStreak, #t3 - 1) + 1])
    p65.turnInStreak += 1
end

function self.createFoodEffectPart(_) -- line: 1201
    -- upvalues: ReplicatedStorage (copy), EventCurrencyMeta (copy), Thanksgiving2026Constants (copy)
    local veggies = ReplicatedStorage.Assets.Effects:FindFirstChild("veggies")

    if veggies ~= nil then
        local Children = veggies:GetChildren()

        local function v165(p67) -- line: 1205
            return p67:IsA("BasePart")
        end

        veggies = {}

        local n5 = 0

        for v166, v167 in Children do
            local _ = v166 - 1

            if v167:IsA("BasePart") == true then
                n5 += 1
                veggies[n5] = v167
            end
        end
    end

    if veggies and #veggies > 0 then
        local clone = veggies[math.random(0, #veggies - 1) + 1]:Clone()

        clone.Name = "CornucopiaFood"
        clone.Anchored = true
        clone.CanCollide = false
        clone.CanQuery = false
        clone.CanTouch = false
        clone.CastShadow = false

        local v168 = math.max(clone.Size.X, clone.Size.Y, clone.Size.Z)
        local v169 = if v168 > 0 then clone.Size * (2 / v168) else clone.Size

        clone.Size = v169

        return {
            part = clone,
            setScale = function(p68) -- setScale | line: 1242
                -- upvalues: clone (copy), v169 (copy)
                clone.Size = v169 * p68
            end
        }
    end

    local Part = Instance.new("Part")

    Part.Name = "CornucopiaFood"
    Part.Size = Vector3.new(1, 1, 1)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Size = UDim2.fromScale(2, 2)
    BillboardGui.LightInfluence = 0
    BillboardGui.Adornee = Part
    BillboardGui.Parent = Part

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Size = UDim2.fromScale(1, 1)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = EventCurrencyMeta[Thanksgiving2026Constants.CURRENCY].icon
    ImageLabel.Parent = BillboardGui

    return {
        part = Part,
        setScale = function(p69) -- setScale | line: 1270
            -- upvalues: BillboardGui (copy)
            BillboardGui.Size = UDim2.fromScale(2 * p69, 2 * p69)
        end
    }
end

KnitClient.CreateController(self.new())

return nil
