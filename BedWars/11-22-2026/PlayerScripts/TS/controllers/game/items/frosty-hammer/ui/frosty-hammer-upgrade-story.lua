-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local FrostyHammerComponent = RuntimeLib.import(script, script.Parent, "frosty-hammer-component").FrostyHammerComponent

return function(p1) -- line: 5
    -- upvalues: src (copy), FrostyHammerComponent (copy)
    local v1 = src.mount(src.createElement("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 0.8)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.7735849056603774
        }),
        src.createElement(FrostyHammerComponent, {
            tool = nil
        })
    }), p1)

    return function() -- line: 19
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
