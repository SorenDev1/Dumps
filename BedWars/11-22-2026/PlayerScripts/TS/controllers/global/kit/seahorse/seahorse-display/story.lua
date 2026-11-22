-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local HotbarApp = RuntimeLib.import(script, script.Parent.Parent.Parent, "hotbar", "ui", "hotbar-app").HotbarApp
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local SeahorseDisplay = RuntimeLib.import(script, script.Parent, "seahorse-display").SeahorseDisplay

return function(p1) -- line: 7
    -- upvalues: src (copy), HotbarApp (copy), CreateRoduxApp (copy), SeahorseDisplay (copy)
    local v1 = CreateRoduxApp("hotbar", HotbarApp, {}, {}, {
        Parent = p1
    })
    local v2 = src.mount(src.createElement(SeahorseDisplay, {
        stacks = 150
    }), p1)

    return function() -- line: 14
        -- upvalues: v1 (copy), v2 (copy), src (copy)
        src.unmount(v1)
        src.unmount(v2)
    end
end
