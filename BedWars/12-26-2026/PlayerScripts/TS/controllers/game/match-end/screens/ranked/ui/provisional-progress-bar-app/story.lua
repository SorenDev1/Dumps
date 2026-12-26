-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ProvisionalProgressBarCore = RuntimeLib.import(script, script.Parent, "provisional-progress-bar-core").ProvisionalProgressBarCore

return function(p1) -- line: 6
    -- upvalues: src (copy), CreateRoduxApp (copy), ProvisionalProgressBarCore (copy)
    local v1 = CreateRoduxApp("ProvisionalProgressBarAppWrapper", ProvisionalProgressBarCore, {
        RankedMatchesPlayed = 3
    }, {}, {
        Parent = p1
    })

    return function() -- line: 12
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
