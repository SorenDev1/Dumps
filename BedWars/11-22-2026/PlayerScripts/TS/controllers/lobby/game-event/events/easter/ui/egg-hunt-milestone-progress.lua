-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local milestonesLayout = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "milestones", "ui", "milestones-config").milestonesLayout
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), ProgressBar (copy), v1 (copy), src (copy), milestonesLayout (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState
    local v3 = v1.values(p1.Milestones)

    local function v4(p3, p4) -- line: 15
        return p3.numRequired < p4.numRequired
    end

    table.sort(v3, v4)

    local function v5(p5, p6) -- line: 29
        -- upvalues: p1 (copy), v3 (copy), ColorUtil (copy), ProgressBar (copy), src (copy), milestonesLayout (copy), BedwarsImageId (copy), Theme (copy)
        local v6 = if p6 > 0 then #v3[p6 - 1 + 1].rewards else 0
        local v7 = #p5.rewards
        local v8 = p1.Progress >= p5.numRequired
        local v9 = if p6 == 0 then milestonesLayout.distanceX / 2 else milestonesLayout.distanceX + 30

        if v7 > 1 then
            local v10 = v9 - 30
            local v11 = v7 % 2

            v9 = if v11 ~= 0 and v11 == v11 and v11 then v10 * (v7 - 1) else v10 + milestonesLayout.distanceX / 2 + 30
        end

        if v6 > 1 then
            v9 += milestonesLayout.distanceX / 2
        end

        local createFragment = src.createFragment
        local t1 = {}
        local createElement = src.createElement
        local t2 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(0, v9, 1, 0),
            BackgroundColor3 = Theme.backgroundPrimary,
            LayoutOrder = p6
        }
        local createElement2 = src.createElement
        local t3 = {
            AcceptZero = true,
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5)
        }
        local Progress = p1.Progress
        local numRequired = p5.numRequired

        t3.Progress = if p6 >= 1 and Progress < v3[p6 - 1 + 1].numRequired then 0 elseif numRequired <= Progress then 1 else math.max(0, Progress / numRequired)
        t3.BarColor = milestonesLayout.progressBarColor
        t3.BarBackgroundColor = milestonesLayout.progressBarBackgroundColor
        t1.MilestonesProgressBar = createElement("Frame", t2, {
            createElement2(ProgressBar, t3, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 10)
                })
            }),
            src.createElement("ImageLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                ZIndex = 10,
                Size = UDim2.fromScale(1, v8 and 0.9 or 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(1, 0.5),
                Image = BedwarsImageId.CIRCLE_SOLID,
                ImageColor3 = if v8 then ColorUtil.WHITE else ColorUtil.hexColor(4079463),
                ScaleType = Enum.ScaleType.Fit
            }),
            src.createElement("ImageLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                ZIndex = 11,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(1, 0.5),
                Image = BedwarsImageId.CIRCLE_CHECK_SOLID,
                ImageColor3 = milestonesLayout.progressBarColor,
                ImageTransparency = v8 and 0 or 1,
                ScaleType = Enum.ScaleType.Fit
            })
        })

        return createFragment(t1)
    end

    local v15 = table.create(#v3)

    for v16, v17 in v3 do
        v15[v16] = v5(v17, v16 - 1, v3)
    end

    local t6 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = p1.Size,
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = ColorUtil.BLACK,
        LayoutOrder = p1.LayoutOrder
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v18 = #t7

    for v19, v20 in v15 do
        t7[v18 + v19] = v20
    end

    return src.createFragment({
        MilestonesProgress = src.createElement("Frame", t6, t7)
    })
end

return {
    EggHuntMilestoneProgress = src2.new(src)(v2)
}
