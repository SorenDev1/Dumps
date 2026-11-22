-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, StringUtil = out.ColorUtil, out.Empty, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local mcYellow = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme.mcYellow

local function v1(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), Empty (copy), StringUtil (copy), src (copy), Players (copy), ClanUtil (copy), mcYellow (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0)
    local v6, v7 = useState(0)

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v3 (copy), Players (copy), ClanUtil (copy)
        if p1.DailyMemberContributions then
            local v8 = p1.DailyMemberContributions[ClanUtil.getContributionDayId()]

            if v8 ~= nil then
                v8 = v8[tostring(Players.LocalPlayer.UserId)]
            end

            if v8 ~= 0 and v8 == v8 and v8 then
                v3(v8)
            end
        end
    end, {})
    useEffect(function() -- line: 35
        -- upvalues: p1 (copy), v5 (copy), ClanUtil (copy)
        if p1.DailyMemberContributions then
            local v9 = p1.DailyMemberContributions[ClanUtil.getContributionDayId()]

            if v9 then
                local n1 = 0

                for _, v10 in v9 do
                    n1 += v10
                end

                v5(n1)
            end
        end
    end, { p1.DailyMemberContributions })
    useEffect(function() -- line: 52
        -- upvalues: p1 (copy), v7 (copy), ClanUtil (copy)
        if p1.DailyClanContribution then
            local v11 = p1.DailyClanContribution[ClanUtil.getContributionDayId()]

            if v11 then
                v7(v11.gainedCoins)
            end
        end
    end, { p1.DailyClanContribution })

    local MemberCount = p1.MemberCount

    if MemberCount == nil then
        MemberCount = 1
    end

    local v12 = ClanUtil.calcClanMaxDailyCoins(MemberCount)
    local v13 = StringUtil.formatNumberWithCommas((math.floor(v2)))
    local v14 = StringUtil.formatNumberWithCommas(ClanUtil.MAX_DAILY_CONTRIBUTION)
    local v15 = StringUtil.formatNumberWithCommas((math.floor(v4)))
    local v16 = StringUtil.formatNumberWithCommas(MemberCount * 1000)
    local v17 = StringUtil.formatNumberWithCommas((math.floor(v6)))
    local v18 = StringUtil.formatNumberWithCommas((math.floor(v12)))
    local t1 = {
        LayoutOrder = 4,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(1, 0.175)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Bottom",
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement("TextLabel", {
            Font = "Roboto",
            Text = "Play matches to earn coins for your clan.\nYou'll earn coins at 10% the rate after reaching your daily contribution limit or the clan's daily total limit.",
            TextXAlignment = "Left",
            TextScaled = true,
            RichText = true,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.3),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
    }
    local v19 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 0.67)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Bottom",
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement("TextLabel", {
            Font = "Roboto",
            TextXAlignment = "Left",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.3),
            TextColor3 = ColorUtil.WHITE,
            Text = "<b>Your Daily Contribution:</b> <font color=\"" .. ColorUtil.richTextColor(mcYellow) .. "\">" .. v13 .. " / " .. v14 .. " (" .. StringUtil.formatPercentage(v2, ClanUtil.MAX_DAILY_CONTRIBUTION) .. ")</font>"
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
    }
    local v20 = #t4
    local v21 = p1.MemberCount ~= nil and src.createElement("TextLabel", {
        Font = "Roboto",
        TextXAlignment = "Left",
        TextScaled = true,
        RichText = true,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.3),
        TextColor3 = ColorUtil.WHITE,
        Text = "<b>Clan's Daily Total Contribution:</b> <font color=\"" .. ColorUtil.richTextColor(mcYellow) .. "\">" .. v15 .. " / " .. v16 .. " (" .. StringUtil.formatPercentage(v4, MemberCount * 1000) .. ")</font>"
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 16
        })
    })

    if v21 then
        t4[v20 + 1] = v21
    end

    local v22 = #t4
    local v23 = p1.MemberCount ~= nil and src.createElement("TextLabel", {
        Font = "Roboto",
        TextXAlignment = "Left",
        TextScaled = true,
        RichText = true,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.3),
        TextColor3 = ColorUtil.WHITE,
        Text = "<b>Clan's Daily Total Coins:</b> <font color=\"" .. ColorUtil.richTextColor(mcYellow) .. "\">" .. v17 .. " / " .. v18 .. " (" .. StringUtil.formatPercentage(v6, v12) .. ")</font>"
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 16
        })
    })

    if v23 then
        t4[v22 + 1] = v23
    end

    t2[v19 + 1] = src.createElement(Empty, t3, t4)

    return src.createFragment({
        YourContribution = src.createElement(Empty, t1, t2)
    })
end

return {
    ClanProfileGeneralDailyContribution = src2.new(src)(v1)
}
