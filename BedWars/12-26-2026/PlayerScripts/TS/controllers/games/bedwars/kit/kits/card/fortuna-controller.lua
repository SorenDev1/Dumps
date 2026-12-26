-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioCategory, AudioManager, RandomUtil = out.AnimationUtil, out.AudioCategory, out.AudioManager, out.RandomUtil
local UILayers = out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "catrom", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutSine, Linear = v1.InOutSine, v1.Linear
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, ReplicatedStorage, RunService = services.ContextActionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "card", "card-util")
local CardConstants, CardUpgradeType, CardUtil = v2.CardConstants, v2.CardUpgradeType, v2.CardUtil
local RaycastUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "raycast", "raycast-util").RaycastUtil
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local CardSelectionApp = RuntimeLib.import(script, script.Parent, "ui", "card-selection").CardSelectionApp
local CardTarget = RuntimeLib.import(script, script.Parent, "ui", "card-target").CardTarget
local CardKit = RuntimeLib.import(script, script.Parent, "ui", "card-tracker").CardKit
local CardUpgradesApp = RuntimeLib.import(script, script.Parent, "ui", "card-upgrades").CardUpgradesApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 55
        return "FortunaController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 61
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 65
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.CARD)
    p1.Name = "FortunaController"
    p1.cards = {}
    p1.cardMaids = {}
    p1.upgradeAvailable = false
    p1.seeUpgradesAbilityMounted = false
    p1.currentTier = 0
    p1.isPreloaded = false
end

function self.KnitStart(p2) -- line: 75
    -- upvalues: ClientSyncEvents (copy), AbilityId (copy), BaseKitController (copy)
    ClientSyncEvents.AbilityEnabled:connect(function(p3) -- line: 76
        -- upvalues: p2 (copy), AbilityId (copy)
        if p3.ability.abilityId ~= AbilityId.CARD_THROW then
            return nil
        end

        p3.ability.getExtraData = function() -- line: 80
            -- upvalues: p2 (copy)
            return {
                targetEntityInstance = p2.target
            }
        end
    end)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p4, p5) -- line: 88
    -- upvalues: ClientSyncEvents (copy), ClientStore (copy), AbilityId (copy), default3 (copy)
    p5:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p6) -- line: 90
        -- upvalues: p4 (copy), AbilityId (copy)
        if p6:isCancelled() or p6.ability ~= AbilityId.CARD_THROW then
            return nil
        end

        if not p4.target then
            p6:setCancelled(true)
        end
    end))

    local connection = default3.Client:Get("CardUpgradeUpdate"):Connect(function(p7) -- line: 101
        -- upvalues: p4 (copy), ClientStore (copy)
        p4.upgradeAvailable = p7.upgradeAvailable

        if p7.upgradeAvailable and p7.currentTier > p4.currentTier then
            p4.currentTier = p7.currentTier
            p4:playUpgradeEffect()
        end

        ClientStore:dispatch({
            type = "KitCardSetAvailableUpgrades",
            availableUpgrades = p7.availableUpgrades,
            choiceTier = p7.choiceTier,
            rerolls = p7.rerolls,
            rerollKillProgress = p7.rerollKillProgress
        })
        ClientStore:dispatch({
            type = "KitCardSetUpgrades",
            upgrades = p7.upgrades
        })

        if not p4.seeUpgradesAbilityMounted and #p7.upgrades > 0 then
            p4:mountSeeUpgradesAbility()
            p4.seeUpgradesAbilityMounted = true
        end
    end)

    p5:GiveTask(function() -- line: 125
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)
    p5:GiveTask(p4:initializeAll())
end

function self.onKitLocalDeactivated(p8) -- line: 131
    -- upvalues: Flamework (copy), ClientStore (copy)
    p8:removeTarget()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("CardSelection")
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("CardUpgrades")
    ClientStore:dispatch({
        type = "KitCardSetAvailableUpgrades",
        choiceTier = nil,
        rerolls = 0,
        rerollKillProgress = 0,
        availableUpgrades = {}
    })
    ClientStore:dispatch({
        type = "KitCardSetUpgrades",
        upgrades = {}
    })
    p8.upgradeAvailable = false
    p8.seeUpgradesAbilityMounted = false
    p8.currentTier = 0
end

