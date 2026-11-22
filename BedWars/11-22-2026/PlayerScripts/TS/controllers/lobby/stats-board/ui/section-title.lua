-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Checkbox, Empty = out.Checkbox, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SectionDivider = RuntimeLib.import(script, script.Parent, "section-divider").SectionDivider

local function v1(p1, _) -- line: 10
    -- upvalues: Checkbox (copy), Empty (copy), src (copy), Theme (copy), SectionDivider (copy)
    local t1 = {
        AutomaticSize = "Y",
        Size = UDim2.new(1, 0, 0, 0)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        })
    }
    local v2 = #t2
    local t3 = {
        Size = UDim2.new(1, 0, 0, 18)
    }
    local t4 = {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 18,
            BorderSizePixel = 0,
            Text = p1.title,
            TextColor3 = Theme.textPrimary,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 1),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local v3 = #t4
    local v4 = p1.Checkbox and src.createElement(Checkbox, {
        AspectRatio = 8.333333333333334,
        Text = "<b>" .. p1.Checkbox.Text .. "</b>",
        Value = p1.Checkbox.Value,
        SetValue = p1.Checkbox.SetValue,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, 140, 1, 0),
        BoxColor = Theme.backgroundSecondary
    })

    if v4 then
        t4[v3 + 1] = v4
    end

    t2[v2 + 1] = src.createElement(Empty, t3, t4)

    local v5 = p1.SectionDivider and src.createElement(SectionDivider)

    if v5 then
        t2[v2 + 2] = v5
    end

    return src.createElement(Empty, t1, t2)
end

return {
    SectionTitle = src2.new(src)(v1)
}
