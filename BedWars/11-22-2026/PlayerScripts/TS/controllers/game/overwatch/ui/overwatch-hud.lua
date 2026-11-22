-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Empty, Padding = out.Button, out.ColorUtil, out.Empty, out.Padding
local ScaleComponent, UILayers = out.ScaleComponent, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ReportTicketResult = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "report", "report").ReportTicketResult
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SpectateMode = RuntimeLib.import(script, script.Parent.Parent.Parent, "spectate", "spectate-controller").SpectateMode

local function v2(p1, p2) -- line: 24
    -- upvalues: Flamework (copy), Button (copy), ColorUtil (copy), Empty (copy), Padding (copy), ScaleComponent (copy), UILayers (copy), KnitClient (copy), v1 (copy), src (copy), BedwarsAppIds (copy), QueueMeta (copy), BedwarsKit (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy)
    local useState = p2.useState
    local v3, v4 = useState(false)
    local v5, v6 = useState(SpectateMode.PLAYER)
    local v7 = UDim2.fromOffset(750, 100)
    local NONE = BedwarsKit.NONE
    local SuspectInfo = p1.SuspectInfo

    if SuspectInfo ~= nil then
        SuspectInfo = SuspectInfo.kit
    end

    if SuspectInfo then
        local SuspectInfo = p1.SuspectInfo

        if SuspectInfo ~= nil then
            SuspectInfo = SuspectInfo.kit
        end

        NONE = SuspectInfo
    end

    local function v8() -- line: 41
        -- upvalues: p1 (copy), v4 (copy), Flamework (copy), ColorUtil (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), BedwarsImageId (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Ban Player?",
            Body = "Are you sure you want to permanantly ban this player?",
            PrimaryBtnProps = {
                Text = "BAN",
                BackgroundColor3 = Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "CANCEL"
            },
            OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 52
                -- upvalues: p1 (copy), v4 (copy), Flamework (copy), ColorUtil (copy), KnitClient (copy), BedwarsImageId (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy)
                KnitClient.Controllers.SpectateController:setSpectateMode(SpectateMode.ALL)
                Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):resolveCurrentTicket(ReportTicketResult.BANNED)
                v4(true)

                local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
                local t1 = {
                    image = BedwarsImageId.EASY_GAMES_LOGO
                }
                local v10 = ColorUtil.richTextColor(Theme.mcAqua)
                local SuspectInfo = p1.SuspectInfo

                if SuspectInfo ~= nil then
                    SuspectInfo = SuspectInfo.displayName
                end

                t1.message = "<b>Resolved <font color=\"" .. v10 .. "\">" .. tostring(SuspectInfo) .. "</font> as <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 34, 34)) .. "\">BANNED</font></b>"
                v9:sendInfoNotification(t1)
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 69
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local function v11(p3) -- line: 74
        -- upvalues: ColorUtil (copy), src (copy)
        local Title, Value = p3.Title, p3.Value

        return src.createFragment({
            SuspectInfo = src.createElement("TextLabel", {
                RichText = true,
                TextSize = 12,
                TextXAlignment = "Left",
                BackgroundTransparency = 1,
                Text = "<b>" .. Title .. ":</b> <font transparency=\".3\">" .. Value .. "</font>",
                Font = Enum.Font.Roboto,
                TextColor3 = ColorUtil.WHITE
            })
        })
    end

    local function v12(p4) -- line: 89
        local v14 = math.floor(p4 / 86400)
        local v16 = math.floor(p4 % 86400 / 3600)
        local v18 = math.floor(p4 % 3600 / 60)

        return (if v14 > 0 then tostring(v14) .. "d " else "") .. (if v16 > 0 then tostring(v16) .. "h " else "") .. (if v18 > 0 then tostring(v18) .. "m " else "")
    end

    local t2 = {
        ResetOnSpawn = false,
        DisplayOrder = 1001
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        Size = v7,
        Position = UDim2.fromScale(0.5, 0.01),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t5 = {
        src.createElement(ScaleComponent, {
            PowerRelationshipPastMaximum = 0.6,
            MaximumSize = Vector2.new(v7.X.Offset * 1.2, v7.Y.Offset * 1.2),
            ScreenPadding = Vector2.new(30, 30)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local _ = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 0.7)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        })
    }
    local _ = #t7
    local t8 = {
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.25, 1),
        BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p1.ReportTicket.reported) .. "&w=150&h=150"
        })
    }
    local v20 = #t10
    local t11 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.2, 1)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder"
        })
    }
    local _ = #t12
    local t13 = {
        AutomaticSize = "Y",
        Size = UDim2.fromScale(1, 0)
    }
    local SuspectInfo2 = p1.SuspectInfo

    if SuspectInfo2 ~= nil then
        SuspectInfo2 = SuspectInfo2.team

        if SuspectInfo2 ~= nil then
            SuspectInfo2 = string.upper(SuspectInfo2.name)
        end
    end

    t13.Text = tostring(SuspectInfo2) .. " TEAM"
    t13.RichText = true
    t13.TextSize = 10
    t13.Font = Enum.Font.Roboto

    local SuspectInfo3 = p1.SuspectInfo

    if SuspectInfo3 ~= nil then
        SuspectInfo3 = SuspectInfo3.team

        if SuspectInfo3 ~= nil then
            SuspectInfo3 = SuspectInfo3.color
        end
    end

    t13.TextColor3 = SuspectInfo3
    t13.TextXAlignment = "Left"
    t13.BackgroundTransparency = 1
    t13.LayoutOrder = 1
    t12.Tag = src.createElement("TextLabel", t13)

    local t14 = {
        AutomaticSize = "Y",
        Size = UDim2.fromScale(1, 0)
    }
    local SuspectInfo4 = p1.SuspectInfo

    if SuspectInfo4 ~= nil then
        SuspectInfo4 = SuspectInfo4.displayName
    end

    t14.Text = "<b>" .. tostring(SuspectInfo4) .. "</b>"
    t14.RichText = true
    t14.TextSize = 14
    t14.Font = Enum.Font.Roboto
    t14.TextColor3 = ColorUtil.WHITE
    t14.TextXAlignment = "Left"
    t14.BackgroundTransparency = 1
    t14.LayoutOrder = 2
    t12.DisplayName = src.createElement("TextLabel", t14)

    local t15 = {
        AutomaticSize = "Y",
        Size = UDim2.fromScale(1, 0)
    }
    local SuspectInfo5 = p1.SuspectInfo

    if SuspectInfo5 ~= nil then
        SuspectInfo5 = SuspectInfo5.username
    end

    t15.Text = "@" .. tostring(SuspectInfo5)
    t15.RichText = true
    t15.TextSize = 10
    t15.Font = Enum.Font.Roboto
    t15.TextColor3 = ColorUtil.WHITE
    t15.TextTransparency = 0.3
    t15.TextXAlignment = "Left"
    t15.BackgroundTransparency = 1
    t15.LayoutOrder = 3
    t12.Username = src.createElement("TextLabel", t15)
    t10[v20 + 1] = src.createElement(Empty, t11, t12)
    t7.SuspectInfo = src.createElement("Frame", t8, t10)

    local t16 = {
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.75, 1),
        BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    }
    local t19 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 8,
                Horizontal = 12
            }
        }),
        src.createElement("UIGridLayout", {
            FillDirection = "Vertical",
            FillDirectionMaxCells = 4,
            VerticalAlignment = "Center",
            CellSize = UDim2.new(0.33, 0, 0.25, 0),
            CellPadding = UDim2.fromOffset(0, 0)
        }),
        src.createElement(v11, {
            Title = "# Reports",
            Value = tostring(p1.ReportTicket.reports)
        }),
        src.createElement(v11, {
            Title = "# Priority Reports",
            Value = tostring(p1.ReportTicket.priorityReports)
        })
    }
    local v24 = #t19
    local t20 = {
        Title = "# Punishments"
    }
    local SuspectInfo6 = p1.SuspectInfo

    if SuspectInfo6 ~= nil then
        SuspectInfo6 = SuspectInfo6.numPunishments
    end

    if SuspectInfo6 == nil then
        SuspectInfo6 = 0
    end

    t20.Value = tostring(SuspectInfo6)
    t19[v24 + 1] = src.createElement(v11, t20)
    t19[v24 + 2] = src.createElement(v11, {
        Title = "Kit",
        Value = BedwarsKitMeta[NONE].name
    })

    local t21 = {
        Title = "# Wins"
    }
    local SuspectInfo7 = p1.SuspectInfo

    if SuspectInfo7 ~= nil then
        SuspectInfo7 = SuspectInfo7.wins
    end

    t21.Value = tostring(SuspectInfo7)
    t19[v24 + 3] = src.createElement(v11, t21)

    local t22 = {
        Title = "# Matches"
    }
    local SuspectInfo8 = p1.SuspectInfo

    if SuspectInfo8 ~= nil then
        SuspectInfo8 = SuspectInfo8.numMatchesPlayed
    end

    t22.Value = tostring(SuspectInfo8)
    t19[v24 + 4] = src.createElement(v11, t22)

    local t23 = {
        Title = "W/L"
    }
    local SuspectInfo9 = p1.SuspectInfo

    if SuspectInfo9 ~= nil then
        SuspectInfo9 = SuspectInfo9.wlRatio
    end

    t23.Value = tostring(SuspectInfo9)
    t19[v24 + 5] = src.createElement(v11, t23)

    local t24 = {
        Title = "K/D"
    }
    local SuspectInfo10 = p1.SuspectInfo

    if SuspectInfo10 ~= nil then
        SuspectInfo10 = SuspectInfo10.kdRatio
    end

    t24.Value = tostring(SuspectInfo10)
    t19[v24 + 6] = src.createElement(v11, t24)

    local v25 = p1.QueueType and src.createElement(v11, {
        Title = "QueueType",
        Value = QueueMeta[p1.QueueType].title
    })

    if v25 then
        t19[v24 + 7] = v25
    end

    local v26 = #t19
    local v27 = p1.SuspectInfo and src.createElement(v11, {
        Title = "BW Age",
        Value = v12(p1.SuspectInfo.bwAccAge)
    })

    if v27 then
        t19[v26 + 1] = v27
    end

    local v28 = #t19

    t19[v28 + 1] = src.createElement(v11, {
        Title = "First Reported",
        Value = DateTime.fromUnixTimestampMillis(p1.ReportTicket.firstReported):FormatUniversalTime("lll", "en-us")
    })
    t19[v28 + 2] = src.createElement(v11, {
        Title = "Last Reported",
        Value = DateTime.fromUnixTimestampMillis(p1.ReportTicket.lastReported):FormatUniversalTime("lll", "en-us")
    })
    t7.SuspectStats = src.createElement("Frame", t16, t19)
    t5.TopHudContainer = src.createElement(Empty, t6, t7)
    t5.ActionButtons = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.3)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.03, 0)
        }),
        if v3 then src.createElement(Button, {
            Text = "<b>NEXT REPORT</b>",
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.3, 1),
            BackgroundColor3 = Color3.fromRGB(8, 224, 33),
            OnClick = function() -- OnClick | line: 414
                -- upvalues: Flamework (copy), BedwarsImageId (copy)
                Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):getNextTicket()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "<b>Retrieving next report ticket</b>",
                    image = BedwarsImageId.EASY_GAMES_LOGO
                })
            end
        }) else src.createFragment({
            src.createElement(Button, {
                Text = "<b>BAN</b>",
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.25, 1),
                BackgroundColor3 = Color3.fromRGB(255, 34, 34),
                OnClick = function() -- OnClick | line: 358
                    -- upvalues: v8 (copy)
                    v8()
                end
            }),
            src.createElement(Button, {
                Text = "<b>SKIP</b>",
                LayoutOrder = 3,
                Size = UDim2.fromScale(0.25, 1),
                BackgroundColor3 = Color3.fromRGB(35, 149, 255),
                OnClick = function() -- OnClick | line: 367
                    -- upvalues: p1 (copy), v4 (copy), Flamework (copy), ColorUtil (copy), KnitClient (copy), BedwarsImageId (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy)
                    KnitClient.Controllers.SpectateController:setSpectateMode(SpectateMode.ALL)
                    Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):resolveCurrentTicket(ReportTicketResult.PENDING)

                    local v32 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
                    local t29 = {
                        image = BedwarsImageId.EASY_GAMES_LOGO
                    }
                    local v33 = ColorUtil.richTextColor(Color3.fromRGB(35, 149, 255))
                    local v34 = ColorUtil.richTextColor(Theme.mcAqua)
                    local SuspectInfo = p1.SuspectInfo

                    if SuspectInfo ~= nil then
                        SuspectInfo = SuspectInfo.displayName
                    end

                    t29.message = "<b><font color=\"" .. v33 .. "\">SKIPPED</font> <font color=\"" .. v34 .. "\">" .. tostring(SuspectInfo) .. "</font></b>"
                    v32:sendInfoNotification(t29)
                    v4(true)
                end
            }),
            src.createElement(Button, {
                Text = "<b>INNOCENT</b>",
                LayoutOrder = 4,
                Size = UDim2.fromScale(0.25, 1),
                BackgroundColor3 = Color3.fromRGB(8, 224, 33),
                OnClick = function() -- OnClick | line: 391
                    -- upvalues: p1 (copy), v4 (copy), Flamework (copy), ColorUtil (copy), KnitClient (copy), BedwarsImageId (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy)
                    KnitClient.Controllers.SpectateController:setSpectateMode(SpectateMode.ALL)
                    Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):resolveCurrentTicket(ReportTicketResult.AQUITTED)

                    local v36 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
                    local t31 = {
                        image = BedwarsImageId.EASY_GAMES_LOGO
                    }
                    local v37 = ColorUtil.richTextColor(Theme.mcAqua)
                    local SuspectInfo = p1.SuspectInfo

                    if SuspectInfo ~= nil then
                        SuspectInfo = SuspectInfo.displayName
                    end

                    t31.message = "<b>Resolved <font color=\"" .. v37 .. "\">" .. tostring(SuspectInfo) .. "</font> as <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(8, 224, 33)) .. "\">INNOCENT</font></b>"
                    v36:sendInfoNotification(t31)
                    v4(true)
                end
            })
        }),
        SpectateModeToggle = src.createElement("ImageButton", {
            Size = UDim2.fromScale(0.1, 1),
            [src.Event.Activated] = function() -- line: 425
                -- upvalues: v5 (copy), v6 (copy), KnitClient (copy), v1 (copy), SpectateMode (copy)
                local v38 = (v5 + 1) % #v1.keys(SpectateMode)

                KnitClient.Controllers.SpectateController:setSpectateMode(v38)
                v6(v38)
            end,
            BackgroundColor3 = Theme.mcGold,
            BorderSizePixel = 0,
            LayoutOrder = 1
        }, {
            src.createElement(Padding, {
                Padding = {
                    Horizontal = 10,
                    Vertical = 6
                }
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                Padding = UDim.new(0, 4)
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.8),
                Image = BedwarsImageId.EYE_REGULAR
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "X",
                RichText = true,
                TextScaled = true,
                Font = "Roboto",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0, 0.8),
                Text = "<b>" .. SpectateMode[v5] .. "</b>",
                TextColor3 = ColorUtil.WHITE
            })
        })
    })
    t3.OverwatchHud = src.createElement(Empty, t4, t5)

    return src.createFragment({
        OverwatchHudGui = src.createElement("ScreenGui", t2, t3)
    })
end

local v39 = src2.new(src)(v2)

return {
    OverwatchHud = src3.connect(function(p5, p6) -- line: 474
        local t33 = {}

        for v40, v41 in p6 do
            t33[v40] = v41
        end

        t33.QueueType = p5.Game.queueType

        return t33
    end)(v39)
}
