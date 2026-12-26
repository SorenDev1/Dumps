-- https://lua.expert

local src = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

return {
    CardSigil = function(p1) -- CardSigil | line: 4
        -- upvalues: src (copy)
        return src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 10,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Rotation = 45,
                ZIndex = 10,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.56, 0.56)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1.5,
                    Color = p1.Color
                })
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 10,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.56, 0.56)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1.5,
                    Color = p1.Color
                })
            }),
            src.createElement("Frame", {
                BorderSizePixel = 0,
                Rotation = 45,
                ZIndex = 10,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.2, 0.2),
                BackgroundColor3 = p1.GemColor
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = p1.Color
                })
            })
        })
    end
}
