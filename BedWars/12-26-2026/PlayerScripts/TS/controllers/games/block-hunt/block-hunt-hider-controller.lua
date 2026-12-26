-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, AnnouncementVariant, DeviceUtil = out.AudioCategory, out.AbilityState, out.AnnouncementVariant, out.DeviceUtil
local RandomUtil, AudioManager, WatchCharacter, WatchComponent = out.RandomUtil, out.AudioManager, out.WatchCharacter, out.WatchComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, UserInputService, Workspace = services.Players, services.ReplicatedStorage, services.UserInputService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "shop-component")
local default3, BedwarsShopType = v1.default, v1.BedwarsShopType
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BlockHuntConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-config").BlockHuntConfig
local BlockHuntTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-team-id").BlockHuntTeamId
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default4 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local CircleCountdownAnnouncement = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "components", "circle-countdown-announcement").CircleCountdownAnnouncement
local MimicBlockFace = RuntimeLib.import(script, script.Parent.Parent, "bedwars", "kit", "kits", "mimic", "ui", "mimic-block-face").MimicBlockFace
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 55
        return "BlockHuntHiderController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 61
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 65
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.BLOCK_HUNT })
    p1.Name = "BlockHuntHiderController"
    p1.disguisedPlayerMap = {}
    p1.invisiblePlayers = {}
    p1.hiderList = {}
    p1.isPreloaded = false
end

