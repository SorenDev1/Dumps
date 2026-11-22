-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, UIUtil = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.UIUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking")
local CATEGORY_TO_ICON, STAT_TO_CATEGORY, STAT_TO_DESCRIPTION, TrackType = v2.CATEGORY_TO_ICON, v2.STAT_TO_CATEGORY, v2.STAT_TO_DESCRIPTION, v2.TrackType
local TYPE_PRIORITY = v2.TYPE_PRIORITY
local StatTrackingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking-util").StatTrackingUtil
local MatchEndScreensMeta = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "match-end-screen-meta").MatchEndScreensMeta
local LeaderboardPosition = RuntimeLib.import(script, script.Parent, "leaderboard", "leaderboard-position").LeaderboardPosition
local v3 = RuntimeLib.import(script, script.Parent, "winstreak", "winstreak-section")

local function v4(p1, p2) -- line: 22
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), UIUtil (copy), v1 (copy), src (copy), TweenService (copy), CATEGORY_TO_ICON (copy), STAT_TO_CATEGORY (copy), STAT_TO_DESCRIPTION (copy), TrackType (copy), TYPE_PRIORITY (copy), StatTrackingUtil (copy), MatchEndScreensMeta (copy), LeaderboardPosition (copy), v3 (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v5 = src.createRef()
    local v6 = src.createRef()
    local v7 = UDim2.new(1, 0, if DeviceUtil.isSmallScreen() then 0.6 else 0, if not p1.TrackedStats or DeviceUtil.isSmallScreen() then 0 else #v1.entries(StatTrackingUtil.MATCH_TYPES) * 32 + 20)
    local v8 = p1.PreviousLeaderboardPosition ~= nil and p1.NewLeaderboardPosition ~= nil

    useEffect(function() -- line: 30
        -- upvalues: p1 (copy), v5 (copy), v6 (copy), v7 (copy), DeviceUtil (copy), UIUtil (copy), TweenService (copy), MatchEndScreensMeta (copy)
        local v9 = v6:getValue()
        local v10 = v5:getValue()

        if not v9 or not v10 then
            return nil
        end

        task.spawn(function() -- line: 36
            -- upvalues: v9 (copy), v10 (copy), p1 (copy), v7 (copy), DeviceUtil (copy), UIUtil (copy), TweenService (copy), MatchEndScreensMeta (copy)
            if p1.DisableAnimation then
                v10.Size = v7

                return nil
            end

            if DeviceUtil.isHoarceKat() then
                task.wait(0.1)
            end

            local v11 = TweenInfo.new(0.4, Enum.EasingStyle.Cubic)

            if p1.TrackedStats then
                TweenService:Create(v10, v11, {
                    Size = v7
                }):Play()
            end

            UIUtil:setContainerTransparency(v9, 1, {
                onSetTweenInfo = TweenInfo.new(0),
                onCleanUpTweenInfo = v11
            }):DoCleaning()

            local displaySecs = MatchEndScreensMeta[6].displaySecs

            if displaySecs == nil then
                displaySecs = 1
            end

            local v12 = displaySecs - 0.5
            local v13 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic)

            task.delay(v12, function() -- line: 62
                -- upvalues: v13 (copy), v9 (copy), v10 (copy), p1 (copy), UIUtil (copy), TweenService (copy)
                if p1.TrackedStats then
                    TweenService:Create(v10, TweenInfo.new(0.4, Enum.EasingStyle.Cubic), {
                        Size = UDim2.new(1, 0, 0, 0)
                    }):Play()
                end

                UIUtil:setContainerTransparency(v9, 1, {
                    onSetTweenInfo = v13
                })
            end)
        end)
    end)

    local TrackedStats = p1.TrackedStats

    if TrackedStats then
        local TrackedStats2 = p1.TrackedStats

        if TrackedStats2 then
            local function v14(p3, p4) -- line: 78
                -- upvalues: p1 (copy), ColorUtil (copy), DeviceUtil (copy), src (copy), CATEGORY_TO_ICON (copy), STAT_TO_CATEGORY (copy), STAT_TO_DESCRIPTION (copy), TrackType (copy), StatTrackingUtil (copy)
                if not p1.TrackedStats then
                    return nil
                end

                local MATCH_TYPES = StatTrackingUtil.MATCH_TYPES

                if table.find(MATCH_TYPES, p3) == nil then
                    return nil
                end

                local v15 = CATEGORY_TO_ICON[STAT_TO_CATEGORY[p3]]
                local v16 = STAT_TO_DESCRIPTION[p3]
                local v17 = p1.TrackedStats[p3]
                local v18 = if p3 == TrackType.HEALING or p3 == TrackType.DAMAGE or p3 == TrackType.PROJECTILEDAMAGE then math.ceil(v17) else v17

                return src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 20 or 24),
                    LayoutOrder = p4
                }, {
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(0.1, 1),
                        Position = UDim2.fromScale(0, 0.5),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Image = v15,
                        ScaleType = Enum.ScaleType.Fit
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        })
                    }),
                    MatchStatsTitle = src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.9, 1),
                        Position = UDim2.fromScale(0.1, 0),
                        Text = v16,
                        TextColor3 = ColorUtil.WHITE,
                        TextSize = DeviceUtil.isSmallScreen() and 18 or 24,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                    }),
                    MatchStatsValue = src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.95 or 1, 1),
                        Text = tostring(v18),
                        TextColor3 = ColorUtil.WHITE,
                        TextSize = DeviceUtil.isSmallScreen() and 18 or 24,
                        TextXAlignment = Enum.TextXAlignment.Right,
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                    })
                })
            end

            local t5 = {}
            local n1 = 0

            for v19, v20 in TYPE_PRIORITY do
                local v21 = v14(v20, v19 - 1, TYPE_PRIORITY)

                if v21 ~= nil then
                    n1 += 1
                    t5[n1] = v21
                end
            end

            local t6 = {
                ScrollingFrameProps = {
                    Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.9 or 0.8, DeviceUtil.isSmallScreen() and 0.9 or 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                }
            }
            local t9 = {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 8)
                })
            }
            local v22 = #t9

            for v23, v24 in t5 do
                t9[v22 + v23] = v24
            end

            TrackedStats2 = src.createFragment({
                StatsWrapper = src.createElement(AutoCanvasScrollingFrame, t6, t9)
            })
        end

        local t10 = {
            Size = UDim2.fromScale(1, 0),
            BorderSizePixel = 0,
            BackgroundColor3 = ColorUtil.BLACK,
            BackgroundTransparency = 0.7,
            LayoutOrder = 1,
            ClipsDescendants = true,
            [src.Ref] = v5
        }
        local t11 = {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(400, 1e999)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.05, 0)
            })
        }

        t11[#t11 + 1] = TrackedStats2
        TrackedStats = src.createFragment({
            StatsContainer = src.createElement("Frame", t10, t11)
        })
    end

    local t12 = {
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 1 or 0.8),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, DeviceUtil.isSmallScreen() and 20 or 0),
        BackgroundTransparency = 1,
        Visible = p1.Visible,
        [src.Ref] = v6
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        }),
        MatchStatsTitle = src.createElement("TextLabel", {
            Text = "MATCH STATS",
            TextScaled = true,
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.1),
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.LuckiestGuy
        })
    }
    local v25 = #t13

    if TrackedStats then
        t13[v25 + 1] = TrackedStats
    end

    local _ = #t13
    local t14 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.85, DeviceUtil.isSmallScreen() and 0.2 or 0.14)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.04, 0)
        })
    }
    local v26 = #t15
    local v27 = v8 and src.createElement(LeaderboardPosition, {
        PreviousLeaderboardPos = p1.PreviousLeaderboardPosition,
        NewLeaderboardPos = p1.NewLeaderboardPosition,
        FrameProps = {
            Size = UDim2.fromScale(0.4, 1)
        }
    })

    if v27 then
        t15[v26 + 1] = v27
    end

    t15[#t15 + 1] = src.createElement(v3, {
        store = p1.store,
        FrameProps = {
            Size = UDim2.fromScale(0.4, 1)
        },
        WinningTeamId = p1.WinningTeamId
    })
    t13.BottomWrapper = src.createElement("Frame", t14, t15)

    return src.createFragment({
        MatchStatsWrapper = src.createElement("Frame", t12, t13)
    })
end

local v28

local function MatchEndStatsWrapper(p5) -- line: 260
    -- upvalues: DeviceUtil (copy), src (copy), v28 (ref)
    local t16 = {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 101
    }
    local t17 = {}
    local v29 = #t17
    local t18 = {
        Size = UDim2.fromScale(1, 1) - UDim2.fromOffset(0, 110),
        BackgroundTransparency = 1
    }

    t17[v29 + 1] = src.createElement("Frame", t18, {
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.98 or 0.8, 1),
            Position = UDim2.new(0.5, 0, 0.5, DeviceUtil.isSmallScreen() and 35 or 50),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement(v28, {
                store = p5.store,
                WinningTeamId = p5.WinningTeamId,
                PreviousLeaderboardPosition = p5.PreviousLeaderboardPosition,
                NewLeaderboardPosition = p5.NewLeaderboardPosition,
                TrackedStats = p5.TrackedStats,
                DisableAnimation = p5.DisableAnimation
            })
        })
    })

    return src.createElement("ScreenGui", t16, t17)
end

v28 = src2.new(src)(v4)

return {
    MatchEndStatsWrapper = MatchEndStatsWrapper,
    MatchEndStats = v28
}
