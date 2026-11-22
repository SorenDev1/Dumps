-- https://lua.expert

local src = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

local function BillboardText(p1) -- line: 4
    -- upvalues: src (copy)
    local t1 = {
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        TextScaled = true,
        RichText = true,
        Size = if p1.AutomaticSize then UDim2.new(0, 0, p1.LabelSize.Y.Scale, p1.LabelSize.Y.Offset) else p1.LabelSize,
        Position = p1.Position,
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Color3.new(0.01, 0.01, 0.01),
        Font = Enum.Font.Arcade,
        TextColor3 = p1.TextColor,
        Text = p1.Text,
        AutomaticSize = if p1.AutomaticSize then Enum.AutomaticSize.X else Enum.AutomaticSize.None
    }
    local t2 = {}
    local v1 = #t2
    local v2 = p1.AutomaticSize and src.createElement("UIPadding", {
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8)
    })

    if v2 then
        t2[v1 + 1] = v2
    end

    return src.createElement("TextLabel", t1, t2)
end

local BillboardUI = src.Component:extend("BillboardUI")

function BillboardUI.init(_) -- line: 33
end

function BillboardUI.render(p3) -- line: 35
    -- upvalues: src (copy), BillboardText (copy)
    local n1 = 0
    local Texts = p3.props.Texts

    local function v3(p4, p5) -- line: 38
        -- upvalues: p3 (copy), n1 (ref), src (copy), BillboardText (copy)
        local v4 = n1
        local t3 = {}

        for v5, v6 in p4 do
            t3[v5] = v6
        end

        t3.Position = UDim2.new(0.5, 0, p5 * v4, p5 * (p4.LabelSize.Y.Offset + p3.props.ItemPadding.Offset))
        t3.AutomaticSize = p3.props.AutomaticSize

        local v7 = src.createElement(BillboardText, t3)
        local v8 = n1

        n1 = v8 + (p4.LabelSize.Y.Scale + p3.props.ItemPadding.Scale)

        return v7
    end

    local v9 = table.create(#Texts)

    for v10, v11 in Texts do
        v9[v10] = v3(v11, v10 - 1, Texts)
    end

    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {
        src.createElement("UISizeConstraint", {
            MaxSize = p3.props.MaxSize or Vector2.new(1e999, 1e999)
        })
    }
    local v12 = #t6

    for v13, v14 in v9 do
        t6[v12 + v13] = v14
    end

    return src.createElement("Frame", t4, t6)
end

return {
    BillboardUI = BillboardUI
}
