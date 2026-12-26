-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ActionButton, AnimationUtil, AnnouncementVariant = out.AudioCategory, out.ActionButton, out.AnimationUtil, out.AnnouncementVariant
local ComponentUtil, ConstraintType, GamepadAction, IndicatorTransparencyFunctions = out.ComponentUtil, out.ConstraintType, out.GamepadAction, out.IndicatorTransparencyFunctions
local IndicatorUIType, RandomUtil, AudioManager, WatchCharacter = out.IndicatorUIType, out.RandomUtil, out.AudioManager, out.WatchCharacter
local WatchPlayer = out.WatchPlayer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, StarterPlayer, Workspace = services.Players, services.RunService, services.StarterPlayer, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local CircleCountdownAnnouncement = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "components", "circle-countdown-announcement").CircleCountdownAnnouncement
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CatBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cat-balance").CatBalance
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "shop-component").default
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local InfectedConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-constants").InfectedConstants
local InfectedTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-team-id").InfectedTeamId
local InfectedVariantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-variant-type").InfectedVariantType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local HalloweenEventEnvironment = RuntimeLib.import(script, script.Parent.Parent, "halloween-event", "ambient", "halloween-event-environment").HalloweenEventEnvironment
local InfectedClassSelection = RuntimeLib.import(script, script.Parent, "ui", "infected-class-selection").InfectedClassSelection
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 59
        return "InfectionController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 65
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 69
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy), LoggerProvider (copy)
    GameKnitController.constructor(p1, { GameType.INFECTED })
    p1.Name = "InfectionController"
    p1.boostMaid = Maid.new()
    p1.abilityMaid = Maid.new()
    p1.isInfectedClassSelectSetup = false
    p1.infectedSpawns = {}
    p1.logger = LoggerProvider.getLogger("InfectedController")
end

function self.KnitStart(p2) -- line: 78
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 81
    -- upvalues: Flamework (copy), AudioCategory (copy), AnimationUtil (copy), AnnouncementVariant (copy), AudioManager (copy), KnitClient (copy), inspect (copy), Players (copy), ClientSyncEvents (copy), CircleCountdownAnnouncement (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKit (copy), InfectedConstants (copy), InfectedTeamId (copy), default2 (copy)
    p3:setupEnvironment()
    p3:setupBaseIndicators()
    p3:setupNameTags()
    p3:setupDeathMarkers()
    p3:setupHumanRevealInterval()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/announcement/announcement-controller@AnnouncementController"):setDefaultUI(AnnouncementVariant.countdown.type, CircleCountdownAnnouncement)
    default2.Client:OnEvent("DisruptorPlayEffects", function(p4) -- line: 89
        -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy)
        AudioManager:playAudio(p4.playSound, {
            volumeMultiplier = 0.5,
            position = p4.targetPosition,
            category = AudioCategory.GAMEPLAY
        })

        if p4.player then
            AnimationUtil:playAnimation(p4.player, GameAnimationUtil:getAssetId(AnimationType.KICKER_STOMP))
        end
    end)
    default2.Client:WaitFor("GetInfectedSpawns"):andThen(function(p5) -- line: 99
        return p5:CallServerAsync()
    end):andThen(function(p6) -- line: 101
        -- upvalues: p3 (copy)
        if not p6 then
            return nil
        end

        p3.infectedSpawns = p6
    end):catch(function(p7) -- line: 106
        -- upvalues: p3 (copy), inspect (copy), Players (copy)
        p3.logger:Error("Local player {userId} failed to retrieve infected spawn locations with error reason: {err}", Players.LocalPlayer.UserId, inspect(p7))
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p8) -- line: 109
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), InfectedConstants (copy), InfectedTeamId (copy)
        if p8.userCharacter ~= Players.LocalPlayer.Character or p8:isCancelled() then
            return nil
        end

        if p8.ability == AbilityId.CAT_POUNCE then
            if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.INFECTED_RUSH) then
                local extra = p8.extra

                if extra ~= nil then
                    extra = extra.direction
                end

                p3:pounce(extra)

                return nil
            end
        elseif p8.ability == AbilityId.PROWLER_MARK and KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.INFECTED_PROWLER) then
            KnitClient.Controllers.HuntersEchoController:playHawkeyeEffect(p8.userCharacter:GetPivot().Position, {
                expansionDurationSec = 0.5,
                myTeamId = InfectedTeamId.INFECTED,
                maxSize = InfectedConstants.MARKED_PLAYER_RANGE,
                revealDuration = InfectedConstants.MARKED_PLAYER_DURATION
            })
        end
    end)
