-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, GameQueryUtil, AudioCategory = out.AnimationUtil, out.DeviceUtil, out.GameQueryUtil, out.AudioCategory
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local SpiderQueenBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "spider-queen-balance").SpiderQueenBalance
local findSurfacePosition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").findSurfacePosition
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SpiderQueenUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spider-queen", "spider-queen-util").SpiderQueenUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "SpiderQueenController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SPIDER_QUEEN)
    p1.Name = "SpiderQueenController"
    p1.aimMaid = Maid.new()
    p1.initialized = false
    p1.hasValidAim = false
end

function self.onKitLocalActivated(p2, p3) -- line: 58
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), EntityUtil (copy), BedwarsKit (copy), SpiderQueenUtil (copy), MatchState (copy), GameSound (copy)
    if p2.initialized then
        return nil
    end

    p2.initialized = true
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = { GameSound.CRYPT_SUMMON_SKELETON },
        animations = { AnimationType.NECROMANCER_SUMMON }
    })

    local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local SPIDER_QUEEN_SUMMON_SPIDERS = AbilityId.SPIDER_QUEEN_SUMMON_SPIDERS
    local t4 = {}

    for v4, v5 in AbilityMeta[AbilityId.SPIDER_QUEEN_SUMMON_SPIDERS].triggerConfig do
        t4[v4] = v5
    end

    v3:enableAbility(SPIDER_QUEEN_SUMMON_SPIDERS, t4):andThen(function(p4) -- line: 74
        -- upvalues: p3 (copy)
        p3:GiveTask(p4)
    end)

    local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local SPIDER_QUEEN_WEB_BRIDGE_AIM = AbilityId.SPIDER_QUEEN_WEB_BRIDGE_AIM
    local t5 = {}

    for v7, v8 in AbilityMeta[AbilityId.SPIDER_QUEEN_WEB_BRIDGE_AIM].triggerConfig do
        t5[v7] = v8
    end

    v6:enableAbility(SPIDER_QUEEN_WEB_BRIDGE_AIM, t5):andThen(function(p5) -- line: 85
        -- upvalues: p2 (copy), p3 (copy)
        p3:GiveTask(p5)
        p2.abilityRef = p5
    end)
    p3:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p6) -- line: 90
        -- upvalues: KnitClient (copy), Players (copy), EntityUtil (copy), BedwarsKit (copy), SpiderQueenUtil (copy), MatchState (copy)
        local Abilities = SpiderQueenUtil.Abilities
        local ability = p6.ability

        if table.find(Abilities, ability) ~= nil then
            local v9 = EntityUtil:getEntity(p6.userCharacter)

            if v9 then
                if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.SPIDER_QUEEN) and not v9:isDead() and KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
                    return
                end

                p6:setCancelled(true)
            end
        end

        return nil
    end))
    p3:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p7) -- line: 114
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), GameSound (copy)
        if p7.ability ~= AbilityId.SPIDER_QUEEN_WEB_BRIDGE_FIRE or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.SPIDER_QUEEN) then
            return nil
        end

        if not p2.hasValidAim then
            p7:setCancelled(true)
            AudioManager:playAudio(GameSound.UI_CLOSE_2, {
                volumeMultiplier = 0.8
            })
        end
    end))
    p3:GiveTask((KnitClient.Controllers.CombatController:onEntityDeath(function(p8) -- line: 128
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p8.entityInstance)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer or not KnitClient.Controllers.KitController:isUsingKit(PlayerFromCharacter, BedwarsKit.SPIDER_QUEEN) then
            return nil
        end

        p2.aimMaid:DoCleaning()
    end)))
end

function self.onKitLocalDeactivated(_) -- line: 143
end

