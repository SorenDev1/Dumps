-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ImageId = out.ColorUtil, out.ImageId
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), ImageId (copy), src (copy), Theme (copy)
    local _ = p2.useState

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 24),
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            }),
            src.createElement("ImageLabel", {
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Image = if p1.Completed then ImageId.CHECK_CIRCLE_SOLID else ImageId.CIRCLE_HOLLOW,
                ImageColor3 = if p1.Completed then Theme.backgroundSuccess else ColorUtil.WHITE,
                ImageTransparency = p1.Completed and 0 or 0.4
            }),
            src.createElement("TextLabel", {
                RichText = true,
                TextSize = 16,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = p1.Title,
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Roboto
            })
        }),
        src.createElement("TextLabel", {
            RichText = true,
            TextSize = 12,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5),
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = p1.Completed and "" or "Incomplete",
            TextColor3 = Theme.textSecondary,
            TextXAlignment = Enum.TextXAlignment.Right,
            Font = Enum.Font.Roboto
        })
    })
end

return {
    SocialConnectionsSectionTitle = src2.new(src)(v1)
}
