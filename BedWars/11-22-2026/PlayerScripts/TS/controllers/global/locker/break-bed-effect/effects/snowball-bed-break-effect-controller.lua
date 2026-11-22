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
        return "SnowballBreakBedEffect"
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
    BreakBedEffectController.constructor(p1, BedBreakEffectType.SNOWBALL)
    p1.Name = "SnowballBreakBedEffect"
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

    local v7 = p5.Position + Vector3.new(math.random(-35, 15) + 10, 45, math.random(-35, 15) + 10)
    local clone = ReplicatedStorage.Assets.Effects.SnowballEffect:Clone()
    local v8 = CFrame.new(v7, p5.Position)
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v9 = ServerTimeNow + 1

    clone:PivotTo(v8)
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

    local v10 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6)
    local v11 = v10:WaitForChild("Root", 1)

    if not (if v11 == nil then v11 else v11:IsA("BasePart")) then
        v11 = nil
    end

    if not v11 then
        default.Warn("[SnowballBreakBedEffect] Missing Root block on " .. v10:GetFullName())
    end

    v10:PivotTo(p5)
    p3.maid:GiveTask(v10)

    if v11 then
        v10.Parent = Workspace

        local Root = v10:FindFirstChild("Root")

        if Root ~= nil then
            local Children = Root:GetChildren()

            local function v12(p7) -- line: 85
                if p7:IsA("BasePart") then
                    p7.Transparency = 0.55
                end
            end

            for v13, v14 in Children do
                local _ = v13 - 1

                if v14:IsA("BasePart") then
                    v14.Transparency = 0.55
                end
            end
        end

        local maid = p3.maid
        local delay = task.delay
        local v15 = v11

        maid:GiveTask(delay(1, function() -- line: 94
            -- upvalues: p3 (copy), v10 (copy), v15 (copy)
            p3:createBedDebris(v15, false)
            v10:Destroy()
            v10.Parent = nil
        end))
    end

    local v16 = make("PointLight", {
        Brightness = 10,
        Range = 8,
        Shadows = false,
        Enabled = true,
        Color = Color3.fromRGB(255, 99, 37),
        Parent = clone.PrimaryPart
    })

    p3.maid:GiveTask(v16)
    TweenService:Create(clone.PrimaryPart, TweenInfo.new(1, Enum.EasingStyle.Quad), {
        Size = Vector3.new(10, 10, 10)
    }):Play()

    local v17 = AudioManager:playAudio(GameSound.SNOWBALL_FALL, {
        looped = false,
        position = p5.Position
    })

    if v17 then
        AudioManager:tweenAudioVolume(v17, 5, 1)
        v4:GiveTask(v17)
    end

    v3:NextNumber(0.2, 0.5)
    v3:NextNumber(0.2, 0.5)
    v3:NextNumber(0.2, 0.5)

    local n1 = 0

    clone:PivotTo(v8)
    v4:GiveTask(RunService.Heartbeat:Connect(function(p8) -- line: 126
        -- upvalues: p5 (copy), v4 (copy), clone (copy), v8 (copy), ServerTimeNow (copy), v9 (copy), n1 (ref), Workspace (copy)
        n1 += p8

        local v18 = v8:Lerp(p5, (Workspace:GetServerTimeNow() - ServerTimeNow) / (v9 - ServerTimeNow))

        clone:PivotTo(CFrame.new(v18.Position, p5.Position) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966))

        if Workspace:GetServerTimeNow() >= v9 then
            v4:DoCleaning()
        end
    end))
    v4:GiveTask(function() -- line: 137
        -- upvalues: p3 (copy), p5 (copy), clone (copy), clone2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        task.spawn(function() -- line: 138
            -- upvalues: p3 (copy), p5 (copy), clone (copy), clone2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            clone:Destroy()
            clone2:Destroy()

            local v19 = if Workspace.CurrentCamera then (p5.Position - Workspace.CurrentCamera.CFrame.Position).Magnitude else 0
            local clone3 = ReplicatedStorage.Assets.Effects.SnowExplosion:Clone()

            clone3.CFrame = p5
            clone3.Parent = Workspace
            EffectUtil:playEffects({
                clone3
            }, nil, {
                destroyAfterSec = 3,
                particleMultiplier = v19 > 200 and 0.2 or 1
            })
            p3.maid:GiveTask(clone3)
            p3.maid:GiveTask(AudioManager:playAudio(GameSound.SNOWBALL_CRUSH, {
                rollOffMaxDistance = 300,
                position = p5.Position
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