function self.onKitReplicationActivated(p9, p10) -- line: 150
    -- upvalues: RuntimeLib (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), PlayerEntity (copy), BedwarsKit (copy), default3 (copy), GameSound (copy)
    p10:GiveTask(Players.PlayerRemoving:Connect(function(p11) -- line: 151
        -- upvalues: p9 (copy)
        return p9:destroyCards(p11)
    end))
    p10:GiveTask(ClientSyncEvents.SharedStatefulEntityDeath:connect(function(p12) -- line: 155
        -- upvalues: p9 (copy), RuntimeLib (copy), PlayerEntity (copy)
        if p12:isCancelled() then
            return nil
        end

        if RuntimeLib.instanceof(p12.entity, PlayerEntity) then
            p9:destroyCards((p12.entity:getPlayer()))
        end
    end))

    local connection = default3.Client:Get("CardThrow"):Connect(function(p13) -- line: 165
        -- upvalues: p9 (copy), Players (copy)
        if p13.throwerPlayer == Players.LocalPlayer then
            p9:removeTarget()
        end

        p9:useAbility(p13.throwerPlayer, p13.targetEntityInstance, p13.deck)
    end)

    p10:GiveTask(function() -- line: 171
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)
    p10:GiveTask(KnitClient.Controllers.KitController:watchKit(function(_, p15) -- line: 175
        -- upvalues: p9 (copy), KnitClient (copy), AnimationType (copy), BedwarsKit (copy), GameSound (copy)
        if p15 == BedwarsKit.CARD and not p9.isPreloaded then
            KnitClient.Controllers.PreloadController:runPreload({
                sounds = {
                    GameSound.CARD_UPGRADE_AVAILABLE,
                    GameSound.CARD_UPGRADE_SELECT,
                    GameSound.CARD_TURN,
                    GameSound.CARD_THROW_1,
                    GameSound.CARD_THROW_2,
                    GameSound.CARD_THROW_3,
                    GameSound.CARD_THROW_4,
                    GameSound.CARD_THROW_5,
                    GameSound.DECAY_CARD_UPGRADE_AVAILABLE,
                    GameSound.DECAY_CARD_UPGRADE_SELECT,
                    GameSound.DECAY_CARD_THROW_1,
                    GameSound.DECAY_CARD_THROW_2,
                    GameSound.DECAY_CARD_THROW_3,
                    GameSound.DECAY_CARD_THROW_4,
                    GameSound.DECAY_CARD_TURN
                },
                animations = { AnimationType.CARD_THROW }
            })
            p9.isPreloaded = true
        end
    end))
end

function self.onKitReplicationDeactivated(p16) -- line: 185
    for v6 in p16.cards do
        p16:destroyCards(v6)
    end
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 190
end

function self.onAbilityUsed(_, p21, p22) -- line: 192
    -- upvalues: Flamework (copy), UILayers (copy), Players (copy), AbilityId (copy), CardUpgradesApp (copy)
    if p22:isCancelled() or p21 ~= Players.LocalPlayer.Character then
        return nil
    end

    if p22.ability == AbilityId.CARD_UPGRADES then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "CardUpgrades",
            app = CardUpgradesApp,
            layer = UILayers.MAIN
        }, {
            AppId = "CardUpgrades"
        })
    end
end

function self.playUpgradeEffect(_) -- line: 214
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), BedwarsKitSkinMeta (copy), GameSound (copy), EffectUtil (copy)
    local LocalPlayer = Players.LocalPlayer
    local card = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(LocalPlayer)].card
    local Character = LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if Character then
        local v8 = if card == nil then card else card.upgradeEffect

        if v8 == nil then
            v8 = ReplicatedStorage.Assets.Effects.CardUpgrade
        end

        local clone = v8:Clone()

        clone:PivotTo(Character:GetPivot())
        clone.Parent = Character
        EffectUtil:playEffects({
            clone
        }, nil, {
            sizeMultiplier = 1,
            destroyAfterSec = 1
        })
    end

    if card ~= nil then
        card = card.upgrade_available
    end

    if card == nil then
        card = GameSound.CARD_UPGRADE_AVAILABLE
    end

    AudioManager:playAudio(card, {
        position = nil
    })
end

