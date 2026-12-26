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
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local createBeeEffect = RuntimeLib.import(script, script.Parent, "bee-particle").createBeeEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "BeehiveGrenadeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BeehiveGrenadeController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: KnitClient (copy), Linear (copy), Workspace (copy), default (copy), KnitController (copy), BalanceFile (copy), default2 (copy), GameSound (copy), createBeeEffect (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("BeehiveGrenadeExplode"):Connect(function(p3) -- line: 39
        -- upvalues: p2 (copy), KnitClient (copy), Linear (copy), Workspace (copy), default (copy), BalanceFile (copy), GameSound (copy), createBeeEffect (copy)
        local shooter = p3.shooter

        if shooter then
            local v3 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p3.shooter)

            if v3 ~= nil then
                v3 = v3.flora
            end

            shooter = v3
        end

        local position = p3.position
        local v4 = if shooter == nil then shooter else shooter.beehiveExplodeSound

        if v4 == nil then
            v4 = GameSound.BEEHIVE_GRENADE_EXPLODE
        end

        p2:playBeehiveBlast(position, v4)

        local v5 = false
        local n1 = 0

        while true do
            if v5 then
                n1 += 1
            else
                v5 = true
            end

            if not (n1 < BalanceFile.FLORA_SEEKING_BEE_COUNT) then
                break
            end

            local v6 = if n1 < #p3.miniExplosions then p3.miniExplosions[n1 + 1] else nil
            local v7 = CFrame.new(p3.position)
            local v8 = createBeeEffect(shooter, v7)
            local PrimaryPart = v8.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart:FindFirstChild("RocketParticle")
            end

            if if PrimaryPart == nil then PrimaryPart else PrimaryPart:IsA("ParticleEmitter") then
                PrimaryPart.Enabled = true
            end

            local v9 = math.random() * 3.141592653589793 * 2
            local v13 = v7 + Vector3.new(math.sin(v9) * 5, 6 + math.random() * 2, math.cos(v9) * 5)
            local v14 = if v6 == nil then v6 else v6.explosionTime
            local v15 = if v14 ~= 0 and v14 == v14 and v14 then v6.explosionTime - Workspace:GetServerTimeNow() else n1 * 0.1 + 0.75
            local v16 = nil

            v16 = default(v15, Linear, function(p4) -- line: 96
                -- upvalues: v7 (copy), v8 (copy), v13 (copy), v16 (ref), v6 (copy)
                local v17 = v6

                if v17 ~= nil then
                    v17 = v17.target
                end

                if v17 and not v6.target.PrimaryPart then
                    v16:Cancel()

                    return nil
                end

                local v20 = (0.5 * p4 + (math.pow(p4 - 0.5, 3) + 0.125)) / 0.75
                local _math = math
                local v21 = v6

                if v21 ~= nil then
                    v21 = v21.target
                end

                local v22 = if v21 then v20 / 0.6 else v20
                local v23 = v7:Lerp(v13, (_math.clamp(v22, 0, 1)))
                local v24 = v6

                if v24 ~= nil then
                    v24 = v24.target.PrimaryPart
                end

                local v25 = if v24 then v6.target.PrimaryPart.CFrame else v23
                local Position = v8:GetPrimaryPartCFrame().Position
                local Position2 = v23:Lerp(v25, (math.clamp(v20 * 1.5 - 0.4, 0, 1))).Position
                local v27 = Position2 - Position

                if v27.Magnitude == 0 then
                    v27 = Vector3.new(1, 0, 0)
                end

                v8:PivotTo(CFrame.new(Position2, Position2 + v27))
            end)
            task.spawn(function() -- line: 133
                -- upvalues: v8 (copy), v16 (ref), v6 (copy), p2 (copy), Linear (copy), default (copy)
                v16:Wait()

                local Position = v8:GetPrimaryPartCFrame().Position
                local v28 = v6

                if v28 ~= nil then
                    v28 = v28.target
                end

                if v28 and v6.target.PrimaryPart then
                    v8:Destroy()
                    p2:playBeeExplosion(Position)
                else
                    default(0.5, Linear, function(p5) -- line: 149
                        -- upvalues: v8 (copy)
                        for v29, descendant in (v8:GetDescendants()) do
                            local _ = v29 - 1

                            if descendant:IsA("BasePart") then
                                descendant.Transparency = math.max(descendant.Transparency, p5)
                            end
                        end
                    end)
                    task.delay(0.55, function() -- line: 160
                        -- upvalues: v8 (copy)
                        return v8:Destroy()
                    end)
                end
            end)
        end
    end)
end

function self.playBeeExplosion(_, p7) -- line: 169
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

    AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
        rollOffMaxDistance = 200,
        volumeMultiplier = 0.4,
        position = p7,
        playbackSpeedMultiplier = math.random() * 0.1 + 0.95,
        category = AudioCategory.EFFECTS
    })
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        sizeMultiplier = 0.35
    })
    clone.CFrame = CFrame.new(p7)
    task.delay(2, function() -- line: 183
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.playBeehiveBlast(_, p9, p10) -- line: 187
    -- upvalues: AudioManager (copy), Debris (copy), ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.BeehiveGrenadeExplode:Clone()

    clone.Position = p9
    clone.Parent = Workspace
    clone.CanQuery = false
    AudioManager:playAudio(p10, {
        rollOffMaxDistance = 180,
        rollOffMinDistance = 20,
        position = p9
    })

    local Descendants = clone:GetDescendants()

    local function v30(p11) -- line: 198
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
