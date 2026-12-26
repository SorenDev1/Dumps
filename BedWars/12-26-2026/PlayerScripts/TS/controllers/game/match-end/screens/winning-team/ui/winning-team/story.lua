-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local WinningTeamWrapper = RuntimeLib.import(script, script.Parent, "winning-team").WinningTeamWrapper

return function(p1) -- line: 6
    -- upvalues: src (copy), CreateRoduxApp (copy), WinningTeamWrapper (copy)
    local v1 = CreateRoduxApp("WinningTeam", WinningTeamWrapper, {
        WinningTeamId = 0,
        NewLeaderboardPos = 12673,
        PreviousLeaderboardPos = 63864
    }, {}, {
        Parent = p1
    })

    return function() -- line: 14
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
