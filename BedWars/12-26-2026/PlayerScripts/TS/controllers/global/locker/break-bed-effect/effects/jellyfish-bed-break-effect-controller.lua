-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, TweenService, Workspace = services.ReplicatedStorage, services.RunService, services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "JellyfishBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.JELLYFISH)
    p1.Name = "JellyfishBreakEffectController"
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, p4, p5, p6, p7) -- line: 47
    task.spawn(function() -- line: 48
        -- upvalues: p3 (copy), p4 (copy), p5 (copy), p6 (copy), p7 (copy)
        p3:createEffect(p4, p5, p7, p6)
    end)
end

function self.createEffect(p8, p9, p10, p11, p12) -- line: 52
    -- upvalues: default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), GameSound (copy)
    local v3 = Maid.new()

    p8.maid:GiveTask(v3)

    local v4 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p12)

    v4:PivotTo(p10)

    local Root = v4:FindFirstChild("Root")

    if Root ~= nil then
        local Descendants = Root:GetDescendants()

        local function v5(p13) -- line: 62
            if p13:IsA("BasePart") then
                p13.Transparency = 0.55
            end
        end

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("BasePart") then
                v7.Transparency = 0.55
            end
        end
    end

    if not v4 then
        return nil
    end

    p8.maid:GiveTask(v4)
    v4.Name = "BedBreakEffectBedClone"
    v4.Parent = Workspace

    local v8 = make("Part", {
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        Position = p11
    })
    local v9 = make("Attachment", {
        Parent = v8
    })

    v3:GiveTask(v8)
    v3:GiveTask(v9)

    local v10 = ReplicatedStorage.Assets.Misc.Jellyfish
    local v11 = KnitClient.Controllers.KitController:getKitSkin(p9)

    if v11 == BedwarsKitSkin.JELLYFISH_HOLIDAY then
        v10 = ReplicatedStorage.Assets.Misc.JellyfishHoliday
    elseif v11 == BedwarsKitSkin.JELLYFISH_DESSERT then
        v10 = ReplicatedStorage.Assets.Misc.JellyfishDessert
    end

    local t4 = {}
    local v12 = false
    local n1 = 0

    v3:GiveTask(RunService.Heartbeat:Connect(function(p14) -- line: 110
        -- upvalues: p8 (copy), p11 (copy), t4 (copy), v12 (ref), n1 (ref)
        if v12 then
            return nil
        end

        n1 += p14

        for v14, v15 in t4 do
            local _ = v14 - 1

            p8:setJellyfishPosition(v15, p11, n1)
        end
    end))

    local t5 = {
        GameSound.JELLYFISH_DEPLOY_1,
        GameSound.JELLYFISH_DEPLOY_2,
        GameSound.JELLYFISH_DEPLOY_3
    }

    if v11 == BedwarsKitSkin.JELLYFISH_HOLIDAY then
        t5 = {
            GameSound.HOLIDAY_JELLYFISH_DEPLOY_1,
            GameSound.HOLIDAY_JELLYFISH_DEPLOY_2,
            GameSound.HOLIDAY_JELLYFISH_DEPLOY_3
        }
    elseif v11 == BedwarsKitSkin.JELLYFISH_DESSERT then
        t5 = {
            GameSound.DESSERT_JELLYFISH_DEPLOY_1,
            GameSound.DESSERT_JELLYFISH_DEPLOY_2,
            GameSound.DESSERT_JELLYFISH_DEPLOY_3
        }
    end

    local t6 = {
        GameSound.JELLYFISH_ZAP_1,
        GameSound.JELLYFISH_ZAP_2
    }

    if v11 == BedwarsKitSkin.JELLYFISH_HOLIDAY then
        t6 = {
            GameSound.HOLIDAY_JELLYFISH_ZAP_1,
            GameSound.HOLIDAY_JELLYFISH_ZAP_2
        }
    elseif v11 == BedwarsKitSkin.JELLYFISH_DESSERT then
        t6 = {
            GameSound.DESSERT_JELLYFISH_ZAP_1,
            GameSound.DESSERT_JELLYFISH_ZAP_2
        }
    end

    local t7 = {
        GameSound.JELLYFISH_PULSE_2,
        GameSound.JELLYFISH_PULSE_3,
        GameSound.JELLYFISH_PULSE_4,
        GameSound.JELLYFISH_PULSE_5
    }

    if v11 == BedwarsKitSkin.JELLYFISH_HOLIDAY then
        t7 = {
            GameSound.HOLIDAY_JELLYFISH_PULSE_2,
            GameSound.HOLIDAY_JELLYFISH_PULSE_3,
            GameSound.HOLIDAY_JELLYFISH_PULSE_4,
            GameSound.HOLIDAY_JELLYFISH_PULSE_5
        }
    elseif v11 == BedwarsKitSkin.JELLYFISH_DESSERT then
        t7 = {
            GameSound.DESSERT_JELLYFISH_PULSE_2,
            GameSound.DESSERT_JELLYFISH_PULSE_3,
            GameSound.DESSERT_JELLYFISH_PULSE_4,
            GameSound.DESSERT_JELLYFISH_PULSE_5
        }
    end

    p8.maid:GiveTask(task.spawn(function() -- line: 143
        -- upvalues: p8 (copy), p11 (copy), v3 (copy), v10 (ref), v11 (copy), t4 (copy), t5 (ref), default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), OutQuad (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
        local n2 = 0
        local v17 = false

        while true do
            if v17 then
                n2 += 1
            else
                v17 = true
            end

            if n2 < 4 then
                local clone = v10:Clone()

                v3:GiveTask(clone)
                clone:SetAttribute("KitSkin", v11)
                clone:ScaleTo(0.85)

                if clone:WaitForChild("RootPart", 3) then
                    local Children = clone:GetChildren()

                    local function v18(p15) -- line: 169
                        if p15:IsA("MeshPart") then
                            p15.LocalTransparencyModifier = 1
                        end
                    end

                    for v19, v20 in Children do
                        local _ = v19 - 1

                        if v20:IsA("MeshPart") then
                            v20.LocalTransparencyModifier = 1
                        end
                    end

                    clone.Parent = Workspace

                    local AnimationController = Instance.new("AnimationController")

                    AnimationController.Parent = clone

                    local Animator = Instance.new("Animator")

                    Animator.Parent = AnimationController

                    local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_SPAWN))
                    local track2 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_MOUNT_IDLE))
                    local track3 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_ATTACK))

                    track:Play()
                    track.Ended:Connect(function() -- line: 189
                        -- upvalues: track2 (copy)
                        track2:Play()
                    end)
                    p8.maid:GiveTask(task.spawn(function() -- line: 196
                        -- upvalues: clone (copy), OutQuad (copy), default2 (copy)
                        local Children = clone:GetChildren()

                        local function v21(p16) -- line: 198
                            -- upvalues: OutQuad (copy), default2 (copy)
                            if p16:IsA("MeshPart") then
                                default2(1, OutQuad, function(p17) -- line: 200
                                    -- upvalues: p16 (copy)
                                    p16.LocalTransparencyModifier = p17

                                    return p16.LocalTransparencyModifier
                                end, 1, 0):Play()
                            end
                        end

                        for v22, v23 in Children do
                            local _ = v22 - 1

                            if v23:IsA("MeshPart") then
                                default2(1, OutQuad, function(p18) -- line: 200
                                    -- upvalues: v23 (copy)
                                    v23.LocalTransparencyModifier = p18

                                    return v23.LocalTransparencyModifier
                                end, 1, 0):Play()
                            end
                        end
                    end))

                    local t8 = {
                        index = n2,
                        model = clone,
                        animationController = AnimationController,
                        animator = Animator,
                        idleAnimationTrack = track2,
                        attackAnimationTrack = track3
                    }

                    table.insert(t4, t8)
                    p8:setJellyfishPosition(t8, p11, 0)
                    p8.maid:GiveTask(AudioManager:playAudio(RandomUtil.fromList(unpack(t5)), {
                        position = clone:GetPivot().Position,
                        category = AudioCategory.COSMETICS
                    }))
                    task.wait(0.2)
                else
                    default.Warn("[JellyfishBreakEffectController] Missing RootPart on " .. clone:GetFullName())
                end

                continue
            end

            break
        end
    end))
    p8.maid:GiveTask(task.spawn(function() -- line: 233
        -- upvalues: p8 (copy), p11 (copy), v3 (copy), v4 (copy), v9 (copy), v11 (copy), t4 (copy), v12 (ref), t6 (ref), t7 (ref), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), OutQuad (copy), default2 (copy)
        task.wait(2)
        v12 = true

        for v24, v25 in t4 do
            local _ = v24 - 1

            v25.attackAnimationTrack:Play()
            v25.attackAnimationTrack.Stopped:Connect(function() -- line: 240
                -- upvalues: v25 (copy)
                v25.idleAnimationTrack:Play()
            end)
            p8:createLightningBeam(v25.model, v9)
        end

        p8:createStaticHitEffect(v11, p11)
        p8.maid:GiveTask(AudioManager:playAudio(RandomUtil.fromList(unpack(t6)), {
            position = p11,
            category = AudioCategory.COSMETICS
        }))
        p8.maid:GiveTask(AudioManager:playAudio(RandomUtil.fromList(unpack(t7)), {
            position = p11,
            category = AudioCategory.COSMETICS
        }))
        v4:Destroy()
        p8.maid:GiveTask(task.delay(0.5, function() -- line: 262
            -- upvalues: v12 (ref)
            v12 = false
        end))
        task.wait(2)
        p8.maid:GiveTask(task.spawn(function() -- line: 267
            -- upvalues: t4 (copy), OutQuad (copy), default2 (copy)
            local function v26(p19) -- line: 268
                -- upvalues: OutQuad (copy), default2 (copy)
                local Children = p19.model:GetChildren()

                local function v27(p20) -- line: 270
                    -- upvalues: OutQuad (copy), default2 (copy)
                    if p20:IsA("MeshPart") then
                        default2(1, OutQuad, function(p21) -- line: 272
                            -- upvalues: p20 (copy)
                            p20.LocalTransparencyModifier = p21

                            return p20.LocalTransparencyModifier
                        end, 0, 1):Play()
                    end
                end

                for v28, v29 in Children do
                    local _ = v28 - 1

                    if v29:IsA("MeshPart") then
                        default2(1, OutQuad, function(p22) -- line: 272
                            -- upvalues: v29 (copy)
                            v29.LocalTransparencyModifier = p22

                            return v29.LocalTransparencyModifier
                        end, 0, 1):Play()
                    end
                end
            end

            for v30, v31 in t4 do
                v26(v31, v30 - 1, t4)
            end
        end))
        task.wait(2)
        v3:DoCleaning()
    end))
