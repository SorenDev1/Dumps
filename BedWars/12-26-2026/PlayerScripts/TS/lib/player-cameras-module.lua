-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local t1 = {
    activeCameraController = {
        SetMouseLockOffset = function(_) -- SetMouseLockOffset | line: 8
        end,
        SetIsMouseLocked = function(_) -- SetIsMouseLocked | line: 9
        end
    },
    activeMouseLockController = {
        GetIsMouseLocked = function(_) -- GetIsMouseLocked | line: 12
            return false
        end,
        OnMouseLockToggled = function(_) -- OnMouseLockToggled | line: 15
        end
    }
}
local v1 = Players.LocalPlayer:WaitForChild("PlayerScripts", 10)

if v1 then
    local v2 = v1:WaitForChild("PlayerModule", 10)

    if v2 then
        if v2:IsA("ModuleScript") then
            return (require(v2):GetCameras())
        end

        default.Warn("[PlayerCamerasModule] LocalPlayer.PlayerScripts.PlayerModule is not a ModuleScript")
    else
        default.Warn("[PlayerCamerasModule] Timed out waiting for LocalPlayer.PlayerScripts.PlayerModule; camera controls are unavailable")
    end
else
    default.Warn("[PlayerCamerasModule] Timed out waiting for LocalPlayer.PlayerScripts; camera controls are unavailable")
end

return t1
