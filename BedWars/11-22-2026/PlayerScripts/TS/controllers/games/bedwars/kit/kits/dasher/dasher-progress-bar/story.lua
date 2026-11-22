-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local DasherProgressBar = RuntimeLib.import(script, script.Parent, "dasher-progress-bar").DasherProgressBar

return function(p1) -- line: 5
    -- upvalues: src (copy), DasherProgressBar (copy)
    local DasherCharge = src.mount(src.createElement(DasherProgressBar, {
        chargeTime = 3
    }), p1, "DasherCharge")

    return function() -- line: 9
        -- upvalues: DasherCharge (copy), src (copy)
        src.unmount(DasherCharge)
    end
end
