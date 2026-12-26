-- https://lua.expert

local src = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

return {
    BindingFromMotor = function(p1) -- BindingFromMotor | line: 4
        -- upvalues: src (copy)
        local v1, v2 = src.createBinding(p1:getValue())

        p1:onStep(v2)

        return v1
    end
}
