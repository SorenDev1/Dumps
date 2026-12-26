-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, ProgressBar = out.ColorUtil, out.Empty, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), Empty (copy), ProgressBar (copy), src (copy), Theme (copy)
    local _ = p2.useState
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Title = nil
    t1.Subtitle = nil
    t1.OnClick = nil
    t1.Progress = nil
    t1[src.Children] = nil

    local t2 = {}

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 3)
        })
    }
    local v6 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 0.5),
        BackgroundColor3 = p1.ButtonColor3 or Color3.fromRGB(45, 45, 45),
        Text = "",
        [src.Event.MouseButton1Click] = p1.OnClick
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        }),
        src.createElement("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIGradient", {
                Rotation = -90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.5, 1),
                    NumberSequenceKeypoint.new(1, 0.9)
                })
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement("UIPadding", {
                PaddingRight = UDim.new(0.15, 0),
                PaddingLeft = UDim.new(0.15, 0)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                TextTransparency = 0.5,
                Size = UDim2.fromScale(1, 0.5),
                Text = p1.Title,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Size = UDim2.fromScale(1, 0.5),
                Text = p1.Subtitle,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center
            })
        })
    }
    local v7 = #t5
    local v8 = p1[src.Children]

    if v8 then
        for v9, v10 in v8 do
            if type(v9) == "number" then
                t5[v7 + v9] = v10
            else
                t5[v9] = v10
            end
        end
    end

    t3[v6 + 1] = src.createElement("TextButton", t4, t5)

    local v11 = v6 + 2

    if p1.Progress ~= nil then
        t3[v11] = src.createElement(ProgressBar, {
            BarBackgroundTransparency = 0,
            Size = UDim2.fromScale(1, 0.1),
            Progress = p1.Progress,
            BarCornerRadius = UDim.new(1, 0),
            BarColor = Theme.mcGreen,
            BarBackgroundColor = Color3.fromRGB(45, 45, 45)
        }, {
            src.createElement("Frame", {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIGradient", {
                    Rotation = -90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.5, 1),
                        NumberSequenceKeypoint.new(1, 0.9)
                    })
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 4)
                })
            })
        })
    else
        t3[v11] = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.1)
        })
    end

    return src.createElement(Empty, t2, t3)
end

return {
    KitDetailsButton = src2.new(src)(v1)
}
