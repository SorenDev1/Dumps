-- https://lua.expert

local src = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

return {
    ScriptEditorResizeIndicator = function(p1) -- ScriptEditorResizeIndicator | line: 4
        -- upvalues: src (copy)
        local direction, position, zIndex = p1.direction, p1.position, p1.zIndex
        local v1 = direction == "horizontal"

        return src.createElement("Frame", {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = position,
            Size = UDim2.fromOffset(v1 and 36 or 8, v1 and 8 or 36),
            BackgroundColor3 = Color3.fromRGB(45, 45, 48),
            ZIndex = zIndex
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            }),
            src.createElement("Frame", {
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(v1 and 20 or 2, v1 and 2 or 20),
                BackgroundColor3 = Color3.fromRGB(0, 122, 204),
                ZIndex = zIndex + 1
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 1)
                })
            })
        })
    end
}
