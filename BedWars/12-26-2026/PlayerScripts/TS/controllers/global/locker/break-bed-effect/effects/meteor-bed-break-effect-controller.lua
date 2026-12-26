-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, TweenService, Workspace = services.ReplicatedStorage, services.RunService, services.TweenService, services.Workspace
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "MeteorBreakBedEffect"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.METEOR)
    p1.Name = "MeteorBreakBedEffect"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6) -- line: 40
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v3 = Random.new(math.random())
    local v4 = Maid.new()

    p3.maid:GiveTask(v4)

    local v6 = p5.Position + Vector3.new(math.random(-20, 20), 45, math.random(-20, 20))
    local clone = ReplicatedStorage.Assets.Effects.Meteor:Clone()
    local v7 = CFrame.new(v6, p5.Position)
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v8 = ServerTimeNow + 1

    clone:PivotTo(v7)
    clone.Parent = Workspace
    p3.maid:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.CosmicMeteorIndicator:Clone()

    clone2.Position = p5.Position + Vector3.new(0, -1.5, 0) + Vector3.new(0, 0, 0)
    clone2.Parent = Workspace
    clone2.Size = Vector3.new(0, 0, 0)
    TweenService:Create(clone2, TweenInfo.new(1, Enum.EasingStyle.Linear), {
        Size = Vector3.new(6, 0, 6)
    }):Play()
    p3.maid:GiveTask(clone2)

    local SurfaceGui = clone2:FindFirstChild("SurfaceGui")

    if SurfaceGui ~= nil then
        SurfaceGui = SurfaceGui:FindFirstChild("ImageLabel")
    end

    SurfaceGui.ImageTransparency = 1

    if SurfaceGui then
        TweenService:Create(SurfaceGui, TweenInfo.new(1, Enum.EasingStyle.Linear), {
            ImageTransparency = 0.6
        }):Play()
    end

    local v9 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6)
    local v10 = v9:WaitForChild("Root", 1)

    if not (if v10 == nil then v10 else v10:IsA("BasePart")) then
        v10 = nil
    end

    if not v10 then
        default.Warn("[MeteorBreakBedEffect] Missing Root block on " .. v9:GetFullName())
    end

    v9:PivotTo(p5)
    p3.maid:GiveTask(v9)

    if v10 then
        v9.Parent = Workspace

        local Root = v9:FindFirstChild("Root")

        if Root ~= nil then
            local Children = Root:GetChildren()

            local function v11(p7) -- line: 96
                if p7:IsA("BasePart") then
                    p7.Transparency = 0.55
                end
            end

            for v12, v13 in Children do
                local _ = v12 - 1

                if v13:IsA("BasePart") then
                    v13.Transparency = 0.55
                end
            end
        end

        local maid = p3.maid
        local delay = task.delay
        local v14 = v10

        maid:GiveTask(delay(1, function() -- line: 105
            -- upvalues: p3 (copy), v9 (copy), v14 (copy)
            p3:createBedDebris(v14, true)
            v9:Destroy()
            v9.Parent = nil
        end))
    end

    local v15 = make("Part", {
        Anchored = true,
        Name = "Meteor",
        Size = Vector3.new(2, 2, 2),
        CanCollide = false,
        CastShadow = false,
        CFrame = v7,
        Color = Color3.fromRGB(42, 42, 42),
        Material = Enum.Material.Rock,
        Parent = clone
    })
    local v16 = make("PointLight", {
        Brightness = 10,
        Range = 8,
        Shadows = false,
        Enabled = true,
        Color = Color3.fromRGB(255, 99, 37),
        Parent = v15
    })

    p3.maid:GiveTask(v15)
    p3.maid:GiveTask(v16)
    TweenService:Create(v15, TweenInfo.new(1, Enum.EasingStyle.Quad), {
        Size = Vector3.new(5, 5, 5)
    }):Play()

    local v17 = AudioManager:playAudio(GameSound.METEOR_COSMIC_LOOP, {
        looped = true,
        position = p5.Position,
        category = AudioCategory.COSMETICS
    })

    if v17 then
        AudioManager:tweenAudioVolume(v17, 5, 1)
        v4:GiveTask(v17)
    end

    local v18 = v3:NextNumber(0.2, 0.5)
    local v19 = v3:NextNumber(0.2, 0.5)
    local v20 = v3:NextNumber(0.2, 0.5)
    local n1 = 0

    clone:PivotTo(v7)
    v4:GiveTask(RunService.Heartbeat:Connect(function(p8) -- line: 150
        -- upvalues: p5 (copy), v4 (copy), clone (copy), v7 (copy), ServerTimeNow (copy), v8 (copy), v15 (copy), v18 (copy), v19 (copy), v20 (copy), n1 (ref), Workspace (copy)
        n1 += p8

        local v21 = v7:Lerp(p5, (Workspace:GetServerTimeNow() - ServerTimeNow) / (v8 - ServerTimeNow))

        clone:PivotTo(CFrame.new(v21.Position, p5.Position) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966))
        v15.CFrame = v21 * CFrame.Angles(n1 * 3.141592653589793 * 2 * v18, n1 * 3.141592653589793 * 2 * v19, n1 * 3.141592653589793 * 2 * v20)

        if Workspace:GetServerTimeNow() >= v8 then
            v4:DoCleaning()
        end
    end))
    v4:GiveTask(function() -- line: 165
        -- upvalues: p3 (copy), p5 (copy), clone (copy), clone2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        task.spawn(function() -- line: 166
            -- upvalues: p3 (copy), p5 (copy), clone (copy), clone2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            clone:Destroy()
            clone2:Destroy()

            local v23 = if Workspace.CurrentCamera then (p5.Position - Workspace.CurrentCamera.CFrame.Position).Magnitude else 0
            local clone3 = ReplicatedStorage.Assets.Effects.MeteorHitEffect:Clone()

            clone3.CFrame = p5
            clone3.Parent = Workspace
            EffectUtil:playEffects({
                clone3
            }, nil, {
                destroyAfterSec = 3,
                particleMultiplier = v23 > 200 and 0.2 or 1
            })
            p3.maid:GiveTask(clone3)
            p3.maid:GiveTask(AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
                rollOffMaxDistance = 300,
                position = p5.Position,
                category = AudioCategory.COSMETICS
            }))
            p3.maid:GiveTask(AudioManager:playAudio(GameSound.CARROT_LAUNCHER_IMPACT, {
                rollOffMaxDistance = 300,
                position = p5.Position,
                category = AudioCategory.COSMETICS
            }))
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