function self.initializeAll(p24) -- line: 253
    -- upvalues: Flamework (copy), UILayers (copy), default (copy), Maid (copy), src2 (copy), ContextActionService (copy), Players (copy), RunService (copy), Workspace (copy), EntityUtil (copy), CardConstants (copy), RaycastUtil (copy), GameWorldUtil (copy), CardSelectionApp (copy), CardTarget (copy), CardKit (copy)
    local LocalPlayer = Players.LocalPlayer
    local v9 = Maid.new()
    local v10 = LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v10 then
        default.Warn("Timed out waiting for " .. LocalPlayer:GetFullName() .. ".PlayerGui")

        return v9
    end

    local v11 = src2.mount(src2.createElement(CardKit), v10)

    v9:GiveTask(function() -- line: 263
        -- upvalues: v11 (copy), src2 (copy)
        src2.unmount(v11)
    end)

    local n1 = 0

    v9:GiveTask(RunService.Heartbeat:Connect(function(p25) -- line: 268
        -- upvalues: p24 (copy), LocalPlayer (copy), n1 (ref), src2 (copy), Players (copy), Workspace (copy), EntityUtil (copy), CardConstants (copy), RaycastUtil (copy), GameWorldUtil (copy), CardTarget (copy)
        n1 += p25

        if not (n1 < 0.05) then
            n1 -= 0.05

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame
            end

            if CurrentCamera then
                local Character = LocalPlayer.Character
                local PrimaryPart

                if Character ~= nil then
                    PrimaryPart = Character.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end
                else
                    PrimaryPart = Character
                end

                if PrimaryPart then
                    local v12 = EntityUtil:getLocalPlayerEntity()

                    if v12 then
                        local v13 = GameWorldUtil.getEntitiesWithinRadius(CurrentCamera.Position, CardConstants.BASE_RANGE)
                        local Unit = Ray.new(CurrentCamera.Position, CurrentCamera.LookVector).Unit
                        local LookVector = CurrentCamera.LookVector
                        local n2 = 1e999
                        local v14

                        for _, v15 in v13 do
                            local PlayerFromCharacter = Players:GetPlayerFromCharacter(v15:getInstance())

                            if PlayerFromCharacter ~= nil then
                                PlayerFromCharacter = PlayerFromCharacter:HasTag("PlayerHidden")
                            end

                            if not PlayerFromCharacter and v12:canAttack(v15) then
                                local Position = v15:getInstance():GetPivot().Position

                                if not ((Position - CurrentCamera.Position):Dot(LookVector) < 0) then
                                    local v16 = Unit:ClosestPoint(Position)
                                    local Magnitude = (Position - v16).Magnitude

                                    if not (CardConstants.BASE_RANGE < Magnitude) then
                                        local v17 = Magnitude + (Unit.Origin - v16).Magnitude / 3

                                        if not (n2 <= v17) and RaycastUtil.isUnblocked(Character, v15) then
                                            n2 = v17
                                            v14 = v15:getInstance()
                                        end
                                    end
                                end
                            end
                        end

                        if p24.target ~= v14 then
                            p24:removeTarget()

                            if v14 then
                                p24.targetIcon = src2.mount(src2.createElement(CardTarget), v14.PrimaryPart)
                            end
                        end

                        p24.target = v14

                        return
                    end
                end
            end

            p24:removeTarget()
        end

        return nil
    end))
    ContextActionService:BindAction("card-upgrade-open", function(_, p27, _) -- line: 352
        -- upvalues: p24 (copy), Flamework (copy), UILayers (copy), CardSelectionApp (copy)
        if p27 == Enum.UserInputState.Begin and p24.upgradeAvailable then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "CardSelection",
                app = CardSelectionApp,
                layer = UILayers.MAIN
            }, {
                AppId = "CardSelection"
            })
        end
    end, false, unpack(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("KitSecondary") or {}))
    v9:GiveTask(function() -- line: 365
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("card-upgrade-open")
    end)

    return v9
end

function self.mountSeeUpgradesAbility(_) -- line: 370
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local v20 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local CARD_UPGRADES = AbilityId.CARD_UPGRADES
    local t4 = {}

    for v21, v22 in AbilityMeta[AbilityId.CARD_UPGRADES].triggerConfig do
        t4[v21] = v22
    end

    v20:enableAbility(CARD_UPGRADES, t4):expect()
