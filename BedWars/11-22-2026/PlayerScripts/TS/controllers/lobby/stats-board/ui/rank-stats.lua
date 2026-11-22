-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DropdownComponent, Empty, ProgressBar = out.ColorUtil, out.DropdownComponent, out.Empty, out.ProgressBar
local StringUtil = out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BlitzRankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "blitz-rank", "blitz-rank-division").BlitzRankDivision
local getBlitzRankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "blitz-rank", "blitz-rank-meta").getBlitzRankMeta
local BlitzRankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "blitz-rank", "blitz-rank-util").BlitzRankUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-decay-config")
local RANK_DECAY_FLOOR_DIVISION, RANK_DECAY_GRACE_SECONDS, RANK_DECAY_INTERVAL_SECONDS = v1.RANK_DECAY_FLOOR_DIVISION, v1.RANK_DECAY_GRACE_SECONDS, v1.RANK_DECAY_INTERVAL_SECONDS
local RankDistribution = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-distribution").RankDistribution
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SectionTitle = RuntimeLib.import(script, script.Parent, "section-title").SectionTitle

local function v2(p1, p2) -- line: 23
    -- upvalues: ColorUtil (copy), DropdownComponent (copy), Empty (copy), ProgressBar (copy), StringUtil (copy), src (copy), BlitzRankDivision (copy), getBlitzRankMeta (copy), BlitzRankUtil (copy), RANK_DECAY_FLOOR_DIVISION (copy), RANK_DECAY_GRACE_SECONDS (copy), RANK_DECAY_INTERVAL_SECONDS (copy), RankDistribution (copy), RankMeta (copy), RankUtil (copy), Theme (copy), SectionTitle (copy)
    local useState = p2.useState
    local v3 = p1.RankStats or p1.store.Leaderboard.rankStats
    local BlitzRankRating = p1.BlitzRankRating

    if BlitzRankRating == nil then
        BlitzRankRating = p1.store.Leaderboard.blitzRankRating
    end

    local v4 = BlitzRankRating ~= nil
    local v5, v6 = useState(RankUtil.activeRankMeta.queueType)
    local v7 = v4 and v5 == BlitzRankUtil.ACTIVE_BLITZ_RANK_QUEUE
    local v8 = if v3 == nil then v3 else v3.rankPoints

    if v8 == nil then
        v8 = 0
    end

    local v9 = if v3 == nil then v3 else v3.leaderboardPosition

    if v9 == nil then
        v9 = -1
    end

    local v10 = RankDistribution:getDisplayedRank(v8, v9)

    if BlitzRankRating == nil then
        BlitzRankRating = 0
    end

    local v11 = BlitzRankUtil.getDivision(BlitzRankRating)
    local v13 = getBlitzRankMeta(BlitzRankUtil.convertToDisplayedRank(BlitzRankRating).division)
    local v14 = RankMeta[v10.division]
    local v15 = if (if v3 == nil then v3 else v3.leaderboardPosition) == -1 then nil elseif v3 == nil then v3 else v3.leaderboardPosition
    local v16

    if p1.OtherPlayerViewing ~= true then
        v16 = p1.store.Leaderboard.leaderboards[BlitzRankUtil.activeRankMeta.leaderboard]

        if v16 ~= nil then
            v16 = v16.leaderboardPosition
        end
    end

    if p1.BlitzLeaderboardPosition == nil or not (p1.BlitzLeaderboardPosition > 0) then
        if v16 == nil or not (v16 > 0) then
            v16 = nil
        end
    else
        v16 = p1.BlitzLeaderboardPosition
    end

    local t1

    if v7 then
        t1 = {
            showDecay = false,
            showDemotionShield = false,
            requiresProvisionalMatches = false,
            meta = v13
        }

        if v11 == BlitzRankDivision.EMERALD then
            t1.rankPoints = BlitzRankRating
        else
            t1.rankPoints = BlitzRankRating % 100
        end

        t1.noRPLimit = v11 == BlitzRankDivision.EMERALD
        t1.leaderboardRank = v16
    else
        t1 = {
            showDecay = true,
            showDemotionShield = true,
            requiresProvisionalMatches = true,
            meta = v14,
            rankPoints = v10.rankPoints,
            noRPLimit = v14.noRPLimit,
            leaderboardRank = v15
        }
    end

    local showDemotionShield = t1.showDemotionShield

    showDemotionShield = showDemotionShield and (if v3 == nil then v3 else v3.demotionShield) ~= nil

    local v17 = if showDemotionShield then "🛡️ " else ""
    local NUM_PROVISIONAL_MATCHES = RankUtil.NUM_PROVISIONAL_MATCHES
    local v18 = if v3 == nil then v3 else v3.matchesPlayed

    if v18 == nil then
        v18 = 0
    end

    local OtherPlayerViewing = p1.OtherPlayerViewing
    local v19 = RankDistribution:getRankPointsFromDivision(RANK_DECAY_FLOOR_DIVISION)
    local v20 = NUM_PROVISIONAL_MATCHES <= v18

    if v20 then
        local v21 = if v3 == nil then v3 else v3.rankPoints

        if v21 == nil then
            v21 = 0
        end

        v20 = v19 <= v21
    end

    local profileData = p1.store.Lobby.profileData

    if profileData ~= nil then
        profileData = profileData.queues[RankUtil.activeRankMeta.queueType]

        if profileData ~= nil then
            profileData = profileData.lastPlayTime
        end
    end

    if profileData == nil then
        profileData = 0
    end

    local v22

    if t1.showDecay and not OtherPlayerViewing and v20 and profileData > 0 then
        local v23 = profileData + RANK_DECAY_GRACE_SECONDS - os.time()

        if v23 > 0 then
            local v26 = math.max(1, (math.ceil(v23 / RANK_DECAY_INTERVAL_SECONDS)))
            local v27 = v26 == 1 and "day" or "days"

            v22 = "Rank Decay: " .. tostring(v26) .. " " .. v27
        else
            v22 = "Rank Decay: Active"
        end
    end

    local function v28(p3) -- line: 166
        -- upvalues: ColorUtil (copy), Empty (copy), src (copy), Theme (copy)
        return src.createFragment({
            Unranked = src.createElement(Empty, {
                Size = p3.Size
            }, {
                src.createElement("Frame", {
                    BackgroundTransparency = 0.8,
                    Size = UDim2.fromScale(0.9, 0.9),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundColor3 = ColorUtil.BLACK
                }, {
                    ProvisionalInfo = src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        Text = "UNRANKED",
                        TextSize = 10,
                        LayoutOrder = 4,
                        Size = UDim2.fromScale(1, 1),
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                        TextColor3 = Theme.textPrimary,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0.1, 0)
                    })
                })
            })
        })
    end

    local function v29(p4) -- line: 197
        -- upvalues: NUM_PROVISIONAL_MATCHES (copy), v18 (ref), Empty (copy), ProgressBar (copy), src (copy)
        return src.createFragment({
            ProvisionalMatchesProgress = src.createElement(Empty, {
                Size = p4.Size
            }, {
                ProvisionalInfo = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    Text = "Complete 5 placement games to unlock your rank",
                    TextSize = 10,
                    TextXAlignment = "Center",
                    LayoutOrder = 4,
                    Size = UDim2.new(1, 0, 0.4, 0),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                }),
                src.createElement(Empty, {
                    Position = UDim2.fromScale(0, 0.4),
                    Size = UDim2.new(1, 0, 0.6, 0)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        HorizontalAlignment = "Center",
                        VerticalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0, 6)
                    }),
                    src.createElement(ProgressBar, {
                        AcceptZero = true,
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(0.85, 0.5),
                        Progress = v18 / NUM_PROVISIONAL_MATCHES
                    }),
                    ProvisionalMatchesPlayed = src.createElement("TextLabel", {
                        AutomaticSize = "Y",
                        BackgroundTransparency = 1,
                        RichText = true,
                        TextSize = 10,
                        TextXAlignment = "Right",
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.85, 0),
                        Text = "<b><font color=\"#ffffff\">" .. tostring(v18) .. " games</font></b> / " .. tostring(NUM_PROVISIONAL_MATCHES),
                        TextColor3 = Color3.fromRGB(207, 209, 231)
                    })
                })
            })
        })
    end

    local function v31(p5) -- line: 245
        -- upvalues: t1 (ref), v22 (ref), v17 (copy), ColorUtil (copy), Empty (copy), ProgressBar (copy), StringUtil (copy), src (copy), Theme (copy)
        local t7 = {
            Size = p5.Size
        }
        local t8 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.03, 0)
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1),
                Image = t1.meta.image
            })
        }
        local v32 = #t8
        local t9 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.7, 0.9)
        }
        local t10 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Left",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 12)
            })
        }
        local v33 = #t10
        local t11 = {
            Size = UDim2.fromScale(1, 0.6)
        }
        local t12 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Left",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 6)
            }),
            RankName = src.createElement("TextLabel", {
                AutomaticSize = "Y",
                BackgroundTransparency = 1,
                TextSize = 12,
                TextXAlignment = "Left",
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0),
                Text = t1.meta.name,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }),
            LeaderboardRank = src.createElement("TextLabel", {
                AutomaticSize = "Y",
                BackgroundTransparency = 1,
                TextSize = 10,
                RichText = true,
                TextXAlignment = "Left",
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0),
                Text = "Leaderboard Rank: <b><font color=\"" .. Theme.textPrimaryRichText .. "\">" .. (if t1.leaderboardRank == nil or not (t1.leaderboardRank > 0) then "Not on leaderboard" else StringUtil.formatNumberWithCommas(t1.leaderboardRank)) .. "</font></b>",
                TextColor3 = Color3.fromRGB(207, 209, 231)
            })
        }
        local v34 = #t12
        local v35 = v22 ~= nil and src.createFragment({
            RankDecayInfo = src.createElement("TextLabel", {
                AutomaticSize = "Y",
                BackgroundTransparency = 1,
                TextSize = 10,
                TextXAlignment = "Left",
                LayoutOrder = 3,
                Size = UDim2.fromScale(1, 0),
                Text = v22,
                TextColor3 = Color3.fromRGB(207, 209, 231)
            })
        })

        if v35 then
            t12[v34 + 1] = v35
        end

        t10[v33 + 1] = src.createElement(Empty, t11, t12)
        t10[v33 + 2] = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.4)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Left",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 6)
            }),
            if t1.noRPLimit then src.createFragment({
                CurrentRP = src.createElement("TextLabel", {
                    AutomaticSize = "Y",
                    BackgroundTransparency = 1,
                    TextSize = 10,
                    TextXAlignment = "Left",
                    LayoutOrder = 4,
                    Size = UDim2.fromScale(0.85, 0),
                    Text = v17 .. tostring(t1.rankPoints) .. " RP",
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                })
            }) else src.createFragment({
                src.createElement(ProgressBar, {
                    AcceptZero = true,
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(0.85, 0.5),
                    Progress = t1.rankPoints / 100,
                    BarColor = t1.meta.color
                }),
                CurrentRP = src.createFragment({
                    CurrentRP = src.createElement("TextLabel", {
                        AutomaticSize = "Y",
                        BackgroundTransparency = 1,
                        RichText = true,
                        TextSize = 10,
                        TextXAlignment = "Right",
                        LayoutOrder = 4,
                        Size = UDim2.fromScale(0.85, 0),
                        Text = v17 .. "<b><font color=\"#ffffff\">" .. tostring(t1.rankPoints) .. " RP</font></b> / " .. tostring(100),
                        TextColor3 = Color3.fromRGB(207, 209, 231)
                    })
                })
            })
        })
        t8[v32 + 1] = src.createElement(Empty, t9, t10)

        return src.createElement(Empty, t7, t8)
    end

    local t21 = {
        {
            text = "Ranked Season " .. string.split(RankUtil.activeRankCategory, "RANKED_S")[2],
            value = RankUtil.activeRankMeta.queueType
        },
        {
            text = "Blitz Ranked",
            value = BlitzRankUtil.ACTIVE_BLITZ_RANK_QUEUE
        }
    }
    local v39

    for v40, v41 in t21 do
        local _ = v40 - 1

        if v41.value == v5 == true then
            v39 = v41
            break
        end

        v39 = nil
    end

    local v42 = UDim2.new(1, 0, 0, if v4 then 84 else 78)
    local v43

    if v4 then
        local t22 = {
            ZIndex = 10,
            Size = UDim2.new(1, 0, 0, 30)
        }
        local t23 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement("TextLabel", {
                Text = "Choose Ranked Mode",
                TextSize = 14,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.45, 1),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            })
        }
        local v44 = #t23
        local t24 = {
            Size = UDim2.new(0.55, 0, 1, 0)
        }
        local OnSurfaceGui = p1.OnSurfaceGui

        t24.OnSurfaceGui = OnSurfaceGui == nil or OnSurfaceGui
        t24.DefaultItem = v39
        t24.Items = t21

        t24.OnItemSelected = function(p6) -- line: 432
            -- upvalues: v6 (copy)
            return v6(p6)
        end

        t23[v44 + 1] = src.createElement(DropdownComponent, t24)
        v43 = src.createElement(Empty, t22, t23)
    else
        v43 = v4
    end

    local t25 = {
        Size = UDim2.new(1, 0, 0, v4 and 160 or 112)
    }
    local t26 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 12)
        }),
        src.createElement(SectionTitle, {
            title = "Ranked",
            SectionDivider = true
        })
    }
    local v45 = #t26

    if v43 then
        t26[v45 + 1] = v43
    end

    local v46 = #t26 + 1

    if not t1.requiresProvisionalMatches or RankUtil.NUM_PROVISIONAL_MATCHES <= v18 then
        t26[v46] = src.createElement(v31, {
            Size = v42
        })
    elseif OtherPlayerViewing then
        t26[v46] = src.createElement(v28, {
            Size = v42
        })
    else
        t26[v46] = src.createElement(v29, {
            Size = v42
        })
    end

    return src.createElement(Empty, t25, t26)
end

return {
    RankStats = src2.new(src)(v2)
}
