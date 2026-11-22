-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local Logger = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").Logger
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MapDataUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-data-util").MapDataUtil
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchOutcome = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "performance", "match-outcome").MatchOutcome
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local LabelledText = RuntimeLib.import(script, script.Parent.Parent.Parent, "labelled-text", "labelled-text").LabelledText

local function v1(p1, p2) -- line: 21
    -- upvalues: Empty (copy), ColorUtil (copy), Logger (copy), src (copy), MapDataUtil (copy), getQueueMeta (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), MatchOutcome (copy), Theme (copy), LabelledText (copy)
    local _ = p2.useState
    local v2

    for v3, v4 in p1.match.players do
        local _ = v3 - 1

        if v4.playerInfo.userId == p1.userId == true then
            v2 = v4
            break
        end

        v2 = nil
    end

    local v5 = if v2 == nil then v2 else v2.generic.matchOutcome
    local v6 = ColorUtil.hexColor(5832693)
    local CIRCLE_HOLLOW = BedwarsImageId.CIRCLE_HOLLOW
    local v7 = "TIE"

    if v5 then
        if v5 == MatchOutcome.WIN then
            CIRCLE_HOLLOW = BedwarsImageId.TROPHY_SOLID
            v7 = "VICTORY"
            v6 = ColorUtil.hexColor(16772696)
        else
            if v5 == MatchOutcome.LOSS then
                CIRCLE_HOLLOW = BedwarsImageId.STAT_UPGRADE_DESTRUCTION
                v7 = "DEFEAT"
            else
                CIRCLE_HOLLOW = BedwarsImageId.QUESTION_MARK_SOLID
                v7 = "PENDING"
            end

            v6 = ColorUtil.hexColor(14408667)
        end
    end

    if p1.match.matchCancelled then
        v7 = "Cancelled"
        v6 = ColorUtil.hexColor(5832693)
        CIRCLE_HOLLOW = BedwarsImageId.CIRCLE_HOLLOW
    end

    local v8 = DateTime.fromUnixTimestamp(p1.match.matchStartTime):FormatLocalTime("llll", "en-us")
    local matchDuration = p1.match.matchDuration
    local v10 = math.floor(matchDuration / 60)
    local v12 = math.floor(matchDuration - v10 * 60)
    local v13 = tostring(v10) .. "m " .. tostring(v12) .. "s"
    local v14 = not p1.match

    if not v14 then
        local mapId = p1.match.mapId

        if mapId == "" then
            mapId = false
        end

        v14 = not mapId
    end

    if v14 then
        Logger:default():Info("[MATCH HISTORY] {matchId}", p1.match.matchId)

        return src.createFragment()
    end

    local title = getQueueMeta(p1.match.queueType).title
    local v15 = MapDataUtil.getMapDisplayName(p1.match.mapId)
    local v16 = MapDataUtil.getMapImage(p1.match.mapId)
    local v17 = if v2 == nil then v2 else v2.bedwars.kit

    if v17 == nil then
        v17 = BedwarsKit.NONE
    end

    local renderImage = getBedwarsKitMeta(v17).renderImage
    local teams = p1.match.teams

    local function v18(p3) -- line: 99
        -- upvalues: p1 (copy)
        local v19 = false

        for _, v20 in p3.members do
            if v20.userId == p1.userId then
                v19 = true
            end
        end

        return v19
    end

    local v21

    for v22, v23 in teams do
        if v18(v23, v22 - 1, teams) == true then
            v21 = v23
            break
        end
    end

    local v24 = if v21 == nil then v21 else v21.name

    if v24 == nil then
        v24 = "N/A"
    end

    local v25 = if v21 == nil then v21 else v21.colorHex
    local v26 = if v25 == "" or not v25 then ColorUtil.WHITE else Color3.fromHex(v21.colorHex)

    if v2 ~= nil then
        v2 = v2.ranked

        if v2 ~= nil then
            v2 = v2.rpDelta
        end
    end

    local t1 = {
        Size = UDim2.new(1, 0, 0, 70),
        BorderSizePixel = 0,
        BackgroundColor3 = ColorUtil.WHITE,
        BackgroundTransparency = 0,
        LayoutOrder = p1.LayoutOrder,
        [src.Event.Activated] = function() -- line: 151
            -- upvalues: p1 (copy)
            p1.onClick()
        end
    }
    local t3 = {
        src.createElement("ImageLabel", {
            ImageTransparency = 0,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.73, 1),
            Image = v16,
            ScaleType = Enum.ScaleType.Crop,
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIGradient", {
                Rotation = 0,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.26, 0.55),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        }),
        src.createElement("UIGradient", {
            Rotation = 0,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, if v5 == MatchOutcome.WIN then ColorUtil.darken(Theme.backgroundSuccess, 0.6) else ColorUtil.darken(Theme.backgroundTertiaryCard, 1)),
                ColorSequenceKeypoint.new(0.26, if v5 == MatchOutcome.WIN then ColorUtil.darken(Theme.backgroundSuccess, 0.4) else ColorUtil.darken(Theme.backgroundTertiaryCard, 1)),
                ColorSequenceKeypoint.new(1, Theme.backgroundTertiaryCard)
            })
        })
    }
    local _ = #t3
    local t4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        Results = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.14, 1)
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ImageTransparency = 0.6,
                Size = UDim2.fromScale(0.85, 0.85),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = CIRCLE_HOLLOW,
                ImageColor3 = v6
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                TextSize = 20,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.85, 0.85),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Text = v7,
                TextColor3 = v6,
                Font = Enum.Font.LuckiestGuy
            })
        }),
        KitUsed = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.12, 1)
        }, {
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Size = UDim2.fromScale(0.95, 0.8),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }, {
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ImageTransparency = 0,
                    Size = UDim2.fromScale(1.5, 1.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.7),
                    ScaleType = Enum.ScaleType.Fit,
                    Image = renderImage
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            })
        })
    }
    local _ = #t5
    local t6 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.27, 1),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t7 = {
        src.createElement("UIGradient", {
            Rotation = 0,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Theme.backgroundTertiary),
                ColorSequenceKeypoint.new(1, Theme.backgroundTertiary)
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.9, 0.5),
                NumberSequenceKeypoint.new(1, 0.5)
            })
        })
    }
    local v28 = #t7
    local t8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 0.9),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            Padding = UDim.new(0, 8)
        }),
        StartTime = src.createElement("TextLabel", {
            LayoutOrder = 0,
            TextSize = 15,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.2),
            Text = v8,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
            TextXAlignment = Enum.TextXAlignment.Right
        })
    }
    local v29 = #t9
    local t10 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.2)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            Padding = UDim.new(0, 8)
        })
    }
    local _ = #t11
    local t12 = {
        FrameProps = {
            Size = UDim2.fromScale(0.4, 1)
        },
        Image = BedwarsImageId.SERVER_ICON
    }
    local serverRegion = p1.match.serverRegion

    if serverRegion ~= nil then
        serverRegion = serverRegion.countryCode
    end

    local v30 = tostring(serverRegion) .. "-"
    local serverRegion2 = p1.match.serverRegion

    if serverRegion2 ~= nil then
        serverRegion2 = serverRegion2.region
    end

    t12.Text = v30 .. tostring(serverRegion2)
    t12.TextProps = {
        TextSize = 20,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
        TextXAlignment = Enum.TextXAlignment.Right
    }
    t12.ListLayoutProps = {
        HorizontalAlignment = Enum.HorizontalAlignment.Right
    }
    t12.LayoutOrder = 1
    t12.ImageLeft = true
    t12.TextScale = 1.2
    t12.Padding = UDim.new(0, 5)
    t11.Region = src.createElement(LabelledText, t12)
    t11.Duration = src.createElement(LabelledText, {
        LayoutOrder = 1,
        ImageLeft = true,
        TextScale = 1.2,
        FrameProps = {
            Size = UDim2.fromScale(0.4, 1)
        },
        Image = BedwarsImageId.HUD_TIMER_ICON,
        Text = v13,
        TextProps = {
            TextSize = 20,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
            TextXAlignment = Enum.TextXAlignment.Right
        },
        ListLayoutProps = {
            HorizontalAlignment = Enum.HorizontalAlignment.Right
        },
        Padding = UDim.new(0, 5)
    })
    t9[v29 + 1] = src.createElement(Empty, t10, t11)
    t7[v28 + 1] = src.createElement("Frame", t8, t9)
    t5.TimeInfo = src.createElement("Frame", t6, t7)
    t5.QueueInfo = src.createElement("Frame", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.25, 1)
    }, {
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.95, 0.95),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                Padding = UDim.new(0, 8)
            }),
            QueueType = src.createElement("TextLabel", {
                LayoutOrder = 0,
                TextSize = 16,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.2),
                Text = title,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }),
            Map = src.createElement("TextLabel", {
                LayoutOrder = 1,
                TextSize = 16,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.2),
                Text = v15,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
            })
        })
    })

    local t16 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.22, 1)
    }
    local t17 = {}
    local v31 = #t17
    local t18 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.95, 0.95),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t19 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8)
        }),
        TeamName = src.createElement("TextLabel", {
            LayoutOrder = 0,
            TextSize = 16,
            BackgroundTransparency = 1,
            RichText = true,
            Size = UDim2.fromScale(1, 0.2),
            Text = "Team: <font color=\"" .. ColorUtil.richTextColor(v26) .. "\">" .. v24 .. "</font>",
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local v32 = #t19
    local v33 = v2 ~= nil and src.createFragment({
        RankDelta = src.createElement(LabelledText, {
            LayoutOrder = 1,
            ImageLeft = true,
            FrameProps = {
                Size = UDim2.fromScale(1, 0.2)
            },
            Text = "<b>" .. (if v2 >= 0 then "+" else "-") .. tostring((math.abs(v2))) .. "</b>",
            TextProps = {
                RichText = true,
                TextSize = 16,
                TextColor3 = ColorUtil.WHITE
            },
            Image = if v2 >= 0 then BedwarsImageId.CARET_UP else BedwarsImageId.CARET_DOWN,
            ImageProps = {
                ImageColor3 = if v2 >= 0 then Theme.backgroundSuccess else Theme.backgroundError
            },
            Padding = UDim.new(0, 5)
        })
    })

    if v33 then
        t19[v32 + 1] = v33
    end

    t17[v31 + 1] = src.createElement("Frame", t18, t19)
    t5.GameInfo = src.createElement("Frame", t16, t17)
    t3.MatchInfo = src.createElement("Frame", t4, t5)

    return src.createFragment({
        MatchHistoryEntryCard = src.createElement("ImageButton", t1, t3)
    })
end

return {
    MatchHistoryEntryCard = src2.new(src)(v1)
}
