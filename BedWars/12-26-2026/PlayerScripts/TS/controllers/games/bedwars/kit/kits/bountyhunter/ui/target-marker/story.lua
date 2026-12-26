-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local TargetMarker = RuntimeLib.import(script, script.Parent, "target-marker").TargetMarker

return function(p1) -- line: 7
    -- upvalues: src (copy), Players (copy), CreateRoduxApp (copy), TargetMarker (copy)
    local v1 = CreateRoduxApp("TargetMarker", TargetMarker, {
        player = Players.LocalPlayer or {
            UserId = 87365146
        }
    }, {}, {
        Parent = p1
    })

    return function() -- line: 15
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
