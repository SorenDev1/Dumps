-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedCoinConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bed-coin", "bed-coin-constants").BedCoinConstants
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), BedCoinConstants (copy), BedwarsImageId (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {}
    local BedCoinsEarned = p1.BedCoinsEarned

    if BedCoinsEarned then
        table.insert(t1, {
            hasCap = true,
            icon = BedwarsImageId.BED_COIN_ICON,
            earned = BedCoinsEarned.matchAmountEarned,
            capProgress = BedCoinsEarned.dailyAmountEarned,
            capMax = BedCoinConstants.DAILY_CURRENCY_CAP,
            reachedTotalCap = BedCoinsEarned.reachedTotalCap
        })
    end

    local ClanContributionEarned = p1.ClanContributionEarned

    if ClanContributionEarned ~= 0 and ClanContributionEarned == ClanContributionEarned and ClanContributionEarned then
        table.insert(t1, {
            icon = BedwarsImageId.CLAN_CP_COIN,
            earned = ClanContributionEarned
        })
    end

    local t4 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t4[v2] = v3
        end
    end

    local function v4(p3) -- line: 44
        -- upvalues: ColorUtil (copy), src (copy)
        local t5 = {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 1)
        }
        local t6 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.5
            }),
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(1e999, 50)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.3, 0.9),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                ScaleType = Enum.ScaleType.Fit,
                Image = p3.icon
            })
        }
        local v5 = #t6
        local t7 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.68, 1),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0)
        }
        local t9 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 0.6),
                Text = "+" .. tostring(p3.earned),
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            })
        }
        local v7 = #t9
        local hasCap = p3.hasCap

        hasCap = hasCap and src.createElement("TextLabel", {
            TextTransparency = 0.5,
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.4),
            Text = if p3.reachedTotalCap then "MAX" else "(" .. tostring(p3.capProgress) .. "/" .. tostring(p3.capMax) .. ")",
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        })

        if hasCap then
            t9[v7 + 1] = hasCap
        end

        t6[v5 + 1] = src.createElement("Frame", t7, t9)

        return src.createElement("Frame", t5, t6)
    end

    local v10 = table.create(#t1)

    for v11, v12 in t1 do
        v10[v11] = v4(v12, v11 - 1, t1)
    end

    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0.02, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v13 = #t11

    for v14, v15 in v10 do
        t11[v13 + v14] = v15
    end

    return src.createElement("Frame", t4, t11)
end

return {
    MatchEndCurrencyEarned = src2.new(src)(v1)
}
