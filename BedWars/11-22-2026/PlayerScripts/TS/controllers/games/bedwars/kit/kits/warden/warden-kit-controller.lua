-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local JailorConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "jailor", "jailor-constants").JailorConstants
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ShieldType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shield", "shield-type").ShieldType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "WardenKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: AnimationType (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.JAILOR, {
        animations = {
            AnimationType.JAILOR_IMPRISON,
            AnimationType.FP_JAILOR_IMPRISON
        },
        sounds = {
            GameSound.JAILOR_IMPRISON_SLAM,
            GameSound.JAILOR_SOUL_CONSUME
        }
    })
    p1.Name = "WardenKitController"
    p1.imprisonedSoulCount = 0
end

function self.KnitStart(p2) -- line: 47
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 50
    -- upvalues: AudioManager (copy), Players (copy), default2 (copy), ShieldType (copy), GameSound (copy)
    p4:GiveTask((default2.Client:Get("UpdateImprisonedSoulCount"):Connect(function(p5) -- line: 51
        -- upvalues: p3 (copy)
        p3.imprisonedSoulCount = p5
    end)))
    p4:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(function(p6) -- line: 55
        -- upvalues: AudioManager (copy), ShieldType (copy), GameSound (copy)
        local v3 = "Shield_" .. ShieldType.JAILOR_KIT
        local Attribute = p6:GetAttribute(v3)

        if Attribute == nil then
            Attribute = 0
        end

        local Attribute2 = Attribute

        p6:GetAttributeChangedSignal(v3):Connect(function() -- line: 62
            -- upvalues: p6 (copy), v3 (copy), Attribute2 (ref), AudioManager (copy), GameSound (copy)
            local Attribute = p6:GetAttribute(v3)

            if Attribute == nil then
                Attribute = 0
            end

            if Attribute2 < Attribute then
                AudioManager:playAudio(GameSound.TRINITY_LIGHT_ORB_HEAL, {
                    volumeMultiplier = 0.16,
                    playbackSpeedMultiplier = 0.9 + 0.2 * math.random()
                })
            end

            Attribute2 = Attribute
        end)
    end))
end

function self.onKitLocalDeactivated(_) -- line: 78
end

