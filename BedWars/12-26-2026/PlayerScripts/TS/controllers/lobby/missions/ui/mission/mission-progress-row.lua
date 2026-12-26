-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), Theme (copy)
    local _ = p2.useState
    local Mission = p1.Mission

    if p1.Completed then
        Mission.currProgress = p1.Mission.goalProgress
    else
        Mission.currProgress = p1.Mission.currProgress
    end

    local function v2() -- line: 10
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy), Theme (copy)
        return src.createFragment({
            MissionProgressBar = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                LayoutOrder = 1,
                Size = UDim2.new(0.78, 0, 0, 12),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = ColorUtil.hexColor(5921943)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                MissionProgressBar = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0,
                    Size = UDim2.new(p1.Mission.currProgress / p1.Mission.goalProgress, 0, 0, 12),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Theme.textPrimary
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    })
                })
            })
        })
    end

    local function v3() -- line: 37
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy)
        return src.createFragment({
            MissionProgressPercentage = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextSize = 16,
                LayoutOrder = 2,
                Size = UDim2.fromScale(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = "<b>" .. tostring((math.floor(p1.Mission.currProgress / p1.Mission.goalProgress * 100))) .. "%</b>",
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.Roboto
            })
        })
    end

    local function v6() -- line: 52
        -- upvalues: p1 (copy), src (copy), Theme (copy)
        return src.createFragment({
            MissionProgressValue = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextSize = 16,
                LayoutOrder = 3,
                Size = UDim2.fromScale(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = "<b>(<font color=\"#FFFFFF\">" .. tostring((math.floor(p1.Mission.currProgress))) .. "</font>/" .. tostring(p1.Mission.goalProgress) .. ")</b>",
                TextColor3 = Theme.textSecondary,
                Font = Enum.Font.Roboto
            })
        })
    end

    return src.createFragment({
        MissionProgressWrapper = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, 10),
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement(v2),
            src.createElement(v3),
            src.createElement(v6)
        })
    })
end

return {
    MissionProgressRow = src2.new(src)(v1)
}
