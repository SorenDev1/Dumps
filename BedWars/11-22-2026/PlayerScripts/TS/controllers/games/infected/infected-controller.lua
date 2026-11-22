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
    __tostring = function() -- __tostring | line: 58
        return "InfectionController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 64
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 68
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy), LoggerProvider (copy)
    GameKnitController.constructor(p1, { GameType.INFECTED })
    p1.Name = "InfectionController"
    p1.boostMaid = Maid.new()
    p1.abilityMaid = Maid.new()
    p1.isInfectedClassSelectSetup = false
    p1.infectedSpawns = {}
    p1.logger = LoggerProvider.getLogger("InfectedController")
end

function self.KnitStart(p2) -- line: 77
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 80
    -- upvalues: Flamework (copy), AudioCategory (copy), AnimationUtil (copy), AnnouncementVariant (copy), AudioManager (copy), KnitClient (copy), inspect (copy), Players (copy), ClientSyncEvents (copy), CircleCountdownAnnouncement (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKit (copy), InfectedConstants (copy), InfectedTeamId (copy), default2 (copy)
    p3:setupEnvironment()
    p3:setupBaseIndicators()
    p3:setupNameTags()
    p3:setupDeathMarkers()
    p3:setupHumanRevealInterval()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/announcement/announcement-controller@AnnouncementController"):setDefaultUI(AnnouncementVariant.countdown.type, CircleCountdownAnnouncement)
    default2.Client:OnEvent("DisruptorPlayEffects", function(p4) -- line: 88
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
    default2.Client:WaitFor("GetInfectedSpawns"):andThen(function(p5) -- line: 98
        return p5:CallServerAsync()
    end):andThen(function(p6) -- line: 100
        -- upvalues: p3 (copy)
        p3.infectedSpawns = p6
    end):catch(function(p7) -- line: 102
        -- upvalues: p3 (copy), inspect (copy), Players (copy)
        p3.logger:Error("Local player {userId} failed to retrieve infected spawn locations with error reason: {err}", Players.LocalPlayer.UserId, inspect(p7))
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p8) -- line: 105
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), InfectedConstants (copy), InfectedTeamId (copy)
        if p8.userCharacter ~= Players.LocalPlayer.Character or p8:isCancelled() then
            return nil
        end

        if p8.ability == AbilityId.CAT_POUNCE then
            if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.INFECTED_RUSH) then
                p3:pounce()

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

function self.setupHumanRevealInterval(_) -- line: 128
    -- upvalues: KnitClient (copy), KnitClient2 (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), ClientStore (copy), InfectedTeamId (copy), getItemMeta (copy), ItemType (copy), MatchState (copy), images (copy)
    local v3 = KnitClient2.Controllers.MapController:getCFrame("center"):expect()

    if not v3 then
        return nil
    end

    local v4 = false

    local function v5() -- line: 135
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
        task.delay(v8, function() -- line: 159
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

    ClientSyncEvents.MatchStateChange:connect(function(p10) -- line: 197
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

function self.setupEnvironment(_) -- line: 205
    -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy), HalloweenEventEnvironment (copy)
    KnitClient.Controllers.EnvironmentController:setupEnvironment(HalloweenEventEnvironment)
    AudioManager:playAudio(GameSound.GRAVEYARD_AMBIENCE_LOOP, {
        looped = true
    })
    KnitClient.Controllers.BackgroundMusicController:startMusic(GameSound.INFECTED_HALLOWEEN_MUSIC)
end

function self.setupBaseIndicators(_) -- line: 212
    -- upvalues: Flamework (copy), ComponentUtil (copy), ConstraintType (copy), IndicatorTransparencyFunctions (copy), IndicatorUIType (copy), Maid (copy), Workspace (copy), ClientSyncEvents (copy), ClientStore (copy), default (copy), BedwarsImageId (copy), MatchState (copy)
    local function v12(p13) -- line: 213
        -- upvalues: Flamework (copy), ComponentUtil (copy), ConstraintType (copy), IndicatorTransparencyFunctions (copy), IndicatorUIType (copy), Maid (copy), default (copy), BedwarsImageId (copy)
        local v13 = Maid.new()
        local v14 = ComponentUtil:getAllComponents(default)

        local function v15(p14) -- line: 216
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

        task.delay(p13, function() -- line: 234
            -- upvalues: v13 (copy)
            v13:DoCleaning()
        end)

        return v13
    end

    if ClientStore:getState().Game.matchState == MatchState.RUNNING then
        v12(ClientStore:getState().Game.startTime + 45 - Workspace:GetServerTimeNow())
    else
        ClientSyncEvents.MatchStateChange:connect(function(p15) -- line: 247
            -- upvalues: v12 (copy), MatchState (copy)
            if p15.matchState == MatchState.RUNNING then
                v12(45)
            end
        end)
    end
end

function self.setupNameTags(p16) -- line: 254
    -- upvalues: WatchCharacter (copy), WatchPlayer (copy), Players (copy), InfectedTeamId (copy)
    WatchCharacter(function(p17, _) -- line: 256
        -- upvalues: p16 (copy), Players (copy), InfectedTeamId (copy)
        if p17 ~= Players.LocalPlayer then
            p16:checkHideNameTag(p17)

            return
        end

        local Team = p17:GetAttribute("Team")
        local InfectedVariantType = p17:GetAttribute("InfectedVariantType")

        if Team == InfectedTeamId.INFECTED then
            task.delay(0.5, function() -- line: 261
                -- upvalues: InfectedVariantType (copy), p16 (copy)
                p16:applyInfectedBoosts(InfectedVariantType)
            end)
            p16:applyAbilities(InfectedVariantType)

            if not p16.isInfectedClassSelectSetup then
                p16:setupInfectedClassSelect()
            end
        end
    end)
    WatchPlayer(function(p19, p20) -- line: 274
        -- upvalues: p16 (copy), Players (copy)
        p20:GiveTask(p19:GetAttributeChangedSignal("Team"):Connect(function(_) -- line: 275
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

function self.setupDeathMarkers(_) -- line: 292
    -- upvalues: Flamework (copy), ConstraintType (copy), IndicatorTransparencyFunctions (copy), IndicatorUIType (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), EntityUtil (copy), BedwarsImageId (copy)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p23) -- line: 294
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

        task.delay(6, function() -- line: 332
            -- upvalues: v24 (copy)
            v24:destroy()
        end)
    end)
end

function self.checkHideNameTag(_, p25) -- line: 337
    -- upvalues: Players (copy), EntityUtil (copy)
    if p25.Team ~= Players.LocalPlayer.Team then
        local v25 = EntityUtil:getEntity(p25)

        if v25 then
            v25:hideNametag()
        end
    end
end

function self.leap(_, p27, p28) -- line: 345
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), StarterPlayer (copy), AnimationType (copy), GameSound (copy)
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

    HumanoidRootPart:ApplyImpulse(Unit * Vector3.new(1, 0, 1) * PrimaryPart * 70)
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

function self.pounce(p29) -- line: 372
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy)
    local Character = Players.LocalPlayer.Character
    local LookVector = Workspace.CurrentCamera.CFrame.LookVector

    if not Character then
        return nil
    end

    p29:leap(Character, LookVector)
    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
