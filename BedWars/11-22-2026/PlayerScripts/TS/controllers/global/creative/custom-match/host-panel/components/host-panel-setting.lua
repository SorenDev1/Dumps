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
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Name = nil
    t1.Hint = nil
    t1.LeftSize = nil
    t1.RightSize = nil
    t1[src.Children] = nil

    local t2 = {
        Size = UDim2.new(1, 0, 0, 50)
    }

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder"
        })
    }
    local v6 = #t3
    local t4 = {
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = p1.LeftSize or UDim2.fromScale(0.6, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t5 = {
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
    local v7 = #t5
    local t6 = {
        Font = "Roboto",
        Size = UDim2.fromScale(1, 1),
        TextColor3 = ColorUtil.WHITE
    }
    local Name, Hint = p1.Name, p1.Hint

    t6.Text = "<b>" .. Name .. "</b>" .. (if Hint == "" or not Hint then "" else "  <font transparency='.4'><i>" .. p1.Hint .. "</i></font>")
    t6.TextXAlignment = "Left"
    t6.TextScaled = true
    t6.RichText = true
    t6.BackgroundTransparency = 1
    t5[v7 + 1] = src.createElement("TextLabel", t6, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    t3[v6 + 1] = src.createElement("Frame", t4, t5)

    local t7 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = p1.RightSize or UDim2.fromScale(0.4, 1)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder"
        })
    }
    local v8 = #t8
    local v9 = p1[src.Children]

    if v9 then
        for v10, v11 in v9 do
            if type(v10) == "number" then
                t8[v8 + v10] = v11
            else
                t8[v10] = v11
            end
        end
    end

    t3[v6 + 2] = src.createElement("Frame", t7, t8)

    return src.createElement(Empty, t2, t3)
end

return {
    HostPanelSetting = src2.new(src)(v1)
}
