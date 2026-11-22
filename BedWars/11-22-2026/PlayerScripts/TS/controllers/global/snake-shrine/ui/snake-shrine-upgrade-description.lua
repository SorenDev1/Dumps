-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1) -- line: 9
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy)
    local v2 = DeviceUtil.isSmallScreen()

    return src.createElement(Empty, {
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        Size = p1.Size or UDim2.fromScale(1, 0.4),
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            TextWrap = true,
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            TextColor3 = ColorUtil.WHITE,
            Text = p1.Description,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Medium),
            LayoutOrder = p1.LayoutOrder
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = v2 and 14 or 20
            })
        })
    })
end

return {
    SnakeShrineUpgradeDescription = src2.new(src)(v1)
}