function self.onKitReplicationActivated(p10, p11) -- line: 145
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Maid (copy), default (copy), CollectionService (copy), Players (copy), TweenService (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), SpiderQueenBalance (copy), BedwarsKit (copy), SpiderQueenUtil (copy), BedwarsImageId (copy), GameSound (copy), StatusEffectType (copy)
    for v10, v11 in (CollectionService:GetTagged("spider-queen-web-block")) do
        local _ = v10 - 1

        p10:setUpWebBlock(v11)
    end

    p11:GiveTask(WatchCollectionTag("spider-queen-web-block", function(p12) -- line: 154
        -- upvalues: p10 (copy)
        p10:setUpWebBlock(p12)
    end))
    p11:GiveTask(WatchCollectionTag("spider-queen-spider", function(p13) -- line: 158
        -- upvalues: KnitClient (copy), Maid (copy), default (copy), Players (copy), TweenService (copy), SpiderQueenBalance (copy), SpiderQueenUtil (copy)
        local v12 = Maid.new()

        p13.AncestryChanged:Connect(function() -- line: 160
            -- upvalues: p13 (copy), v12 (copy)
            if not p13.Parent then
                v12:DoCleaning()
            end
        end)

        if not p13:WaitForChild("Torso", 5) then
            default.Warn("Timed out waiting for " .. p13:GetFullName() .. ".Torso")

            return nil
        end

        if not p13:WaitForChild("Eyes", 5) then
            default.Warn("Timed out waiting for " .. p13:GetFullName() .. ".Eyes")

            return nil
        end

        if p13:WaitForChild("Legs", 5) then
            local Descendants = p13:GetDescendants()

            local function v13(p14) -- line: 182
                -- upvalues: TweenService (copy)
                if p14:IsA("MeshPart") then
                    p14.Transparency = 1
                    TweenService:Create(p14, TweenInfo.new(1), {
                        Transparency = 0
                    }):Play()
                end
            end

            for v14, v15 in Descendants do
                v13(v15, v14 - 1, Descendants)
            end

            v12:GiveTask(task.delay(SpiderQueenBalance.SPIDERLING_LIFETIME - 1, function() -- line: 194
                -- upvalues: p13 (copy), TweenService (copy)
                local Descendants = p13:GetDescendants()

                local function v17(p15) -- line: 196
                    -- upvalues: TweenService (copy)
                    if p15:IsA("MeshPart") then
                        p15.Transparency = 0
                        TweenService:Create(p15, TweenInfo.new(1), {
                            Transparency = 1
                        }):Play()
                    end
                end

                for v18, v19 in Descendants do
                    v17(v19, v18 - 1, Descendants)
                end
            end))

            local function v20(p16) -- line: 209
                -- upvalues: KnitClient (copy), default (copy), Players (copy), SpiderQueenUtil (copy)
                local Team = p16:GetAttribute("Team")
                local v21 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

                if not v21 or Team == "" or not Team then
                    return nil
                end

                if not p16:WaitForChild("Eyes", 5) then
                    default.Warn("Timed out waiting for " .. p16:GetFullName() .. ".Eyes")

                    return nil
                end

                if p16:WaitForChild("Torso", 5) then
                    if Team == v21.id then
                        p16.Eyes.Color = SpiderQueenUtil.AlliedSpiderlingColor
                        p16.Torso.EvilAura.Enabled = false
                        p16.Torso.Attachment.Specs.Enabled = false
                    else
                        p16.Eyes.Color = SpiderQueenUtil.EnemySpiderlingColor
                        p16.Torso.EvilAura.Enabled = true
                        p16.Torso.Attachment.Specs.Enabled = true
                    end

                    return
                end

                default.Warn("Timed out waiting for " .. p16:GetFullName() .. ".Torso")

                return nil
            end

            v20(p13)
            v12:GiveTask(p13:GetAttributeChangedSignal("Team"):Connect(function() -- line: 236
                -- upvalues: p13 (copy), v20 (copy)
                v20(p13)
            end))
            v12:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Team"):Connect(function() -- line: 239
                -- upvalues: p13 (copy), v20 (copy)
                v20(p13)
            end))

            local PlacedByUserId = p13:GetAttribute("PlacedByUserId")

            if PlacedByUserId ~= 0 and PlacedByUserId == PlacedByUserId and PlacedByUserId then
                local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

                if PlayerByUserId then
                    v12:GiveTask(PlayerByUserId:GetAttributeChangedSignal("Team"):Connect(function() -- line: 246
                        -- upvalues: p13 (copy), v20 (copy)
                        v20(p13)
                    end))
                end
            end

            return
        end

        default.Warn("Timed out waiting for " .. p13:GetFullName() .. ".Legs")

        return nil
    end))
    p11:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p17) -- line: 252
        -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), GameSound (copy), StatusEffectType (copy)
        if p17.statusEffect ~= StatusEffectType.SPIDER_WEB_SLOW then
            return nil
        end

        local v22 = p17.entityInstance == Players.LocalPlayer.Character
        local SPIDER_WEB = GameSound.SPIDER_WEB
        local PrimaryPart

        if not v22 then
            PrimaryPart = p17.entityInstance.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end
        end

        local t6 = {
            position = PrimaryPart,
            volumeMultiplier = v22 and 0.7 or 1
        }

        t6.category = AudioCategory.EFFECTS
        AudioManager:playAudio(SPIDER_WEB, t6)
    end))
    p11:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p18) -- line: 276
        -- upvalues: p10 (copy), p11 (copy), Flamework (copy), KnitClient (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), BedwarsKit (copy), BedwarsImageId (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p18.userCharacter)

        if not PlayerFromCharacter or not KnitClient.Controllers.KitController:isUsingKit(PlayerFromCharacter, BedwarsKit.SPIDER_QUEEN) then
            return nil
        end

        local ability = p18.ability

        if ability == AbilityId.SPIDER_QUEEN_SUMMON_SPIDERS then
            p10:playSummonSpidersEffect(PlayerFromCharacter)
        elseif ability == AbilityId.SPIDER_QUEEN_WEB_BRIDGE_AIM then
            if p18.userCharacter ~= Players.LocalPlayer.Character then
                return nil
            end

            p10:createAimLine()

            if p10.abilityRef ~= nil then
                p10.abilityRef.Destroy()
            end

            local v23 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local SPIDER_QUEEN_WEB_BRIDGE_FIRE = AbilityId.SPIDER_QUEEN_WEB_BRIDGE_FIRE
            local t7 = {}

            for v24, v25 in AbilityMeta[AbilityId.SPIDER_QUEEN_WEB_BRIDGE_FIRE].triggerConfig do
                t7[v24] = v25
            end

            t7.getExtraData = function() -- line: 305
                -- upvalues: p10 (copy)
                return {
                    direction = p10:getWebBridgeProjectileDirection()
                }
            end

            v23:enableAbility(SPIDER_QUEEN_WEB_BRIDGE_FIRE, t7):andThen(function(p19) -- line: 311
                -- upvalues: p10 (copy), p11 (copy)
                p10.abilityRef = p19
                p11:GiveTask(p19)
            end)

            local aimMaid = p10.aimMaid
            local v26 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local SPIDER_QUEEN_WEB_BRIDGE_CANCEL = AbilityId.SPIDER_QUEEN_WEB_BRIDGE_CANCEL
            local t8 = {}

            for v27, v28 in AbilityMeta[AbilityId.SPIDER_QUEEN_WEB_BRIDGE_CANCEL].triggerConfig do
                t8[v27] = v28
            end

            t8.getExtraData = function() -- line: 323
            end

            aimMaid:GiveTask(v26:enableAbility(SPIDER_QUEEN_WEB_BRIDGE_CANCEL, t8):expect())
            p10.aimMaid:GiveTask(function() -- line: 325
                -- upvalues: p18 (copy), p10 (copy), p11 (copy), Flamework (copy), BedwarsImageId (copy)
                if p10.abilityRef ~= nil then
                    p10.abilityRef.Destroy()
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(p18.ability, {
                    abilityType = "KitPrimary",
                    abilityButton = {
                        icon = BedwarsImageId.SPIDER_QUEEN_WEB_BRIDGE_ICON
                    },
                    getExtraData = function() -- getExtraData | line: 334
                        -- upvalues: p10 (copy)
                        return {
                            direction = p10:getWebBridgeProjectileDirection()
                        }
                    end
                }):andThen(function(p20) -- line: 340
                    -- upvalues: p10 (copy), p11 (copy)
                    p10.abilityRef = p20
                    p11:GiveTask(p20)
                end)
            end)
        else
            if ability ~= AbilityId.SPIDER_QUEEN_WEB_BRIDGE_FIRE and ability ~= AbilityId.SPIDER_QUEEN_WEB_BRIDGE_CANCEL then
                return
            end

            if p18.userCharacter == Players.LocalPlayer.Character then
                p10.aimMaid:DoCleaning()
            end
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 360
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 362
end

