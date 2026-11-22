-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager, WatchCollectionTag = out.RandomUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutElastic = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutElastic
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, Workspace = services.CollectionService, services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "blocks", "halloween-lucky-block-meta")
local HLBBounceDuration, HLBGrowthStage, HLBStage1Duration, HLBStage2Duration = v1.HLBBounceDuration, v1.HLBGrowthStage, v1.HLBStage1Duration, v1.HLBStage2Duration
local HLBStage3Duration = v1.HLBStage3Duration
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "HalloweenLuckyBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HalloweenLuckyBlockController"
    p1.halloweenBlockMap = {}
    p1.halloweenBlockMaidMap = {}
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), Maid (copy), CollectionService (copy), KnitController (copy), HLBGrowthStage (copy), ItemType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("GrowingHalloweenLuckyBlock", function(p3) -- line: 48
        -- upvalues: p2 (copy), Maid (copy), HLBGrowthStage (copy), ItemType (copy)
        if p3.Name ~= ItemType.GROWING_HALLOWEEN_LUCKY_BLOCK then
            return nil
        end

        local Position = p3:GetPivot().Position

        if p2:isClientPrediction(p3) or p2.halloweenBlockMap[Position] ~= nil then
            return nil
        end

        local v4 = Maid.new()

        p2.halloweenBlockMap[Position] = HLBGrowthStage.STAGE_1
        p2.halloweenBlockMaidMap[Position] = v4
        p2:beginGrowSequence(p3, Position, v4)
        p3.Destroying:Connect(function() -- line: 65
            -- upvalues: Position (copy), p2 (copy)
            p2.halloweenBlockMap[Position] = nil

            local v5 = p2.halloweenBlockMaidMap[Position]

            if v5 ~= nil then
                v5:DoCleaning()
            end

            p2.halloweenBlockMaidMap[Position] = nil
        end)
    end)
    CollectionService:GetInstanceRemovedSignal("HalloweenLuckyBlock"):Connect(function(p4) -- line: 74
        -- upvalues: AudioManager (copy), GameSound (copy)
        local Position = p4.Position

        AudioManager:playAudio(GameSound.HALLOWEEN_LUCKY_BLOCK_BREAK, {
            rollOffMaxDistance = 70,
            rollOffMinDistance = 20,
            position = Position
        })
    end)
end