function self.onGameInit(p2) -- line: 73
    -- upvalues: Flamework (copy), AudioCategory (copy), AbilityState (copy), AnnouncementVariant (copy), RandomUtil (copy), AudioManager (copy), WatchCharacter (copy), WatchComponent (copy), KnitClient (copy), Linear (copy), Maid (copy), make (copy), default (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), ClientSyncEvents (copy), ClientStore (copy), AbilityId (copy), default3 (copy), BedwarsShopType (copy), CooldownId (copy), EntityUtil (copy), FireworkType (copy), BlockHuntConfig (copy), BlockHuntTeamId (copy), BedwarsImageId (copy), MatchState (copy), default4 (copy), GameSound (copy), EffectUtil (copy), CircleCountdownAnnouncement (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/announcement/announcement-controller@AnnouncementController"):setDefaultUI(AnnouncementVariant.countdown.type, CircleCountdownAnnouncement)
    WatchComponent(default3, function(p3) -- line: 76
        -- upvalues: make (copy), BedwarsShopType (copy)
        if p3.attributes.ShopType == BedwarsShopType.ITEM_SHOP and p3:waitForShopModel() then
            make("Highlight", {
                Name = "ShopHighlight",
                OutlineTransparency = 0,
                FillTransparency = 0.75,
                Parent = p3:waitForShopModel(),
                FillColor = Color3.fromRGB(251, 255, 0),
                DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            })
        end
    end)
    task.spawn(function() -- line: 91
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), Workspace (copy), default4 (copy)
        while true do
            local v4 = task.wait(0.25)

            if v4 ~= 0 and v4 == v4 and v4 then
                for v5, v6 in p2.disguisedPlayerMap do
                    local Character = v5.Character

                    if Character ~= nil then
                        Character = Character:FindFirstChildWhichIsA("Humanoid")
                    end

                    if Character and p2.invisiblePlayers[v5.UserId] == nil then
                        if not (Workspace:GetServerTimeNow() - v6.lastMoveTime >= 1) or Character.MoveDirection.Magnitude ~= 0 or Character:GetState() == Enum.HumanoidStateType.Freefall or Character:GetState() == Enum.HumanoidStateType.Jumping then
                            if not v6.inMovement then
                                v6.inMovement = true

                                if Players.LocalPlayer == v5 then
                                    local tauntMaid = p2.tauntMaid

                                    if tauntMaid ~= nil then
                                        tauntMaid:Destroy()
                                    end
                                end

                                KnitClient.Controllers.BlockDisguiseController:disguisePlayerAsBlock(v5, v6.selectedBlock)
                            end
                        elseif v6.inMovement then
                            v6.inMovement = false

                            if Players.LocalPlayer == v5 then
                                if p2.lastSnapRequestThread then
                                    task.cancel(p2.lastSnapRequestThread)
                                    p2.lastSnapRequestThread = nil
                                end

                                p2.lastSnapRequestThread = task.spawn(function() -- line: 122
                                    -- upvalues: default4 (copy)
                                    default4.Client:Get("BHHiderSnapToGrid"):SendToServer()
                                end)
                            end
                        end
                    end
                end

                continue
            end

            break
        end
    end)
    WatchCharacter(function(p4, p5) -- line: 143
        -- upvalues: p2 (copy), default (copy), Workspace (copy), BlockHuntTeamId (copy)
        if p2:waitForPlayerTeam(p4).id ~= BlockHuntTeamId.HIDERS then
            return nil
        end

        local v7 = p5:WaitForChild("Humanoid", 5)

        if v7 then
            v7:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 155
                -- upvalues: p4 (copy), p2 (copy), Workspace (copy)
                local v8 = p2.disguisedPlayerMap[p4]

                if v8 then
                    v8.lastMoveTime = Workspace:GetServerTimeNow()
                end
            end)

            return
        end

        if p4.Character == p5 and p5:IsDescendantOf(Workspace) then
            default.Warn("Timed out waiting for " .. p5:GetFullName() .. ".Humanoid")
        end

        return nil
    end)
    WatchCharacter(function(p6, _) -- line: 164
        -- upvalues: p2 (copy), Flamework (copy), AbilityState (copy), KnitClient (copy), Maid (copy), Players (copy), AbilityId (copy), BlockHuntTeamId (copy), BedwarsImageId (copy), GameSound (copy)
        if p6 ~= Players.LocalPlayer or p2:waitForPlayerTeam(p6).id ~= BlockHuntTeamId.HIDERS or p2.hiderList[p6.UserId] ~= nil then
            return nil
        end

        p2.hiderList[p6.UserId] = true

        if not p2.isPreloaded then
            KnitClient.Controllers.PreloadController:runPreload({
                sounds = {
                    GameSound.GENERIC_BLOCK_PLACE,
                    GameSound.MIMIC_HIDE,
                    GameSound.ERROR_NOTIFICATION
                },
                animations = {},
                imageIds = { BedwarsImageId.MIMIC_BLOCK }
            })
            p2.isPreloaded = true
        end

        local hiderMaid = p2.hiderMaid

        if hiderMaid ~= nil then
            hiderMaid:Destroy()
        end

        local v9 = Maid.new()

        p6.CameraMaxZoomDistance = 50
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.BH_HIDER_DISGUISE_BLOCK, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = BedwarsImageId.BH_DISGUISE,
                stateColors = {
                    [AbilityState.PROGRESSING] = Color3.fromRGB(120, 133, 140)
                }
            }
        }):andThen(function(p8) -- line: 203
            -- upvalues: v9 (copy)
            v9:GiveTask(p8)
        end)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.BH_HIDER_INVISIBLITY, {
            abilityType = "KitSecondary",
            abilityButton = {
                icon = BedwarsImageId.SMOKE,
                stateColors = {
                    [AbilityState.PROGRESSING] = Color3.fromRGB(120, 133, 140)
                }
            }
        }):andThen(function(p9) -- line: 217
            -- upvalues: v9 (copy)
            v9:GiveTask(p9)
        end)
        v9:GiveTask(function() -- line: 221
            -- upvalues: p6 (copy)
            p6.CameraMaxZoomDistance = 14
        end)
        p2.hiderMaid = v9
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p10) -- line: 227
        -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), AbilityId (copy), GameSound (copy)
        if p10:isCancelled() or p10.ability ~= AbilityId.BH_HIDER_TAUNT_SOUND or not Players:GetPlayerFromCharacter(p10.userCharacter) then
            return nil
        end

        local t4 = {
            GameSound.VOICE_HONK,
            GameSound.TOAD_CROAK,
            GameSound.YETI_ROAR
        }

        AudioManager:playAudio(RandomUtil.fromList(unpack(t4)), {
            rollOffMaxDistance = 100,
            rollOffMinDistance = 40,
            position = p10.userCharacter:GetPivot().Position,
            category = AudioCategory.GAMEPLAY
        })
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p11) -- line: 247
        -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AbilityId (copy), FireworkType (copy), GameSound (copy)
        if p11:isCancelled() or p11.ability ~= AbilityId.BH_HIDER_TAUNT_FIREWORK then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p11.userCharacter)

        if not PlayerFromCharacter then
            return nil
        end

        local v10 = PlayerFromCharacter == Players.LocalPlayer
        local Position = p11.userCharacter:GetPivot().Position
        local v11 = Position + Vector3.new(0, 48, 0)
        local clone = ReplicatedStorage.Assets.Effects.NewYearsFireworkRocket:Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(Position))
        default2(1, Linear, function(p12) -- line: 266
            -- upvalues: Position (copy), v11 (copy), clone (copy)
            local v12 = Position:Lerp(v11, p12)

            clone:PivotTo(CFrame.new(v12))
            clone.Transparency = p12 / 1
        end):Play()
        AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
            position = if v10 then nil else Position
        })

        local v13 = AudioManager:playAudio(GameSound.FIREWORK_TRAIL, {
            looped = true,
            position = if v10 then nil else clone.CFrame.Position
        })

        task.delay(1, function() -- line: 279
            -- upvalues: v11 (copy), clone (copy), v13 (copy), RandomUtil (copy), KnitClient (copy), FireworkType (copy)
            if v13 ~= nil then
                v13:Destroy()
            end

            clone:Destroy()

            local t7 = {
                FireworkType.HEART,
                FireworkType.NEW_YEARS,
                FireworkType.SPARKS,
                FireworkType.NORMAL
            }

            KnitClient.Controllers.FireworkController:playFireworkEffect(v11, RandomUtil.fromList(unpack(t7)), {
                sizeMultiplier = 0.9,
                volumeMultiplier = 0.6,
                popSoundPlaybackSpeedMultiplier = 1
            })
        end)
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p13) -- line: 294
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy), default4 (copy)
        if p13:isCancelled() or p13.ability ~= AbilityId.BH_HIDER_DISGUISE_BLOCK then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p13.userCharacter)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer or not p2.currentSelectedBlock then
            return nil
        end

        default4.Client:Get("BHHiderDisguiseBlock"):SendToServer({
            data = {
                blockType = p2.currentSelectedBlock
            }
        })
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p14) -- line: 318
        -- upvalues: Players (copy), AbilityId (copy), default4 (copy)
        if p14:isCancelled() or p14.ability ~= AbilityId.BH_HIDER_INVISIBLITY then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p14.userCharacter)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        default4.Client:Get("BHHiderInvisibility"):SendToServer()
    end)
    default4.Client:Get("ValidatedBHHiderInvisibility"):Connect(function(p15) -- line: 334
        -- upvalues: p2 (copy), Flamework (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), CooldownId (copy), BlockHuntConfig (copy), GameSound (copy), EffectUtil (copy)
        if p15.invisible then
            p2.invisiblePlayers[p15.player.UserId] = true

            local v14 = KnitClient.Controllers.BlockDisguiseController:getPlayerBlockModel(p15.player)

            if v14 then
                v14:Destroy()
            end

            if p15.player.Character then
                local Position = p15.player.Character:GetPivot().Position
                local clone = ReplicatedStorage.Assets.Effects.MimicBlockEffect:Clone()

                clone.Parent = Workspace
                clone.Position = Position
                EffectUtil:playEffects({
                    clone
                }, nil, {
                    destroyAfterSec = 1
                })
                AudioManager:playAudio(GameSound.SMOKE_GRENADE_POP, {
                    position = Position
                })
            end

            if Players.LocalPlayer == p15.player then
                local invisiblityBarMaid = p2.invisiblityBarMaid

                if invisiblityBarMaid ~= nil then
                    invisiblityBarMaid:Destroy()
                end

                p2.invisiblityBarMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.BH_HIDER_INVISIBLITY_BAR)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.BH_HIDER_INVISIBLITY_BAR, BlockHuntConfig.HIDER_INVISIBLITY_DURATION, {
                    cooldownBar = {
                        color = Color3.fromRGB(255, 247, 105)
                    }
                })
            end
        else
            p2.invisiblePlayers[p15.player.UserId] = nil

            if Players.LocalPlayer == p15.player then
                local invisiblityBarMaid = p2.invisiblityBarMaid

                if invisiblityBarMaid ~= nil then
                    invisiblityBarMaid:Destroy()
                end
            end
        end
    end)
    ClientSyncEvents.CanUseLocalAbility:connect(function(p16) -- line: 380
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), AbilityId (copy), EntityUtil (copy), GameSound (copy)
        if p16.ability ~= AbilityId.BH_HIDER_DISGUISE_BLOCK then
            return nil
        end

        local v15 = EntityUtil:getEntity(p16.userCharacter)

        if v15 ~= nil then
            v15 = v15:isAlive()
        end

        if not v15 then
            p16:setCancelled(true)
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p16.userCharacter)

        if PlayerFromCharacter then
            local v16 = p2.disguisedPlayerMap[PlayerFromCharacter]

            p2.currentSelectedBlock = p2:getSelectedBlockFromPlayer(PlayerFromCharacter)

            local v17 = p2.currentSelectedBlock == nil

            if not v17 then
                v17 = (if v16 == nil then v16 else v16.selectedBlock) == p2.currentSelectedBlock
            end

            if v17 then
                p16:setCancelled(true)
            end

            if p2.invisiblePlayers[PlayerFromCharacter.UserId] ~= nil then
                p16:setCancelled(true)
            end
        end

        if p16:isCancelled() then
            AudioManager:playAudio(GameSound.ERROR_NOTIFICATION, {
                volumeMultiplier = 0.25
            })
        end
    end)
    ClientSyncEvents.CanUseLocalAbility:connect(function(p17) -- line: 420
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), AbilityId (copy), EntityUtil (copy), GameSound (copy)
        if p17.ability ~= AbilityId.BH_HIDER_TAUNT_FIREWORK then
            return nil
        end

        local v18 = EntityUtil:getEntity(p17.userCharacter)

        if v18 ~= nil then
            v18 = v18:isAlive()
        end

        if not v18 then
            p17:setCancelled(true)
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p17.userCharacter)

        if PlayerFromCharacter and p2.invisiblePlayers[PlayerFromCharacter.UserId] ~= nil then
            p17:setCancelled(true)
        end

        if p17:isCancelled() then
            AudioManager:playAudio(GameSound.ERROR_NOTIFICATION, {
                volumeMultiplier = 0.25
            })
        end
    end)
    ClientSyncEvents.CanUseLocalAbility:connect(function(p18) -- line: 447
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), AbilityId (copy), EntityUtil (copy), GameSound (copy)
        if p18.ability ~= AbilityId.BH_HIDER_TAUNT_SOUND then
            return nil
        end

        local v19 = EntityUtil:getEntity(p18.userCharacter)

        if v19 ~= nil then
            v19 = v19:isAlive()
        end

        if not v19 then
            p18:setCancelled(true)
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p18.userCharacter)

        if PlayerFromCharacter and p2.invisiblePlayers[PlayerFromCharacter.UserId] ~= nil then
            p18:setCancelled(true)
        end

        if p18:isCancelled() then
            AudioManager:playAudio(GameSound.ERROR_NOTIFICATION, {
                volumeMultiplier = 0.25
            })
        end
    end)
    ClientSyncEvents.CanUseLocalAbility:connect(function(p19) -- line: 474
        -- upvalues: AudioManager (copy), Workspace (copy), ClientStore (copy), AbilityId (copy), EntityUtil (copy), BlockHuntConfig (copy), GameSound (copy)
        if p19.ability ~= AbilityId.BH_HIDER_INVISIBLITY then
            return nil
        end

        local v20 = EntityUtil:getEntity(p19.userCharacter)

        if v20 ~= nil then
            v20 = v20:isAlive()
        end

        if not v20 then
            p19:setCancelled(true)
        end

        if Workspace:GetServerTimeNow() < ClientStore:getState().Game.startTime + BlockHuntConfig.RELEASE_HUNTERS_DELAY then
            p19:setCancelled(true)
        end

        if p19:isCancelled() then
            AudioManager:playAudio(GameSound.ERROR_NOTIFICATION, {
                volumeMultiplier = 0.25
            })
        end
    end)
    default4.Client:Get("BHSetHunter"):Connect(function(p20) -- line: 495
        -- upvalues: p2 (copy), Players (copy)
        if p20.player ~= Players.LocalPlayer then
            return nil
        end

        local hiderMaid = p2.hiderMaid

        if hiderMaid ~= nil then
            hiderMaid:Destroy()
        end

        local tauntMaid = p2.tauntMaid

        if tauntMaid ~= nil then
            tauntMaid:Destroy()
        end
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p21) -- line: 508
        -- upvalues: p2 (copy), MatchState (copy)
        if p21.matchState ~= MatchState.POST then
            return nil
        end

        local tauntMaid = p2.tauntMaid

        if tauntMaid ~= nil then
            tauntMaid:Destroy()
        end
    end)
    default4.Client:Get("ValidatedBHHiderSnapToGrid"):Connect(function(p22) -- line: 518
        -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
        if not KnitClient.Controllers.BlockDisguiseController:anchorBlockModel(p22.player) then
            return nil
        end

        if Players.LocalPlayer ~= p22.player then
            return
        end

        local Character = p22.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if Character then
            AudioManager:playAudio(GameSound.GENERIC_BLOCK_PLACE, {
                playbackSpeedMultiplier = 1.27,
                position = Character
            })
        end
    end)
    default4.Client:Get("BHHiderRegisterTauntAbilities"):Connect(function() -- line: 540
        -- upvalues: p2 (copy), Players (copy), ClientStore (copy), MatchState (copy)
        if ClientStore:getState().Game.matchState ~= MatchState.RUNNING then
            return nil
        end

        local v21 = p2.disguisedPlayerMap[Players.LocalPlayer]

        if not v21 or v21.inMovement then
            return nil
        end

        p2:registerTauntAbilities(Players.LocalPlayer)
    end)
    default4.Client:OnEvent("ValidatedBHHiderDisguiseBlock", function(p23) -- line: 556
        -- upvalues: p2 (copy), KnitClient (copy), Workspace (copy)
        local player = p23.player
        local v22 = p23.blockType ~= nil

        if v22 then
            KnitClient.Controllers.BlockDisguiseController:hidePlayer(player, true)
            KnitClient.Controllers.BlockDisguiseController:disguisePlayerAsBlock(player, p23.blockType)
            p2.disguisedPlayerMap[player] = {
                inMovement = false,
                selectedBlock = p23.blockType,
                lastMoveTime = Workspace:GetServerTimeNow()
            }
        else
            p2.disguisedPlayerMap[player] = nil
            KnitClient.Controllers.BlockDisguiseController:undisguisePlayer(player)
        end

        p2:playEffect(player, v22)
    end)
    WatchCharacter(function(p24, p25) -- line: 576
        -- upvalues: p2 (copy), Players (copy)
        if p24 ~= Players.LocalPlayer then
            return nil
        end

        p2:requestInitialDisguise(p25)
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p26) -- line: 582
        -- upvalues: p2 (copy), Players (copy), MatchState (copy)
        if p26.matchState ~= MatchState.RUNNING then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        task.spawn(function() -- line: 590
            -- upvalues: Character (copy), p2 (copy)
            return p2:requestInitialDisguise(Character)
        end)
    end)
