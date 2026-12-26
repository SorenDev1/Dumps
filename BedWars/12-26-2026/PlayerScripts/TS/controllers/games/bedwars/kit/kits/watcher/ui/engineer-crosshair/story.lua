-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local EngineerCrosshair = RuntimeLib.import(script, script.Parent, "engineer-crosshair").EngineerCrosshair

return function(p1) -- line: 5
    -- upvalues: src (copy), EngineerCrosshair (copy)
    local EngineerCrosshair2 = src.mount(src.createElement(EngineerCrosshair), p1, "EngineerCrosshair")

    return function() -- line: 7
        -- upvalues: EngineerCrosshair2 (copy), src (copy)
        return src.unmount(EngineerCrosshair2)
    end
end