end

function self.removeTarget(p30) -- line: 379
    -- upvalues: src2 (copy)
    p30.target = nil

    if p30.targetIcon then
        src2.unmount(p30.targetIcon)
        p30.targetIcon = nil
    end
end

function self.useAbility(p31, p32, p33, p34) -- line: 386
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy), CardUpgradeType (copy), CardUtil (copy)
    local Character = p32.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    p31:destroyCards(p32)

    local v23 = AnimationUtil:playAnimation(p32, GameAnimationUtil:getAssetId(AnimationType.CARD_THROW), {
        looped = false
    })

    if v23 ~= nil then
        v23:AdjustSpeed(1.3 * p34.throw.speedMultiplier)
    end

    local v24 = CardUtil.getThrowValues(p34)
    local v25 = v24.delay * 0.5
    local X = p31:getCardModel(p32).Size.X
    local upgrades = p34.upgrades
    local OVERSIZED = CardUpgradeType.OVERSIZED
    local v26

    if table.find(upgrades, OVERSIZED) ~= nil then
        v26 = 0.375 * 2.5
        X *= 3
    else
        v26 = 0.375
    end

    local upgrades2 = p34.upgrades
    local MINISIZED = CardUpgradeType.MINISIZED

    if table.find(upgrades2, MINISIZED) ~= nil then
        v26 /= 2
        X /= 2
    end

    local v29 = math.min(v26, 3.141592653589793 / math.max(1, p34.throw.cardCount - 1))
    local v33 = math.max(3.5, (X + 0.2) / (math.sin(v29 / 2) * 2))
    local v34 = false
    local n3 = 0

    while true do
        if v34 then
            n3 += 1
        else
            v34 = true
        end

        if not (n3 < p34.throw.cardCount) then
            break
        end

        local v35 = v24.interval * n3
        local v36 = (n3 - (p34.throw.cardCount - 1) / 2) * v29
        local v37 = math.sin(v36) * v33
        local v38 = p31:createCard(p32, Character, math.cos(v36) * v33, v37, -math.deg(v36), v35, v25, p34, n3 == p34.throw.cardCount - 1)

        task.delay(v35 + v24.delay, function() -- line: 441
            -- upvalues: p31 (copy), p32 (copy), p33 (copy), p34 (copy), v38 (copy)
            p31:throwCard(v38, p32, p33, p34)
        end)
    end
end

