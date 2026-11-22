-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local EngineerCameraView = RuntimeLib.import(script, script.Parent, "engineer-camera-view").EngineerCameraView

return function(p1) -- line: 6
    -- upvalues: src (copy), CreateRoduxApp (copy), EngineerCameraView (copy)
    local v1 = CreateRoduxApp("EngineerCameraView", EngineerCameraView, {}, {}, {
        Parent = p1
    })

    return function() -- line: 10
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
