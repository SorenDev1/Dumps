-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding = out.ColorUtil, out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EggHuntMilestoneProgress = RuntimeLib.import(script, script.Parent, "egg-hunt-milestone-progress").EggHuntMilestoneProgress
local EggHuntMilestoneRewardsList = RuntimeLib.import(script, script.Parent, "egg-hunt-milestone-rewards-list").EggHuntMilestoneRewardsList

local function v1(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), src (copy), Theme (copy), EggHuntMilestoneProgress (copy), EggHuntMilestoneRewardsList (copy)
    local _ = p2.useState

    return src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundSecondary
    }, {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 16,
                Vertical = 10
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 16)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.1),
            Text = "🥚🐇 EGG HUNT REWARDS: (<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">" .. tostring(p1.numEggsCollected) .. "</font>/" .. tostring(18) .. " eggs found)",
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.GothamBlack
        }, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = ColorUtil.BLACK
            })
        }),
        src.createElement("ScrollingFrame", {
            ScrollBarThickness = 6,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Selectable = false,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0.9, -16),
            AutomaticCanvasSize = Enum.AutomaticSize.XY,
            ScrollingDirection = Enum.ScrollingDirection.X
        }, {
            src.createElement(Empty, {
                Size = UDim2.new(1, 0, 0.95, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10)
                }),
                src.createElement(EggHuntMilestoneRewardsList, {
                    AppId = "EasterProgressList",
                    Milestones = p1.milestoneMeta,
                    Rewards = p1.milestoneRewardsMeta,
                    Progress = p1.numEggsCollected,
                    Size = UDim2.new(1, 0, 0.9, -10)
                }),
                src.createElement(EggHuntMilestoneProgress, {
                    LayoutOrder = 2,
                    Milestones = p1.milestoneMeta,
                    Progress = p1.numEggsCollected,
                    Size = UDim2.fromScale(1, 0.1)
                })
            })
        })
    })
end

return {
    EggHuntBoardCore = src2.new(src)(v1)
}