function self.throwCard(p35, p36, p37, p38, p39) -- line: 447
    -- upvalues: AudioCategory (copy), AudioManager (copy), RandomUtil (copy), KnitClient (copy), src (copy), InOutSine (copy), TweenService (copy), default2 (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), CardUtil (copy), GameSound (copy)
    local v39 = p35.cardMaids[p36]

    if not (v39 and p36.Parent) then
        return nil
    end

    local v40 = CardUtil.getThrowValues(p39)
    local v41 = math.random() * 0.1 + 0.05

    if math.random() < 0.5 then
        v41 *= -1
    end

    local v42 = EntityUtil:getEntity(p38)
    local v43 = EntityUtil:getEntity(p37)
    local v44 = not (if v42 == nil then v42 else v42:isAlive())

    if not v44 then
        v44 = not (if v43 == nil then v43 else v43:isAlive())
    end

    if v44 then
        p35:destroyCards(p37)
    else
        local Position = p38:GetPivot().Position
        local v45 = (p36.Position - Position).Magnitude / 100
        local v46 = v41 * v45
        local v52 = Vector3.new((p36.Position.X + Position.X) / 2, (p36.Position.Y + Position.Y) / 2, (p36.Position.Z + Position.Z) / 2) + Vector3.new(v46, math.random(0, 8) * v45, v46)
        local v56 = Vector3.new((p36.Position.X + Position.X) / (2 + v46), (p36.Position.Y + Position.Y) / 2, (p36.Position.Z + Position.Z) / (2 + v46))

        v39.floatAnimation = nil
        v39.turnAnimation = nil

        local v58 = TweenService:Create(p36, TweenInfo.new(v40.raiseDuration, Enum.EasingStyle.Bounce, Enum.EasingDirection.In), {
            Position = p36.Position + Vector3.new(0, 1, 0)
        })

        v39.raiseAnimation = function() -- line: 497
            -- upvalues: v58 (copy)
            return v58:Cancel()
        end

        v58:Play()
        v58.Completed:Wait()

        if p35.cardMaids[p36] == v39 and p36.Parent then
            if not (v42:isAlive() and v43:isAlive()) then
                p35:destroyCards(p37)
            else
                local v59 = src.new({
                    p36.Position,
                    v56,
                    v52,
                    p38:GetPivot().Position
                }, nil)
                local Tail = p36:FindFirstChild("Tail")
                local OuterTail = p36:FindFirstChild("OuterTail")
                local EffectTail = p36:FindFirstChild("EffectTail")

                if Tail and OuterTail and EffectTail then
                    Tail.Enabled = true
                    OuterTail.Enabled = true
                    EffectTail.Enabled = true

                    local card = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(p37)].card

                    if card ~= nil then
                        card = card.throw_sound
                    end

                    if card == nil then
                        card = {
                            GameSound.CARD_THROW_1,
                            GameSound.CARD_THROW_2,
                            GameSound.CARD_THROW_3,
                            GameSound.CARD_THROW_4,
                            GameSound.CARD_THROW_5
                        }
                    end

                    AudioManager:playAudio(RandomUtil.fromList(unpack(card)), {
                        position = p36.Position,
                        category = AudioCategory.EFFECTS
                    })

                    local v61 = default2(v40.throwDuration, InOutSine, function(p40) -- line: 542
                        -- upvalues: p35 (copy), p36 (copy), v39 (copy), v59 (copy)
                        if p35.cardMaids[p36] ~= v39 or not p36.Parent then
                            return nil
                        end

                        p36.Transparency = p40

                        local v62 = v59:SolvePosition(p40)
                        local v63 = v62 + v59:SolveVelocity(p40) * Vector3.new(1, 1, 0)

                        p36.CFrame = CFrame.lookAt(v62, v63)
                    end, 0, 1)

                    v39.flightAnimation = function() -- line: 561
                        -- upvalues: v61 (copy)
                        return v61:Cancel()
                    end

                    v61:Wait()

                    if p35.cardMaids[p36] == v39 then
                        p36:Destroy()
                    end

                    return
                end

                p36:Destroy()
            end
        end
    end

    return nil
end

function self.getCardModel(_, p42) -- line: 571
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), BedwarsKitSkinMeta (copy)
    local card = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(p42)].card

    if card ~= nil then
        card = card.model
    end

    if card == nil then
        card = ReplicatedStorage.Assets.Misc.Card
    end

    return card
end