end

function self.setupHumanRevealInterval(_) -- line: 137
    -- upvalues: KnitClient (copy), KnitClient2 (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), ClientStore (copy), InfectedTeamId (copy), getItemMeta (copy), ItemType (copy), MatchState (copy), images (copy)
    local v3 = KnitClient2.Controllers.MapController:getCFrame("center"):expect()

    if not v3 then
        return nil
    end

    local v4 = false

    local function v5() -- line: 144
        -- upvalues: v3 (copy), v4 (ref), KnitClient (copy), KnitClient2 (copy), RunService (copy), Workspace (copy), ClientStore (copy), InfectedTeamId (copy), getItemMeta (copy), ItemType (copy), images (copy)
        v4 = true

        local v6, v7

        if RunService:IsStudio() then
            v6 = 15
            v7 = 15
        else
            v6 = 45
            v7 = 45
        end

        local v8 = if RunService:IsStudio() then 30 else 300
        local startTime = ClientStore:getState().Game.startTime
        local v9 = Workspace:GetServerTimeNow() - startTime
        local v10 = if v9 < v8 then v8 - v9 else v7 - (v9 - v8) % v7
        local MatchEventController = KnitClient.Controllers.MatchEventController
        local t4 = {
            id = "InfectedHumanReveal"
        }
        local image = getItemMeta(ItemType.HUNTERS_ECHO).image

        t4.image = if image == nil then images.items.hunters_echo_image else image
        t4.name = "Reveal Humans"
        t4.time = Workspace:GetServerTimeNow() + v10
        t4.isOnTopHud = {
            shouldDisplay = true
        }
        MatchEventController:addMatchEventCountdown(t4)
        task.delay(v8, function() -- line: 168
            -- upvalues: v6 (ref), startTime (copy), v3 (copy), v4 (ref), KnitClient (copy), KnitClient2 (copy), Workspace (copy), InfectedTeamId (copy), getItemMeta (copy), ItemType (copy), images (copy)
            repeat
                if Workspace:GetServerTimeNow() - startTime >= 540 then
                    v6 = 20
                end

                KnitClient2.Controllers.HuntersEchoController:playHawkeyeEffect(v3.Position, {
                    maxSize = 700,
                    myTeamId = InfectedTeamId.INFECTED
                })

                local MatchEventController = KnitClient.Controllers.MatchEventController
                local t5 = {
                    id = "InfectedHumanReveal"
                }
                local image = getItemMeta(ItemType.HUNTERS_ECHO).image

                t5.image = if image == nil then images.items.hunters_echo_image else image
                t5.name = "Reveal Humans"
                t5.time = Workspace:GetServerTimeNow() + v6
                t5.isOnTopHud = {
                    shouldDisplay = true
                }
                MatchEventController:addMatchEventCountdown(t5)

                local v11 = v4 and task.wait(v6)
            until v11 == 0 or v11 ~= v11 or not v11
        end)
    end

    if ClientStore:getState().Game.matchState == MatchState.RUNNING then
        v5()
    end

    ClientSyncEvents.MatchStateChange:connect(function(p10) -- line: 206
        -- upvalues: v4 (ref), v5 (copy), MatchState (copy)
        if v4 or p10.matchState ~= MatchState.RUNNING then
            if p10.matchState == MatchState.POST then
                v4 = false
            end
        else
            v5()
        end
    end)
end

