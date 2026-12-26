-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy)
    local _ = p2.useState
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Title = nil
    t1.Text = nil
    t1.BorderBottom = nil
    t1[src.Children] = nil

    local t2 = {}

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    local t3 = {
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.05, 0),
                PaddingRight = UDim.new(0.05, 0),
                PaddingBottom = UDim.new(0.1, 0),
                PaddingTop = UDim.new(0.1, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Top",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0),
                TextColor3 = ColorUtil.WHITE,
                Text = "<b>" .. p1.Title .. "</b>"
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            }),
            src.createElement("TextLabel", {
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Top",
                TextScaled = true,
                RichText = true,
                TextTransparency = 0.3,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.fromScale(1, 0.9),
                TextColor3 = ColorUtil.WHITE,
                Text = p1.Text
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            })
        })
    }
    local v6 = #t3
    local v7 = p1.BorderBottom and src.createElement("Frame", {
        BackgroundTransparency = 0.8,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundColor3 = ColorUtil.WHITE
    })

    if v7 then
        t3[v6 + 1] = v7
    end

    return src.createElement("Frame", t2, t3)
end

return {
    ClanProfileGeneralTextBox = src2.new(src)(v1)
}