function self.createCard(p43, p44, p45, p46, p47, p48, p49, p50, p51, p52) -- line: 583
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), RunService (copy), TweenService (copy), Workspace (copy), default2 (copy), BedwarsKitSkinMeta (copy), CardUpgradeType (copy), GameSound (copy)
    local v66 = p43.cards[p44]

    if v66 == nil then
        v66 = {}
    end

    p43.cards[p44] = v66

    local clone = p43:getCardModel(p44):Clone()
    local v67 = Maid.new()

    p43.cardMaids[clone] = v67
    clone.Destroying:Once(function() -- line: 598
        -- upvalues: p43 (copy), p44 (copy), v66 (ref), clone (copy), v67 (copy)
        p43.cardMaids[clone] = nil
        v67:DoCleaning()

        local v68 = (table.find(v66, clone) or 0) - 1

        if v68 ~= -1 then
            table.remove(v66, v68 + 1)
        end

        if #v66 == 0 then
            p43.cards[p44] = nil
        end
    end)

    local upgrades = p51.upgrades

    local function v69(p53) -- line: 613
        -- upvalues: p52 (copy), clone (copy), CardUpgradeType (copy)
        if p53 == CardUpgradeType.OVERSIZED then
            clone.Size = clone.Size * Vector3.new(3, 3, 3)
        elseif p53 == CardUpgradeType.MINISIZED then
            clone.Size = clone.Size * Vector3.new(0.5, 0.5, 0.5)
        elseif p53 == CardUpgradeType.FIRE then
            if p52 then
                clone.Upgrades.Fire.Enabled = true
            end
        elseif p53 == CardUpgradeType.EXPLOSION and p52 then
            clone.Upgrades.Smoke.Enabled = true
        end
    end

    for v70, v71 in upgrades do
        v69(v71, v70 - 1, upgrades)
    end

    local upgrades2 = p51.upgrades
    local JACK_OF_ALL_TRADES = CardUpgradeType.JACK_OF_ALL_TRADES
    local v72 = if table.find(upgrades2, JACK_OF_ALL_TRADES) == nil then nil else Color3.fromHex("f4d35e")
    local upgrades3 = p51.upgrades
    local LIFE_STEAL = CardUpgradeType.LIFE_STEAL

    if table.find(upgrades3, LIFE_STEAL) ~= nil then
        v72 = Color3.fromHex("6ad400")
    end

    local upgrades4 = p51.upgrades
    local VOLLEY = CardUpgradeType.VOLLEY

    if table.find(upgrades4, VOLLEY) ~= nil then
        v72 = Color3.fromHex("5fd0ff")
    end

    local upgrades5 = p51.upgrades
    local MOONLIT = CardUpgradeType.MOONLIT

    if table.find(upgrades5, MOONLIT) ~= nil then
        v72 = Color3.fromHex("d9c7ff")
    end

    local v73

    if p52 then
        local upgrades = p51.upgrades
        local STICKY = CardUpgradeType.STICKY

        v73 = table.find(upgrades, STICKY) ~= nil
    else
        v73 = p52
    end

    if v73 then
        v72 = Color3.fromHex("8dc63f")
    end

    local v74

    if p52 then
        local upgrades = p51.upgrades
        local POISONOUS = CardUpgradeType.POISONOUS

        v74 = table.find(upgrades, POISONOUS) ~= nil
    else
        v74 = p52
    end

    if v74 then
        v72 = Color3.fromHex("78d64b")
    end

    local v75

    if p52 then
        local upgrades = p51.upgrades
        local DECAY = CardUpgradeType.DECAY

        v75 = table.find(upgrades, DECAY) ~= nil
    else
        v75 = p52
    end

    if v75 then
        v72 = Color3.fromHex("9b65d9")
    end

    local v76

    if p52 then
        local upgrades = p51.upgrades
        local ELECTRIFYING_I = CardUpgradeType.ELECTRIFYING_I
        local v77 = table.find(upgrades, ELECTRIFYING_I) ~= nil

        if v77 then
            v76 = v77
        else
            local upgrades = p51.upgrades
            local ELECTRIFYING_II = CardUpgradeType.ELECTRIFYING_II

            v76 = table.find(upgrades, ELECTRIFYING_II) ~= nil
        end
    else
        v76 = p52
    end

    if v76 then
        v72 = Color3.fromHex("6ee7ff")
    end

    if v72 then
        clone.Color = v72
        clone.PointLight.Color = v72
    end

    clone.Transparency = 1
    clone.Tail.Enabled = false
    clone.OuterTail.Enabled = false
    clone.EffectTail.Enabled = false

    local Descendants = clone:GetDescendants()

    local function v78(p54) -- line: 718
        return p54:IsA("Decal")
    end

    local t6 = {}
    local n4 = 0

    for v79, v80 in Descendants do
        local _ = v79 - 1

        if v80:IsA("Decal") == true then
            n4 += 1
            t6[n4] = v80
        end
    end

    local function v81(p55) -- line: 731
        return {
            decal = p55,
            transparency = p55.Transparency
        }
    end

    local v83 = table.create(#t6)

    for v84, v85 in t6 do
        local _ = v84 - 1

        v83[v84] = {
            decal = v85,
            transparency = v85.Transparency
        }
    end

    if #v83 > 0 then
        local function v86() -- line: 745
            -- upvalues: clone (copy), v83 (copy)
            for _, v87 in v83 do
                local decal, transparency = v87.decal, v87.transparency

                decal.Transparency = transparency + (1 - transparency) * clone.Transparency
            end
        end

        v67:GiveTask(clone:GetPropertyChangedSignal("Transparency"):Connect(v86))

        for _, v88 in v83 do
            local decal, transparency = v88.decal, v88.transparency

            decal.Transparency = transparency + (1 - transparency) * clone.Transparency
        end
    end

    clone.PointLight.Brightness = math.min(4, 4 / (p51.throw.cardCount / 5))
    clone.Parent = Workspace
    table.insert(v66, clone)

    local v90 = false
    local n5 = 0
    local v91 = math.random() * 0.15000000000000002 + 0.05
    local v92 = CFrame.Angles(0, math.rad(p48), 0)
    local _CFrame = p45.CFrame
    local new = CFrame.new
    local v93 = -p46

    clone:PivotTo(_CFrame * new((Vector3.new(p47, 0 + 1.15, v93))))
    task.delay(p49, function() -- line: 769
        -- upvalues: p43 (copy), p44 (copy), p45 (copy), p50 (copy), clone (copy), v67 (copy), AudioManager (copy), KnitClient (copy), TweenService (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        local card, AudioManager2, v94

        if p43.cardMaids[clone] ~= nil then
            if clone.Parent and p45.Parent then
                card = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(p44)].card
                AudioManager2 = AudioManager

                if card ~= nil then
                    card = card.turn_sound
                end

                v94 = false
            else
                v94 = true
            end
        else
            v94 = true
        end

        if v94 then
            return nil
        end

        if card == nil then
            card = GameSound.CARD_TURN
        end

        AudioManager2:playAudio(card, {
            position = p45.Position
        })

        local v96 = TweenService:Create(clone, TweenInfo.new(p50, Enum.EasingStyle.Sine), {
            Transparency = 0
        })

        v67.fadeAnimation = function() -- line: 791
            -- upvalues: v96 (copy)
            return v96:Cancel()
        end

        v96:Play()
    end)
    task.delay(p49, function() -- line: 797
        -- upvalues: p43 (copy), p45 (copy), p46 (copy), p47 (copy), p48 (copy), p50 (copy), clone (copy), v67 (copy), n5 (ref), Linear (copy), default2 (copy)
        if p43.cardMaids[clone] == nil or not clone.Parent or not p45.Parent then
            return nil
        end

        local v97 = default2(p50, Linear, function(p56) -- line: 801
            -- upvalues: p43 (copy), p45 (copy), p46 (copy), p47 (copy), clone (copy), n5 (ref)
            if p43.cardMaids[clone] == nil or not clone.Parent or not p45.Parent then
                return nil
            end

            local _CFrame = p45.CFrame
            local v100 = CFrame.new((Vector3.new(p47, n5 + 1.15, -p46)))
            local v101 = CFrame.Angles(0, math.rad(p56), 0)

            clone.CFrame = _CFrame * v100 * v101
        end, 90, p48)

        v67.turnAnimation = function() -- line: 810
            -- upvalues: v97 (copy)
            return v97:Cancel()
        end
    end)
    task.delay(p49 + p50, function() -- line: 815
        -- upvalues: p43 (copy), p45 (copy), p46 (copy), p47 (copy), clone (copy), v67 (copy), v90 (ref), n5 (ref), v91 (copy), v92 (copy), RunService (copy)
        if p43.cardMaids[clone] == nil or not clone.Parent or not p45.Parent then
            return nil
        end

        v67.floatAnimation = RunService.Heartbeat:Connect(function(p57) -- line: 819
            -- upvalues: p45 (copy), p46 (copy), p47 (copy), clone (copy), v90 (ref), n5 (ref), v91 (copy), v92 (copy)
            if not p45.Parent then
                clone:Destroy()

                return nil
            end

            if n5 >= v91 and not v90 then
                v90 = true
            end

            if n5 <= -v91 and v90 then
                v90 = false
            end

            if v90 then
                n5 -= p57 / 3
            end

            if not v90 then
                n5 += p57 / 3
            end

            clone.CFrame = p45.CFrame * CFrame.new((Vector3.new(p47, n5 + 1.15, -p46))) * v92
        end)
    end)

    return clone
end

function self.destroyCards(p58, p59) -- line: 843
    local v108 = p58.cards[p59]

    if not v108 then
        return nil
    end

    local t7 = {}
    local v109 = #t7

    table.move(v108, 1, #v108, v109 + 1, t7)

    for _, v110 in t7 do
        v110:Destroy()
    end
end

function self.lerp(_, p61, p62, p63) -- line: 857
    return Vector2.new(p61, 0):Lerp(Vector2.new(p62, 0), p63).X
end

KnitClient.CreateController(self.new())

return nil
