-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil

return {
    TieUpPlayers = {
        name = "tie up players",
        event = "Heartbeat",
        priority = 0,
        func = function(p1, _, _) -- func | line: 13
            -- upvalues: src (copy), Players (copy), ReplicatedStorage (copy), PirateSceneTimestamps (copy), WeldUtil (copy)
            if not (p1.elapsedEventTime > PirateSceneTimestamps.BigExplosionHit) then
                return
            end

            local Character = Players.LocalPlayer.Character

            if Character then
                Character.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)
                Character.Humanoid.PlatformStand = true
                src.useEffect(function() -- line: 19
                    -- upvalues: Character (copy), Players (copy)
                    Character.HumanoidRootPart:ApplyAngularImpulse(Vector3.new(math.random(-30, 30), math.random(-30, 30), math.random(-30, 30)) * Character.HumanoidRootPart.AssemblyMass)
                    Players.LocalPlayer.CameraMaxZoomDistance = 25
                end)
            end

            for _, player in Players:GetPlayers() do
                if player.Character and not player.Character:FindFirstChild("RopePart") then
                    local clone = ReplicatedStorage.Assets.Misc.LassoWrap.default:Clone()

                    clone.Name = "RopePart"
                    clone.Parent = player.Character

                    local UpperTorso = player.Character:FindFirstChild("UpperTorso")

                    if not UpperTorso then
                        return nil
                    end

                    local _CFrame = UpperTorso.CFrame
                    local v3 = CFrame.Angles(0, 1.5707963267948966, 0)

                    clone.Rope.CFrame = _CFrame * v3
                    WeldUtil:weldParts(clone.Rope, UpperTorso)
                end
            end
        end
    }
}
