-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ComponentUtil, GameQueryUtil, AudioManager = out.AudioCategory, out.ComponentUtil, out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutBack, OutExpo, OutSine = v1.Linear, v1.OutBack, v1.OutExpo, v1.OutSine
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "viewport-portal-magic", "viewport-portal-magic")
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local snapBlockRotation = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").snapBlockRotation
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "shop-component").default
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 51
        return "BlackMarketeerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 57
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 61
    -- upvalues: AnimationType (copy), BedwarsKit (copy), BedwarsImageId (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BLACK_MARKET_TRADER, {
        sounds = {
            GameSound.WREN_PANFLUTE_SUMMON,
            GameSound.WREN_PANFLUTE_UNSUMMON
        },
        imageIds = {
            BedwarsImageId.OPEN_BLACK_MARKET_ABILITY_ICON,
            BedwarsImageId.CLOSE_BLACK_MARKET_ABILITY_ICON
        },
        animations = {
            AnimationType.SLIME_TAMER_FLUTE_USE,
            AnimationType.SLIME_TAMER_FLUTE_USE_FP
        }
    })
    p1.Name = "BlackMarketeerController"
end

function self.KnitStart(p2) -- line: 69
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, p4) -- line: 72
    -- upvalues: Flamework (copy), KnitClient2 (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), default3 (copy)
    local v5 = KnitClient2.Controllers.BlackMarketeerCoinController:listenToPickup()

    if v5 then
        p4:GiveTask(function() -- line: 75
            -- upvalues: v5 (copy)
            return v5.Destroy()
        end)
    end

    p4:GiveTask(default3.Client:Get("BlackMarketBlockBreak"):Connect(function(p5) -- line: 79
        -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy)
        if p5.shopOwnerUserId ~= Players.LocalPlayer.UserId then
            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.CLOSE_BLACK_MARKET)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.OPEN_BLACK_MARKET, AbilityMeta[AbilityId.OPEN_BLACK_MARKET].triggerConfig)
    end))
end

function self.onKitLocalDeactivated(_) -- line: 88
end

function self.onKitReplicationActivated(p7, p8) -- line: 90
    -- upvalues: Flamework (copy), BlockEngine (copy), AudioManager (copy), KnitClient2 (copy), SyncEventPriority (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), default3 (copy), GameSound (copy), EffectUtil (copy)
    p8:GiveTask((default3.Client:Get("BlackMarketPlaceShop"):Connect(function(p9) -- line: 91
        -- upvalues: p7 (copy), Flamework (copy), BlockEngine (copy), AudioManager (copy), KnitClient2 (copy), SyncEventPriority (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), GameSound (copy), EffectUtil (copy)
        if not p9.blockPosition then
            if p9.shopOwnerUserId == Players.LocalPlayer.UserId then
                local v6

                v6 = ClientSyncEvents.AbilityUsed:setPriority(SyncEventPriority.MONITOR + 1):connect(function(p10) -- line: 96
                    -- upvalues: v6 (ref), Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy)
                    if p10.userCharacter ~= Players.LocalPlayer.Character or p10.ability ~= AbilityId.OPEN_BLACK_MARKET then
                        return nil
                    end

                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.CLOSE_BLACK_MARKET)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.OPEN_BLACK_MARKET, AbilityMeta[AbilityId.OPEN_BLACK_MARKET].triggerConfig)
                    v6:Destroy()
                end)
            end

            return nil
        end

        local v7 = BlockEngine:getWorldPosition(p9.blockPosition)
        local v8 = CFrame.new(v7 - Vector3.new(0, 1.5, 0))
        local MatchLevelUp = ReplicatedStorage.Assets.Effects.MatchLevelUp
        local PlayerByUserId = Players:GetPlayerByUserId(p9.shopOwnerUserId)

        if PlayerByUserId then
            MatchLevelUp = p7:getSummonEffect(PlayerByUserId) or MatchLevelUp
        end

        local clone = MatchLevelUp:Clone()

        clone:PivotTo(v8)
        clone.Parent = Workspace
        AudioManager:playAudio(GameSound.MATCH_LEVEL_UP_1, {
            position = v8.Position
        })
        EffectUtil:playInstanceEffects({
            clone
        }, {
            destroyAfterSec = 3
        })
        task.delay(1, function() -- line: 131
            -- upvalues: p9 (copy), v8 (copy), p7 (copy), KnitClient2 (copy), Players (copy)
            local PlayerByUserId = Players:GetPlayerByUserId(p9.shopOwnerUserId)

            if PlayerByUserId ~= nil then
                PlayerByUserId = PlayerByUserId.Character
            end

            if not PlayerByUserId then
                return nil
            end

            local v9 = KnitClient2.Controllers.KitController:getKitSkin(PlayerByUserId)
            local v10 = p7:createPortalEffect(p9.cframe, v8.Position, v9)

            task.delay(4, function() -- line: 143
                -- upvalues: v10 (copy)
                return v10:DoCleaning()
            end)
        end)
    end)))
