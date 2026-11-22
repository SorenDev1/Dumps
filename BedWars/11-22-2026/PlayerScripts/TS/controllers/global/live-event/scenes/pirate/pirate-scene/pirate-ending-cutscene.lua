-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps

return {
    PirateEndingCutscene = {
        name = "pirates ending cutscene",
        event = "RenderStepped",
        func = function(p1, p2, _) -- func | line: 8
            -- upvalues: Workspace (copy), PirateSceneTimestamps (copy)
            if p1.elapsedEventTime < PirateSceneTimestamps.BigExplosionHit + 3 then
                return nil
            end

            local hannahModel = p2:get("hannahModel")

            if hannahModel == nil then
                return nil
            end

            Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
            Workspace.CurrentCamera.FieldOfView = 50

            local _CFrame = CFrame
            local UpperTorsoPosition = hannahModel.UpperTorso.Position

            Workspace.CurrentCamera.CFrame = _CFrame.lookAt(Vector3.new(10.451, 294, 323.074), UpperTorsoPosition + Vector3.new(0, 3, 0))
        end
    }
}
