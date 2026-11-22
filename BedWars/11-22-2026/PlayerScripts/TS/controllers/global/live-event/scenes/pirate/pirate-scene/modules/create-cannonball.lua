-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "screen-shake", "screen-shake-util").ScreenShakeUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil

return {
    createCannonball = function(p1) -- createCannonball | line: 15
        -- upvalues: RandomUtil (copy), AudioManager (copy), InQuad (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), ScreenShakeUtil (copy), GameSound (copy), EffectUtil (copy)
        local size = p1.size

        if size == nil then
            size = 4
        end

        local clone = ReplicatedStorage.Assets.Misc.CannonBall:Clone()
        local v1 = size / clone.Size.X

        EffectUtil:scaleEffect({
            clone
        }, v1)
        clone.Size = Vector3.new(size, size, size)
        clone.Trail1.Position = Vector3.new(0, size / 2, 0)
        clone.Trail2.Position = Vector3.new(0, -size / 2, 0)
        clone.Parent = Workspace
        task.spawn(function() -- line: 28
            -- upvalues: p1 (copy), clone (copy), RandomUtil (copy), AudioManager (copy), InQuad (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), ScreenShakeUtil (copy), GameSound (copy), EffectUtil (copy)
            local CFramePosition = Workspace.CurrentCamera.CFrame.Position
            local t1 = {
                magnitude = 0
            }
            local duration = p1.duration

            t1.duration = if duration == nil then 2 else duration

            local duration2 = p1.duration

            if duration2 == nil then
                duration2 = 2
            end

            t1.cycles = 5 * (duration2 / 0.25)

            if p1.shakeInTravel then
                ScreenShakeUtil.shake(p1.origin:Lerp(CFramePosition, 0.6), (p1.origin - CFramePosition).Unit, t1)
            end

            local duration3 = p1.duration

            if duration3 == nil then
                duration3 = 2
            end

            default(duration3, InQuad, function(p2) -- line: 53
                -- upvalues: t1 (copy), p1 (copy), clone (copy)
                local v4 = p1.origin:Lerp(p1.goal, p2)

                clone.Position = if p1.bezierControlPoint then p1.origin:Lerp(p1.bezierControlPoint, p2):Lerp(p1.bezierControlPoint:Lerp(p1.goal, p2), p2) else v4

                local shakeMagnitude = p1.shakeMagnitude

                if shakeMagnitude == nil then
                    shakeMagnitude = 1.2
                end

                t1.magnitude = shakeMagnitude * 0.2 * p2
            end, 0, 1):Wait()
            clone.Transparency = 1

            local Descendants = clone:GetDescendants()

            local function v5(p3) -- line: 69
                if p3:IsA("ParticleEmitter") then
                    p3.Enabled = false
                end
            end

            for v6, v7 in Descendants do
                local _ = v6 - 1

                if v7:IsA("ParticleEmitter") then
                    v7.Enabled = false
                end
            end

            local clone2

            if p1.playHitEffect == nil or p1.playHitEffect == true then
                if p1.hitPirateShip then
                    local clone = ReplicatedStorage.Assets.Effects.PirateShipHit:Clone()

                    clone.Position = p1.goal
                    clone.Parent = Workspace
                    EffectUtil:playEffects({
                        clone
                    }, nil, {
                        destroyAfterSec = 3
                    })
                    AudioManager:playAudio(GameSound.PIRATE_SHIP_HIT, {
                        rollOffMaxDistance = 500,
                        position = p1.goal
                    })
                else
                    local clone = ReplicatedStorage.Assets.Effects.CannonballLand:Clone()

                    clone2 = clone
                    clone.Position = p1.goal
                    clone.Parent = Workspace
                    EffectUtil:playEffects(clone:GetDescendants(), nil, {
                        destroyAfterSec = 3
                    })
                    task.delay(3, function() -- line: 97
                        -- upvalues: clone2 (ref)
                        local v8 = clone2

                        if v8 ~= nil then
                            v8 = v8:Destroy()
                        end

                        return v8
                    end)
                    AudioManager:playAudio(RandomUtil.fromList(GameSound.PIRATE_CANNON_EXPLODE_1, GameSound.PIRATE_CANNON_EXPLODE_2, GameSound.PIRATE_CANNON_EXPLODE_3), {
                        rollOffMinDistance = 50,
                        rollOffMaxDistance = 500,
                        position = p1.goal
                    })
                end
            end

            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer ~= nil then
                LocalPlayer = LocalPlayer.Character

                if LocalPlayer ~= nil then
                    LocalPlayer = LocalPlayer:GetPrimaryPartCFrame()
                end
            end

            if LocalPlayer == nil then
                LocalPlayer = Workspace.CurrentCamera.CFrame
            end

            local goal = p1.goal
            local Unit = (p1.goal - LocalPlayer.Position).Unit
            local shakeMagnitude = p1.shakeMagnitude

            if shakeMagnitude == nil then
                shakeMagnitude = 1.2
            end

            local t2 = {
                magnitude = shakeMagnitude / ((p1.goal - LocalPlayer.Position).Magnitude * 0.1)
            }
            local shakeDuration = p1.shakeDuration

            if shakeDuration == nil then
                shakeDuration = 0.25
            end

            t2.cycles = 5 * (shakeDuration / 0.25)

            local shakeDuration2 = p1.shakeDuration

            t2.duration = if shakeDuration2 == nil then 0.25 else shakeDuration2
            ScreenShakeUtil.shake(goal, Unit, t2)
            task.wait(3)
            clone:Destroy()
        end)

        return clone
    end
}
