-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding = out.ColorUtil, out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), src (copy)
    local _ = p2.useState
    local t1 = {
        LayoutOrder = 3,
        BackgroundTransparency = 0,
        Size = UDim2.fromScale(1, 0.275)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local Tags = p1.Tags

    local function v4(p3) -- line: 23
        -- upvalues: ColorUtil (copy), Padding (copy), src (copy)
        return src.createFragment({
            TagPill = src.createElement("Frame", {
                AutomaticSize = "X",
                BackgroundTransparency = 0.3,
                Size = UDim2.fromScale(0, 1),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.5, 0)
                }),
                src.createElement(Padding, {
                    Padding = {
                        Vertical = 3,
                        Horizontal = 6
                    }
                }),
                Tag = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    TextSize = 7,
                    RichText = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0, 1),
                    Text = string.upper(p3),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = ColorUtil.WHITE
                })
            })
        })
    end

    local v6 = table.create(#Tags)

    for v7, v8 in Tags do
        v6[v7] = v4(v8, v7 - 1, Tags)
    end

    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.005, 0)
        })
    }
    local v9 = #t5

    for v10, v11 in v6 do
        t5[v9 + v10] = v11
    end

    return src.createFragment({
        Tags = src.createElement(Empty, t1, t5)
    })
end

return {
    TagPillList = src2.new(src)(v1)
}
