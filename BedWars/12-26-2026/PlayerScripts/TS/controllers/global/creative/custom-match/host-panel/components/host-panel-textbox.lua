-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), Theme (copy)
    local useState, _ = p2.useState, p2.useEffect
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1[src.Children] = nil
    t1.Text = nil
    t1.PlaceholderText = t1.Text
    t1.NumbersOnly = nil
    t1.OnFocusLost = nil
    t1.MaxCharacters = nil
    t1.Label = nil
    t1.LeftPadding = nil
    t1.MaxTextSize = nil

    local t2 = {
        Size = t1.Size,
        Position = t1.Position,
        AnchorPoint = t1.AnchorPoint,
        LayoutOrder = t1.LayoutOrder
    }

    t1.AnchorPoint = nil
    t1.Position = t1.AnchorPoint
    t1.Size = t1.Position

    local Text = p1.Text

    if Text == nil then
        Text = ""
    end

    local v4, v5 = useState(Text)
    local Text2 = p1.Text

    if Text2 == nil then
        Text2 = ""
    end

    local v6, v7 = useState(Text2)
    local t3 = {
        Size = t2.Size or UDim2.fromScale(1, 1),
        Position = t2.Position,
        AnchorPoint = t2.AnchorPoint,
        LayoutOrder = t2.LayoutOrder
    }
    local t4 = {}
    local v8 = #t4
    local v9 = p1.Label ~= nil and src.createFragment({
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            TextXAlignment = "Left",
            Size = UDim2.fromScale(1, 0),
            Text = p1.Label,
            Font = p1.Font or "ArialBold",
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    })

    if v9 then
        t4[v8 + 1] = v9
    end

    local v10 = #t4
    local Label = p1.Label
    local t5 = {}

    t5.Size = if Label == "" or not Label then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 0.9, -6)

    local PlaceholderText = p1.PlaceholderText

    if PlaceholderText == nil then
        PlaceholderText = ""
    end

    t5.PlaceholderText = tostring(PlaceholderText)

    local Text3 = p1.Text

    if Text3 == nil then
        Text3 = ""
    end

    t5.Text = tostring(Text3)
    t5.TextScaled = true
    t5.RichText = true
    t5.Font = "ArialBold"
    t5.TextColor3 = ColorUtil.WHITE
    t5.BackgroundColor3 = Theme.backgroundTertiary
    t5.BorderSizePixel = 0
    t5.ClearTextOnFocus = false

    t5[src.Event.FocusLost] = function(p3) -- line: 99
        -- upvalues: p1 (copy), v4 (copy), v6 (copy), v7 (copy)
        if p3.Text == v6 then
            return nil
        end

        if p1.NumbersOnly then
            local v11 = tonumber(p3.Text)

            if v11 ~= 0 and v11 == v11 and v11 then
                p3.Text = p3.Text
            else
                p3.Text = v4
            end
        end

        p1.OnFocusLost(p3.Text)
        v7(p3.Text)
    end

    t5[src.Change.Text] = function(p4) -- line: 114
        -- upvalues: p1 (copy), v4 (copy), v5 (copy)
        if p4.Text == v4 then
            return nil
        end

        if p1.NumbersOnly then
            local v12 = tonumber(p4.Text)

            if v12 == 0 or v12 ~= v12 or not v12 then
                return nil
            end
        end

        local MaxCharacters = p1.MaxCharacters

        if MaxCharacters ~= 0 and MaxCharacters == MaxCharacters then
            MaxCharacters = MaxCharacters and #p4.Text > p1.MaxCharacters
        end

        if MaxCharacters ~= 0 and MaxCharacters == MaxCharacters and MaxCharacters then
            p4.Text = string.sub(p4.Text, 0, p1.MaxCharacters)
        end

        v5(p4.Text)
    end

    for v13, v14 in t1 do
        t5[v13] = v14
    end

    local v15 = p1[src.Children]

    if v15 ~= nil then
        v15 = v15.uipadding ~= nil
    end

    local v16 = not v15

    if v16 then
        local t6 = {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0)
        }
        local LeftPadding = p1.LeftPadding

        if LeftPadding == nil then
            LeftPadding = 0.1
        end

        t6.PaddingLeft = UDim.new(LeftPadding, 0)
        t6.PaddingRight = UDim.new(0.1, 0)
        v16 = src.createElement("UIPadding", t6)
    end

    local t7 = {}
    local v17 = #t7

    if v16 then
        t7[v17 + 1] = v16
    end

    local v18 = #t7
    local MaxTextSize = p1.MaxTextSize

    if MaxTextSize == nil then
        MaxTextSize = 18
    end

    local t8 = {
        MaxTextSize = MaxTextSize
    }

    t7[v18 + 1] = src.createElement("UITextSizeConstraint", t8)

    local v19 = p1[src.Children]

    if v19 then
        for v20, v21 in v19 do
            if type(v20) == "number" then
                t7[v18 + 1 + v20] = v21
            else
                t7[v20] = v21
            end
        end
    end

    t4[v10 + 1] = src.createElement("TextBox", t5, t7)

    return src.createElement(Empty, t3, t4)
end

return {
    HostPanelTextBox = src2.new(src)(v1)
}
