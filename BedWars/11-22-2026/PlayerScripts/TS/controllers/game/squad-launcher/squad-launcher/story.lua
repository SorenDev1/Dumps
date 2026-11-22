-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local SquadLauncherUI = RuntimeLib.import(script, script.Parent, "squad-launcher-ui").SquadLauncherUI

return function(p1) -- line: 6
    -- upvalues: src (copy), Workspace (copy), SquadLauncherUI (copy)
    local v1 = src.mount(src.createElement(SquadLauncherUI, {
        StartTime = Workspace:GetServerTimeNow(),
        EndTime = Workspace:GetServerTimeNow() + 8
    }), p1)

    return function() -- line: 11
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