end

function self.requestInitialDisguise(p27, p28) -- line: 595
    -- upvalues: BlockEngine (copy), RandomUtil (copy), KnitClient (copy), Players (copy), Workspace (copy), ClientStore (copy), BlockHuntTeamId (copy), getItemMeta (copy), MatchState (copy), default4 (copy)
    local LocalPlayer = Players.LocalPlayer
    local v23 = os.clock() + 5

    while true do
        if LocalPlayer.Character == p28 and ClientStore:getState().Game.matchState == MatchState.RUNNING and p27.initialDisguiseCharacter ~= p28 then
            local v24 = KnitClient.Controllers.TeamController:getPlayerTeam(LocalPlayer)

            if not v24 or v24.id == BlockHuntTeamId.HIDERS then
                local Humanoid = p28:FindFirstChildWhichIsA("Humanoid")

                if v24 and Humanoid and p28.PrimaryPart and p28:IsDescendantOf(Workspace) then
                    local t8 = {}
                    local v25 = BlockEngine:getStore():getAllBlocks()

                    local function v26(p29) -- line: 607
                        return p29.Name
                    end

                    local v28 = table.create(#v25)

                    for v29, v30 in v25 do
                        local _ = v29 - 1

                        v28[v29] = v30.Name
                    end

                    for _, v31 in v28 do
                        t8[v31] = true
                    end

                    local t9 = {}
                    local v32 = #t9

                    for v33 in t8 do
                        v32 += 1
                        t9[v32] = v33
                    end

                    local function v34(p30) -- line: 626
                        -- upvalues: getItemMeta (copy)
                        local v35 = if p30 then getItemMeta(p30) else nil

                        if v35 ~= nil then
                            v35 = v35.block

                            if v35 ~= nil then
                                v35 = v35.greedyMesh
                            end
                        end

                        return v35 ~= nil
                    end

                    local t10 = {}
                    local n1 = 0

                    for v36, v37 in t9 do
                        local _ = v36 - 1
                        local v38 = if v37 then getItemMeta(v37) else nil

                        if v38 ~= nil then
                            v38 = v38.block

                            if v38 ~= nil then
                                v38 = v38.greedyMesh
                            end
                        end

                        if v38 ~= nil == true then
                            n1 += 1
                            t10[n1] = v37
                        end
                    end

                    if #t10 ~= 0 then
                        p27.initialDisguiseCharacter = p28
                        default4.Client:Get("BHHiderDisguiseBlock"):SendToServer({
                            data = {
                                blockType = RandomUtil.fromList(unpack(t10))
                            }
                        })

                        return nil
                    end
                end

                if v23 <= os.clock() then
                    return nil
                end

                task.wait(0.1)
                continue
            end

            break
        end

        return
    end

    return nil
end

function self.registerTauntAbilities(p31, p32) -- line: 664
    -- upvalues: Flamework (copy), AbilityState (copy), Maid (copy), Players (copy), AbilityId (copy), BedwarsImageId (copy)
    if p32 ~= Players.LocalPlayer then
        return nil
    end

    local v39 = Maid.new()

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.BH_HIDER_TAUNT_SOUND, {
        abilityType = "KitTertiary",
        abilityButton = {
            icon = BedwarsImageId.BH_TAUNT_SOUND,
            stateColors = {
                [AbilityState.PROGRESSING] = Color3.fromRGB(120, 133, 140)
            }
        }
    }):andThen(function(p33) -- line: 679
        -- upvalues: v39 (copy)
        v39:GiveTask(p33)
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.BH_HIDER_TAUNT_FIREWORK, {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.BH_TAUNT_FIREWORK,
            stateColors = {
                [AbilityState.PROGRESSING] = Color3.fromRGB(120, 133, 140)
            }
        }
    }):andThen(function(p34) -- line: 693
        -- upvalues: v39 (copy)
        v39:GiveTask(p34)
    end)
    p31.tauntMaid = v39