function self.setupEnvironment(_) -- line: 214
    -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy), HalloweenEventEnvironment (copy)
    KnitClient.Controllers.EnvironmentController:setupEnvironment(HalloweenEventEnvironment)
    AudioManager:playAudio(GameSound.GRAVEYARD_AMBIENCE_LOOP, {
        looped = true
    })
    KnitClient.Controllers.BackgroundMusicController:startMusic(GameSound.INFECTED_HALLOWEEN_MUSIC)
end

function self.setupBaseIndicators(_) -- line: 221
    -- upvalues: Flamework (copy), ComponentUtil (copy), ConstraintType (copy), IndicatorTransparencyFunctions (copy), IndicatorUIType (copy), Maid (copy), Workspace (copy), ClientSyncEvents (copy), ClientStore (copy), default (copy), BedwarsImageId (copy), MatchState (copy)
    local function v12(p13) -- line: 222
        -- upvalues: Flamework (copy), ComponentUtil (copy), ConstraintType (copy), IndicatorTransparencyFunctions (copy), IndicatorUIType (copy), Maid (copy), default (copy), BedwarsImageId (copy)
        local v13 = Maid.new()
        local v14 = ComponentUtil:getAllComponents(default)

        local function v15(p14) -- line: 225
            -- upvalues: p13 (copy), v13 (copy), Flamework (copy), ConstraintType (copy), IndicatorTransparencyFunctions (copy), IndicatorUIType (copy), BedwarsImageId (copy)
            v13:GiveTask((Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController"):addIndicator({
                uiType = IndicatorUIType.Icon,
                uiConfig = {
                    distanceRelativeToPlayer = true,
                    scaleWithAlpha = true,
                    scaleOnFade = false,
                    icon = BedwarsImageId.BED_RED_RENDER,
                    transparency = IndicatorTransparencyFunctions:combine(IndicatorTransparencyFunctions:fadeOutDistance(75, 125, 0, 0.5), IndicatorTransparencyFunctions:fadeOverTime(p13 - 2, 2))
                },
                attachTo = p14.instance.Position,
                constraintType = ConstraintType.Constrained
            })))
        end

        for v17, v18 in v14 do
            v15(v18, v17 - 1, v14)
        end

        task.delay(p13, function() -- line: 243
            -- upvalues: v13 (copy)
            v13:DoCleaning()
        end)

        return v13
    end

    if ClientStore:getState().Game.matchState == MatchState.RUNNING then
        v12(ClientStore:getState().Game.startTime + 45 - Workspace:GetServerTimeNow())
    else
        ClientSyncEvents.MatchStateChange:connect(function(p15) -- line: 256
            -- upvalues: v12 (copy), MatchState (copy)
            if p15.matchState == MatchState.RUNNING then
                v12(45)
            end
        end)
    end
end

function self.setupNameTags(p16) -- line: 263
    -- upvalues: WatchCharacter (copy), WatchPlayer (copy), Players (copy), InfectedTeamId (copy)
    WatchCharacter(function(p17, _) -- line: 265
        -- upvalues: p16 (copy), Players (copy), InfectedTeamId (copy)
        if p17 ~= Players.LocalPlayer then
            p16:checkHideNameTag(p17)

            return
        end

        local Team = p17:GetAttribute("Team")
        local InfectedVariantType = p17:GetAttribute("InfectedVariantType")

        if Team == InfectedTeamId.INFECTED then
            task.delay(0.5, function() -- line: 270
                -- upvalues: InfectedVariantType (copy), p16 (copy)
                p16:applyInfectedBoosts(InfectedVariantType)
            end)
            p16:applyAbilities(InfectedVariantType)

            if not p16.isInfectedClassSelectSetup then
                p16:setupInfectedClassSelect()
            end
        end
    end)
    WatchPlayer(function(p19, p20) -- line: 283
        -- upvalues: p16 (copy), Players (copy)
        p20:GiveTask(p19:GetAttributeChangedSignal("Team"):Connect(function(_) -- line: 284
            -- upvalues: p19 (copy), p16 (copy), Players (copy)
            if p19 ~= Players.LocalPlayer then
                p16:checkHideNameTag(p19)

                return
            end

            for v19, player in (Players:GetPlayers()) do
                local _ = v19 - 1

                p16:checkHideNameTag(player)
            end
        end))
    end)
