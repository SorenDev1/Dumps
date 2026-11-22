-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BreakBlockEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").BreakBlockEventZap
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "RainbowLuckyBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: ReplicatedStorage (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RainbowLuckyBlockController"
    p1.currentRainbowArch = ReplicatedStorage.Assets.Effects.RainbowArch:Clone()
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), BreakBlockEventZap (copy), BLOCK_SIZE (copy), ItemType (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    BreakBlockEventZap.On(function(p3, p4, _, _, _) -- line: 41
        -- upvalues: p2 (copy), ItemType (copy)
        if p4 ~= ItemType.RAINBOW_LUCKY_BLOCK then
            if p4 ~= ItemType.RAINBOW_POT_OF_GOLD then
                return nil
            end

            if p2.currentRainbowArch then
                p2.currentRainbowArch:Destroy()
            end
        end

        p2:rainbowBlockDestroyEffects(p3)
    end)
    default2.Client:Get("RainbowLuckyBlockSpawn"):Connect(function(p8) -- line: 75
        -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy), ItemType (copy), GameSound (copy), EffectUtil (copy)
        local v3 = Maid.new()
        local clone = ReplicatedStorage.Assets.Effects.HugeLuckyBlock.Ground:Clone()
        local v7 = p8.position + Vector3.new(BLOCK_SIZE / 2, -BLOCK_SIZE / 2, BLOCK_SIZE / 2)

        clone.Position = v7
        clone.Parent = Workspace
        v3:GiveTask(clone)

        local v8 = ReplicatedStorage.Assets.Blocks:FindFirstChild(ItemType.RAINBOW_LUCKY_BLOCK)

        if v8 ~= nil then
            v8 = v8:Clone()
        end

        v3:GiveTask(v8)
        v8.Parent = Workspace

        local v9 = math.random() * 3.141592653589793 * 2
        local v13 = CFrame.new(p8.position) + Vector3.new(math.cos(v9) * 15, 450, math.sin(v9) * 15)

        v8:PivotTo(v13)

        local v14 = AudioManager:playAudio(GameSound.RAINBOW_LB_AMBIENT_LOOP, {
            rollOffMaxDistance = 1000,
            rollOffMinDistance = 150,
            looped = true,
            parent = v8.PrimaryPart
        })
        local v15 = p8.arriveTime - Workspace:GetServerTimeNow()
        local v16

        v16 = default(v15, Linear, function(p9) -- line: 104
            -- upvalues: p8 (copy), v8 (ref), v13 (copy), v16 (ref)
            local PrimaryPart = v8.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Parent
            end

            if not PrimaryPart then
                v16:Cancel()

                return nil
            end

            v8:PivotTo(v13:Lerp(CFrame.new(p8.position), (math.pow(p9, 2) + math.pow(p9, 8)) / 2))
        end)
        task.delay(v15, function() -- line: 115
            -- upvalues: v3 (copy), v7 (copy), v14 (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            v3:DoCleaning()

            local Character = Players.LocalPlayer.Character
            local PrimaryPart

            if Character ~= nil then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.CFrame
                end
            else
                PrimaryPart = Character
            end

            if not (Character and PrimaryPart) then
                return nil
            end

            local Magnitude = (PrimaryPart.Position - v7).Magnitude

            if Magnitude == nil then
                Magnitude = 250
            end

            if Magnitude < 200 then
                KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Vector3.new(0, -1, 0), {
                    magnitude = 0.4 * Magnitude / 200
                })
            end

            AudioManager:playAudio(GameSound.LUCKY_BLOCK_SLAM, {
                rollOffMinDistance = 20,
                rollOffMaxDistance = 200,
                volumeMultiplier = 0.2,
                position = v7
            })

            local clone = ReplicatedStorage.Assets.Effects.HugeLuckyBlock.Impact:Clone()

            clone.Position = v7
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 3
            })

            if v14 then
                AudioManager:tweenAudioVolume(v14, 0, 1)
            end
        end)
    end)
    default2.Client:Get("RainbowPotOfGoldBlockSpawn"):Connect(function(p10) -- line: 156
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy), ItemType (copy), GameSound (copy), EffectUtil (copy)
        local v17 = Maid.new()
        local clone = ReplicatedStorage.Assets.Effects.HugeLuckyBlock.Ground:Clone()
        local v21 = p10.targetPosition + Vector3.new(BLOCK_SIZE - BLOCK_SIZE / 2, -BLOCK_SIZE / 2, BLOCK_SIZE - BLOCK_SIZE / 2)

        clone.Position = v21
        clone.Parent = Workspace
        v17:GiveTask(clone)

        local v22 = ReplicatedStorage.Assets.Blocks:WaitForChild(ItemType.RAINBOW_POT_OF_GOLD, 10)

        if not v22 then
            return nil
        end

        local clone2 = v22:Clone()

        v17:GiveTask(clone2)
        clone2.Parent = Workspace

        local v23 = math.random() * 3.141592653589793 * 2
        local v27 = CFrame.new(p10.targetPosition) + Vector3.new(math.cos(v23) * 15, 450, math.sin(v23) * 15)

        clone2:PivotTo(v27)

        local v28 = p10.arriveTime - Workspace:GetServerTimeNow()
        local v29

        v29 = default(v28, Linear, function(p11) -- line: 179
            -- upvalues: p10 (copy), clone2 (copy), v27 (copy), v29 (ref)
            local PrimaryPart = clone2.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Parent
            end

            if not PrimaryPart then
                v29:Cancel()

                return nil
            end

            clone2:PivotTo(v27:Lerp(CFrame.new(p10.targetPosition), (math.pow(p11, 2) + math.pow(p11, 8)) / 2))
        end)
        task.delay(v28, function() -- line: 190
            -- upvalues: p10 (copy), v17 (copy), v21 (copy), p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            v17:DoCleaning()

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = (Character:GetPrimaryPartCFrame().Position - v21).Magnitude
            end

            if Character == nil then
                Character = 250
            end

            if Character < 200 then
                KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Vector3.new(0, -1, 0), {
                    magnitude = 0.4 * Character / 200
                })
            end

            AudioManager:playAudio(GameSound.LUCKY_BLOCK_SLAM, {
                rollOffMinDistance = 20,
                rollOffMaxDistance = 200,
                volumeMultiplier = 0.2,
                position = v21
            })

            local clone = ReplicatedStorage.Assets.Effects.HugeLuckyBlock.Impact:Clone()

            clone.Position = v21
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 3
            })
            p2:initRainbowArch(p10.initialPosition, p10.targetPosition)
        end)
    end)
