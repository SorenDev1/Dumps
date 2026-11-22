-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local TournamentRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-rewards").TournamentRewards
local TournamentDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-types").TournamentDivision
local TournamentAppRewardTile = RuntimeLib.import(script, script.Parent, "tournament-app-reward-tile").TournamentAppRewardTile

local function v1(p1, p2) -- line: 11
    -- upvalues: Empty (copy), src (copy), ClientStore (copy), BedwarsImageId (copy), TournamentRewards (copy), TournamentDivision (copy), TournamentAppRewardTile (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = p1.currentWins < p1.rewardTier
    local v3 = ClientStore:getState().Tournament.myTeamDivision or TournamentDivision.Division_I
    local v4 = TournamentRewards.getRewardsByDivisionWins(v3, p1.rewardTier)
    local v5 = p1.rewardTier == 3 and p1.currentLosses >= 1 or p1.rewardTier == 2 and p1.currentLosses >= 2
    local t1 = {
        Size = UDim2.fromScale(1, 0.45)
    }
    local t2 = {}
    local v6 = #t2
    local v7 = p1.currentWins == p1.rewardTier and src.createFragment({
        TierIconHighlighted = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.REWARD_TIER_UI_HIGHLIGHT,
            ImageTransparency = v5 and 0.7 or 0
        })
    })

    if v7 then
        t2[v6 + 1] = v7
    end

    local v8 = #t2
    local v9 = p1.currentWins ~= p1.rewardTier and src.createFragment({
        TierIconNoHighlight = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.REWARD_TIER_UI,
            ImageTransparency = v5 and 0.7 or 0
        })
    })

    if v9 then
        t2[v8 + 1] = v9
    end

    local v10 = #t2

    t2.RewardAmount = src.createElement("TextLabel", {
        RichText = true,
        TextScaled = true,
        Font = "Roboto",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 0.1),
        Position = UDim2.fromScale(0, 0.15),
        Text = "<b>" .. tostring(p1.rewardTier) .. " Wins</b>",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    local createFragment, t8, createElement2, t9, v11, v12

    if v2 then
        if v5 then
            createFragment = src.createFragment
            t8 = {}
            createElement2 = src.createElement
            t9 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Size = UDim2.fromScale(0.1, 0.1),
                Position = UDim2.fromScale(0.8, 0.7),
                Image = BedwarsImageId.X,
                ImageColor3 = Color3.fromRGB(255, 0, 0)
            }
            v11 = 0.7
            t9.ImageTransparency = v11
            t8.RewardStatus = createElement2("ImageLabel", t9, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
            v12 = createFragment(t8)
        else
            v12 = v5
        end
    else
        v12 = v2
    end

    if v12 then
        t2[v10 + 1] = v12
    end

    local v13 = #t2
    local createFragment2, t10, createElement3, t11, v14, v15

    if v2 then
        local v16 = not v5

        if v16 then
            createFragment2 = src.createFragment
            t10 = {}
            createElement3 = src.createElement
            t11 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Size = UDim2.fromScale(0.1, 0.1),
                Position = UDim2.fromScale(0.8, 0.7),
                Image = BedwarsImageId.LOCK_SOLID
            }
            v14 = if v5 then 0.7 else 0
            t11.ImageTransparency = v14
            t10.RewardStatus = createElement3("ImageLabel", t11, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
            v15 = createFragment2(t10)
        else
            v15 = v16
        end
    else
        v15 = v2
    end

    if v15 then
        t2[v13 + 1] = v15
    end

    local v17 = #t2
    local v18 = not v2

    v18 = v18 and src.createFragment({
        RewardStatus = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.fromScale(0.1, 0.1),
            Position = UDim2.fromScale(0.8, 0.7),
            Image = BedwarsImageId.CHECK_SOLID,
            ImageColor3 = Color3.fromRGB(0, 255, 0),
            ImageTransparency = v5 and 0.7 or 0
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })

    if v18 then
        t2[v17 + 1] = v18
    end

    local _ = #t2
    local v19 = table.create(#v4)

    for v20, v21 in v4 do
        local v22 = v20 - 1

        v19[v20] = src.createElement(TournamentAppRewardTile, {
            reward = v21,
            LayoutOrder = v22,
            unWinnable = v5,
            rewardTier = p1.rewardTier
        })
    end

    local t14 = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 0.5)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8)
        })
    }
    local v23 = #t15

    for v24, v25 in v19 do
        t15[v23 + v24] = v25
    end

    t2.RewardsShowcase = src.createElement("Frame", t14, t15)

    return src.createFragment({
        RewardTierArea = src.createElement(Empty, t1, t2)
    })
end

return {
    TournamentAppRewardTier = src2.new(src)(v1)
}
