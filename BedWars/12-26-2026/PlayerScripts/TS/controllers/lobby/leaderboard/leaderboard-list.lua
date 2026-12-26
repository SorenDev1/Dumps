-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, Empty, StringUtil = out.AutoCanvasScrollingFrame, out.ColorUtil, out.Empty, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-meta")
local getLeaderboardMeta, LEADERBOARD_DISABLED = v1.getLeaderboardMeta, v1.LEADERBOARD_DISABLED
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SectionDivider = RuntimeLib.import(script, script.Parent.Parent, "stats-board", "ui", "section-divider").SectionDivider
local StatRankElement = RuntimeLib.import(script, script.Parent, "ui", "stat-rank-element").StatRankElement
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local crown_icon = images.ui.interaction_prompts.crown_icon

local function v2(p1) -- line: 18
    return (string.gsub(string.reverse((string.gsub(string.reverse(p1), "%d%d%d", "%1,"))), "^,", ""))
end

local function v3(p2, p3) -- line: 21
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), Empty (copy), StringUtil (copy), src (copy), getLeaderboardMeta (copy), LEADERBOARD_DISABLED (copy), Theme (copy), SectionDivider (copy), StatRankElement (copy), images (copy), crown_icon (copy)
    local _ = p3.useState
    local v4 = getLeaderboardMeta(p2.LeaderboardType)

    local function v5() -- line: 25
        -- upvalues: src (copy), SectionDivider (copy)
        return src.createFragment({
            TopThreeDivider = src.createElement("Frame", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, 48),
                Size = UDim2.new(1, 0, 0, 4)
            }, { src.createElement(SectionDivider) })
        })
    end

    local t1 = {}
    local t2 = {
        ScrollingDirection = Enum.ScrollingDirection.Y
    }

    for v6, v7 in p2.FrameProps do
        t2[v6] = v7
    end

    t1.ScrollingFrameProps = t2

    local t3 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 16),
            PaddingTop = UDim.new(0, 18)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v8 = #t3
    local v9 = LEADERBOARD_DISABLED == true and src.createFragment({
        LeaderboardElementContainer = src.createElement(Empty, {
            Size = UDim2.new(0.98, 0, 0, 38)
        }, {
            LeaderboardElementBody = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundColor3 = ColorUtil.hexColor(7567033)
            }, {
                UserLeaderBoardDataContainer = src.createElement(Empty, {
                    Size = UDim2.fromScale(1, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 10)
                    }),
                    src.createElement("UIPadding", {
                        PaddingLeft = UDim.new(0, 10),
                        PaddingRight = UDim.new(0, 10)
                    }),
                    DisabledContainer = src.createElement(Empty, {
                        Size = UDim2.new(0.6, 0, 1, 0)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 10)
                        }),
                        DisabledIcon = src.createElement("ImageLabel", {
                            LayoutOrder = 2,
                            Size = UDim2.fromOffset(24, 24),
                            BackgroundColor3 = Color3.new(0.95, 0.95, 0.95),
                            Image = images.locker.emotes.vulcan_error_image
                        }, {
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(1, 0)
                            })
                        }),
                        DisabledText = src.createElement("TextLabel", {
                            Text = "<b><font color=\"rgb(185, 188, 255)\"></font></b>Leaderboard Temporarily Hidden",
                            RichText = true,
                            BackgroundTransparency = 1,
                            TextScaled = true,
                            AutoLocalize = false,
                            LayoutOrder = 3,
                            Font = Enum.Font.RobotoMono,
                            Size = UDim2.new(1, -60, 0, 18),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextColor3 = Color3.fromRGB(255, 255, 255)
                        })
                    })
                })
            })
        })
    })

    if v9 then
        t3[v8 + 1] = v9
    end

    local v10 = #t3
    local users = p2.LeaderboardData.users

    local function v11(p4, p5) -- line: 123
        -- upvalues: v4 (copy), v5 (copy), ColorUtil (copy), Empty (copy), StringUtil (copy), src (copy), Theme (copy), StatRankElement (copy), crown_icon (copy)
        local v13 = tostring(if p4.statRank then p4.statRank.rankStatValue else p4.statValue)
        local v14 = v4

        if v4 ~= nil then
            v14 = v4.statsType
        end

        if v14 == "time" then
            v13 = StringUtil.formatCountdownTime(p4.statValue)
        end

        local t13 = {
            Size = UDim2.new(0.98, 0, 0, 38),
            LayoutOrder = p5
        }
        local t14 = {}
        local v15 = #t14
        local t15 = {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = ColorUtil.hexColor(7567033)
        }
        local t16 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            })
        }
        local v16 = #t16
        local v17 = if p5 < 3 then src.createFragment({
            CrownIcon = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Rotation = -25,
                Position = UDim2.fromOffset(-10, -12),
                Size = UDim2.fromOffset(26, 20.8),
                Image = crown_icon,
                ImageColor3 = if p5 == 0 then Color3.fromRGB(255, 192, 79) elseif p5 == 1 then Color3.fromRGB(229, 206, 172) else Color3.fromRGB(255, 142, 80)
            })
        }) else nil

        if v17 then
            t16[v16 + 1] = v17
        end

        local _ = #t16
        local t19 = {
            Size = UDim2.fromScale(1, 1)
        }
        local t20 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            PlayerContainer = src.createElement(Empty, {
                Size = UDim2.new(0.6, 0, 1, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10)
                }),
                LeaderboardRank = src.createElement("TextLabel", {
                    AutomaticSize = "XY",
                    BackgroundTransparency = 1,
                    TextSize = 18,
                    LayoutOrder = 1,
                    Text = tostring(p5 + 1),
                    FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = Theme.textPrimary
                }),
                PlayerAvatar = src.createElement("ImageLabel", {
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(24, 24),
                    BackgroundColor3 = Color3.new(0.95, 0.95, 0.95),
                    Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p4.userId) .. "&w=60&h=60"
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    })
                }),
                PlayerUsername = src.createElement("TextLabel", {
                    RichText = true,
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    AutoLocalize = false,
                    LayoutOrder = 3,
                    Text = "<b><font color=\"rgb(185, 188, 255)\">@</font></b>" .. p4.username,
                    Font = Enum.Font.RobotoMono,
                    Size = UDim2.new(1, -60, 0, 18),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                })
            })
        }
        local _ = #t20
        local t25 = {
            Size = UDim2.new(0.4, -10, 1, 0)
        }
        local t26 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            })
        }
        local v19 = #t26
        local v20 = p4.statRank and src.createElement(StatRankElement, {
            LayoutOrder = 1,
            StatRank = p4.statRank
        })

        if v20 then
            t26[v19 + 1] = v20
        end

        local _ = #t26
        local v21 = string.gsub(string.reverse((string.gsub(string.reverse(v13), "%d%d%d", "%1,"))), "^,", "")
        local v22 = v4

        if v4 ~= nil then
            v22 = v4.metric
        end

        local t27 = {
            Text = v21 .. " " .. tostring(v22),
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextColor3 = Theme.textPrimary,
            LayoutOrder = 2
        }

        t26.StatValue = src.createElement("TextLabel", t27)
        t20.StatValuesContainer = src.createElement(Empty, t25, t26)
        t16.UserLeaderBoardDataContainer = src.createElement(Empty, t19, t20)
        t14.LeaderboardElementBody = src.createElement("Frame", t15, t16)

        local v23 = if p5 + 1 == 3 then src.createElement(v5) else nil

        if v23 then
            t14[v15 + 1] = v23
        end

        return src.createFragment({
            LeaderboardElementContainer = src.createElement(Empty, t13, t14)
        })
    end

    local v25 = table.create(#users)

    for v26, v27 in users do
        v25[v26] = v11(v27, v26 - 1, users)
    end

    for v28, v29 in v25 do
        t3[v10 + v28] = v29
    end

    return src.createElement(AutoCanvasScrollingFrame, t1, t3)
end

return {
    LeaderboardList = src2.new(src)(v3)
}