end

function self.rainbowBlockDestroyEffects(_, p13) -- line: 222
    -- upvalues: BlockEngine (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.HugeLuckyBlock:FindFirstChild("Destroy"):Clone()
    local v30 = BlockEngine:getWorldPosition(p13)

    clone.Position = v30
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 4
    })
    AudioManager:playAudio(GameSound.FIREWORK_CRACKLE_2, {
        position = v30
    })
    AudioManager:playAudio(GameSound.FIREWORK_EXPLODE_2, {
        position = v30
    })

    local n1 = 0
    local v31 = false

    while true do
        if v31 then
            n1 += 1
        else
            v31 = true
        end

        if n1 < 7 then
            AudioManager:playAudio(GameSound.BALLOON_POP, {
                playbackSpeedMultiplier = n1 / 7 / 4 + 1.2,
                position = v30
            })
            task.wait(0.2)
            continue
        end

        break
    end
end

function self.initRainbowArch(p14, p15, p16) -- line: 256
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    local clone = ReplicatedStorage.Assets.Effects.RainbowArch:Clone()

    p14.currentRainbowArch = clone

    local v32 = clone:WaitForChild("Start", 5)

    if not v32 then
        return nil
    end

    local v33 = clone:WaitForChild("End", 5)

    if not v33 or not v32:WaitForChild("Attachment", 3) or not v33:WaitForChild("Attachment", 3) then
        return nil
    end

    clone.Parent = Workspace
    v32:PivotTo(CFrame.new(p15))
    v33:PivotTo(CFrame.new(p16))
    AudioManager:playAudio(GameSound.RAINBOW_INIT, {
        rollOffMinDistance = 20,
        rollOffMaxDistance = 200,
        volumeMultiplier = 1.2,
        position = p15
    })

    local v34 = AudioManager:playAudio(GameSound.RAINBOW_AMBIENT_LOOP, {
        rollOffMaxDistance = 1200,
        rollOffMinDistance = 150,
        looped = true,
        volumeMultiplier = 1.2,
        parent = clone.PrimaryPart
    })

    if v34 then
        AudioManager:tweenAudioVolume(v34, 1, 1)
    end
end

KnitClient.CreateController(self.new())

return nil
