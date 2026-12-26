-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, GreedyBlockHandler = out.BlockEngine, out.GreedyBlockHandler
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager, WatchCharacterAnimation = out2.AudioCategory, out2.RandomUtil, out2.AudioManager, out2.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, Workspace = services.Lighting, services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "NoxiousSledgehammerController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "NoxiousSledgehammerController"
    p1.maid = Maid.new()
    p1.lastPlayedEffect = {}
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), GreedyBlockHandler (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), WatchCharacterAnimation (copy), KnitClient (copy), Linear (copy), Maid (copy), make (copy), Lighting (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), ClientSyncEvents (copy), ScreenShakeUtil (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    HandKnitController.KnitStart(p2)
    WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.SLEDGEHAMMER_SWING) }, function(p3, p4) -- line: 57
        -- upvalues: p2 (copy), AudioManager (copy), Linear (copy), Maid (copy), make (copy), Lighting (copy), Players (copy), default (copy), ScreenShakeUtil (copy), InventoryUtil (copy), ItemType (copy), GameSound (copy)
        local Character = p3.Character

        if not Character then
            return nil
        end

        local v3 = p3 == Players.LocalPlayer
        local v4 = InventoryUtil.getHandItem(p3)

        if v4 ~= nil then
            v4 = v4.tool
        end

        if v4 ~= nil then
            v4 = v4.Name
        end

        if v4 ~= ItemType.NOXIOUS_SLEDGEHAMMER then
            return nil
        end

        local elapsed = os.clock()
        local v5 = p2.lastPlayedEffect[p3.UserId]

        if v5 == nil then
            v5 = 0
        end

        if elapsed - v5 < 0.5 then
            return nil
        end

        p2.lastPlayedEffect[p3.UserId] = os.clock()

        if Character.PrimaryPart then
            local SLEDGEHAMMER_SWING = GameSound.SLEDGEHAMMER_SWING
            local PrimaryPart

            if not v3 then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.CFrame.Position
                end
            end

            local t5 = {
                position = PrimaryPart,
                rollOffMinDistance = 30
            }

            t5.rollOffMaxDistance = 100
            AudioManager:playAudio(SLEDGEHAMMER_SWING, t5)
        end

        local v6 = Maid.new()
        local n1 = 1
        local v7 = false

        while true do
            local v8 = n1

            if v7 then
                n1 += 1
                v8 = n1
            else
                v7 = true
            end

            if n1 <= 3 then
                v6:GiveTask(p4:GetMarkerReachedSignal("impact_" .. tostring(n1)):Connect(function() -- line: 123
                    -- upvalues: Character (copy), v6 (copy), v8 (ref), v3 (copy), AudioManager (copy), Linear (copy), make (copy), Lighting (copy), default (copy), ScreenShakeUtil (copy), GameSound (copy)
                    if v8 == 3 then
                        v6:DoCleaning()
                    end

                    if v3 then
                        local v9 = make("DepthOfFieldEffect", {
                            Name = "SledgehammerDepthOfField",
                            InFocusRadius = 20,
                            FocusDistance = 0,
                            FarIntensity = 0,
                            Parent = Lighting
                        })
                        local v10 = default(0.14, Linear, function(p5) -- line: 137
                            -- upvalues: v9 (copy)
                            v9.FarIntensity = (math.sqrt(p5) - p5) / 1.2
                        end)

                        task.spawn(function() -- line: 141
                            -- upvalues: v9 (copy), v10 (copy)
                            v10:Wait()
                            v9:Destroy()
                        end)
                        ScreenShakeUtil.shakeScreenDirection(Vector2.new(1, 1), {
                            zMagnitude = 1,
                            duration = v8 < 3 and 0.15 or 0.4
                        })
                    end

                    if Character.PrimaryPart then
                        local v12 = ({
                            GameSound.SLEDGEHAMMER_IMPACT_1,
                            GameSound.SLEDGEHAMMER_IMPACT_2,
                            GameSound.SLEDGEHAMMER_IMPACT_3
                        })[v8 - 1 + 1]
                        local PrimaryPart

                        if not v3 then
                            PrimaryPart = Character.PrimaryPart

                            if PrimaryPart ~= nil then
                                PrimaryPart = PrimaryPart.CFrame.Position
                            end
                        end

                        AudioManager:playAudio(v12, {
                            position = PrimaryPart,
                            rollOffMinDistance = 30,
                            rollOffMaxDistance = 150,
                            volumeMultiplier = 1.6
                        })
                    end
                end))
                n1 = v8
                continue
            end

            break
        end
    end)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.NOXIOUS_SLEDGEHAMMER, {
        animations = {
            AnimationType.SLEDGEHAMMER_SWING,
            AnimationType.FP_SLEDGEHAMMER_SWING
        },
        sounds = {
            GameSound.SLEDGEHAMMER_IMPACT_1,
            GameSound.SLEDGEHAMMER_IMPACT_2,
            GameSound.SLEDGEHAMMER_IMPACT_3,
            GameSound.SLEDGEHAMMER_SWING
        }
    })
    ClientSyncEvents.CanUseLocalAbility:connect(function(p6) -- line: 180
        -- upvalues: p2 (copy), AbilityId (copy)
        if p6.ability ~= AbilityId.NOXIOUS_SLEDGEHAMMER_SLAM then
            return nil
        end

        if p2.slammingMaid then
            p6:setCancelled(true)
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p7) -- line: 188
        -- upvalues: p2 (copy), KnitClient (copy), Maid (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p7.ability ~= AbilityId.NOXIOUS_SLEDGEHAMMER_SLAM or p7.userCharacter ~= Players.LocalPlayer.Character or p7:isCancelled() then
            return nil
        end

        GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.SLEDGEHAMMER_SWING)
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_SLEDGEHAMMER_SWING)

        if p2.slammingMaid then
            return
        end

        p2.slammingMaid = Maid.new()
        p2.slammingMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 0
        }))
        p2.slammingMaid:GiveTask(function() -- line: 205
            -- upvalues: p2 (copy)
            p2.slammingMaid = nil

            return p2.slammingMaid
        end)
        task.delay(1, function() -- line: 209
            -- upvalues: p2 (copy)
            local slammingMaid = p2.slammingMaid

            if slammingMaid ~= nil then
                slammingMaid:DoCleaning()
            end
        end)
    end)
    default2.Client:Get("SledgehammerSlam"):Connect(function(p8) -- line: 217
        -- upvalues: RuntimeLib (copy), BlockEngine (copy), GreedyBlockHandler (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), getItemMeta (copy), GameSound (copy), EffectUtil (copy)
        local v13 = p8[1]
        local v14 = p8[2]
        local n2 = 0
        local n3 = 0

        for _, v15 in v14 do
            local t8 = {}

            for _, v16 in v15.blockPositions do
                local v17 = BlockEngine:getStore():getBlockAt(v16)

                if v17 then
                    local t9 = {
                        itemType = v17.Name
                    }
                    local Data = v17:GetAttribute("Data")

                    t9.data = if Data == nil then 0 else Data
                    t8[v16] = t9
                end
            end

            if not (n3 > 5 and math.random() < 0.6) then
                n3 += 1
                task.delay(v15.workspaceTime - Workspace:GetServerTimeNow(), function() -- line: 246
                    -- upvalues: v13 (copy), n2 (ref), t8 (copy), RuntimeLib (copy), BlockEngine (copy), GreedyBlockHandler (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), getItemMeta (copy), GameSound (copy), EffectUtil (copy)
                    local clone = ReplicatedStorage.Assets.Effects.NoxiousExplosion:Clone()

                    clone.Position = v13 * Vector3.new(0, 0, (n2 + 1) * -5)
                    clone.Parent = Workspace
                    EffectUtil:playEffects({
                        clone
                    }, nil, {
                        destroyAfterSec = 4,
                        sizeMultiplier = math.pow((n2 + 1) / 3, 1.8)
                    })
                    AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_RUNE_EXPLODE, {
                        rollOffMaxDistance = 120,
                        rollOffMinDistance = 20,
                        position = clone.Position,
                        volumeMultiplier = n2 * 0.1 + 0.1,
                        playbackSpeedMultiplier = n2 * 0.6 + 0.94
                    })

                    local n4 = 0

                    for v21, v22 in t8 do
                        if (if n2 <= 1 then 3 else 9) > n4 then
                            task.spawn(function() -- line: 265
                                -- upvalues: n4 (ref), v21 (copy), v22 (copy), BlockEngine (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), getItemMeta (copy), GameSound (copy)
                                task.wait(n4 * 0.01)

                                local block = getItemMeta(v22.itemType).block

                                if block ~= nil then
                                    block = block.createHitAudioPlayers
                                end

                                if block == nil then
                                    block = function() -- line: 274
                                        -- upvalues: GameSound (copy)
                                        return { GameSound.GENERIC_BLOCK_HIT }
                                    end
                                end

                                AudioManager:playAudio(RandomUtil.fromList(unpack(block())), {
                                    rollOffMaxDistance = 120,
                                    rollOffMinDistance = 20,
                                    volumeMultiplier = 0.5,
                                    position = BlockEngine:getWorldPosition(v21),
                                    category = AudioCategory.GAMEPLAY
                                })
                            end)
                        end

                        n4 += 1

                        local v24 = BlockEngine:getHandlerRegistry():getHandler(v22.itemType)

                        if v24 and RuntimeLib.instanceof(v24, GreedyBlockHandler) then
                            local v25 = v24:place(v21, v22.data)

                            v25.CanCollide = false
                            v25.Anchored = false

                            for _, child in v25:GetChildren() do
                                if child:IsA("BasePart") then
                                    child.CanCollide = false
                                    child.Anchored = false
                                end
                            end

                            local Unit = (v25.Position - v13.Position).Unit
                            local v26 = Vector3.new(Unit.X, 0.1, Unit.Y)

                            v25.Parent = Workspace
                            v25.AssemblyLinearVelocity = v26 * 50
                            task.delay(3, function() -- line: 309
                                -- upvalues: v25 (copy)
                                return v25:Destroy()
                            end)
                        end
                    end

                    n2 += 1
                end)
            end
        end
    end)
end

function self.isRelevantItem(_, p10) -- line: 318
    -- upvalues: ItemType (copy)
    return p10.itemType == ItemType.NOXIOUS_SLEDGEHAMMER
end

function self.onEnable(p11, _, _) -- line: 321
    -- upvalues: Flamework (copy), AbilityId (copy), images (copy)
    p11:setupYield(function() -- line: 322
        -- upvalues: Flamework (copy), AbilityId (copy), images (copy)
        local v27 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.NOXIOUS_SLEDGEHAMMER_SLAM, {
            abilityType = "ItemPrimary",
            clickToTrigger = true,
            abilityButton = {
                icon = images.ui.abilities.sword_swing_ability_icon
            }
        }):expect()

        return function() -- line: 330
            -- upvalues: v27 (copy)
            v27.Destroy()
        end
    end)
end

function self.onDisable(p14) -- line: 335
    p14.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
