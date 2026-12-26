-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MilestoneRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "milestones", "milestones").MilestoneRewards
local MilestonesReward = RuntimeLib.import(script, script.Parent, "milestones-reward").MilestonesReward

local function v1(p1, _) -- line: 10
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), MilestoneRewards (copy), MilestonesReward (copy)
    local t1 = {
        Size = p1.Size
    }
    local t2 = {}
    local _ = #t2
    local v3 = table.create(#MilestoneRewards)

    for v4, v5 in MilestoneRewards do
        local _ = v4 - 1

        v3[v4] = src.createElement(MilestonesReward, {
            store = p1.store,
            MilestoneRewardData = v5
        })
    end

    local t3 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = ColorUtil.WHITE,
        LayoutOrder = p1.LayoutOrder
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v6 = #t4

    for v7, v8 in v3 do
        t4[v6 + v7] = v8
    end

    t2.MilestonesRewardsContainer = src.createElement("Frame", t3, t4)

    return src.createElement(Empty, t1, t2)
end

return {
    MilestonesRewardsContainer = src2.new(src)(v1)
}