function self.onKitReplicationActivated(p8, p9) -- line: 80
    -- upvalues: BlockEngine (copy), KnitClient (copy), BedwarsKit (copy), JailorConstants (copy), default2 (copy)
    p9:GiveTask((default2.Client:Get("JailorImprisonSoul"):Connect(function(p10, p11, _) -- line: 81
        -- upvalues: p8 (copy)
        p8:playImprisonEffect(p10, p11)
    end)))
    p9:GiveTask(BlockEngine:getBlockDamageHook():connect(function(p13) -- line: 85
        -- upvalues: p8 (copy), KnitClient (copy), BedwarsKit (copy), JailorConstants (copy)
        if not KnitClient.Controllers.KitController:isUsingKit(p13.player, BedwarsKit.JAILOR) then
            return nil
        end

        p13.damage = JailorConstants.getBlockDamage(p13.damage, p8.imprisonedSoulCount)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 92
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 94
end

function self.onAbilityUsed(_, _, _) -- line: 96
end

function self.playImprisonEffect(_, p22, p23) -- line: 98
    -- upvalues: MapUtil (copy), ColorUtil (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy)
    local v4 = Maid.new()
    local clone = ReplicatedStorage.Assets.Misc.JailorSoul:Clone()

    clone:PivotTo(CFrame.new(p23))
    clone.Parent = Workspace
    task.delay(1.5, function() -- line: 104
        -- upvalues: clone (copy)
        local Descendants = clone:GetDescendants()

        local function v5(p24) -- line: 106
            if p24:IsA("ParticleEmitter") then
                p24.Enabled = false
            end
        end

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("ParticleEmitter") then
                v7.Enabled = false
            end
        end

        task.delay(2.5, function() -- line: 114
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)

    local v8 = p22 == Players.LocalPlayer

    if v8 then
        local v9 = GameAnimationUtil:playAnimation(p22, AnimationType.JAILOR_IMPRISON)

        if v9 then
            v4:GiveTask(function() -- line: 122
                -- upvalues: v9 (copy)
                return v9:Stop(0.25)
            end)
        end

        local v10 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_JAILOR_IMPRISON)

        if v10 then
            v4:GiveTask(function() -- line: 128
                -- upvalues: v10 (copy)
                return v10:Stop(0.25)
            end)
        end
    end

    local Character = p22.Character

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return v4:DoCleaning()
    end

    AudioManager:playAudio(GameSound.JAILOR_SOUL_CONSUME, {
        rollOffMinDistance = 8,
        rollOffMaxDistance = 60,
        parent = if v8 then nil else Character.PrimaryPart
    })

    local clone2 = ReplicatedStorage.Assets.Effects.JailorImprisonSoul:Clone()

    v4:GiveTask(clone2)

    local v11 = clone2:FindFirstChild("0")
    local v12 = clone2:FindFirstChild("1")

    if not (v11 and v12) then
        return v4:DoCleaning()
    end

    local t5 = {}
    local clone3

    if v8 then
        local clone = ReplicatedStorage.Assets.Misc.JailorSkull:Clone()

        clone3 = clone
        v4:GiveTask(clone)
        table.insert(t5, clone)
        KnitClient.Controllers.ViewmodelController:addAccessory(clone)
    end

    local clone4 = ReplicatedStorage.Assets.Misc.JailorSkull:Clone()

    v4:GiveTask(clone4)
    table.insert(t5, clone4)

    local Humanoid = Character:FindFirstChild("Humanoid")

    if Humanoid then
        Humanoid:AddAccessory(clone4)
        WeldUtil:weldCharacterAccessories(Character)
    end

    clone2.CFrame = CFrame.new(p23, Character:GetPrimaryPartCFrame().Position)
    clone2.Transparency = 0
    clone2.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v13(p25) -- line: 179
        return p25:IsA("ParticleEmitter")
    end

    local v14

    for v15, v16 in Descendants do
        local _ = v15 - 1

        if v16:IsA("ParticleEmitter") == true then
            v14 = v16
            break
        end

        v14 = nil
    end

    local Color = v14.Color
    local t6 = {}

    if v8 then
        KnitClient.Controllers.ScreenShakeController:shake(p23, (Character:GetPrimaryPartCFrame().Position - p23).Unit, {
            zMagnitude = 0.1,
            magnitude = 0.1,
            duration = 1.5,
            cycles = 30
        })
    end

    local v17 = default(1.5, Linear, function(p26) -- line: 207
        -- upvalues: p23 (copy), v4 (copy), Character (copy), clone2 (copy), v11 (copy), v12 (copy), t5 (copy), clone3 (ref), clone4 (copy), v14 (ref), Color (copy), t6 (copy), MapUtil (copy), ColorUtil (copy), KnitClient (copy)
        if not Character.Parent then
            v4:DoCleaning()

            return nil
        end

        local clone = clone4

        if clone3 and KnitClient.Controllers.ViewmodelController:isVisible() then
            clone = clone3
        end

        local BasePart = clone:FindFirstChildWhichIsA("BasePart")

        if BasePart ~= nil then
            BasePart = BasePart.Position
        end

        if BasePart then
            v12.WorldPosition = BasePart
        end

        local v18 = 0.25 * (v11.WorldPosition - v12.WorldPosition).Magnitude
        local v20 = math.sin(6.283185307179586 * p26 / 0.5)
        local v21 = math.pow(p26, 2)
        local t7 = {}
        local Descendants = clone2:GetDescendants()

        local function v22(p27) -- line: 234
            -- upvalues: v18 (copy), v20 (copy), v21 (copy), t7 (copy), ColorUtil (copy)
            if not p27:IsA("Beam") then
                return nil
            end

            local v23 = t7[p27]

            if not v23 then
                v23 = p27.Color
                t7[p27] = v23
            end

            local Keypoints = v23.Keypoints
            local v24 = table.create(#Keypoints)

            for v25, v26 in Keypoints do
                local _ = v25 - 1

                v24[v25] = ColorSequenceKeypoint.new(v26.Time, v26.Value:Lerp(ColorUtil.hexColor(6291428), v21))
            end

            p27.Color = ColorSequence.new(v24)
            p27.CurveSize0 = v20 * v18
            p27.CurveSize1 = v20 * -1 * v18
        end

        for v27, v28 in Descendants do
            v22(v28, v27 - 1, Descendants)
        end

        local function v29(p28) -- line: 263
            -- upvalues: v21 (copy), t6 (copy), MapUtil (copy), ColorUtil (copy)
            local Descendants = p28:GetDescendants()

            local function v30(p29) -- line: 265
                -- upvalues: v21 (copy), t6 (copy), MapUtil (copy), ColorUtil (copy)
                if p29:IsA("ParticleEmitter") then
                    local v31 = MapUtil.getOrCreate(t6, p29, p29.Color.Keypoints[1].Value)

                    p29.Color = ColorSequence.new(v31:Lerp(ColorUtil.hexColor(6291428), v21))
                end

                if p29:IsA("BasePart") and p29.Material == Enum.Material.Neon then
                    p29.Color = MapUtil.getOrCreate(t6, p29, p29.Color):Lerp(ColorUtil.hexColor(6291428), v21)
                end
            end

            for v32, v33 in Descendants do
                v30(v33, v32 - 1, Descendants)
            end
        end

        for v34, v35 in t5 do
            v29(v35, v34 - 1, t5)
        end

        local Keypoints = Color.Keypoints
        local v36 = table.create(#Keypoints)

        for v37, v38 in Keypoints do
            local _ = v37 - 1

            v36[v37] = ColorSequenceKeypoint.new(v38.Time, v38.Value:Lerp(ColorUtil.hexColor(6291428), v21))
        end

        v14.Color = ColorSequence.new(v36)
        clone2.CFrame = CFrame.new(p23, Character:GetPrimaryPartCFrame().Position)
    end)

    v4:GiveTask(function() -- line: 295
        -- upvalues: v17 (copy)
        return v17:Cancel()
    end)
    task.delay(1.52, function() -- line: 298
        -- upvalues: p23 (copy), v4 (copy), v8 (copy), Character (copy), KnitClient (copy)
        v4:DoCleaning()

        if v8 then
            KnitClient.Controllers.ScreenShakeController:shake(p23, (Character:GetPrimaryPartCFrame().Position - p23).Unit, {
                zMagnitude = 1,
                magnitude = 0.5
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