end

function self.applyAbilities(p30, p31) -- line: 381
    -- upvalues: Flamework (copy), KnitClient (copy), Workspace (copy), AbilityId (copy), InfectedVariantType (copy), BedwarsImageId (copy)
    local v26 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbilities()

    local function v27(p32) -- line: 384
        p32.maid:DoCleaning()
    end

    for _, v28 in v26 do
        v28.maid:DoCleaning()
    end

    p30.abilityMaid:DoCleaning()

    if p31 == InfectedVariantType.TANK then
        p30.abilityMaid:GiveTask(KnitClient.Controllers.FootstepsController.footstepModifier:addModifier({
            localVolumeMultiplier = 3
        }))
    end

    if p31 == InfectedVariantType.RUSH then
        p30.abilityMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CAT_POUNCE, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = BedwarsImageId.CAT_POUNCE
            },
            getExtraData = function() -- getExtraData | line: 404
                -- upvalues: Workspace (copy)
                return {
                    direction = Workspace.CurrentCamera.CFrame.LookVector
                }
            end
        }):expect())
        p30.abilityMaid:GiveTask(KnitClient.Controllers.FootstepsController.footstepModifier:addModifier({
            localVolumeMultiplier = 0.25
        }))
    end

    if p31 == InfectedVariantType.DISRUPTOR then
        p30.abilityMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.DISRUPTOR_EXPLOSION_EMP, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = BedwarsImageId.DISRUPTOR_EMP
            }
        }):expect())
    end

    if p31 == InfectedVariantType.PROWLER then
        p30.abilityMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.PROWLER_MARK, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = BedwarsImageId.BOUNTY_HUNTER_MARKER
            }
        }):expect())
    end
end

function self.applyInfectedBoosts(p33, p34) -- line: 433
    -- upvalues: KnitClient2 (copy), InfectedVariantType (copy)
    p33.boostMaid:DoCleaning()

    local v29 = if p34 == InfectedVariantType.TANK then 0.95
        elseif p34 == InfectedVariantType.RUSH then 1.25
        elseif p34 == InfectedVariantType.DISRUPTOR or p34 == InfectedVariantType.PROWLER then 1
        else 0

    p33.boostMaid:GiveTask(KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
        airJumps = 1,
        jumpHeightMultiplier = 1.4
    }))
    p33.boostMaid:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = v29
    }))
end

function self.setupInfectedClassSelect(p35) -- line: 462
    -- upvalues: Flamework (copy), Players (copy), RunService (copy), InfectedConstants (copy)
    p35.isInfectedClassSelectSetup = true
    RunService.Heartbeat:Connect(function() -- line: 465
        -- upvalues: p35 (copy), Flamework (copy), Players (copy), InfectedConstants (copy)
        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        local Position = Character:GetPivot().Position
        local v30 = false

        for v31, v32 in p35.infectedSpawns do
            local _ = v31 - 1

            if (Position - v32.Position).Magnitude <= InfectedConstants.CLASS_SELECT_SPAWN_RADIUS then
                v30 = true
                break
            end
        end

        if v30 then
            if not p35.actionButton then
                p35:enableClassSelectButton()
            end
        else
            local actionButton = p35.actionButton

            if actionButton ~= nil then
                actionButton:DoCleaning()
            end

            p35.actionButton = nil
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("InfectedClassSelection")
        end
    end)
end

function self.enableClassSelectButton(p36) -- line: 500
    -- upvalues: Flamework (copy), ActionButton (copy), GamepadAction (copy), src2 (copy), InfectedClassSelection (copy)
    p36.actionButton = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(ActionButton, {
        actionName = "ClassSelectToggle",
        text = "Change Class",
        interactionKey = Enum.KeyCode.B,
        gamepadInteractionKey = GamepadAction.CloseMenu,
        onActivated = function() -- onActivated | line: 505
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
