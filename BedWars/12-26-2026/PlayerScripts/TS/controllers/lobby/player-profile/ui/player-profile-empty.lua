-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), Theme (copy)
    local _ = p2.useState

    return src.createElement(Empty, {
        LayoutOrder = 2,
        Size = p1.Size
    }, {
        src.createElement("Frame", {
            BackgroundTransparency = 0.7,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.9, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.05, 0)
            }),
            src.createElement("TextLabel", {
                TextSize = 18,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = p1.Text,
                TextColor3 = Theme.textPrimary,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center
            })
        })
    })
end

return {
    PlayerProfileEmpty = src2.new(src)(v1)
}
