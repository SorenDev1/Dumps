-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, GameQueryUtil, RandomUtil = out.AudioCategory, out.AbilityState, out.GameQueryUtil, out.RandomUtil
local AudioManager, TimedProgressBar, WatchCollectionTag = out.AudioManager, out.TimedProgressBar, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "ScarabKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: Maid (copy), Workspace (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SCARAB)
    p1.Name = "ScarabKitController"
    p1.spellAbilityMaid = Maid.new()
    p1.maid = Maid.new()
    p1.enabled = false
    p1.camera = Workspace.CurrentCamera
    p1.targetPosition = nil
    p1.buttonMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 54
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 57
    -- upvalues: Flamework (copy), AbilityState (copy), ClientSyncEvents (copy), AbilityId (copy), ItemType (copy), BedwarsImageId (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.PLACE_SCARAB_HIVE, {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SCARAB_SPAWNER_1
        },
        getExtraData = function() -- getExtraData | line: 63
            -- upvalues: p3 (copy)
            return {
                blockPosition = p3:selectBlockPosition()
            }
        end
    }):andThen(function(p5) -- line: 69
        -- upvalues: p3 (copy)
        p3.abilityRef = p5
    end)
    p3.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.PLACE_SCARAB_HIVE)
    p4:GiveTask(ClientSyncEvents.NewHandItem:connect(function(p6) -- line: 74
        -- upvalues: p3 (copy)
        if p3.enabled then
            p6:setCancelled(true)
        end
    end))
    p4:GiveTask(ClientSyncEvents.ItemAdded:connect(function(p7) -- line: 79
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), ItemType (copy)
        if p7.item.Name == ItemType.SCARAB_SPAWNER and p3.enabledAbility and p3.enabledAbility.abilityState == AbilityState.DISABLED then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.READY)
        end
    end))
    p4:GiveTask(ClientSyncEvents.ItemRemoved:connect(function(p8) -- line: 86
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), ItemType (copy)
        if p8.itemType == ItemType.SCARAB_SPAWNER and p3.enabledAbility then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.DISABLED)
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 94
end

