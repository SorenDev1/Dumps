-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MilestoneRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "milestones", "milestones").MilestoneRewards
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local milestonesLayout = RuntimeLib.import(script, script.Parent, "milestones-config").milestonesLayout
local getProgress, meetsLevelRequirement

local function v1(p1, _) -- line: 14
    -- upvalues: ColorUtil (copy), ProgressBar (copy), src (copy), BedwarsImageId (copy), MilestoneRewards (copy), Theme (copy), milestonesLayout (copy), getProgress (ref), meetsLevelRequirement (ref)
    local playerLevel, playerLevelTotalExperience = p1.store.Bedwars.playerLevel, p1.store.Bedwars.playerLevelTotalExperience

    local function v2(p3, p4) -- line: 17
        -- upvalues: playerLevel (copy), playerLevelTotalExperience (copy), ColorUtil (copy), ProgressBar (copy), src (copy), BedwarsImageId (copy), Theme (copy), milestonesLayout (copy), getProgress (ref), meetsLevelRequirement (ref)
        return src.createFragment({
            MilestonesProgressBar = src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(0, if p4 == 0 then milestonesLayout.distanceX / 2 else milestonesLayout.distanceX, 1, 0),
                BackgroundColor3 = Theme.backgroundPrimary
            }, {
                src.createElement(ProgressBar, {
                    AcceptZero = true,
                    Size = UDim2.fromScale(1, 0.5),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Progress = getProgress(playerLevel, playerLevelTotalExperience, p3, p4),
                    BarColor = milestonesLayout.progressBarColor,
                    BarBackgroundColor = milestonesLayout.progressBarBackgroundColor
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 10)
                    })
                }),
                src.createElement("ImageLabel", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    ZIndex = 10,
                    Size = UDim2.fromScale(1, meetsLevelRequirement(playerLevel, p3) and 0.9 or 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(1, 0.5),
                    Image = BedwarsImageId.CIRCLE_SOLID,
                    ImageColor3 = if meetsLevelRequirement(playerLevel, p3) then ColorUtil.WHITE else ColorUtil.hexColor(4079463),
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
                    ImageTransparency = meetsLevelRequirement(playerLevel, p3) and 0 or 1,
                    ScaleType = Enum.ScaleType.Fit
                })
            })
        })
    end

    local v6 = table.create(#MilestoneRewards)

    for v7, v8 in MilestoneRewards do
        v6[v7] = v2(v8, v7 - 1, MilestoneRewards)
    end

    local t5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = p1.Size,
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = ColorUtil.BLACK,
        LayoutOrder = p1.LayoutOrder
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v9 = #t6

    for v10, v11 in v6 do
        t6[v9 + v10] = v11
    end

    return src.createFragment({
        MilestonesProgress = src.createElement("Frame", t5, t6)
    })
end

function meetsLevelRequirement(p5, p6) -- line: 94
    return p6.levelRequirement <= p5
end

function getProgress(p7, p8, p9, p10) -- line: 97
    -- upvalues: MilestoneRewards (copy), PlayerLevelUtil (copy), meetsLevelRequirement (ref)
    if meetsLevelRequirement(p7, p9) then
        return 1
    end

    local _math = math
    local levelSystem = PlayerLevelUtil.levelSystem
    local v12 = MilestoneRewards[p10 - 1 + 1]

    if v12 ~= nil then
        v12 = v12.levelRequirement
    end

    if v12 == nil then
        v12 = 0
    end

    local v13 = (p8 - levelSystem:getTotalExperienceForLevel(v12)) / PlayerLevelUtil.levelSystem:getTotalExperienceForLevel(p9.levelRequirement)

    return (_math.max(0, v13))
end

local v14 = src2.new(src)(v1)

return {
    meetsLevelRequirement = meetsLevelRequirement,
    getProgress = getProgress,
    MilestonesProgress = v14
}