function self.beginGrowSequence(p5, p6, p7, _) -- line: 84
    -- upvalues: AudioManager (copy), default (copy), HLBGrowthStage (copy), HLBStage1Duration (copy), HLBStage2Duration (copy), HLBStage3Duration (copy), GameSound (copy), EffectUtil (copy)
    local v6 = p6:WaitForChild("stage_1", 5)
    local v7 = p6:WaitForChild("stage_2", 5)
    local v8 = p6:WaitForChild("stage_3", 5)
    local v9 = p6:WaitForChild("GrowEffect", 3)

    if not (v6 and v7 and v8 and v9) then
        default.Warn("[HalloweenLuckyBlockController] Grow sequence parts were incomplete on " .. p6:GetFullName() .. ".")

        return nil
    end

    AudioManager:playAudio(GameSound.HALLOWEEN_LUCKY_BLOCK_PLANT, {
        rollOffMaxDistance = 70,
        rollOffMinDistance = 20,
        position = p7
    })

    local _ = v6.Size
    local _ = v7.Size
    local _ = v8.Size

    task.delay(HLBStage1Duration, function() -- line: 114
        -- upvalues: p5 (copy), p7 (copy), v6 (copy), v7 (copy), v9 (copy), AudioManager (copy), HLBGrowthStage (copy), GameSound (copy), EffectUtil (copy)
        if p5.halloweenBlockMap[p7] == nil then
            return nil
        end

        EffectUtil:playEffects(v9:GetDescendants(), nil, {
            sizeMultiplier = 0.8
        })
        v6.Transparency = 1
        v7.Transparency = 0
        AudioManager:playAudio(GameSound.HALLOWEEN_LUCKY_BLOCK_GROW_1, {
            position = p7
        })
        p5.halloweenBlockMap[p7] = HLBGrowthStage.STAGE_2
    end)
    task.delay(HLBStage1Duration + HLBStage2Duration, function() -- line: 135
        -- upvalues: p5 (copy), p7 (copy), v7 (copy), v8 (copy), v9 (copy), AudioManager (copy), HLBGrowthStage (copy), GameSound (copy), EffectUtil (copy)
        if p5.halloweenBlockMap[p7] == nil then
            return nil
        end

        EffectUtil:playEffects(v9:GetDescendants(), nil, {
            sizeMultiplier = 1.2
        })
        v7.Transparency = 1
        v8.Transparency = 0
        AudioManager:playAudio(GameSound.HALLOWEEN_LUCKY_BLOCK_GROW_2, {
            position = p7
        })
        p5.halloweenBlockMap[p7] = HLBGrowthStage.STAGE_3
    end)
    task.delay(HLBStage1Duration + HLBStage2Duration + HLBStage3Duration, function() -- line: 155
        -- upvalues: p5 (copy), p7 (copy), v9 (copy), AudioManager (copy), GameSound (copy), EffectUtil (copy)
        if p5.halloweenBlockMap[p7] == nil then
            return nil
        end

        EffectUtil:playEffects(v9:GetDescendants(), nil, {
            sizeMultiplier = 1.2
        })
        AudioManager:playAudio(GameSound.HALLOWEEN_LUCKY_BLOCK_GROW_3, {
            position = p7
        })
        p5:harvestLuckyBlock(CFrame.new(p7))
    end)
end

function self.harvestLuckyBlock(_, p10) -- line: 170
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), OutElastic (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), HLBBounceDuration (copy), GameSound (copy), EffectUtil (copy)
    local n1 = 0
    local v10 = false

    while true do
        if v10 then
            n1 += 1
        else
            v10 = true
        end

        if n1 < 6 then
            KnitClient.Controllers.BlockDebrisController:createDebris(p10.Position, RandomUtil.fromList(unpack({
                Color3.fromRGB(89, 54, 41),
                Color3.fromRGB(54, 29, 20)
            })), Vector3.new(0, 0, 0), {
                size = Vector3.new(0.3, 0.3 + math.random() * 0.2, 0.3 + math.random() * 0.2)
            })
            continue
        end

        break
    end

    local v14 = p10 - Vector3.new(0, 3, 0)
    local clone = ReplicatedStorage.Assets.Effects.PumpkinExplosion:Clone()

    clone:ScaleTo(0.75)
    clone:PivotTo(v14)
    clone.Parent = Workspace
    task.delay(HLBBounceDuration / 2.5, function() -- line: 196
        -- upvalues: p10 (copy), clone (copy), AudioManager (copy), GameSound (copy), EffectUtil (copy)
        EffectUtil:playEffects(clone:GetDescendants(), nil, {
            sizeMultiplier = 1.5
        })
        AudioManager:playAudio(GameSound.HALLOWEEN_LUCKY_BLOCK_EXPLODE, {
            position = p10.Position
        })
    end)
    task.delay(HLBBounceDuration / 3, function() -- line: 204
        -- upvalues: p10 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.HALLOWEEN_LUCKY_BLOCK_BOUNCE, {
            position = p10.Position
        })
    end)
    default2(HLBBounceDuration, OutElastic, function(p11) -- line: 209
        -- upvalues: clone (copy)
        clone:ScaleTo(p11)
    end, 0.75, 1):Play()
    default2(HLBBounceDuration, OutElastic, function(p12) -- line: 212
        -- upvalues: clone (copy)
        clone:PivotTo(p12)
    end, v14, p10):Play():Wait()
    clone:Destroy()
end

function self.isClientPrediction(_, p14) -- line: 217
    return p14:GetAttribute("ClientPlaced")
end

KnitClient.CreateController(self.new())

return nil
