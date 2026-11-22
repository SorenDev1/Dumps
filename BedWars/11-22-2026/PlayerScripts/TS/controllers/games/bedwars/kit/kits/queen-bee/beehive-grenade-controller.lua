-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, ReplicatedStorage, Workspace = services.Debris, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "BeehiveGrenadeController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BeehiveGrenadeController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("BeehiveGrenadeExplode"):Connect(function(p3) -- line: 40
        -- upvalues: p2 (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy)
        p2:playBeehiveBlast(p3.position)

        local n1 = 0
        local v3 = false

        while true do
            if v3 then
                n1 += 1
            else
                v3 = true
            end

            if not (n1 < BalanceFile.FLORA_SEEKING_BEE_COUNT) then
                break
            end

            local v4 = if n1 < #p3.miniExplosions then p3.miniExplosions[n1 + 1] else nil
            local clone = ReplicatedStorage.Assets.Effects.Bee:Clone()

            clone.Parent = Workspace

            local Descendants = clone:GetDescendants()

            local function v5(p4) -- line: 58
                if not p4:IsA("BasePart") then
                    return
                end

                p4.CanCollide = false
                p4.CanQuery = false
                p4.Anchored = true
            end

            for v6, v7 in Descendants do
                local _ = v6 - 1

                if v7:IsA("BasePart") then
                    v7.CanCollide = false
                    v7.CanQuery = false
                    v7.Anchored = true
                end
            end

            local PrimaryPart = clone.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart:FindFirstChild("RocketParticle")
            end

            if PrimaryPart then
                PrimaryPart.Enabled = true
            end

            local AnimationController = clone:FindFirstChildOfClass("AnimationController")

            if AnimationController ~= nil then
                local track = AnimationController:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.BEE_FLAP))

                track.Looped = true
                track:Play()
            end

            clone:PivotTo(CFrame.new(p3.position))

            local v8 = CFrame.new(p3.position)
            local v9 = math.random() * 3.141592653589793 * 2
            local v13 = v8 + Vector3.new(math.sin(v9) * 5, 6 + math.random() * 2, math.cos(v9) * 5)
            local v14 = if v4 == nil then v4 else v4.explosionTime
            local v15 = if v14 ~= 0 and v14 == v14 and v14 then v4.explosionTime - Workspace:GetServerTimeNow() else n1 * 0.1 + 0.75
            local v16 = nil

            v16 = default(v15, Linear, function(p5) -- line: 95
                -- upvalues: clone (copy), v8 (copy), v13 (copy), v16 (ref), v4 (copy)
                local v17 = v4

                if v17 ~= nil then
                    v17 = v17.target
                end

                if v17 and not v4.target.PrimaryPart then
                    v16:Cancel()

                    return nil
                end

                local v20 = (0.5 * p5 + (math.pow(p5 - 0.5, 3) + 0.125)) / 0.75
                local _math = math
                local v21 = v4

                if v21 ~= nil then
                    v21 = v21.target
                end

                local v22 = if v21 then v20 / 0.6 else v20
                local v23 = v8:Lerp(v13, (_math.clamp(v22, 0, 1)))
                local v24 = v4

                if v24 ~= nil then
                    v24 = v24.target.PrimaryPart
                end

                local v25 = if v24 then v4.target.PrimaryPart.CFrame else v23
                local Position = clone:GetPrimaryPartCFrame().Position
                local Position2 = v23:Lerp(v25, (math.clamp(v20 * 1.5 - 0.4, 0, 1))).Position
                local v27 = Position2 - Position

                if v27.Magnitude == 0 then
                    v27 = Vector3.new(1, 0, 0)
                end

                clone:PivotTo(CFrame.new(Position2, Position2 + v27))
            end)
            task.spawn(function() -- line: 132
                -- upvalues: clone (copy), v16 (ref), v4 (copy), p2 (copy), Linear (copy), default (copy)
                v16:Wait()

                local Position = clone:GetPrimaryPartCFrame().Position
                local v28 = v4

                if v28 ~= nil then
                    v28 = v28.target
                end

                if v28 and v4.target.PrimaryPart then
                    clone:Destroy()
                    p2:playBeeExplosion(Position)
                else
                    default(0.5, Linear, function(p6) -- line: 148
                        -- upvalues: clone (copy)
                        for v29, descendant in (clone:GetDescendants()) do
                            local _ = v29 - 1

                            if descendant:IsA("BasePart") then
                                descendant.Transparency = math.max(descendant.Transparency, p6)
                            end
                        end
                    end)
                    task.delay(0.55, function() -- line: 159
                        -- upvalues: clone (copy)
                        return clone:Destroy()
                    end)
                end
            end)
        end
    end)
end

function self.playBeeExplosion(_, p8) -- line: 168
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

    AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
        rollOffMaxDistance = 200,
        volumeMultiplier = 0.4,
        position = p8,
        playbackSpeedMultiplier = math.random() * 0.1 + 0.95,
        category = AudioCategory.EFFECTS
    })
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        sizeMultiplier = 0.35
    })
    clone.CFrame = CFrame.new(p8)
    task.delay(2, function() -- line: 182
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.playBeehiveBlast(_, p10) -- line: 186
    -- upvalues: AudioManager (copy), Debris (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    local clone = ReplicatedStorage.Assets.Effects.BeehiveGrenadeExplode:Clone()

    clone.Position = p10
    clone.Parent = Workspace
    clone.CanQuery = false
    AudioManager:playAudio(GameSound.BEEHIVE_GRENADE_EXPLODE, {
        rollOffMaxDistance = 180,
        rollOffMinDistance = 20,
        position = p10
    })

    local Descendants = clone:GetDescendants()

    local function v30(p11) -- line: 197
        if p11:IsA("ParticleEmitter") then
            p11:Emit(30)
        end
    end

    for v31, v32 in Descendants do
        local _ = v31 - 1

        if v32:IsA("ParticleEmitter") then
            v32:Emit(30)
        end
    end

    Debris:AddItem(clone, 3)
end

KnitClient.CreateController(self.new())

return nil
