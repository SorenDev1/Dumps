-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, TweenService = services.CollectionService, services.ReplicatedStorage, services.TweenService
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local CottonCandyMachineConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "cotton-candy-machine", "cotton-candy-machine-config").CottonCandyMachineConfig
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local CottonCandyMachineBillboard = RuntimeLib.import(script, script.Parent, "ui", "cotton-candy-machine-billboard").CottonCandyMachineBillboard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "CottonCandyMachineController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SUMMER_WARS })
    p1.Name = "CottonCandyMachineController"
    p1.billboardMap = {}
    p1.giveRadiusRingMap = {}
    p1.productionBounceConnectionMap = {}
    p1.productionBounceTweenMap = {}
    p1.productionBounceOriginalTransformMap = {}
    p1.productionLoopAudioPlaybackMap = {}
    p1.nextGiveTimeMap = {}
end

function self.onGameInit(p2) -- line: 41
    -- upvalues: CollectionService (copy)
    for v3, v4 in (CollectionService:GetTagged("CottonCandyMachine")) do
        local _ = v3 - 1

        p2:mountBillboard(v4)
    end

    CollectionService:GetInstanceAddedSignal("CottonCandyMachine"):Connect(function(p3) -- line: 49
        -- upvalues: p2 (copy)
        p2:mountBillboard(p3)
    end)
    CollectionService:GetInstanceRemovedSignal("CottonCandyMachine"):Connect(function(p4) -- line: 52
        -- upvalues: p2 (copy)
        p2:unmountBillboard(p4)
    end)
end

function self.mountBillboard(p5, p6) -- line: 56
    -- upvalues: src (copy), CottonCandyMachineBillboard (copy)
    if p5.billboardMap[p6] ~= nil or not p6:IsA("BasePart") then
        return nil
    end

    local v5 = src.mount(src.createElement(CottonCandyMachineBillboard, {
        cottonCandyMachine = p6
    }), p6)

    p5.billboardMap[p6] = v5
    p5:mountGiveRadiusRing(p6)
    p5:watchProductionBounce(p6)
    p5:startProductionLoop(p6)
end

function self.unmountBillboard(p7, p8) -- line: 75
    -- upvalues: src (copy)
    local v6 = p7.billboardMap[p8]

    if v6 then
        src.unmount(v6)
        p7.billboardMap[p8] = nil
    end

    local v7 = p7.productionBounceConnectionMap[p8]

    if v7 ~= nil then
        v7:Disconnect()
    end

    p7.productionBounceConnectionMap[p8] = nil
    p7:unmountGiveRadiusRing(p8)
    p7:resetProductionBounce(p8)
    p7:stopProductionLoop(p8)
    p7.nextGiveTimeMap[p8] = nil
end

function self.mountGiveRadiusRing(p9, p10) -- line: 101
    -- upvalues: ReplicatedStorage (copy), CottonCandyMachineConfig (copy), EffectUtil (copy)
    if p9.giveRadiusRingMap[p10] ~= nil then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.CircleRing:Clone()
    local v8 = CottonCandyMachineConfig.BLOCK_GIVE_RADIUS * 2
    local v9 = math.max(clone.Size.X, clone.Size.Z)
    local v10 = if v9 > 0 then v8 / v9 else 1

    clone.Name = "CottonCandyMachineGiveRadiusRing"
    clone.Anchored = true
    clone.CanCollide = false
    clone.CanQuery = false
    clone.CanTouch = false
    clone.Size = Vector3.new(v8, 0.01, v8)
    EffectUtil:scaleEffect({
        clone
    }, v10)
    clone:PivotTo(p10.CFrame - Vector3.new(0, p10.Size.Y / 2 - 0.05, 0))
    clone.Parent = p10
    p9.giveRadiusRingMap[p10] = clone
end

function self.unmountGiveRadiusRing(p11, p12) -- line: 127
    local v12 = p11.giveRadiusRingMap[p12]

    if v12 ~= nil then
        v12:Destroy()
    end

    p11.giveRadiusRingMap[p12] = nil
end

function self.startProductionLoop(p13, p14) -- line: 138
    -- upvalues: AudioManager (copy), GameSound (copy)
    if p13.productionLoopAudioPlaybackMap[p14] ~= nil then
        return nil
    end

    local v13 = AudioManager:playAudio(GameSound.SNOW_CONE_MACHINE_MAKING, {
        rollOffMaxDistance = 100,
        looped = true,
        volumeMultiplier = 0.35,
        position = p14.Position
    })

    if v13 then
        p13.productionLoopAudioPlaybackMap[p14] = v13
    end
end

function self.stopProductionLoop(p15, p16) -- line: 156
    local v14 = p15.productionLoopAudioPlaybackMap[p16]

    if v14 then
        v14:Stop()
        v14:Destroy()
        p15.productionLoopAudioPlaybackMap[p16] = nil
    end
end

function self.watchProductionBounce(p17, p18) -- line: 168
    -- upvalues: CottonCandyMachineConfig (copy)
    p17.nextGiveTimeMap[p18] = p17:getNextGiveTime(p18)

    local connection = p18:GetAttributeChangedSignal(CottonCandyMachineConfig.BLOCK_GIVE_NEXT_TIME_ATTRIBUTE):Connect(function() -- line: 173
        -- upvalues: p17 (copy), p18 (copy)
        local v15 = p17.nextGiveTimeMap[p18]
        local v16 = p17:getNextGiveTime(p18)

        p17.nextGiveTimeMap[p18] = v16

        if v15 == nil or v16 == nil or v16 <= v15 then
            return nil
        end

        p17:playProductionBounce(p18)
    end)

    p17.productionBounceConnectionMap[p18] = connection
