-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, Empty, StringUtil = out.ButtonComponent, out.ColorUtil, out.Empty, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), Empty (copy), StringUtil (copy), src (copy), RewardUtils (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect

    if p1.Score >= p1.RewardData.globalTeamScoreRequired then
    end

    local v2 = RewardUtils.getRewardName(p1.RewardData.reward)
    local v3 = RewardUtils.getRewardType(p1.RewardData.reward)

    useEffect(function() -- line: 45
    end, {})

    local t1 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.2, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.3, 1)
        }, {
            src.createElement("ImageLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                ZIndex = 10,
                Size = UDim2.fromScale(1, 1),
                Image = RewardUtils.getRewardImageId(p1.RewardData.reward),
                ScaleType = Enum.ScaleType.Fit
            })
        })
    }
    local v4 = #t2
    local t3 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.7, 0.9)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextTransparency = 0.4,
            LayoutOrder = 1,
            TextScaled = true,
            Size = UDim2.fromScale(0.9, 0.15),
            Text = tostring(v3),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Center
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            TextTransparency = 0,
            LayoutOrder = 2,
            RichText = true,
            Size = UDim2.fromScale(0.9, 0.25),
            Text = "<b>" .. v2 .. "</b>",
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto,
            TextXAlignment = Enum.TextXAlignment.Center
        })
    }
    local v5 = #t4
    local t5 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.3)
    }
    local t6 = {}
    local v6 = #t6
    local v7 = p1.RewardData.personalContributionScoreRequired ~= nil and src.createElement("TextLabel", {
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

    if v7 then
        t6[v6 + 1] = v7
    end

    t4[v5 + 1] = src.createElement(Empty, t5, t6)
    t4[v5 + 2] = src.createElement(ButtonComponent, {
        LayoutOrder = 10,
        TextSize = 20,
        TextScaled = true,
        Size = UDim2.fromScale(0.6, 0.25),
        BackgroundColor3 = if p1.Claimed then Color3.fromRGB(150, 150, 150) elseif (p1.RewardData.personalContributionScoreRequired == nil or not (p1.PersonalScoreContribution < p1.RewardData.personalContributionScoreRequired)) and not (p1.Score < p1.RewardData.globalTeamScoreRequired) then Theme.backgroundSuccess else Theme.backgroundError,
        OnClick = p1.OnClaimClick,
        Text = if p1.Claimed then "Claimed"
            elseif (p1.RewardData.personalContributionScoreRequired == nil or not (p1.PersonalScoreContribution < p1.RewardData.personalContributionScoreRequired)) and not (p1.Score < p1.RewardData.globalTeamScoreRequired) then "CLAIM"
            elseif p1.RewardData.personalContributionScoreRequired == nil or not (p1.PersonalScoreContribution < p1.RewardData.personalContributionScoreRequired) then StringUtil.formatPercentage(p1.Score, p1.RewardData.globalTeamScoreRequired, 0)
            else "Not enough contribution",
        TextColor3 = ColorUtil.WHITE,
        CornerRadius = UDim.new(0.2, 0)
    })
    t2[v4 + 1] = src.createElement(Empty, t3, t4)

    return src.createFragment({
        GlobalTeamRewardContainer = src.createElement("Frame", t1, t2)
    })
end

src2.new(src)(v1)

return {
    GlobalTeamEventRewardBox = src2.new(src)(v1)
}
