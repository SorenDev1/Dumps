-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StarCollectorNotification = RuntimeLib.import(script, script.Parent, "star-collector-notification").StarCollectorNotification

return function(p1) -- line: 5
    -- upvalues: src (copy), StarCollectorNotification (copy)
    local v1 = src.mount(src.createElement(StarCollectorNotification, {
        text = "crit +1",
        textColor3 = Color3.fromRGB(253, 166, 91)
    }), p1)

    return function() -- line: 10
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
