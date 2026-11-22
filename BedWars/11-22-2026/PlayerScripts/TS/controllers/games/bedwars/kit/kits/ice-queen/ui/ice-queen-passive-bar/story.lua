-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local StarterGui, Workspace = services.StarterGui, services.Workspace
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local IceQueenPassiveBarWrapper = RuntimeLib.import(script, script.Parent, "ice-queen-passive-bar").IceQueenPassiveBarWrapper

return function(_) -- line: 9
    -- upvalues: src (copy), StarterGui (copy), Workspace (copy), CreateRoduxApp (copy), IceQueenPassiveBarWrapper (copy)
    local Part = Instance.new("Part")

    Part.Parent = Workspace

    local v2 = CreateRoduxApp("ice-queen-passive-bar", IceQueenPassiveBarWrapper, {
        bar = src.createBinding(3),
        adornee = Part
    }, {}, {
        Parent = StarterGui
    })

    return function() -- line: 19
        -- upvalues: Part (copy), v2 (copy), src (copy)
        src.unmount(v2)
        Part:Destroy()
    end
end