end

function self.setJellyfishPosition(_, p24, p25, p26) -- line: 291
    if not (if p24 == nil then p24 else p24.model) or p24.model.Parent == nil then
        return nil
    end

    local v32 = p24.index / 6 * 2 * 3.141592653589793 + (if p26 == nil then 0 else p26) * 1
    local v33 = p25.X + math.cos(v32) * 6
    local v34 = p25.Z + math.sin(v32) * 6
    local v36 = Vector3.new(v33, p25.Y + 1, v34)

    p24.model:PivotTo(CFrame.new(v36))
end

function self.createLightningBeam(p27, p28, p29) -- line: 318
    -- upvalues: ReplicatedStorage (copy), TweenService (copy), BedwarsKitSkin (copy)
    local v37 = p28:GetAttribute("KitSkin") or BedwarsKitSkin.DEFAULT
    local StaticConnection = ReplicatedStorage.Assets.Effects.StaticConnection

    if v37 == BedwarsKitSkin.JELLYFISH_DESSERT then
        StaticConnection = ReplicatedStorage.Assets.Effects.JellyfishDessertStaticConnection
    end

    local clone = StaticConnection.Beam1:Clone()
    local clone2 = StaticConnection.Beam2:Clone()
    local clone3 = StaticConnection.PointLight:Clone()

    p27.maid:GiveTask(clone)
    p27.maid:GiveTask(clone2)
    p27.maid:GiveTask(clone3)

    local BellUnder = p28:FindFirstChild("BellUnder")

    if BellUnder ~= nil then
        BellUnder = BellUnder:FindFirstChild("BeamAttachment")
    end

    clone.Parent = p28
    clone.Attachment0 = BellUnder
    clone.Attachment1 = p29
    clone2.Parent = p28
    clone2.Attachment0 = BellUnder
    clone2.Attachment1 = p29
    clone3.Parent = p29
    p27.maid:GiveTask(task.delay(0.24, function() -- line: 342
        -- upvalues: clone (copy), clone2 (copy), clone3 (copy), TweenService (copy)
        TweenService:Create(clone, TweenInfo.new(0.12), {
            Width0 = 0,
            Width1 = 0
        }):Play()
        TweenService:Create(clone2, TweenInfo.new(0.12), {
            Width0 = 0,
            Width1 = 0
        }):Play()
        task.wait(0.12)
        clone:Destroy()
        clone2:Destroy()
        clone3:Destroy()
    end))
end

function self.createStaticHitEffect(p30, p31, p32) -- line: 357
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkin (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.StaticHit:Clone()

    if p31 == BedwarsKitSkin.JELLYFISH_DESSERT then
        clone = ReplicatedStorage.Assets.Effects.JellyfishDessertStaticHit:Clone()
    end

    p30.maid:GiveTask(clone)
    clone.Parent = Workspace
    clone.Anchored = false
    clone:PivotTo(CFrame.new(p32))
    clone.Lightning.Anchored = false
    clone.Lightning:PivotTo(CFrame.new(p32))
    EffectUtil:playEffects(clone:GetChildren())
    p30.maid:GiveTask(task.delay(0.2, function() -- line: 369
        -- upvalues: clone (ref)
        clone.Attachment.PointLight.Enabled = false
    end))
    p30.maid:GiveTask(task.delay(5, function() -- line: 372
        -- upvalues: clone (ref)
        clone:Destroy()
    end))
end

KnitClient.CreateController(self.new())

return nil