function self.onAbilityUsed(_, _, _) -- line: 364
end

function self.KnitStart(p28) -- line: 366
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p28)
end

function self.setUpWebBlock(_, p30) -- line: 369
    -- upvalues: Players (copy), TweenService (copy), SpiderQueenBalance (copy), SpiderQueenUtil (copy)
    local PlacedByUserId = p30:GetAttribute("PlacedByUserId")
    local v29, v30

    if PlacedByUserId == 0 then
        v30 = true
    elseif PlacedByUserId == PlacedByUserId and PlacedByUserId then
        v29 = if PlacedByUserId == Players.LocalPlayer.UserId then SpiderQueenUtil.AlliedWebColor else SpiderQueenUtil.EnemyWebColor
        v30 = false
    else
        v30 = true
    end

    if v30 then
        return nil
    end

    local v31 = p30:WaitForChild("WebColor", 5)
    local v32 = p30:WaitForChild("WebPlastic", 5)

    if not (if v31 == nil then v31 else v31:IsA("BasePart")) then
        v31 = nil
    end

    if not (if v32 == nil then v32 else v32:IsA("BasePart")) then
        v32 = nil
    end

    if if v31 == nil then v31 else v31.Parent then
        v31.Color = v29
    end

    if if v32 == nil then v32 else v32.Parent then
        v32.Color = v29
    end

    task.delay(SpiderQueenBalance.WEB_BLOCK_LIFETIME - SpiderQueenBalance.WEB_BLOCK_FADE_DURATION, function() -- line: 401
        -- upvalues: v31 (ref), v32 (ref), TweenService (copy), SpiderQueenBalance (copy)
        local v33 = v31

        if v31 ~= nil then
            v33 = v31.Parent
        end

        if v33 then
            TweenService:Create(v31, TweenInfo.new(SpiderQueenBalance.WEB_BLOCK_FADE_DURATION, Enum.EasingStyle.Exponential), {
                Transparency = 1
            }):Play()
        end

        local v34 = v32

        if v32 ~= nil then
            v34 = v32.Parent
        end

        if v34 then
            TweenService:Create(v32, TweenInfo.new(SpiderQueenBalance.WEB_BLOCK_FADE_DURATION, Enum.EasingStyle.Linear), {
                Transparency = 1
            }):Play()
        end
    end)
