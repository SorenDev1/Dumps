-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, Empty, StringUtil = out.ButtonComponent, out.ColorUtil, out.Empty, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "reward-tile").RewardTile
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 13
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), Empty (copy), StringUtil (copy), src (copy), RewardTile (copy), RewardUtils (copy), Theme (copy)
    local _, useEffect, _ = p2.useState, p2.useEffect, p2.useValue

    if p1.Score >= p1.RewardData.globalTeamScoreRequired then
    end

    local v2 = RewardUtils.getRewardName(p1.RewardData.reward)
    local v3 = RewardUtils.getRewardType(p1.RewardData.reward)

    useEffect(function() -- line: 47
    end, {})

    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = p1.Claimed and 0.7 or 0,
        BackgroundColor3 = if p1.Claimed then ColorUtil.darken(Theme.backgroundPrimary, 0.1) else Theme.backgroundPrimary
    }
    local t3 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.075, 0),
            PaddingRight = UDim.new(0.075, 0),
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        src.createElement(RewardTile, {
            Reward = p1.RewardData.reward,
            ImageButtonProps = {
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.3, 1)
            },
            Transparency = p1.Claimed and 0.7 or 0
        })
    }
    local v7 = #t3
    local t4 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.8, 0.85)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            TextScaled = true,
            Size = UDim2.fromScale(0.9, 0.22),
            Text = tostring(v3),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextTransparency = p1.Claimed and 0.7 or 0.4,
            TextXAlignment = Enum.TextXAlignment.Center
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            RichText = true,
            Size = UDim2.fromScale(0.9, 0.27),
            Text = "<b>" .. v2 .. "</b>",
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto,
            TextTransparency = p1.Claimed and 0.7 or 0,
            TextXAlignment = Enum.TextXAlignment.Center
        })
    }
    local v10 = #t7
    local t8 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.3)
    }
    local t9 = {}
    local v11 = #t9
    local v12 = p1.RewardData.personalContributionScoreRequired ~= nil and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextTransparency = 0,
        TextScaled = true,
        LayoutOrder = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.9),
        Size = UDim2.fromScale(1, 0.7),
        Text = if p1.PersonalScoreContribution >= p1.RewardData.personalContributionScoreRequired then "Personal contribution met!" else tostring(p1.PersonalScoreContribution) .. " / " .. tostring(p1.RewardData.personalContributionScoreRequired) .. " contribution",
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center
    })

    if v12 then
        t9[v11 + 1] = v12
    end

    t7[v10 + 1] = src.createElement(Empty, t8, t9)
    t7[v10 + 2] = src.createElement(ButtonComponent, {
        LayoutOrder = 10,
        TextSize = 20,
        TextScaled = true,
        Size = UDim2.fromScale(0.8, 0.35),
        BackgroundColor3 = if p1.Claimed then Theme.backgroundTertiaryCard elseif (p1.RewardData.personalContributionScoreRequired == nil or not (p1.PersonalScoreContribution < p1.RewardData.personalContributionScoreRequired)) and not (p1.Score < p1.RewardData.globalTeamScoreRequired) then Theme.backgroundSuccess else Theme.backgroundError,
        Disabled = p1.Claimed,
        OnClick = p1.OnClaimClick,
        Text = if p1.Claimed then "Claimed"
            elseif (p1.RewardData.personalContributionScoreRequired == nil or not (p1.PersonalScoreContribution < p1.RewardData.personalContributionScoreRequired)) and not (p1.Score < p1.RewardData.globalTeamScoreRequired) then "CLAIM"
            elseif p1.RewardData.personalContributionScoreRequired == nil or not (p1.PersonalScoreContribution < p1.RewardData.personalContributionScoreRequired) then StringUtil.formatPercentage(p1.Score, p1.RewardData.globalTeamScoreRequired, 0)
            else "Not enough contribution",
        TextColor3 = ColorUtil.WHITE,
        CornerRadius = UDim.new(0.2, 0)
    })
    t3[v7 + 1] = src.createElement(Empty, t4, t7)

    return src.createFragment({
        GlobalTeamRewardContainer = src.createElement("Frame", t1, t3)
    })
end

src2.new(src)(v1)

return {
    GlobalTeamTimedGoalRewardBox = src2.new(src)(v1)
}
