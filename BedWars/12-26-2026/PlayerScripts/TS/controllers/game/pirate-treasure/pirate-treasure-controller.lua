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
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "PirateTreasureController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PirateTreasureController"
    p1.activeTreasureChests = {}
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SpawnTreasureChest"):Connect(function(p3) -- line: 45
        -- upvalues: p2 (copy)
        p2:onChestSpawn(p3)
    end)
    default.Client:Get("TreasureChestOpened"):Connect(function(p4) -- line: 48
        -- upvalues: p2 (copy)
        local v3 = p2.activeTreasureChests[p4.secret]
        local v4 = if v3 == nil then v3 else v3.PrimaryPart

        if v4 then
            local ProximityPrompt = v4:FindFirstChildWhichIsA("ProximityPrompt")

            if ProximityPrompt ~= nil then
                ProximityPrompt:Destroy()
            end
        end

        task.delay(0.3, function() -- line: 64
            -- upvalues: p4 (copy), v3 (copy), p2 (copy)
            if v3 then
                p2:playOpenedChestAnimations(v3, p4.rarity)
            end
        end)
        p2.activeTreasureChests[p4.secret] = nil
    end)
end

function self.onChestSpawn(p5, p6) -- line: 75
    -- upvalues: DeviceUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.PirateTreasure:Clone()
    local PrimaryPart = clone.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    p5.activeTreasureChests[p6.secret] = clone
    clone.Parent = Workspace
    scaleModel(clone, 1.25)
    clone:PivotTo(p6.cframe + Vector3.new(0, -1.3, 0))
    clone:SetAttribute("Secret", p6.secret)
    AudioManager:playAudio(GameSound.TREASURE_CHEST_SPAWN, {
        position = p6.cframe.Position
    })

    local clone2 = ReplicatedStorage.Assets.Effects.MagicMirrorExplosion:Clone()

    clone2.Parent = clone
    clone2:PivotTo(clone:GetPivot())
    EffectUtil:playEffects({
        clone2
    }, nil, {
        destroyAfterSec = 2
    })

    if tonumber(p6.ownerUserId) ~= Players.LocalPlayer.UserId then
        return
    end

    local v5 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        ActionText = "Open",
        ObjectText = "Treasure Chest",
        HoldDuration = 1,
        RequiresLineOfSight = false,
        MaxActivationDistance = 5,
        Parent = PrimaryPart,
        ClickablePrompt = DeviceUtil.isMobileControls()
    })
    local v6 = Maid.new()

    v5.PromptButtonHoldBegan:Connect(function(p7) -- line: 117
        -- upvalues: p6 (copy), clone (copy), v6 (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if p7 ~= Players.LocalPlayer or not p7.Character then
            return nil
        end

        local v7 = AudioManager:playAudio(GameSound.TREASURE_CHEST_UNLOCKING, {
            looped = true,
            volumeMultiplier = 1.75,
            position = p6.cframe.Position
        })
        local v8 = GameAnimationUtil:playAnimation(p7, AnimationType.OPEN_CRATE, {
            looped = true
        })
        local v9 = KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.OPEN_CRATE, {
            looped = true
        })

        v6:GiveTask(function() -- line: 137
            -- upvalues: v7 (copy), v8 (copy), v9 (copy)
            if v8 ~= nil then
                v8:Stop()
            end

            if v8 ~= nil then
                v8:Destroy()
            end

            if v9 ~= nil then
                v9:Stop()
            end

            if v9 ~= nil then
                v9:Destroy()
            end

            if v7 ~= nil then
                v7:Destroy()
            end
        end)

        local PrimaryPart = clone.PrimaryPart

        if not PrimaryPart then
            return
        end

        local v11 = TweenService:Create(PrimaryPart, TweenInfo.new(0.025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, true), {
            CFrame = PrimaryPart:GetPivot() * CFrame.Angles(0, 0, -0.017453292519943295)
        })
        local v13 = TweenService:Create(PrimaryPart, TweenInfo.new(0.025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, true), {
            CFrame = PrimaryPart:GetPivot() * CFrame.Angles(0, 0, 0.017453292519943295)
        })
        local v14 = true

        v6:GiveTask(function() -- line: 182
            -- upvalues: v14 (ref)
            v14 = false
        end)
        v11:Play()
        v11.Completed:Connect(function() -- line: 186
            -- upvalues: v13 (copy)
            v13:Play()
        end)
        v13.Completed:Connect(function() -- line: 189
            -- upvalues: v11 (copy), v14 (ref)
            if not v14 then
                return nil
            end

            v11:Play()
        end)
    end)
    v5.PromptButtonHoldEnded:Connect(function(p8) -- line: 197
        -- upvalues: v6 (copy), Players (copy)
        if p8 ~= Players.LocalPlayer then
            return nil
        end

        v6:DoCleaning()
    end)
    v5.Triggered:Connect(function(p9) -- line: 203
        -- upvalues: p5 (copy), p6 (copy), clone (copy), v5 (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        if p9 ~= Players.LocalPlayer then
            return nil
        end

        GameAnimationUtil:playAnimation(p9, AnimationType.TENNIS_RACKET_HIT)
        AudioManager:playAudio(GameSound.TREASURE_CHEST_UNLOCK, {
            volumeMultiplier = 1.75,
            position = p6.cframe.Position
        })

        local v15 = EntityUtil:getEntity(p9)

        if v15 ~= nil then
            v15 = v15:isAlive()
        end

        if not v15 then
            return nil
        end

        if p5:requestOpenChest(clone) then
            v5:Destroy()
        end
    end)
end

function self.requestOpenChest(_, p11) -- line: 228
    -- upvalues: default (copy)
    local Secret = p11:GetAttribute("Secret")
    local v16 = default.Client:Get("OpenTreasureChest"):CallServer({
        secret = Secret
    })

    if v16 == nil then
        v16 = false
    end

    return v16
end

function self.playOpenedChestAnimations(_, p13, p14) -- line: 238
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), getCrateItemRarityMeta (copy), GameSound (copy), EffectUtil (copy)
    local gradient = getCrateItemRarityMeta(p14).gradient
    local v17 = p13:WaitForChild("Main", 3)

    if v17 ~= nil then
        v17 = v17:WaitForChild("neon", 3)
    end

    if v17 then
        TweenService:Create(v17, TweenInfo.new(0.3), {
            Color = gradient.colorTop
        }):Play()
    end

    task.delay(0.3, function() -- line: 250
        -- upvalues: p13 (copy), p14 (copy), gradient (copy), v17 (ref), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), GameSound (copy), EffectUtil (copy)
        local v18 = p13:WaitForChild("Main", 3)

        if v18 ~= nil then
            v18 = v18:WaitForChild("Hinge", 3)
        end

        if not v18 then
            return nil
        end

        local WeldConstraint = v18:FindFirstChildWhichIsA("WeldConstraint")

        if WeldConstraint ~= nil then
            WeldConstraint:Destroy()
        end

        v18.Anchored = true

        local v19 = TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
        local t6 = {
            CFrame = v18.CFrame * CFrame.Angles(0.08726646259971647, 0, 0)
        }

        TweenService:Create(v18, v19, t6):Play()

        local v20 = ({
            GameSound.LUCKY_BOX_REVEAL_COMMON,
            GameSound.LUCKY_BOX_REVEAL_RARE,
            GameSound.LUCKY_BOX_REVEAL_EPIC,
            GameSound.LUCKY_BOX_REVEAL_LEGENDARY,
            GameSound.LUCKY_BOX_REVEAL_MYTHIC
        })[p14 + 1]

        if v20 ~= "" and v20 then
            AudioManager:playAudio(v20, {
                rollOffMinDistance = 30,
                rollOffMaxDistance = 45,
                position = p13:GetPivot().Position
            })
        end

        local v21 = EffectUtil:enableInstanceEffect(p13)
        local clone = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

        clone.Parent = p13
        clone:PivotTo(p13:GetPivot())
        clone.Pulse.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, gradient.colorBottom),
            ColorSequenceKeypoint.new(1, gradient.colorTop)
        })
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 1
        })
        task.delay(1.4, function() -- line: 292
            -- upvalues: v18 (ref), v21 (copy), p13 (copy), v17 (ref), AudioManager (copy), TweenService (copy), GameSound (copy)
            if v17 ~= nil then
                v17:Destroy()
            end

            local v22 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
            local t7 = {
                CFrame = v18.CFrame * CFrame.Angles(1.7951958020513104, 0, 0)
            }

            TweenService:Create(v18, v22, t7):Play()
            AudioManager:playAudio(GameSound.PIRATE_SHOVEL_DIG_TREASURE_FOUND, {
                position = p13:GetPivot().Position
            })

            local v23 = AudioManager:playAudio(GameSound.LUCKY_BOX_SHIMMER, {
                rollOffMaxDistance = 45,
                volumeMultiplier = 1.75,
                fadeOutTime = 4.2,
                looped = true,
                position = p13:GetPivot().Position
            })

            v21:GiveTask(function() -- line: 316
                -- upvalues: v23 (copy)
                if v23 ~= nil then
                    v23:Stop()
                end

                if v23 ~= nil then
                    v23:Destroy()
                end
            end)
            task.delay(4, function() -- line: 327
                -- upvalues: v21 (copy)
                v21:DoCleaning()
            end)
            task.delay(5, function() -- line: 331
                -- upvalues: p13 (copy), TweenService (copy)
                local v24 = TweenInfo.new(0.3)

                for v25, descendant in (p13:GetDescendants()) do
                    local _ = v25 - 1

                    if descendant:IsA("BasePart") then
                        TweenService:Create(descendant, v24, {
                            Transparency = 1
                        }):Play()
                    end
                end

                task.delay(v24.Time, function() -- line: 344
                    -- upvalues: p13 (copy)
                    p13:Destroy()
                end)
            end)
        end)
    end)
end

function self.preloadAssets(_) -- line: 351
    -- upvalues: KnitClient (copy), AnimationType (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.TENNIS_RACKET_HIT,
            AnimationType.OPEN_CRATE
        },
        sounds = {
            GameSound.LUCKY_BOX_REVEAL_COMMON,
            GameSound.LUCKY_BOX_REVEAL_RARE,
            GameSound.LUCKY_BOX_REVEAL_EPIC,
            GameSound.LUCKY_BOX_REVEAL_LEGENDARY,
            GameSound.LUCKY_BOX_REVEAL_MYTHIC,
            GameSound.PIRATE_SHOVEL_DIG_TREASURE_FOUND,
            GameSound.LUCKY_BOX_SHIMMER,
            GameSound.TREASURE_CHEST_SPAWN,
            GameSound.TREASURE_CHEST_UNLOCKING,
            GameSound.TREASURE_CHEST_UNLOCK
        }
    })
end

KnitClient.CreateController(self.new())

return nil
