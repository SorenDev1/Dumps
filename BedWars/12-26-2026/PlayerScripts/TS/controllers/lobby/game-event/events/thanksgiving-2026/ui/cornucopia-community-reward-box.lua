-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1) -- line: 17
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), RewardUtils (copy), Theme (copy)
    local v2 = RewardUtils.getRewardName(p1.RewardData.reward)
    local v3 = RewardUtils.getRewardType(p1.RewardData.reward)
    local personalContributionScoreRequired = p1.RewardData.personalContributionScoreRequired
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
            Size = UDim2.fromScale(0.9, 0.2),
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
            Size = UDim2.fromScale(0.9, 0.33),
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
    local v7 = if personalContributionScoreRequired ~= nil and p1.PersonalScoreContribution < personalContributionScoreRequired then src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextTransparency = 0,
        TextScaled = true,
        LayoutOrder = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 0.7),
        Text = tostring(p1.PersonalScoreContribution) .. " / " .. tostring(personalContributionScoreRequired) .. " contribution",
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center
    }) else nil

    if v7 then
        t6[v6 + 1] = v7
    end

    t4[v5 + 1] = src.createElement(Empty, t5, t6)
    t2[v4 + 1] = src.createElement(Empty, t3, t4)

    return src.createFragment({
        CornucopiaCommunityRewardContainer = src.createElement("Frame", t1, t2)
    })
end

return {
    CornucopiaCommunityRewardBox = src2.new(src)(v1)
}
