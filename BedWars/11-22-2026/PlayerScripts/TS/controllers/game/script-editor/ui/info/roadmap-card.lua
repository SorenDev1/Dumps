-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local scaleScriptEditorText = RuntimeLib.import(script, script.Parent.Parent, "script-editor-ui-scale").scaleScriptEditorText

local function v1(p1) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), scaleScriptEditorText (copy)
    local v3 = math.ceil(scaleScriptEditorText(36, p1.fontSizeScale) * 1.05)
    local v5 = math.round(127 * p1.fontSizeScale)
    local v7 = math.round(16 * p1.fontSizeScale)
    local v9 = math.round(10 * p1.fontSizeScale)
    local v11 = math.round(100 * p1.fontSizeScale)
    local t1 = {
        BackgroundColor3 = ColorUtil.hexColor(2763567),
        Size = p1.Size,
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = p1.LayoutOrder
    }
    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, (math.round(5 * p1.fontSizeScale)))
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, v9),
            PaddingBottom = UDim.new(0, v9)
        }),
        RoadmapIcon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, math.round(56 * p1.fontSizeScale), 0.5, 0),
            Size = UDim2.fromOffset(math.round(88 * p1.fontSizeScale), (math.round(88 * p1.fontSizeScale))),
            ScaleType = Enum.ScaleType.Fit,
            Image = p1.image
        }),
        TextContent = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(v5, 0),
            Size = UDim2.new(1, -v5 - v7, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }, {
            src.createElement("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, (math.round(4 * p1.fontSizeScale)))
            }),
            RoadmapTitle = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextWrapped = true,
                LayoutOrder = 1,
                Size = UDim2.new(1, if p1.released == true then -v11 - math.round(8 * p1.fontSizeScale) else 0, 0, v3),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = p1.title,
                FontFace = Font.new("Arial", Enum.FontWeight.Light),
                TextSize = scaleScriptEditorText(36, p1.fontSizeScale),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top
            }),
            RoadmapDescription = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextWrapped = true,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = p1.description,
                FontFace = Font.new("Arial", Enum.FontWeight.Light),
                TextSize = scaleScriptEditorText(26, p1.fontSizeScale),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top
            })
        })
    }
    local v21 = #t3
    local v22 = p1.released == true and src.createFragment({
        ReleasedIndicator = src.createElement("TextLabel", {
            Text = "Released",
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -v7, 0, 0),
            AnchorPoint = Vector2.new(1, 0),
            Size = UDim2.fromOffset(v11, v3),
            TextXAlignment = Enum.TextXAlignment.Right,
            TextYAlignment = Enum.TextYAlignment.Top,
            FontFace = Font.new("Arial", Enum.FontWeight.Light),
            TextSize = scaleScriptEditorText(24, p1.fontSizeScale),
            TextColor3 = ColorUtil.hexColor(7864161)
        })
    })

    if v22 then
        t3[v21 + 1] = v22
    end

    return src.createElement("Frame", t1, t3)
end

return {
    RoadmapCard = src2.new(src)(v1)
}