end

function self.setupDeathMarkers(_) -- line: 301
    -- upvalues: Flamework (copy), ConstraintType (copy), IndicatorTransparencyFunctions (copy), IndicatorUIType (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), EntityUtil (copy), BedwarsImageId (copy)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p23) -- line: 303
        -- upvalues: Flamework (copy), ConstraintType (copy), IndicatorTransparencyFunctions (copy), IndicatorUIType (copy), KnitClient2 (copy), Players (copy), EntityUtil (copy), BedwarsImageId (copy)
        local v20 = EntityUtil:getEntity(p23.entityInstance)

        if v20 ~= nil then
            v20 = v20:getPlayer()
        end

        if not v20 then
            return nil
        end

        local teamIdBefore = p23.teamIdBefore
        local v21 = if teamIdBefore == "" or not teamIdBefore then KnitClient2.Controllers.TeamController:getPlayerTeam(v20) else KnitClient2.Controllers.TeamController:getTeamById(p23.teamIdBefore)
        local v22 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v21 ~= v22 then
            return nil
        end

        local v23 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController")
        local t6 = {
            uiType = IndicatorUIType.Icon
        }
        local t7 = {
            icon = BedwarsImageId.SKULL_VECTOR_ICON
        }

        t7.color3 = if v22 ~= nil then v22.color else v22
        t7.transparency = IndicatorTransparencyFunctions:combine(IndicatorTransparencyFunctions:fadeOutDistance(75, 125, 0, 0.5), IndicatorTransparencyFunctions:fadeOverTime(4, 1))
        t7.distanceRelativeToPlayer = true
        t7.scaleWithAlpha = true
        t7.scaleOnFade = false
        t6.uiConfig = t7
        t6.attachTo = p23.cframe.Position
        t6.constraintType = ConstraintType.Constrained

        local v24 = v23:addIndicator(t6)

        task.delay(6, function() -- line: 341
            -- upvalues: v24 (copy)
            v24:destroy()
        end)
    end)
end

function self.checkHideNameTag(_, p25) -- line: 346
    -- upvalues: Players (copy), EntityUtil (copy)
    if p25.Team ~= Players.LocalPlayer.Team then
        local v25 = EntityUtil:getEntity(p25)

        if v25 then
            v25:hideNametag()
        end
    end
end

function self.leap(_, p27, p28) -- line: 354
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), StarterPlayer (copy), AnimationType (copy), CatBalance (copy), GameSound (copy)
    local _CFrame = CFrame
    local HumanoidRootPartPosition, HumanoidRootPartPosition2 = p27.HumanoidRootPart.Position, p27.HumanoidRootPart.Position

    p27.HumanoidRootPart.CFrame = _CFrame.lookAt(HumanoidRootPartPosition, HumanoidRootPartPosition2 + p28 * Vector3.new(1, 0, 1))
    p27.Humanoid.JumpHeight = 0.5
    p27.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)

    local HumanoidRootPart = p27.HumanoidRootPart
    local Unit = p28.Unit
    local PrimaryPart = p27.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.AssemblyMass
    end

    if PrimaryPart == nil then
        PrimaryPart = 1
    end

    local POUNCE_SPEED = CatBalance.POUNCE_SPEED

    HumanoidRootPart:ApplyImpulse(Unit * Vector3.new(1, 0, 1) * PrimaryPart * POUNCE_SPEED)
    KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
    AudioManager:playAudio(RandomUtil.fromList(unpack({
        GameSound.CAT_POUNCE_1,
        GameSound.CAT_POUNCE_2,
        GameSound.CAT_POUNCE_3
    })), {
        position = p27.HumanoidRootPart.Position
    })
    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.DAGGER_CHARGE)
end

function self.pounce(p29, p30) -- line: 382
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy)
    local v26 = if p30 == nil then Workspace.CurrentCamera.CFrame.LookVector else p30
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    p29:leap(Character, v26)
    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
end

