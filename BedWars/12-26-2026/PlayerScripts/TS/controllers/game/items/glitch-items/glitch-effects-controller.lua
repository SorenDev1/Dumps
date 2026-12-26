-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scalePart = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, ReplicatedStorage, Workspace = services.Debris, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "GlitchEffectsController"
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
    p1.Name = "GlitchEffectsController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), scalePart (copy), Debris (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("GlitchExplosion"):andThen(function(p3) -- line: 38
        -- upvalues: GameQueryUtil (copy), scalePart (copy), Debris (copy), ReplicatedStorage (copy), Workspace (copy)
        p3:Connect(function(p4) -- line: 39
            -- upvalues: GameQueryUtil (copy), scalePart (copy), Debris (copy), ReplicatedStorage (copy), Workspace (copy)
            local clone = ReplicatedStorage.Assets.Effects.GlitchExplosion:Clone()

            clone.Position = p4.position
            clone.Parent = Workspace
            GameQueryUtil:setQueryIgnored(clone, true)
            scalePart(clone, p4.scale)

            for v3, descendant in (clone:GetDescendants()) do
                local _ = v3 - 1

                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(p4.numberParticles)
                end
            end

            Debris:AddItem(clone, p4.duration)
        end)
    end)
    default.Client:Get("GlitchedExplodeEffect"):Connect(function(p5) -- line: 58
        -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
        local entity = p5.entity

        KnitClient.Controllers.GlitchEffectsController:playGlitchExplosion(entity:GetPivot().Position, {
            entityTarget = p5.entity,
            effectConfig = {
                sizeMultiplier = 0.5
            }
        })
        AudioManager:playAudio(GameSound.GLITCH_AMBIENT_1, {
            rollOffMaxDistance = 30,
            parent = entity,
            position = entity:GetPivot().Position
        })
    end)
end

function self.playGlitchExplosion(_, p7, p8) -- line: 73
    -- upvalues: AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v4 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.GlitchExplosion:Clone()

    clone.Position = p7

    local v5 = if p8 == nil then p8 else p8.parent

    clone.Parent = if v5 == nil then Workspace else v5

    if not (if p8 == nil then p8 else p8.disableSound) then
        local GLITCHED_LUCKY_BLOCK_TELEPORT = GameSound.GLITCHED_LUCKY_BLOCK_TELEPORT
        local t4 = {
            rollOffMaxDistance = 30,
            position = p7
        }
        local v6 = if p8 == nil then p8 else p8.entityTarget

        t4.parent = if v6 ~= nil then v6 elseif p8 == nil then p8 else p8.parent
        AudioManager:playAudio(GLITCHED_LUCKY_BLOCK_TELEPORT, t4)
    end

    local loopConfig

    if p8 ~= nil then
        loopConfig = p8.loopConfig

        if loopConfig ~= nil then
            loopConfig = loopConfig.looped
        end
    else
        loopConfig = p8
    end

    if loopConfig then
        local v7 = true
        local t5 = {
            clone
        }
        local v8 = if p8 == nil then p8 else p8.entityTarget
        local t6 = {}
        local v9 = if p8 == nil then p8 else p8.effectConfig

        if type(v9) == "table" then
            for v10, v11 in v9 do
                t6[v10] = v11
            end
        end

        EffectUtil:playEffects(t5, v8, t6)

        local v12 = 0 + 1

        task.spawn(function() -- line: 142
            -- upvalues: p8 (copy), clone (copy), v7 (ref), v12 (ref), EffectUtil (copy)
            task.delay(0.5, function() -- line: 143
                -- upvalues: p8 (copy), clone (copy), v7 (ref), v12 (ref), EffectUtil (copy)
                while true do
                    local v13 = v7

                    if v13 then
                        local _task = task
                        local loopConfig = p8.loopConfig

                        if loopConfig ~= nil then
                            loopConfig = loopConfig.loopDelay
                        end

                        v13 = _task.wait(loopConfig)
                    end

                    if v13 ~= 0 and v13 == v13 and v13 then
                        local loopConfig = p8.loopConfig

                        if loopConfig ~= nil then
                            loopConfig = loopConfig.numLoops
                        end

                        local v14, loopConfig2
                        local v15 = loopConfig

                        if loopConfig == 0 then
                        elseif loopConfig == loopConfig and loopConfig then
                            v14 = v12
                            loopConfig2 = p8.loopConfig

                            if loopConfig2 ~= nil then
                                loopConfig2 = loopConfig2.numLoops
                            end

                            v15 = loopConfig2 <= v14
                        end

                        if v15 ~= 0 and v15 == v15 and v15 then
                            break
                        end

                        EffectUtil:disableEffects({
                            clone
                        })
                        v12 += 1
                        continue
                    end

                    return
                end

                v7 = false
            end)
        end)
        v4:GiveTask(function() -- line: 186
            -- upvalues: v7 (ref)
            v7 = false
        end)
    else
        local t7 = {
            clone
        }
        local v16 = if p8 == nil then p8 else p8.entityTarget
        local t8 = {
            destroyAfterSec = 0.5
        }
        local v17 = if p8 == nil then p8 else p8.effectConfig

        if type(v17) == "table" then
            for v18, v19 in v17 do
                t8[v18] = v19
            end
        end

        EffectUtil:playEffects(t7, v16, t8)
    end

    v4:GiveTask(clone)

    return v4
end

KnitClient.CreateController(self.new())

return nil