end

function self.onKitReplicationDeactivated(_) -- line: 150
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 152
end

function self.onAbilityUsed(p15, p16, p17) -- line: 154
    -- upvalues: AbilityId (copy)
    local ability = p17.ability

    if ability == AbilityId.OPEN_BLACK_MARKET then
        p15:playFluteEffect(p16, true)
    elseif ability == AbilityId.CLOSE_BLACK_MARKET then
        p15:playFluteEffect(p16, false)
    end
end

function self.getShopComponent(_, p19) -- line: 167
    -- upvalues: ComponentUtil (copy), CollectionService (copy), default2 (copy)
    local BLackMarketShop = CollectionService:GetTagged("BLackMarketShop")
    local v11 = "BLACKMARKET_" .. tostring(p19.UserId)
    local v12

    for v13, v14 in BLackMarketShop do
        local _ = v13 - 1
        local v15 = ComponentUtil:getComponent(v14, default2)
        local v16 = if v15 == nil then v15 else v15.attributes.Id
        local v17

        if v16 == v11 then
            v12 = v15
            v17 = true
        end

        if v17 == true then
            break
        end
    end

    return v12
end

function self.playFluteEffect(_, p21, p22) -- line: 193
    -- upvalues: RuntimeLib (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), PlayerEntity (copy), EntityUtil (copy), BedwarsKitSkin (copy), GameSound (copy), WeldUtil (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p21)
    local v18 = EntityUtil:getEntity(p21)

    if not RuntimeLib.instanceof(v18, PlayerEntity) then
        return nil
    end

    local v19 = v18:getHandItemInstanceFromCharacter()
    local v20, v21

    if v19 then
        local v22 = v19:WaitForChild("Handle", 0.6)

        if v22 then
            v21 = v22
            v20 = v22
        end
    end

    if v21 then
        v21.Transparency = 1
    end

    local v23 = KnitClient2.Controllers.KitController:getKitSkin(p21)

    local function v24(p23) -- line: 214
        -- upvalues: ReplicatedStorage (copy)
        local v25 = ReplicatedStorage.Assets.Misc:FindFirstChild(p23)

        if v25 ~= nil then
            v25 = v25:Clone()
        end

        return v25
    end

    local v26, BlackMarketTraderPanFluteTidal

    if v23 == BedwarsKitSkin.HALLOWEEN_WREN then
        local BlackMarketTraderPanFluteHalloween = ReplicatedStorage.Assets.Misc:FindFirstChild("BlackMarketTraderPanFluteHalloween")

        if BlackMarketTraderPanFluteHalloween ~= nil then
            BlackMarketTraderPanFluteHalloween = BlackMarketTraderPanFluteHalloween:Clone()
        end

        BlackMarketTraderPanFluteTidal = BlackMarketTraderPanFluteHalloween
        v26 = BlackMarketTraderPanFluteHalloween
    elseif v23 == BedwarsKitSkin.HOLIDAY_WREN then
        local BlackMarketTraderPanFluteHoliday = ReplicatedStorage.Assets.Misc:FindFirstChild("BlackMarketTraderPanFluteHoliday")

        if BlackMarketTraderPanFluteHoliday ~= nil then
            BlackMarketTraderPanFluteHoliday = BlackMarketTraderPanFluteHoliday:Clone()
        end

        BlackMarketTraderPanFluteTidal = BlackMarketTraderPanFluteHoliday
        v26 = BlackMarketTraderPanFluteHoliday
    else
        if v23 == BedwarsKitSkin.TIDAL_WREN then
            BlackMarketTraderPanFluteTidal = ReplicatedStorage.Assets.Misc:FindFirstChild("BlackMarketTraderPanFluteTidal")

            if BlackMarketTraderPanFluteTidal ~= nil then
                BlackMarketTraderPanFluteTidal = BlackMarketTraderPanFluteTidal:Clone()
            end
        else
            if v23 == BedwarsKitSkin.DEFAULT then
            end

            BlackMarketTraderPanFluteTidal = ReplicatedStorage.Assets.Misc.BlackMarketTraderPanFlute:Clone()
        end

        v26 = BlackMarketTraderPanFluteTidal
    end

    if BlackMarketTraderPanFluteTidal == nil then
        BlackMarketTraderPanFluteTidal = ReplicatedStorage.Assets.Misc.BlackMarketTraderPanFlute:Clone()
        v26 = BlackMarketTraderPanFluteTidal
    end

    local Humanoid = p21:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid:AddAccessory(BlackMarketTraderPanFluteTidal)
    end

    WeldUtil:weldCharacterAccessories(p21)

    if PlayerFromCharacter then
        GameAnimationUtil:playAnimation(PlayerFromCharacter, AnimationType.SLIME_TAMER_FLUTE_USE)

        if PlayerFromCharacter == Players.LocalPlayer then
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.SLIME_TAMER_FLUTE_USE_FP)
        end
    end

    AudioManager:playAudio(if p22 then GameSound.WREN_PANFLUTE_SUMMON else GameSound.WREN_PANFLUTE_UNSUMMON, {
        position = p21:GetPivot().Position
    })
    task.delay(0.65, function() -- line: 266
        -- upvalues: v20 (ref), v26 (ref)
        local v28 = v26

        if v28 ~= nil then
            v28:Destroy()
        end

        if v20 then
            v20.Transparency = 0
        end
    end)
