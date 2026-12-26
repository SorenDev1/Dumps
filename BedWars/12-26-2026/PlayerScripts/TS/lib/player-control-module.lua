-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local t1 = {
    GetMoveVector = function(_) -- GetMoveVector | line: 7
        return (Vector3.new(0, 0, 0))
    end,
    Disable = function(_) -- Disable | line: 10
    end,
    Enable = function(_) -- Enable | line: 11
    end
}
local v1 = Players.LocalPlayer:WaitForChild("PlayerScripts", 10)

if v1 then
    local v2 = v1:WaitForChild("PlayerModule", 10)

    if v2 then
        if v2:IsA("ModuleScript") then
            return (require(v2):GetControls())
        end

        default.Warn("[PlayerControlModule] LocalPlayer.PlayerScripts.PlayerModule is not a ModuleScript")
    else
        default.Warn("[PlayerControlModule] Timed out waiting for LocalPlayer.PlayerScripts.PlayerModule; player controls are unavailable")
    end
else
    default.Warn("[PlayerControlModule] Timed out waiting for LocalPlayer.PlayerScripts; player controls are unavailable")
end

return t1