end

function self.playSummonSpidersEffect(_, p32) -- line: 422
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), findSurfacePosition (copy), EntityUtil (copy), GameSound (copy)
    AnimationUtil:playAnimation(p32, GameAnimationUtil:getAssetId(AnimationType.NECROMANCER_SUMMON))

    local v35 = Players.LocalPlayer == p32
    local CRYPT_SUMMON_SKELETON = GameSound.CRYPT_SUMMON_SKELETON
    local Character

    if not v35 then
        Character = p32.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end
    end

    local t9 = {
        position = Character,
        playbackSpeedMultiplier = 1
    }

    t9.volumeMultiplier = 1
    AudioManager:playAudio(CRYPT_SUMMON_SKELETON, t9)
    task.spawn(function() -- line: 446
        -- upvalues: p32 (copy), ReplicatedStorage (copy), Workspace (copy), findSurfacePosition (copy), EntityUtil (copy)
        if not p32.Character or not EntityUtil:getEntity(p32.Character) then
            return nil
        end

        local Position = p32.Character:GetPivot().Position

        if not Position then
            return nil
        end

        local v36 = findSurfacePosition(Position)

        if not v36 then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.SummonSpiders:Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(v36 + Vector3.new(0, 0.75, 0)))
        task.spawn(function() -- line: 467
            -- upvalues: clone (copy)
            clone.FlatGround.Ground.Center:Emit(2)
            clone.FlatGround.Ground.Dust:Emit(2)
            clone.FlatGround.Ground.Shockwave:Emit(3)
            clone.FlatGround.Ground.Wind:Emit(3)
            clone.FlatGround.Ground.Wind2:Emit(3)
            clone.FlatGround.Ground.Pulse:Emit(1)
            clone.FlatGround.Smoke:Emit(10)
            clone.FlatGround.Smoke2:Emit(10)
            clone.FlatGround.Sparks:Emit(10)
            clone.FlatGround.Summon.SummonCircle:Emit(1)
        end)
    end)
end