end

function self.getNextGiveTime(_, p20) -- line: 193
    -- upvalues: CottonCandyMachineConfig (copy)
    return p20:GetAttribute(CottonCandyMachineConfig.BLOCK_GIVE_NEXT_TIME_ATTRIBUTE)
end

function self.playProductionBounce(p21, p22) -- line: 196
    -- upvalues: AudioManager (copy), TweenService (copy), GameSound (copy)
    p21:resetProductionBounce(p22)

    local v17 = p21:getProductionBounceParts(p22)

    if #v17 == 0 then
        return nil
    end

    AudioManager:playAudio(GameSound.WAND_BUBBLE_POP, {
        position = p22.Position
    })

    local v18 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v19 = TweenInfo.new(0.13, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    local v20 = TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out)
    local t4 = {}
    local t5 = {}

    for _, v21 in v17 do
        local t6 = {
            cframe = v21.CFrame,
            size = v21.Size
        }

        t5[v21] = t6

        local v22 = p21:getSquashStretchTransform(p22.CFrame, t6, Vector3.new(1.1, 0.78, 1.1), -0.05)
        local v23 = p21:getSquashStretchTransform(p22.CFrame, t6, Vector3.new(0.94, 1.12, 0.94), 0.35)
        local v24 = TweenService:Create(v21, v18, {
            CFrame = v22.cframe,
            Size = v22.size
        })
        local v25 = TweenService:Create(v21, v19, {
            CFrame = v23.cframe,
            Size = v23.size
        })
        local v26 = TweenService:Create(v21, v20, {
            CFrame = t6.cframe,
            Size = t6.size
        })

        v24.Completed:Connect(function(p23) -- line: 232
            -- upvalues: v21 (copy), v25 (copy)
            if p23 ~= Enum.PlaybackState.Completed or v21.Parent == nil then
                return nil
            end

            v25:Play()
        end)
        v25.Completed:Connect(function(p24) -- line: 241
            -- upvalues: v21 (copy), v26 (copy)
            if p24 ~= Enum.PlaybackState.Completed or v21.Parent == nil then
                return nil
            end

            v26:Play()
        end)
        v26.Completed:Connect(function(p25) -- line: 250
            -- upvalues: t6 (copy), v21 (copy)
            if p25 ~= Enum.PlaybackState.Completed then
                return nil
            end

            if v21.Parent == nil then
                return
            end

            v21.CFrame = t6.cframe
            v21.Size = t6.size
        end)
        table.insert(t4, v24)
        table.insert(t4, v25)
        table.insert(t4, v26)
        v24:Play()
    end

    p21.productionBounceOriginalTransformMap[p22] = t5
    p21.productionBounceTweenMap[p22] = t4
    task.delay(0.6, function() -- line: 272
        -- upvalues: p21 (copy), p22 (copy), t5 (copy)
        if p21.productionBounceOriginalTransformMap[p22] ~= t5 then
            return nil
        end

        p21.productionBounceOriginalTransformMap[p22] = nil
        p21.productionBounceTweenMap[p22] = nil
    end)
end

function self.getSquashStretchTransform(_, p27, p28, p29, p30) -- line: 286
    local v27 = p27:ToObjectSpace(p28.cframe)
    local Position = v27.Position
    local v31 = Vector3.new(Position.X * p29.X, Position.Y * p29.Y + p30, Position.Z * p29.Z)
    local v32 = CFrame.new(v31)
    local v33 = v27 - Position

    return {
        cframe = p27 * v32 * v33,
        size = p28.size * p29
    }
end

function self.getProductionBounceParts(_, p32) -- line: 302
    local Descendants = p32:GetDescendants()

    local function v34(p33) -- line: 304
        return p33:IsA("BasePart") and p33.Transparency < 1
    end

    local t8 = {}
    local n1 = 0

    for v35, v36 in Descendants do
        local _ = v35 - 1

        if v34(v36) == true then
            n1 += 1
            t8[n1] = v36
        end
    end

    return t8
end

function self.resetProductionBounce(p34, p35) -- line: 319
    local v37 = p34.productionBounceTweenMap[p35]

    if v37 ~= nil then
        local function v38(p36) -- line: 324
            return p36:Cancel()
        end

        for v39, v40 in v37 do
            local _ = v39 - 1

            v40:Cancel()
        end
    end

    p34.productionBounceTweenMap[p35] = nil

    local v41 = p34.productionBounceOriginalTransformMap[p35]

    if not v41 then
        return nil
    end

    local function v42(p37, p38) -- line: 340
        if p38.Parent ~= nil then
            p38.CFrame = p37.cframe
            p38.Size = p37.size
        end
    end

    for v43, v44 in v41 do
        if v43.Parent ~= nil then
            v43.CFrame = v44.cframe
            v43.Size = v44.size
        end
    end

    p34.productionBounceOriginalTransformMap[p35] = nil
end

KnitClient.CreateController(self.new())

return nil
