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
    local Value = p1.Value

    if Value == nil then
        Value = ""
    end

    local v2, v3 = useState(Value)
    local Value2 = p1.Value

    if Value2 == nil then
        Value2 = ""
    end

    local v4, v5 = useState(Value2)
    local t1 = {}
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v6, v7 in FrameProps do
            t1[v6] = v7
        end
    end

    local t2 = {}
    local v8 = #t2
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
            Font = "ArialBold",
            BackgroundTransparency = 1,
            TextXAlignment = "Left",
            Size = UDim2.fromScale(1, 0),
            Text = p1.Label,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    })

    if v9 then
        t2[v8 + 1] = v9
    end

    local v10 = #t2
    local Label = p1.Label
    local t3 = {}

    t3.Size = if Label == "" or not Label then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 0.9, -6)

    local TextBoxProps = p1.TextBoxProps

    if TextBoxProps ~= nil then
        TextBoxProps = TextBoxProps.PlaceholderText
    end

    t3.PlaceholderText = if TextBoxProps == nil then "" else TextBoxProps

    local TextBoxProps2 = p1.TextBoxProps

    if TextBoxProps2 ~= nil then
        TextBoxProps2 = TextBoxProps2.Text
    end

    t3.Text = if TextBoxProps2 == nil then "" else TextBoxProps2
    t3.TextScaled = true
    t3.RichText = true
    t3.Font = "ArialBold"
    t3.TextColor3 = ColorUtil.WHITE
    t3.BackgroundColor3 = Theme.backgroundTertiary
    t3.BorderSizePixel = 0
    t3.ClearTextOnFocus = false

    t3[src.Event.FocusLost] = function(p3) -- line: 85
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), v5 (copy)
        if p3.Text == v4 then
            return nil
        end

        if p1.NumbersOnly then
            local v11 = tonumber(p3.Text)

            if v11 ~= 0 and v11 == v11 and v11 then
                p3.Text = p3.Text
            else
                p3.Text = v2
            end
        end

        p1.OnFocusLost(p3.Text)
        v5(p3.Text)
    end

    t3[src.Change.Text] = function(p4) -- line: 100
        -- upvalues: p1 (copy), v2 (copy), v3 (copy)
        if p4.Text == v2 then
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

        v3(p4.Text)
    end

    local TextBoxProps3 = p1.TextBoxProps

    if TextBoxProps3 then
        for v13, v14 in TextBoxProps3 do
            t3[v13] = v14
        end
    end

    local v15 = p1[src.Children]

    if v15 ~= nil then
        v15 = v15.uipadding ~= nil
    end

    local v16 = not v15 and src.createElement("UIPadding", {
        PaddingTop = UDim.new(0.15, 0),
        PaddingBottom = UDim.new(0.15, 0),
        PaddingLeft = UDim.new(0.1, 0),
        PaddingRight = UDim.new(0.1, 0)
    })
    local t4 = {}
    local v17 = #t4

    if v16 then
        t4[v17 + 1] = v16
    end

    local v18 = #t4

    t4[v18 + 1] = src.createElement("UITextSizeConstraint", {
        MaxTextSize = 18
    })

    local v19 = p1[src.Children]

    if v19 then
        for v20, v21 in v19 do
            if type(v20) == "number" then
                t4[v18 + 1 + v20] = v21
            else
                t4[v20] = v21
            end
        end
    end

    t2[v10 + 1] = src.createElement("TextBox", t3, t4)

    return src.createElement(Empty, t1, t2)
end

return {
    SettingTextbox = src2.new(src)(v1)
}
