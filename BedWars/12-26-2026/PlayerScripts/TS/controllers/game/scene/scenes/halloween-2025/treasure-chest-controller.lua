-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, AudioManager = out.ColorUtil, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "TreasureChestController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "TreasureChestController"
    p1.activeTreasureChests = {}
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 47
    -- upvalues: default (copy)
    default.Client:Get("SpawnHalloweenTreasureChest"):Connect(function(p4) -- line: 48
        -- upvalues: p3 (copy)
        p3:onChestSpawn(p4)
    end)
    default.Client:Get("HalloweenTreasureChestOpened"):Connect(function(p5) -- line: 51
        -- upvalues: p3 (copy)
        local v3 = p3.activeTreasureChests[p5.secret]
        local v4 = if v3 == nil then v3 else v3.PrimaryPart

        if v4 then
            local ProximityPrompt = v4:FindFirstChildWhichIsA("ProximityPrompt")

            if ProximityPrompt ~= nil then
                ProximityPrompt:Destroy()
            end
        end

        if v3 then
            p3:playOpenedChestAnimations(v3)
        end

        p3.activeTreasureChests[p5.secret] = nil
    end)
end

function self.onChestSpawn(p6, p7) -- line: 76
    -- upvalues: DeviceUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
    local clone = ReplicatedStorage.Assets.Effects.PirateTreasure:Clone()
    local PrimaryPart = clone.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    p6.activeTreasureChests[p7.secret] = clone
    clone.Parent = Workspace
    scaleModel(clone, 1.25)
    clone:PivotTo(p7.cframe + Vector3.new(0, -1.3, 0))
    clone:SetAttribute("Secret", p7.secret)
    AudioManager:playAudio(GameSound.TREASURE_CHEST_SPAWN, {
        position = p7.cframe.Position
    })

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

    v5.PromptButtonHoldBegan:Connect(function(p8) -- line: 108
        -- upvalues: p7 (copy), clone (copy), v6 (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if p8 ~= Players.LocalPlayer or not p8.Character then
            return nil
        end

        local v7 = AudioManager:playAudio(GameSound.TREASURE_CHEST_UNLOCKING, {
            looped = true,
            volumeMultiplier = 1.75,
            position = p7.cframe.Position
        })
        local v8 = GameAnimationUtil:playAnimation(p8, AnimationType.OPEN_CRATE, {
            looped = true
        })
        local v9 = KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.OPEN_CRATE, {
            looped = true
        })

        v6:GiveTask(function() -- line: 128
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

        v6:GiveTask(function() -- line: 173
            -- upvalues: v14 (ref)
            v14 = false
        end)
        v11:Play()
        v11.Completed:Connect(function() -- line: 177
            -- upvalues: v13 (copy)
            v13:Play()
        end)
        v13.Completed:Connect(function() -- line: 180
            -- upvalues: v11 (copy), v14 (ref)
            if not v14 then
                return nil
            end

            v11:Play()
        end)
    end)
    v5.PromptButtonHoldEnded:Connect(function(p9) -- line: 188
        -- upvalues: v6 (copy), Players (copy)
        if p9 ~= Players.LocalPlayer then
            return nil
        end

        v6:DoCleaning()
    end)
    v5.Triggered:Connect(function(p10) -- line: 194
        -- upvalues: p6 (copy), p7 (copy), clone (copy), v5 (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        if p10 ~= Players.LocalPlayer then
            return nil
        end

        GameAnimationUtil:playAnimation(p10, AnimationType.TENNIS_RACKET_HIT)
        AudioManager:playAudio(GameSound.TREASURE_CHEST_UNLOCK, {
            volumeMultiplier = 1.75,
            position = p7.cframe.Position
        })

        local v15 = EntityUtil:getEntity(p10)

        if v15 ~= nil then
            v15 = v15:isAlive()
        end

        if not v15 then
            return nil
        end

        if p6:requestOpenChest(clone) then
            v5:Destroy()
        end
    end)
end

function self.requestOpenChest(_, p12) -- line: 218
    -- upvalues: default (copy)
    local Secret = p12:GetAttribute("Secret")
    local v16 = default.Client:Get("OpenHalloweenTreasureChest"):CallServer({
        secret = Secret
    })

    if v16 == nil then
        v16 = false
    end

    return v16
end

function self.playOpenedChestAnimations(_, p14) -- line: 228
    -- upvalues: ColorUtil (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), GameSound (copy), EffectUtil (copy)
    local t6 = {
        colorBottom = ColorUtil.hexColor(11711154),
        colorTop = ColorUtil.hexColor(16777215)
    }
    local v17 = p14:WaitForChild("Main", 3)

    if v17 ~= nil then
        v17 = v17:WaitForChild("neon", 3)
    end

    if v17 then
        TweenService:Create(v17, TweenInfo.new(0.3), {
            Color = t6.colorTop
        }):Play()
    end

    local v18 = p14:WaitForChild("Main", 3)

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

    local v19 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
    local t7 = {
        CFrame = v18.CFrame * CFrame.Angles(0.08726646259971647, 0, 0)
    }

    TweenService:Create(v18, v19, t7):Play()

    local _ = {
        GameSound.LUCKY_BOX_REVEAL_COMMON,
        GameSound.LUCKY_BOX_REVEAL_RARE,
        GameSound.LUCKY_BOX_REVEAL_EPIC,
        GameSound.LUCKY_BOX_REVEAL_LEGENDARY,
        GameSound.LUCKY_BOX_REVEAL_MYTHIC
    }
    local LUCKY_BOX_REVEAL_COMMON = GameSound.LUCKY_BOX_REVEAL_COMMON

    if LUCKY_BOX_REVEAL_COMMON ~= "" and LUCKY_BOX_REVEAL_COMMON then
        AudioManager:playAudio(LUCKY_BOX_REVEAL_COMMON, {
            rollOffMinDistance = 30,
            rollOffMaxDistance = 45,
            position = p14:GetPivot().Position
        })
    end

    local v20 = EffectUtil:enableInstanceEffect(p14)
    local clone = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

    clone.Parent = p14
    clone:PivotTo(p14:GetPivot())
    clone.Pulse.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, t6.colorBottom),
        ColorSequenceKeypoint.new(1, t6.colorTop)
    })
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 1
    })
    task.delay(0.5, function() -- line: 284
        -- upvalues: p14 (copy), v17 (ref), v18 (ref), v20 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
        if v17 ~= nil then
            v17:Destroy()
        end

        local v21 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
        local t8 = {
            CFrame = v18.CFrame * CFrame.Angles(1.7951958020513104, 0, 0)
        }

        TweenService:Create(v18, v21, t8):Play()
        AudioManager:playAudio(GameSound.PIRATE_SHOVEL_DIG_TREASURE_FOUND, {
            position = p14:GetPivot().Position
        })

        local v22 = AudioManager:playAudio(GameSound.LUCKY_BOX_SHIMMER, {
            rollOffMaxDistance = 45,
            volumeMultiplier = 1.75,
            fadeOutTime = 4.2,
            looped = true,
            position = p14:GetPivot().Position
        })

        v20:GiveTask(function() -- line: 308
            -- upvalues: v22 (copy)
            if v22 ~= nil then
                v22:Stop()
            end

            if v22 ~= nil then
                v22:Destroy()
            end
        end)
        task.delay(4, function() -- line: 319
            -- upvalues: v20 (copy)
            v20:DoCleaning()
        end)
        task.delay(5, function() -- line: 323
            -- upvalues: p14 (copy), TweenService (copy)
            local v23 = TweenInfo.new(0.3)

            for v24, descendant in (p14:GetDescendants()) do
                local _ = v24 - 1

                if descendant:IsA("BasePart") then
                    TweenService:Create(descendant, v23, {
                        Transparency = 1
                    }):Play()
                end
            end

            task.delay(v23.Time, function() -- line: 336
                -- upvalues: p14 (copy)
                p14:Destroy()
            end)
        end)
    end)
end

function self.preloadAssets(_) -- line: 342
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

function self.cleanUp(p16) -- line: 348
    for v25, v26 in p16.activeTreasureChests do
        v26:Destroy()
        p16.activeTreasureChests[v25] = nil
    end
end

KnitClient.CreateController(self.new())

return nil
