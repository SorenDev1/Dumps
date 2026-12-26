-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, StringUtil = out.ColorUtil, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), StringUtil (copy), src (copy), Theme (copy)
    local _ = p2.useState

    local function v2() -- line: 15
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy), Theme (copy)
        return src.createFragment({
            GlobalTeamEventRewardProgressBar = src.createElement("Frame", {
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
                    Size = UDim2.new(math.clamp(p1.Score / p1.Reward.globalTeamScoreRequired, 0, 1), 0, 0, 12),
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

    local function v4() -- line: 42
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy)
        return src.createFragment({
            MissionProgressPercentage = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextSize = 16,
                LayoutOrder = 2,
                Size = UDim2.fromScale(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = "<b>" .. tostring((math.floor(math.clamp(p1.Score / p1.Reward.globalTeamScoreRequired, 0, 1) * 100))) .. "%</b>",
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.Roboto
            })
        })
    end

    local function v8() -- line: 57
        -- upvalues: p1 (copy), StringUtil (copy), src (copy), Theme (copy)
        return src.createFragment({
            MissionProgressValue = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextSize = 16,
                LayoutOrder = 3,
                Size = UDim2.fromScale(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = "<b>(" .. StringUtil.formatNumberWithCommas(p1.Reward.globalTeamScoreRequired) .. ")</b>",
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
            src.createElement(v4),
            src.createElement(v8)
        })
    })
end

return {
    GlobalTeamEventRewardEntryProgressRow = src2.new(src)(v1)
}
