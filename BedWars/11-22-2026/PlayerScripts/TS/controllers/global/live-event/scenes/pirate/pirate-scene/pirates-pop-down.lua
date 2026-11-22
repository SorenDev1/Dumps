-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps

return {
    PiratesPopDown = {
        name = "pirates pop down",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 9
            -- upvalues: AnimationType (copy), GameAnimationUtil (copy), PirateSceneTimestamps (copy)
            if p1.elapsedEventTime < PirateSceneTimestamps.BigExplosionHit + 3 then
                return nil
            end

            local function v1(p4, p5, p6, p7) -- line: 13
                -- upvalues: p2 (copy), GameAnimationUtil (copy)
                local v2 = p2:get(p4)
                local v3

                if v2 then
                    v3 = v2.TimePosition > v2.Length * 0.95
                else
                    local v4 = p2:get(p5)

                    if v4 == nil then
                        return nil
                    end

                    local AnimationController = v4:FindFirstChildOfClass("AnimationController")

                    if AnimationController == nil then
                        return nil
                    end

                    local Animator = AnimationController:FindFirstChildOfClass("Animator")

                    if Animator == nil then
                        return nil
                    end

                    local v5 = CFrame.new((Vector3.new(63.645, 294.231, 239.281)))
                    local v6 = CFrame.Angles(0, -0.5235987755982988, 0)
                    local v7 = CFrame.new(-6 + 6 * p7, 0, 0)

                    v4:PivotTo((CFrame.new((v5 * v6 * v7).Position)))
                    p2:set(p4, GameAnimationUtil:playAnimation(Animator, p6))
                end

                if (not v2 or v3) and v2 then
                    v2.TimePosition = v2.Length * 0.95
                    v2:AdjustSpeed(0)
                end
            end

            v1("smokeTrack", "smokeModel", AnimationType.SMOKE_JUMP_DOWN, 3)
            v1("hannahTrack", "hannahModel", AnimationType.HANNAH_JUMP_DOWN, 2)
            v1("daveyTrack", "daveyModel", AnimationType.DAVEY_JUMP_DOWN, 1)
        end
    }
}
