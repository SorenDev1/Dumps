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
    local t1 = {
        Size = UDim2.new(1, 0, 0, 50)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder"
        })
    }
    local v4 = #t2
    local t3 = {
        Size = p1.LeftSize or UDim2.fromScale(0.6, 1),
        BackgroundColor3 = p1.ThemeColor or Theme.backgroundSecondary
    }
    local FrameProps2 = p1.FrameProps

    t3.BackgroundTransparency = if FrameProps2 ~= nil then FrameProps2.BackgroundTransparency else FrameProps2
    t3.BorderSizePixel = 0
    t3.LayoutOrder = 1

    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center"
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.2, 0),
            PaddingBottom = UDim.new(0.2, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    }
    local v5 = #t4
    local t5 = {
        Font = "Roboto",
        Size = UDim2.fromScale(1, 1),
        TextColor3 = ColorUtil.WHITE
    }
    local Name, Hint = p1.Name, p1.Hint

    t5.Text = "<b>" .. Name .. "</b>" .. (if Hint == "" or not Hint then "" else "  <font transparency='.4'><i>" .. p1.Hint .. "</i></font>")
    t5.TextXAlignment = "Left"
    t5.TextScaled = true
    t5.RichText = true
    t5.BackgroundTransparency = 1

    local TextLabelProps = p1.TextLabelProps

    if TextLabelProps then
        for v6, v7 in TextLabelProps do
            t5[v6] = v7
        end
    end

    t4[v5 + 1] = src.createElement("TextLabel", t5, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    t2[v4 + 1] = src.createElement("Frame", t3, t4)

    local t6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = p1.RightSize or UDim2.fromScale(0.4, 1)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = p1.ListLayoutPadding
        })
    }
    local v8 = #t7
    local v9 = p1[src.Children]

    if v9 then
        for v10, v11 in v9 do
            if type(v10) == "number" then
                t7[v8 + v10] = v11
            else
                t7[v10] = v11
            end
        end
    end

    t2[v4 + 2] = src.createElement("Frame", t6, t7)

    return src.createElement(Empty, t1, t2)
end

return {
    SettingRow = src2.new(src)(v1)
}
