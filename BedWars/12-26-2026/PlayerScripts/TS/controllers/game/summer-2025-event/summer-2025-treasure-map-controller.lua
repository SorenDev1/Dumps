-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, AudioManager = out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local BaseEventController = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "event", "base-event-controller").BaseEventController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "Summer2025TreasureMapController"
    end,
    __index = BaseEventController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: BaseEventController (copy), EventType (copy)
    BaseEventController.constructor(p1, { EventType.SUMMER_2025 })
    p1.Name = "Summer2025TreasureMapController"
    p1.activeTreasureChests = {}
    p1.worldSize = Vector3.new(0, 0, 0)
    p1.centerWorldPosition = Vector3.new(0, 0, 0)
end

function self.onEventInit(_) -- line: 49
    return nil
end

function self.onChestSpawn(p3, p4) -- line: 94
    -- upvalues: DeviceUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.PirateTreasure:Clone()
    local PrimaryPart = clone.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    p3.activeTreasureChests[p4.uuid] = clone
    clone.Parent = Workspace
    scaleModel(clone, 1.25)
    clone:PivotTo(CFrame.new(p4.currentWorldPosition + Vector3.new(0, -1.3, 0)))
    clone:SetAttribute("TreasureUUID", p4.uuid)

    local v3 = math.random() * 3.141592653589793 * 2

    PrimaryPart:PivotTo(PrimaryPart:GetPivot() * CFrame.Angles(0, v3, 0))
    AudioManager:playAudio(GameSound.TREASURE_CHEST_SPAWN, {
        position = p4.currentWorldPosition
    })

    local clone2 = ReplicatedStorage.Assets.Effects.MagicMirrorExplosion:Clone()

    clone2.Parent = clone
    clone2:PivotTo(clone:GetPivot())
    EffectUtil:playEffects({
        clone2
    }, nil, {
        destroyAfterSec = 2
    })

    if p4.owner ~= Players.LocalPlayer then
        return
    end

    local v4 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        ActionText = "Open",
        ObjectText = "Treasure Chest",
        HoldDuration = 1,
        RequiresLineOfSight = false,
        MaxActivationDistance = 10,
        Parent = PrimaryPart,
        ClickablePrompt = DeviceUtil.isMobileControls()
    })
    local v5 = Maid.new()

    v4.PromptButtonHoldBegan:Connect(function(p5) -- line: 140
        -- upvalues: p4 (copy), clone (copy), v5 (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if p5 ~= Players.LocalPlayer or not p5.Character then
            return nil
        end

        local v6 = AudioManager:playAudio(GameSound.TREASURE_CHEST_UNLOCKING, {
            looped = true,
            volumeMultiplier = 1.75,
            position = p4.currentWorldPosition
        })
        local v7 = GameAnimationUtil:playAnimation(p5, AnimationType.OPEN_CRATE, {
            looped = true
        })
        local v8 = KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.OPEN_CRATE, {
            looped = true
        })

        v5:GiveTask(function() -- line: 160
            -- upvalues: v6 (copy), v7 (copy), v8 (copy)
            if v7 ~= nil then
                v7:Stop()
            end

            if v7 ~= nil then
                v7:Destroy()
            end

            if v8 ~= nil then
                v8:Stop()
            end

            if v8 ~= nil then
                v8:Destroy()
            end

            if v6 ~= nil then
                v6:Destroy()
            end
        end)

        local PrimaryPart = clone.PrimaryPart

        if not PrimaryPart then
            return
        end

        local v10 = TweenService:Create(PrimaryPart, TweenInfo.new(0.025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, true), {
            CFrame = PrimaryPart:GetPivot() * CFrame.Angles(0, 0, -0.017453292519943295)
        })
        local v12 = TweenService:Create(PrimaryPart, TweenInfo.new(0.025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, true), {
            CFrame = PrimaryPart:GetPivot() * CFrame.Angles(0, 0, 0.017453292519943295)
        })
        local v13 = true

        v5:GiveTask(function() -- line: 205
            -- upvalues: v13 (ref)
            v13 = false
        end)
        v10:Play()
        v10.Completed:Connect(function() -- line: 209
            -- upvalues: v12 (copy)
            v12:Play()
        end)
        v12.Completed:Connect(function() -- line: 212
            -- upvalues: v10 (copy), v13 (ref)
            if not v13 then
                return nil
            end

            v10:Play()
        end)
    end)
    v4.PromptButtonHoldEnded:Connect(function(p6) -- line: 220
        -- upvalues: v5 (copy), Players (copy)
        if p6 ~= Players.LocalPlayer then
            return nil
        end

        v5:DoCleaning()
    end)
    v4.Triggered:Connect(function(p7) -- line: 226
        -- upvalues: p3 (copy), p4 (copy), v4 (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        if p7 ~= Players.LocalPlayer then
            return nil
        end

        GameAnimationUtil:playAnimation(p7, AnimationType.TENNIS_RACKET_HIT)
        AudioManager:playAudio(GameSound.TREASURE_CHEST_UNLOCK, {
            volumeMultiplier = 1.75,
            position = p4.currentWorldPosition
        })

        local v14 = EntityUtil:getEntity(p7)

        if v14 ~= nil then
            v14 = v14:isAlive()
        end

        if not v14 then
            return nil
        end

        if p3:requestOpenChest(p4) then
            v4:Destroy()
        end
    end)
end

function self.requestOpenChest(_, p9) -- line: 251
    -- upvalues: default (copy)
    local v15 = default.Client:Get("Summer2025_RequestOpenTreasure"):CallServer({
        uuid = p9.uuid
    })

    if v15 == nil then
        v15 = false
    end

    return v15
end

function self.playOpenedChestAnimations(_, p11) -- line: 260
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), CrateItemRarity (copy), getCrateItemRarityMeta (copy), GameSound (copy), EffectUtil (copy)
    local gradient = getCrateItemRarityMeta(CrateItemRarity.THREE_STAR).gradient
    local v16 = p11:WaitForChild("Main", 3)

    if v16 ~= nil then
        v16 = v16:WaitForChild("neon", 3)
    end

    if v16 then
        TweenService:Create(v16, TweenInfo.new(0.3), {
            Color = gradient.colorTop
        }):Play()
    end

    task.delay(0.3, function() -- line: 272
        -- upvalues: p11 (copy), gradient (copy), v16 (ref), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), CrateItemRarity (copy), GameSound (copy), EffectUtil (copy)
        local v17 = p11:WaitForChild("Main", 3)

        if v17 ~= nil then
            v17 = v17:WaitForChild("Hinge", 3)
        end

        if not v17 then
            return nil
        end

        local WeldConstraint = v17:FindFirstChildWhichIsA("WeldConstraint")

        if WeldConstraint ~= nil then
            WeldConstraint:Destroy()
        end

        v17.Anchored = true

        local v18 = TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
        local t6 = {
            CFrame = v17.CFrame * CFrame.Angles(0.08726646259971647, 0, 0)
        }

        TweenService:Create(v17, v18, t6):Play()

        local v19 = ({
            GameSound.LUCKY_BOX_REVEAL_COMMON,
            GameSound.LUCKY_BOX_REVEAL_RARE,
            GameSound.LUCKY_BOX_REVEAL_EPIC,
            GameSound.LUCKY_BOX_REVEAL_LEGENDARY,
            GameSound.LUCKY_BOX_REVEAL_MYTHIC
        })[CrateItemRarity.THREE_STAR + 1]

        if v19 ~= "" and v19 then
            AudioManager:playAudio(v19, {
                rollOffMinDistance = 30,
                rollOffMaxDistance = 45,
                position = p11:GetPivot().Position
            })
        end

        local v20 = EffectUtil:enableInstanceEffect(p11)
        local clone = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

        clone.Parent = p11
        clone:PivotTo(p11:GetPivot())
        clone.Pulse.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, gradient.colorBottom),
            ColorSequenceKeypoint.new(1, gradient.colorTop)
        })
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 1
        })
        task.delay(1.4, function() -- line: 314
            -- upvalues: v17 (ref), v20 (copy), p11 (copy), v16 (ref), AudioManager (copy), TweenService (copy), GameSound (copy)
            if v16 ~= nil then
                v16:Destroy()
            end

            local v21 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
            local t7 = {
                CFrame = v17.CFrame * CFrame.Angles(1.7951958020513104, 0, 0)
            }

            TweenService:Create(v17, v21, t7):Play()
            AudioManager:playAudio(GameSound.PIRATE_SHOVEL_DIG_TREASURE_FOUND, {
                position = p11:GetPivot().Position
            })

            local v22 = AudioManager:playAudio(GameSound.LUCKY_BOX_SHIMMER, {
                rollOffMaxDistance = 45,
                volumeMultiplier = 1.75,
                fadeOutTime = 4.2,
                looped = true,
                position = p11:GetPivot().Position
            })

            v20:GiveTask(function() -- line: 338
                -- upvalues: v22 (copy)
                if v22 ~= nil then
                    v22:Stop()
                end

                if v22 ~= nil then
                    v22:Destroy()
                end
            end)
            task.delay(4, function() -- line: 349
                -- upvalues: v20 (copy)
                v20:DoCleaning()
            end)
            task.delay(5, function() -- line: 353
                -- upvalues: p11 (copy), TweenService (copy)
                local v23 = TweenInfo.new(0.3)

                for v24, descendant in (p11:GetDescendants()) do
                    local _ = v24 - 1

                    if descendant:IsA("BasePart") then
                        TweenService:Create(descendant, v23, {
                            Transparency = 1
                        }):Play()
                    end
                end

                task.delay(v23.Time, function() -- line: 366
                    -- upvalues: p11 (copy)
                    p11:Destroy()
                end)
            end)
        end)
    end)
end

function self.getCurrentTreasure(p12) -- line: 373
    -- upvalues: Players (copy)
    if not Players.LocalPlayer then
        return nil
    end

    for _, v25 in p12.activeTreasureChests do
        return v25
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