end

function self.playEffect(_, p36, p37) -- line: 699
    -- upvalues: AudioManager (copy), KnitClient (copy), src (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), MimicBlockFace (copy)
    local Character = p36.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return
    end

    local clone = ReplicatedStorage.Assets.Effects.DisguiseEffect:Clone()

    clone.Parent = Workspace
    clone.Position = Character
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 1
    })

    if p37 then
        local v40 = KnitClient.Controllers.BlockDisguiseController:getPlayerBlockModel(p36)

        if v40 then
            local t11 = {}

            for _, v41 in Enum.NormalId:GetEnumItems() do
                table.insert(t11, (src.mount(src.createElement(MimicBlockFace, {
                    face = v41
                }), v40:FindFirstChild("Handle"))))
            end

            task.delay(2, function() -- line: 725
                -- upvalues: t11 (copy), src (copy)
                local function v43(p38) -- line: 726
                    -- upvalues: src (copy)
                    return src.unmount(p38)
                end

                for v44, v45 in t11 do
                    local _ = v44 - 1

                    src.unmount(v45)
                end
            end)
        end
    end

    AudioManager:playAudio(GameSound.BLOCK_DISGUISE, {
        volumeMultiplier = 0.5,
        position = Character
    })
end

function self.getSelectedBlockFromPlayer(_, p40) -- line: 741
    -- upvalues: BlockEngine (copy), BlockSelectorMode (copy), DeviceUtil (copy), UserInputService (copy), ClientBlockEngine (copy), BLOCK_SIZE (copy), ItemType (copy)
    local Character = p40.Character

    if not Character then
        return nil
    end

    local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")

    if not Humanoid then
        return nil
    end

    local PrimaryPart = Character.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v46 = PrimaryPart.Size.Y / 2 + Humanoid.HipHeight + 0.25 * BLOCK_SIZE
    local v47 = PrimaryPart.Position - Vector3.new(0, v46, 0)
    local v48 = BlockEngine:getStore():getBlockAt(BlockEngine:getBlockPosition(v47))
    local Name = if v48 and ItemType[v48.Name] ~= nil then v48.Name else nil
    local v49
    local v50 = Name

    if DeviceUtil.isMobileControls() or DeviceUtil.isGamepadControls() then
    elseif #UserInputService:GetConnectedGamepads() == 0 then
        v49 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT)

        if v49 ~= nil then
            v49 = v49.target
        end

        v50 = if v49 ~= nil then v49.blockInstance.Name else v49

        if v50 == nil then
            v50 = Name
        end
    end

    return v50
end

function self.waitForPlayerTeam(_, p42) -- line: 782
    -- upvalues: KnitClient (copy)
    local v51 = KnitClient.Controllers.TeamController:getPlayerTeam(p42)

    while true do
        local v52 = task.wait(0.1)

        if v52 ~= 0 and v52 == v52 then
            v52 = v52 and not v51
        end

        if v52 ~= 0 and v52 == v52 and v52 then
            v51 = KnitClient.Controllers.TeamController:getPlayerTeam(p42)
            continue
        end

        break
    end

    return v51
end

KnitClient.CreateController(self.new())

return nil
