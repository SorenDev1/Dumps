-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, SliderComponent, StringUtil = out.ColorUtil, out.SliderComponent, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local SettingsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-util").SettingsUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), SliderComponent (copy), StringUtil (copy), src (copy), SettingsUtil (copy), Theme (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v2 = string.split(tostring(p1.StepSize), ".")[2]

    if v2 ~= nil then
        v2 = #v2
    end

    if v2 == nil then
        v2 = 0
    end

    local function v3(p3) -- line: 26
        local v6 = tonumber((string.sub(string.gsub(p3, "%D", ""), 1, 3)))

        if v6 == nil then
            return ""
        end

        return (tostring((math.clamp(v6, 0, 100))))
    end

    local function v8(p4) -- line: 31
        -- upvalues: v2 (ref)
        local v9 = if string.sub(p4, 1, 1) == "-" then "-" else ""

        if v2 == 0 then
            return v9 .. string.gsub(p4, "%D", "")
        end

        local v10 = string.split(string.gsub(p4, "[^%d%.]", ""), ".")
        local v11 = v10[1]
        local v15 = string.sub(table.concat(v10, ""), #v11 + 1, #v11 + v2)

        return v9 .. v11 .. (if #v10 > 1 then "." .. v15 else "")
    end

    local v16, v17 = useState(p1.Value)
    local Value = p1.Value
    local t1 = { useState(if p1.IsPercentage then tostring((math.round(Value * 100))) .. "%" else tostring(StringUtil.roundNumber(Value, v2))) }
    local v21 = t1[1]
    local v22 = t1[2]

    useEffect(function() -- line: 63
        -- upvalues: p1 (copy), v2 (ref), v22 (copy), v17 (copy), StringUtil (copy)
        v17(p1.Value)

        local Value = p1.Value

        v22(if p1.IsPercentage then tostring((math.round(Value * 100))) .. "%" else tostring(StringUtil.roundNumber(Value, v2)))
    end, {
        p1.Value,
        p1.StepSize,
        p1.IsPercentage
    })

    local function v26(p5) -- line: 67
        -- upvalues: p1 (copy), v2 (ref), v22 (copy), v17 (copy), StringUtil (copy), SettingsUtil (copy)
        local v27 = SettingsUtil.normalizeSliderValue(p5, p1.Min, p1.Max, p1.StepSize)

        v17(v27)
        v22(if p1.IsPercentage then tostring((math.round(v27 * 100))) .. "%" else tostring(StringUtil.roundNumber(v27, v2)))
        p1.SetValue(v27)
    end

    local t2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v31, v32 in FrameProps do
            t2[v31] = v32
        end
    end

    return src.createElement("Frame", t2, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Right",
            Padding = UDim.new(0.04, 0)
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0, 10)
        }),
        src.createElement("TextBox", {
            Size = UDim2.fromScale(0.25, 0.62),
            Text = v21,
            ClearTextOnFocus = false,
            BackgroundColor3 = Theme.backgroundSecondary,
            BackgroundTransparency = 0.4,
            BorderSizePixel = 0,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = "Center",
            TextScaled = true,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            [src.Change.Text] = function(p6) -- line: 105
                -- upvalues: p1 (copy), v8 (copy), v22 (copy)
                if p6:IsFocused() then
                    local Text = p6.Text
                    local v35

                    if p1.IsPercentage then
                        local v38 = tonumber((string.sub(string.gsub(Text, "%D", ""), 1, 3)))

                        v35 = if v38 ~= nil then tostring((math.clamp(v38, 0, 100))) else ""
                    else
                        v35 = v8(Text)
                    end

                    if p6.Text ~= v35 then
                        p6.Text = v35
                    end

                    task.defer(function() -- line: 52
                        -- upvalues: p6 (copy), v35 (ref)
                        if p6.Parent ~= nil and p6.Text ~= v35 then
                            p6.Text = v35
                        end
                    end)
                    v22(v35)
                end
            end,
            [src.Event.Focused] = function(p7) -- line: 110
                -- upvalues: p1 (copy), v8 (copy), v22 (copy)
                local Text = p7.Text
                local v40

                if p1.IsPercentage then
                    local v43 = tonumber((string.sub(string.gsub(Text, "%D", ""), 1, 3)))

                    v40 = if v43 ~= nil then tostring((math.clamp(v43, 0, 100))) else ""
                else
                    v40 = v8(Text)
                end

                if p7.Text ~= v40 then
                    p7.Text = v40
                end

                task.defer(function() -- line: 52
                    -- upvalues: p7 (copy), v40 (ref)
                    if p7.Parent ~= nil and p7.Text ~= v40 then
                        p7.Text = v40
                    end
                end)
                v22(v40)
            end,
            [src.Event.FocusLost] = function(p8) -- line: 113
                -- upvalues: p1 (copy), v2 (ref), v8 (copy), v22 (copy), v16 (copy), v17 (copy), StringUtil (copy), SettingsUtil (copy)
                local Text = p8.Text
                local v45

                if p1.IsPercentage then
                    local v48 = tonumber((string.sub(string.gsub(Text, "%D", ""), 1, 3)))

                    v45 = if v48 ~= nil then tostring((math.clamp(v48, 0, 100))) else ""
                else
                    v45 = v8(Text)
                end

                local v50 = tonumber(v45)

                if p1.IsPercentage and v50 ~= nil then
                    v50 = math.clamp(v50, 0, 100) / 100
                end

                local v51, v52, v53, v54

                if v50 ~= nil then
                    if v50 ~= v50 or math.abs(v50) == 1e999 then
                        v54 = true
                    else
                        v51 = SettingsUtil.normalizeSliderValue(v50, p1.Min, p1.Max, p1.StepSize)
                        v17(v51)
                        v52 = v22
                        v53 = if p1.IsPercentage then tostring((math.round(v51 * 100))) .. "%" else tostring(StringUtil.roundNumber(v51, v2))
                        v54 = false
                    end
                else
                    v54 = true
                end

                if v54 then
                    v22(if p1.IsPercentage then tostring((math.round(v16 * 100))) .. "%" else tostring(StringUtil.roundNumber(v16, v2)))

                    return nil
                end

                v52(v53)
                p1.SetValue(v51)
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.06, 0),
                PaddingRight = UDim.new(0.06, 0)
            }),
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16,
                MinTextSize = 10
            })
        }),
        src.createElement(SliderComponent, {
            Size = UDim2.fromScale(0.68, 0.34),
            OnChange = function(p9) -- OnChange | line: 137
                -- upvalues: p1 (copy), v2 (ref), v22 (copy), v17 (copy), StringUtil (copy)
                v17(p9)
                v22(if p1.IsPercentage then tostring((math.round(p9 * 100))) .. "%" else tostring(StringUtil.roundNumber(p9, v2)))
            end,
            OnInputEnd = v26,
            InitialValue = v16,
            ThemeColor = p1.ThemeColor or Theme.buttonPrimary,
            BarColor = Theme.backgroundSecondary,
            StepSize = p1.StepSize,
            Max = p1.Max,
            Min = p1.Min
        })
    })
end

return {
    SettingSlider = src2.new(src)(v1)
}
