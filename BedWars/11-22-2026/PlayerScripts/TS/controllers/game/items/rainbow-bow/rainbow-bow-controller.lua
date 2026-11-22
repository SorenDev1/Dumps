-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local t1 = {
    Color3.fromRGB(255, 115, 115),
    Color3.fromRGB(255, 188, 105),
    Color3.fromRGB(251, 255, 124),
    Color3.fromRGB(150, 255, 129),
    Color3.fromRGB(101, 201, 255),
    Color3.fromRGB(140, 120, 255),
    Color3.fromRGB(255, 139, 255)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "RainbowBowController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RainbowBowController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileRender:connect(function(p3) -- line: 38
        if p3.projectile.Name == "rainbow_arrow" then
            p3.cframe *= CFrame.Angles(0, p3.totalTime * 0.5 * 3.141592653589793, 0)
        end
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p4) -- line: 46
        -- upvalues: KnitClient (copy)
        if p4.projectile.Name ~= "rainbow_arrow" or not p4:isLocalShooter() then
            return nil
        end

        if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
            local Handle = p4.projectile:FindFirstChild("Handle")

            if Handle ~= nil then
                local Children = Handle:GetChildren()

                local function v3(p5) -- line: 57
                    if p5:IsA("Trail") then
                        p5.Lifetime /= 2
                        p5.Transparency = NumberSequence.new(0.6)
                    end
                end

                for v4, v5 in Children do
                    local _ = v4 - 1

                    if v5:IsA("Trail") then
                        v5.Lifetime /= 2
                        v5.Transparency = NumberSequence.new(0.6)
                    end
                end
            end
        end
    end)
    default.Client:WaitFor("RainbowExplode"):andThen(function(p6) -- line: 71
        -- upvalues: p2 (copy)
        p6:Connect(function(p7) -- line: 72
            -- upvalues: p2 (copy)
            p2:playExplosion(p7.position, 2, Color3.fromRGB(255, 255, 255))
            p2:playSplitEffects(p7.position, p7.offsets, p7.duration, p7.explosionDelay)
        end)
    end)
end

function self.playExplosion(_, p9, p10, p11) -- line: 79
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.RainbowExplosion:Clone()

    clone.Parent = Workspace

    for v6, child in (clone.ParticleAttachment:GetChildren()) do
        local _ = v6 - 1

        if child.Name == "Color" then
            child.Color = ColorSequence.new(p11)
        end
    end

    EffectUtil:playEffects({
        clone
    }, nil, {
        sizeMultiplier = p10
    })
    clone:PivotTo(CFrame.new(p9))
    AudioManager:playAudio(GameSound.RAINBOW_EXPLODE, {
        rollOffMaxDistance = 300,
        position = p9,
        category = AudioCategory.AMBIENCE
    })
    task.delay(2, function() -- line: 101
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.playSplitEffects(p12, p13, p14, p15, p16) -- line: 105
    -- upvalues: ReplicatedStorage (copy), TweenService (copy), Workspace (copy), t1 (copy)
    local n1 = 0
    local v7 = false

    while true do
        local v8 = n1

        if v7 then
            n1 += 1
            v8 = n1
        else
            v7 = true
        end

        if not (n1 < #p14) then
            break
        end

        local clone = ReplicatedStorage.Assets.Misc.RainbowSplit:Clone()
        local v9 = t1[n1 + 1] or t1[1]

        clone.CFrame = CFrame.new(p13)

        local Neon = clone:FindFirstChild("Neon")

        Neon.Color = v9
        Neon.CFrame = CFrame.new(p13)
        Neon:FindFirstChild("Trail").Color = ColorSequence.new(v9)
        clone.Parent = Workspace

        local v10 = Neon.Position + p14[n1 + 1]
        local v11 = v10 - Vector3.new(1, 3, -1)
        local v12 = v10 - Vector3.new(-1, 2, 1)

        task.spawn(function() -- line: 138
            -- upvalues: p15 (copy), p16 (copy), v8 (ref), Neon (copy), v10 (copy), v11 (copy), v12 (copy), TweenService (copy)
            task.wait(v8 * p16)
            TweenService:Create(Neon, TweenInfo.new(p15 / 3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Position = v11,
                Size = Neon.Size * 0.1
            }):Play()
            task.wait(p15 / 3)
            TweenService:Create(Neon, TweenInfo.new(p15 / 3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Position = v12,
                Size = Neon.Size * 0.1
            }):Play()
            task.wait(p15 / 3)
            TweenService:Create(Neon, TweenInfo.new(p15 / 3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Position = v10,
                Size = Neon.Size * 0.1
            }):Play()
        end)
        task.delay(p15 + v8 * p16, function() -- line: 156
            -- upvalues: p12 (copy), clone (copy), v9 (copy), v10 (copy)
            p12:playExplosion(v10, 1, v9)
            clone:Destroy()
        end)
        n1 = v8
    end
end

KnitClient.CreateController(self.new())

return nil
