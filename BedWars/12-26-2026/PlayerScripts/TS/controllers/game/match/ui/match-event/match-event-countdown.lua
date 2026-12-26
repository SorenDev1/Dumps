-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Countdown, DeviceUtil, Empty = out.Countdown, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")

local function v1(p1, p2) -- line: 10
    -- upvalues: Countdown (copy), DeviceUtil (copy), Empty (copy), src (copy)
    local _, _ = p2.useState, p2.useEffect

    return src.createFragment({
        MatchEventCountdown = src.createElement("Frame", {
            BackgroundTransparency = 0.3,
            Size = UDim2.fromScale(DeviceUtil.isMobileControls() and 0.25 or 0.2, 1),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                SortOrder = "LayoutOrder",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                Padding = UDim.new(0, 8)
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1),
                Image = p1.image
            }),
            src.createElement(Empty, {
                AutomaticSize = "X",
                LayoutOrder = 2,
                Size = UDim2.fromScale(0, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    SortOrder = "LayoutOrder",
                    VerticalAlignment = "Center",
                    HorizontalAlignment = "Left",
                    Padding = UDim.new(0, 0.15)
                }),
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.1, 0),
                    PaddingBottom = UDim.new(0.1, 0)
                }),
                Title = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    Font = "GothamBold",
                    TextScaled = true,
                    RichText = false,
                    TextXAlignment = "Left",
                    BackgroundTransparency = 1,
                    TextTransparency = 0.3,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0, 0.3),
                    Text = p1.name,
                    TextColor3 = Color3.fromRGB(255, 212, 13)
                }),
                src.createElement(Countdown, {
                    EndTime = p1.time,
                    CountdownConfig = {
                        days = false,
                        hours = false
                    },
                    TextLabel = {
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0, 0.55),
                        AutomaticSize = Enum.AutomaticSize.X,
                        TextXAlignment = Enum.TextXAlignment.Left
                    }
                }, {
                    src.createElement("UIStroke", {
                        Thickness = 2,
                        Color = Color3.fromRGB(0, 0, 0)
                    })
                })
            })
        })
    })
end

local v6 = src2.new(src)(v1)

return {
    MatchEventCountdown = src3.connect(function(_, p4) -- line: 89
        local t7 = {}

        for v7, v8 in p4 do
            t7[v7] = v8
        end

        return t7
    end)(v6)
}
