-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TripleShotProgressBar = RuntimeLib.import(script, script.Parent, "triple-shot-progress-bar").TripleShotProgressBar

return function(p1) -- line: 5
    -- upvalues: src (copy), TripleShotProgressBar (copy)
    local ChargeTripleShot = src.mount(src.createElement(TripleShotProgressBar, {
        chargeTime = 3,
        title = "Triple Shot"
    }), p1, "ChargeTripleShot")

    return function() -- line: 10
        -- upvalues: ChargeTripleShot (copy), src (copy)
        src.unmount(ChargeTripleShot)
    end
end