function self.applyAbilities(p31, p32) -- line: 393
    -- upvalues: Flamework (copy), KnitClient (copy), Workspace (copy), AbilityId (copy), InfectedVariantType (copy), BedwarsImageId (copy)
    local v27 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbilities()

    local function v28(p33) -- line: 396
        p33.maid:DoCleaning()
    end

    for _, v29 in v27 do
        v29.maid:DoCleaning()
    end

    p31.abilityMaid:DoCleaning()

    if p32 == InfectedVariantType.TANK then
        p31.abilityMaid:GiveTask(KnitClient.Controllers.FootstepsController.footstepModifier:addModifier({
            localVolumeMultiplier = 3
        }))
    end

    if p32 == InfectedVariantType.RUSH then
        p31.abilityMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CAT_POUNCE, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = BedwarsImageId.CAT_POUNCE
            },
            getExtraData = function() -- getExtraData | line: 416
                -- upvalues: Workspace (copy)
                return {
                    direction = Workspace.CurrentCamera.CFrame.LookVector
                }
            end
        }):expect())
        p31.abilityMaid:GiveTask(KnitClient.Controllers.FootstepsController.footstepModifier:addModifier({
            localVolumeMultiplier = 0.25
        }))
    end

    if p32 == InfectedVariantType.DISRUPTOR then
        p31.abilityMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.DISRUPTOR_EXPLOSION_EMP, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = BedwarsImageId.DISRUPTOR_EMP
            }
        }):expect())
    end

    if p32 == InfectedVariantType.PROWLER then
        p31.abilityMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.PROWLER_MARK, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = BedwarsImageId.BOUNTY_HUNTER_MARKER
            }
        }):expect())
    end
end

function self.applyInfectedBoosts(p34, p35) -- line: 445
    -- upvalues: KnitClient2 (copy), InfectedVariantType (copy)
    p34.boostMaid:DoCleaning()

    local v30 = if p35 == InfectedVariantType.TANK then 0.95
        elseif p35 == InfectedVariantType.RUSH then 1.25
        elseif p35 == InfectedVariantType.DISRUPTOR or p35 == InfectedVariantType.PROWLER then 1
        else 0

    p34.boostMaid:GiveTask(KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
        airJumps = 1,
        jumpHeightMultiplier = 1.4
    }))
    p34.boostMaid:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = v30
    }))
end

function self.setupInfectedClassSelect(p36) -- line: 474
    -- upvalues: Flamework (copy), Players (copy), RunService (copy), InfectedConstants (copy)
    p36.isInfectedClassSelectSetup = true
    RunService.Heartbeat:Connect(function() -- line: 477
        -- upvalues: p36 (copy), Flamework (copy), Players (copy), InfectedConstants (copy)
        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        local Position = Character:GetPivot().Position
        local v31 = false

        for v32, v33 in p36.infectedSpawns do
            local _ = v32 - 1

            if (Position - v33.Position).Magnitude <= InfectedConstants.CLASS_SELECT_SPAWN_RADIUS then
                v31 = true
                break
            end
        end

        if v31 then
            if not p36.actionButton then
                p36:enableClassSelectButton()
            end
        else
            local actionButton = p36.actionButton

            if actionButton ~= nil then
                actionButton:DoCleaning()
            end

            p36.actionButton = nil
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("InfectedClassSelection")
        end
    end)
end

function self.enableClassSelectButton(p37) -- line: 512
    -- upvalues: Flamework (copy), ActionButton (copy), GamepadAction (copy), src2 (copy), InfectedClassSelection (copy)
    p37.actionButton = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(ActionButton, {
        actionName = "ClassSelectToggle",
        text = "Change Class",
        interactionKey = Enum.KeyCode.B,
        gamepadInteractionKey = GamepadAction.CloseMenu,
        onActivated = function() -- onActivated | line: 517
            -- upvalues: Flamework (copy), InfectedClassSelection (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "InfectedClassSelection",
                app = InfectedClassSelection
            }, {})
        end
    }))
end

KnitClient.CreateController(self.new())

return nil