end

function self.createPortalEffect(_, p25, p26, p27) -- line: 276
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Linear (copy), OutBack (copy), OutExpo (copy), OutSine (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), v2 (copy), snapBlockRotation (copy), BedwarsKitSkin (copy), GameSound (copy), EffectUtil (copy)
    local v29 = Maid.new()
    local v30 = make("Part", {
        Size = Vector3.new(1E-04, 7, 7),
        Rotation = Vector3.new(0, -90, -90),
        CanCollide = false,
        Anchored = true,
        Transparency = 1,
        Shape = Enum.PartType.Cylinder,
        Position = p26,
        Parent = Workspace
    })

    GameQueryUtil:setQueryIgnored(v30, true)
    v29:GiveTask(v30)

    local Size = v30.Size
    local v31 = v2.createFaces(v30, nil, { Enum.NormalId.Left })

    task.spawn(function() -- line: 294
        -- upvalues: v31 (copy), make (copy), ReplicatedStorage (copy)
        for _, v32 in v31 do
            ReplicatedStorage.Assets.Effects.PortalKillEffect.ViewportSkybox:Clone().Parent = v32.slice.viewportFrame
            make("UICorner", {
                CornerRadius = UDim.new(1, 0),
                Parent = v32.slice.viewportFrame
            })
        end
    end)

    local clone

    if p27 == BedwarsKitSkin.HALLOWEEN_WREN then
        clone = ReplicatedStorage.Assets.Blocks.halloween_black_market_shop:Clone()
    elseif p27 == BedwarsKitSkin.HOLIDAY_WREN then
        clone = ReplicatedStorage.Assets.Blocks.holiday_black_market_shop:Clone()
    elseif p27 == BedwarsKitSkin.TIDAL_WREN then
        clone = ReplicatedStorage.Assets.Blocks.tidal_black_market_shop:Clone()
    else
        if p27 == BedwarsKitSkin.DEFAULT then
        end

        clone = ReplicatedStorage.Assets.Blocks.black_market_shop:Clone()
    end

    if clone then
        local t4 = {}

        for v33, descendant in (clone:GetDescendants()) do
            local _ = v33 - 1

            if descendant.Name ~= "Root" and descendant:IsA("BasePart") then
                t4[descendant.Name] = descendant.Transparency
                descendant.Transparency = 1
            end
        end

        GameQueryUtil:setQueryIgnored(clone, true)

        local t5 = { p25:ToOrientation() }
        local v34 = CFrame.new(p25.Position)
        local v36 = CFrame.Angles(0, math.rad((snapBlockRotation((math.deg(t5[2]))))), 0)
        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.PivotOffset
        end

        if PrimaryPart == nil then
            PrimaryPart = CFrame.new()
        end

        local v37 = v34 * v36 * PrimaryPart

        clone:PivotTo(v37)
        clone.Parent = Workspace

        local clone2

        if p27 == BedwarsKitSkin.HALLOWEEN_WREN then
            clone2 = ReplicatedStorage.Assets.Effects.PortalParticlesHalloween:Clone()
        elseif p27 == BedwarsKitSkin.HOLIDAY_WREN then
            clone2 = ReplicatedStorage.Assets.Effects.PortalParticlesHoliday:Clone()
        elseif p27 == BedwarsKitSkin.TIDAL_WREN then
            clone2 = ReplicatedStorage.Assets.Effects.PortalParticlesTidal:Clone()
        else
            if p27 == BedwarsKitSkin.DEFAULT then
            end

            clone2 = ReplicatedStorage.Assets.Effects.PortalKillEffect.PortalParticles:Clone()
        end

        if clone2 then
            v29:GiveTask(clone2)
            clone2:PivotTo(CFrame.new(v30:GetPivot().Position) * CFrame.Angles(0, 0, 1.5707963267948966))
            clone2.Parent = v30

            local v38

            if p27 == BedwarsKitSkin.HALLOWEEN_WREN then
                v38 = GameSound.HALLOWEEN_BLACK_MARKET_SHOP_SUMMON
            elseif p27 == BedwarsKitSkin.HOLIDAY_WREN then
                v38 = GameSound.HOLIDAY_BLACK_MARKET_SHOP_SUMMON
            elseif p27 == BedwarsKitSkin.TIDAL_WREN then
                v38 = GameSound.TIDAL_BLACK_MARKET_SHOP_SUMMON
            else
                if p27 == BedwarsKitSkin.DEFAULT then
                end

                v38 = GameSound.CURSE_SUMMON_MOB_PORTAL_SPAWN
            end

            if v38 ~= "" and v38 then
                AudioManager:playAudio(v38, {
                    position = v30:GetPivot().Position,
                    category = AudioCategory.EFFECTS
                })

                local v39 = AudioManager:playAudio(GameSound.CURSE_SUMMON_MOB_PORTAL_LOOP, {
                    rollOffMaxDistance = 100,
                    looped = true,
                    position = v30:GetPivot().Position
                })

                v29:GiveTask(function() -- line: 432
                    -- upvalues: v39 (copy)
                    if v39 ~= nil then
                        v39:Stop()
                    end

                    if v39 ~= nil then
                        v39:Destroy()
                    end
                end)
                default(0.7, OutBack, function(p28) -- line: 443
                    -- upvalues: v30 (copy), Size (copy)
                    local v40 = math.noise(os.clock() * 15) * 1.5

                    v30.Size = Vector3.new((Size.X + v40) * p28, (Size.Y + v40) * p28, Size.Z)
                end, 0, 1):Wait()
                EffectUtil:playEffects({
                    clone2.OnOpen
                }, nil)
                EffectUtil:playEffects({
                    clone2.OnOpened
                }, nil)
                AudioManager:playAudio(GameSound.GLITCH_KILL_EFFECT, {
                    position = p26,
                    category = AudioCategory.EFFECTS
                })
                default(0.6, OutSine, function(p29) -- line: 455
                    -- upvalues: clone (ref), t4 (copy)
                    if clone == nil then
                        return
                    end

                    for v43, descendant in (clone:GetDescendants()) do
                        local _ = v43 - 1

                        if descendant.Name ~= "Root" and descendant:IsA("BasePart") then
                            local v44 = t4[descendant.Name]

                            if v44 == nil then
                                v44 = 0
                            end

                            descendant.Transparency = 1 - p29 + p29 * v44
                        end
                    end
                end)
                default(0.6, OutBack, function(p30) -- line: 479
                    -- upvalues: clone (ref)
                    if clone ~= nil then
                        clone:PivotTo(p30)
                    end
                end, v37 - Vector3.new(0, 3, 0), v37)
                task.delay(1.6, function() -- line: 489
                    -- upvalues: clone (ref)
                    if clone ~= nil then
                        clone:Destroy()
                    end
                end)
                task.spawn(function() -- line: 495
                    -- upvalues: v29 (copy), v30 (copy), Size (copy), clone2 (ref), Linear (copy), OutBack (copy), OutExpo (copy), default (copy)
                    task.wait(2)

                    local v46

                    v46 = default(1, Linear, function(p31) -- line: 499
                        -- upvalues: v46 (ref), clone2 (ref)
                        local v47 = clone2

                        if clone2 ~= nil then
                            v47 = clone2.OnOpened
                        end

                        if not v47 then
                            v46:Cancel()

                            return nil
                        end

                        if clone2 == nil then
                            return
                        end

                        local Descendants = clone2.OnOpened:GetDescendants()

                        local function v48(p32) -- line: 511
                            -- upvalues: p31 (copy)
                            if not (p32:IsA("ParticleEmitter") or p32:IsA("Beam")) then
                                if p32:IsA("ImageLabel") and p32.ImageTransparency < p31 then
                                    p32.ImageTransparency = p31
                                end
                            else
                                local n1 = 1

                                for v49, v50 in p32.Transparency.Keypoints do
                                    local _ = v49 - 1

                                    if v50.Value < n1 then
                                        n1 = v50.Value
                                    end
                                end

                                if p31 > n1 then
                                    p32.Transparency = NumberSequence.new(p31)
                                end
                            end
                        end

                        for v51, v52 in Descendants do
                            v48(v52, v51 - 1, Descendants)
                        end
                    end)
                    default(1, OutBack, function(p33) -- line: 538
                        -- upvalues: v30 (copy), Size (copy)
                        local v53 = math.noise(os.clock() * 15) * 1.5

                        v30.Size = Vector3.new((Size.X + v53) * p33, (Size.Y + v53) * p33, Size.Z)
                    end, 1, 0.3):Wait()
                    task.wait(0.2)
                    default(0.2, OutExpo, function(p34) -- line: 543
                        -- upvalues: v30 (copy), Size (copy)
                        local v56 = math.random() * 3

                        v30.Size = Vector3.new((Size.X + v56) * p34, (Size.Y + v56) * p34, Size.Z)
                    end, 0.3, 0)
                    task.delay(1, function() -- line: 547
                        -- upvalues: v29 (copy)
                        v29:DoCleaning()
                    end)
                end)
                v29:GiveTask(RunService.Heartbeat:Connect(function() -- line: 552
                    -- upvalues: v31 (copy), v2 (copy)
                    for _, v59 in v31 do
                        v2.update(v59.surfaceGui, {
                            viewportFrame = v59.slice.viewportFrame,
                            camera = v59.slice.camera
                        })
                    end
                end))
                v29:GiveTask(function() -- line: 560
                    -- upvalues: v31 (copy)
                    for _, v60 in v31 do
                        v60.surfaceGui:Destroy()
                    end
                end)
            end
        end
    end

    return v29
end

function self.getSkin(_, p36) -- line: 567
    -- upvalues: KnitClient (copy)
    return if p36.Character then KnitClient.Controllers.KitSkinController:getKitSkin(p36.Character) else nil
end

function self.getSummonEffect(p37, p38) -- line: 574
    -- upvalues: BedwarsKitSkinMeta (copy)
    local v61 = p37:getSkin(p38)

    if not v61 then
        return nil
    end

    local wren = BedwarsKitSkinMeta[v61].wren

    if wren ~= nil then
        wren = wren.summonEffect
    end

    if wren then
        return wren
    end
end

KnitClient.CreateController(self.new())

return nil