function self.createAimLine(p33) -- line: 481
    -- upvalues: DeviceUtil (copy), GameQueryUtil (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), SpiderQueenBalance (copy), SpiderQueenUtil (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    p33.aimLineOrigin = make("Part", {
        Transparency = 1,
        CanCollide = false,
        Anchored = false,
        Parent = Workspace
    })

    local clone = ReplicatedStorage.Assets.Effects.SorcererHitIndicator:Clone()

    clone.Parent = Workspace
    p33.aimLineEnd = clone
    p33.aimLineOrigin:PivotTo(Players.LocalPlayer.Character:GetPivot())

    local v37 = make("WeldConstraint", {
        Part0 = p33.aimLineOrigin,
        Part1 = Players.LocalPlayer.Character.PrimaryPart,
        Parent = Players.LocalPlayer.Character
    })

    p33.aimMaid:GiveTask(v37)
    p33.aimMaid:GiveTask(clone)
    GameQueryUtil:setQueryIgnored(p33.aimLineOrigin, true)
    GameQueryUtil:setQueryIgnored(p33.aimLineEnd, true)

    local v38 = make("Attachment", {
        Parent = p33.aimLineOrigin
    })
    local v39 = make("Attachment", {
        Parent = p33.aimLineEnd
    })
    local v40 = if DeviceUtil.isMobileControls() then 3 else 1
    local v41 = make("Beam", {
        Name = "AimLine",
        FaceCamera = true,
        Segments = 300,
        Brightness = 1,
        Attachment0 = v38,
        Attachment1 = v39,
        Color = ColorSequence.new(SpiderQueenUtil.AimLineIndicatorColor),
        Transparency = NumberSequence.new(0),
        Width0 = v40 * 0.1,
        Width1 = v40 * 0.1,
        Parent = Workspace
    })

    CollectionService:AddTag(v41, "projectile-preview-beam")
    p33.aimMaid:GiveTask(v41)

    local WEB_BRIDGE_MAX_RANGE = SpiderQueenBalance.WEB_BRIDGE_MAX_RANGE
    local connection = RunService.Heartbeat:Connect(function() -- line: 532
        -- upvalues: p33 (copy), clone (copy), v40 (copy), v41 (copy), WEB_BRIDGE_MAX_RANGE (copy), CollectionService (copy), Players (copy), Workspace (copy), SpiderQueenUtil (copy)
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not CurrentCamera then
            return nil
        end

        local aimLineOrigin = p33.aimLineOrigin

        if aimLineOrigin ~= nil then
            aimLineOrigin = aimLineOrigin.Position
        end

        if not aimLineOrigin or not p33.aimLineEnd then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if not Character then
            return nil
        end

        local v42 = p33:getWebBridgeProjectileDirection()
        local v43 = RaycastParams.new()
        local t11 = {}
        local v44 = #t11
        local DontBlockAbilityRaycast = CollectionService:GetTagged("DontBlockAbilityRaycast")

        table.move(DontBlockAbilityRaycast, 1, #DontBlockAbilityRaycast, v44 + 1, t11)
        v43.FilterDescendantsInstances = t11
        v43.FilterType = Enum.RaycastFilterType.Exclude

        local v45 = Workspace:Raycast(Character + v42 * 5, v42 * WEB_BRIDGE_MAX_RANGE, v43)

        if v45 then
            local aimLineEnd = p33.aimLineEnd

            if aimLineEnd ~= nil then
                aimLineEnd:PivotTo(CFrame.new(v45.Position))
            end

            p33.hasValidAim = true
            v41.Color = ColorSequence.new(SpiderQueenUtil.AimLineIndicatorColor)
            v41.Width0 = v40 * 0.1
            v41.Width1 = v40 * 0.1
            v41.Transparency = NumberSequence.new(0)
            v41.Brightness = 1.5
            p33.aimLineEnd.Color = SpiderQueenUtil.AimLineIndicatorColor
            p33.aimLineEnd.Transparency = 0
            clone.Attachment.ParticleEmitter.Enabled = true
        else
            local v46 = p33.aimLineOrigin.Position + v42 * WEB_BRIDGE_MAX_RANGE
            local aimLineEnd = p33.aimLineEnd

            if aimLineEnd ~= nil then
                aimLineEnd:PivotTo(CFrame.new(v46))
            end

            p33.hasValidAim = false
            v41.Color = ColorSequence.new(Color3.fromRGB(255, 240, 255))
            v41.Transparency = NumberSequence.new(0.25)
            v41.Width0 = v40 * 0.08
            v41.Width1 = v40 * 0.08
            v41.Brightness = 1
            p33.aimLineEnd.Color = Color3.new(1, 0.95, 1)
            p33.aimLineEnd.Transparency = 0.75
            clone.Attachment.ParticleEmitter:Clear()
            clone.Attachment.ParticleEmitter.Enabled = false
        end
    end)

    p33.aimMaid:GiveTask(connection)
    p33.aimMaid:GiveTask(function() -- line: 606
        -- upvalues: p33 (copy)
        p33.hasValidAim = false
    end)
end

function self.getWebBridgeProjectileDirection(_) -- line: 610
    -- upvalues: KnitClient (copy), Workspace (copy)
    local LookVector = Workspace.CurrentCamera.CFrame.LookVector

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
        LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.3, LookVector.Z)
    end

    return LookVector
end

KnitClient.CreateController(self.new())

return nil