function self.onKitReplicationActivated(_, p11) -- line: 96
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), TimedProgressBar (copy), WatchCollectionTag (copy), KnitClient (copy), make (copy), src (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    p11:GiveTask(WatchCollectionTag("scarab_spawner", function(p12) -- line: 97
        -- upvalues: TimedProgressBar (copy), src (copy), Players (copy), ReplicatedStorage (copy)
        task.spawn(function() -- line: 98
            -- upvalues: p12 (copy), TimedProgressBar (copy), src (copy), Players (copy), ReplicatedStorage (copy)
            local PlacedByUserId = p12:GetAttribute("PlacedByUserId")
            local v4 = ColorSequence.new(Color3.fromRGB(43, 255, 0), Color3.fromRGB(43, 255, 0))

            if PlacedByUserId ~= 0 and PlacedByUserId == PlacedByUserId and PlacedByUserId then
                local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

                v4 = if not PlayerByUserId or PlayerByUserId.Team ~= Players.LocalPlayer.Team then ColorSequence.new(Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 0, 0)) else ColorSequence.new(Color3.fromRGB(43, 255, 0), Color3.fromRGB(43, 255, 0))
            end

            local ScarabSpawnerOne = ReplicatedStorage.Assets.Effects.ScarabSpawnerOne
            local n1 = 0

            while p12:GetAttribute("ScarabHiveLevel") == nil and n1 < 5 do
                task.wait(0.2)
                n1 += 1
            end

            local ScarabHiveLevel = p12:GetAttribute("ScarabHiveLevel")

            if ScarabHiveLevel == 2 then
                ScarabSpawnerOne = ReplicatedStorage.Assets.Effects.ScarabSpawnerTwo
            end

            if ScarabHiveLevel == 3 then
                ScarabSpawnerOne = ReplicatedStorage.Assets.Effects.ScarabSpawnerThree
            end

            local clone = ScarabSpawnerOne:Clone()

            clone:PivotTo(CFrame.new(p12.Position) + Vector3.new(-0.35, 0, 0))
            clone.Parent = p12

            local ExpireTime = p12:GetAttribute("ExpireTime")

            if ExpireTime ~= 0 and ExpireTime == ExpireTime and ExpireTime then
                src.mount(src.createElement("BillboardGui", {
                    StudsOffsetWorldSpace = Vector3.new(0, 2, 0),
                    MaxDistance = 110,
                    ExtentsOffset = Vector3.new(0, 0, 0),
                    Size = UDim2.fromScale(4.5, 1)
                }, {
                    src.createElement(TimedProgressBar, {
                        Size = UDim2.fromScale(0.5, 0.2),
                        EndTime = ExpireTime,
                        ProgressBarConfig = {
                            GradientRotation = 0,
                            Flip = true,
                            BarGradient = v4
                        }
                    })
                }), p12)
            end
        end)
    end))
    p11:GiveTask(WatchCollectionTag("explosive-spider", function(p13) -- line: 149
        -- upvalues: AudioManager (copy), make (copy), Workspace (copy), GameSound (copy)
        task.spawn(function() -- line: 150
            -- upvalues: p13 (copy), AudioManager (copy), make (copy), Workspace (copy), GameSound (copy)
            local v5 = make("Highlight", {
                Enabled = false,
                FillTransparency = 0.5,
                OutlineTransparency = 0,
                DepthMode = Enum.HighlightDepthMode.Occluded,
                FillColor = Color3.fromRGB(255, 59, 59),
                OutlineColor = Color3.fromRGB(255, 59, 59),
                Parent = p13
            })
            local v6 = Workspace:GetServerTimeNow() + 5

            task.delay(0.5, function() -- line: 161
                -- upvalues: v5 (copy), v6 (copy), p13 (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.TNT_HISS_1, {
                    position = p13.PrimaryPart.Position
                })

                local n2 = 0

                while p13 and Workspace:GetServerTimeNow() < v6 do
                    if n2 % 2 == 0 then
                        v5.Enabled = true
                        AudioManager:playAudio(GameSound.COUNTDOWN_TICK, {
                            position = p13:GetPivot().Position
                        })
                    else
                        v5.Enabled = false
                    end

                    task.wait((math.max(0.3 - n2 * 0.01, 0.1)))
                    n2 += 1
                end
            end)
        end)
    end))
    p11:GiveTask(WatchCollectionTag("Scarab", function(p14) -- line: 181
        -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.SCARAB_SPAWN, {
            position = p14:GetPivot().Position
        })

        local ScarabLevel = p14:GetAttribute("ScarabLevel")

        if ScarabLevel == nil then
            ScarabLevel = false
        end

        if ScarabLevel ~= 0 and ScarabLevel == ScarabLevel and ScarabLevel then
            AudioManager:createAudioPlayer("rbxassetid://" .. tostring(7910583431), {
                rollOffMinDistance = 20,
                rollOffMaxDistance = 40,
                volume = 1,
                play = true,
                looping = true,
                category = AudioCategory.EFFECTS,
                parent = p14.PrimaryPart
            })
        end
    end))
    p11:GiveTask(WatchCollectionTag("FlyingScarab", function(p15) -- line: 201
        -- upvalues: AudioManager (copy), GameSound (copy)
        local v8 = p15:WaitForChild("HumanoidRootPart", 3)

        AudioManager:createAudioPlayer(GameSound.SCARAB_FLY, {
            rollOffMinDistance = 20,
            rollOffMaxDistance = 40,
            volume = 1,
            play = true,
            looping = true,
            parent = v8
        })
    end))
    KnitClient.Controllers.CombatController:onEntityDeath(function(p16) -- line: 212
        -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), CollectionService (copy), GameSound (copy)
        if CollectionService:HasTag(p16.entityInstance, "Scarab") then
            AudioManager:playAudio(RandomUtil.fromList(GameSound.SCARAB_DEATH_1, GameSound.SCARAB_DEATH_2, GameSound.SCARAB_DEATH_3), {
                position = p16.cframe.Position,
                category = AudioCategory.EFFECTS
            })
        end
    end)
    p11:GiveTask(WatchCollectionTag("no-query-block", function(p17) -- line: 221
        -- upvalues: GameQueryUtil (copy)
        GameQueryUtil:setQueryIgnored(p17, true)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 225
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 227
end

function self.onAbilityUsed(_, _, _) -- line: 229
end

function self.disableBlockPlacement(p25) -- line: 231
    -- upvalues: ClientStore (copy)
    if p25.blockPlacer then
        ClientStore:dispatch({
            type = "UnequipItemInHand",
            equip = true
        })
        p25.blockPlacer:disable()
        p25.blockPlacer = nil
        p25.enabled = false
        p25:cleanUpIndicator()
    end
end

function self.cleanUpIndicator(p26) -- line: 243
    p26:disableBlockPlacement()
    p26.maid:DoCleaning()
end

function self.selectBlockPosition(p27) -- line: 247
    -- upvalues: BlockEngine (copy), KnitClient (copy), Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local v10 = BlockEngine:getBlockPosition(Character)
    local n3 = 0
    local v11 = false

    while true do
        if v11 then
            n3 += 1
        else
            v11 = true
        end

        if not (n3 < 5) then
            break
        end

        if not p27:checkPlacement(v10) then
            v10 -= Vector3.new(0, 1, 0)
        end
    end

    if not p27:checkPlacement(v10) then
        return nil
    end

    local n4 = 0
    local v12 = false

    while true do
        if v12 then
            n4 += 1
        else
            v12 = true
        end

        if n4 < 2 then
            local n5 = 0
            local v13 = false

            while true do
                if v13 then
                    n5 += 1
                else
                    v13 = true
                end

                if n5 < 2 then
                    local v14 = v10 + Vector3.new(n4, 0, n5)
                    local v15 = BlockEngine:getStore():getBlockAt(v14)
                    local v16 = KnitClient.Controllers.MapController:isInDenyRegion(v14)
                    local v17 = KnitClient.Controllers.MapController:isOutOfBounds(v14)

                    if not v16 and not v17 and not v15 then
                        return v14
                    end

                    continue
                end

                break
            end

            continue
        end

        return
    end
end

function self.checkPlacement(_, p29) -- line: 324
    -- upvalues: BlockEngine (copy)
    return not not (BlockEngine:getStore():getBlockAt(p29 - Vector3.new(0, 1, 0))
        or BlockEngine:getStore():getBlockAt(p29 + Vector3.new(0, 1, 0))
        or BlockEngine:getStore():getBlockAt(p29 - Vector3.new(1, 0, 0))
        or BlockEngine:getStore():getBlockAt(p29 - Vector3.new(-1, 0, 0))
        or BlockEngine:getStore():getBlockAt(p29 - Vector3.new(0, 0, 1))
        or BlockEngine:getStore():getBlockAt(p29 - Vector3.new(0, 0, -1)))
end

KnitClient.CreateController(self.new())

return nil
