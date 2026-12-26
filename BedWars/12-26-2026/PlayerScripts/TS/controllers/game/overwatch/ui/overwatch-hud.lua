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
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local hasSpectatorResource = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").hasSpectatorResource
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ReportTicketResult = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "report", "report").ReportTicketResult
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SpectateMode = RuntimeLib.import(script, script.Parent.Parent.Parent, "spectate", "spectate-controller").SpectateMode
local OverwatchTools = RuntimeLib.import(script, script.Parent, "overwatch-tools").OverwatchTools
local SuspectDetections = RuntimeLib.import(script, script.Parent, "suspect-detections").SuspectDetections

local function v2(p1, p2) -- line: 31
    -- upvalues: Flamework (copy), Button (copy), ColorUtil (copy), Empty (copy), Padding (copy), ScaleComponent (copy), UILayers (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), BedwarsAppIds (copy), hasSpectatorResource (copy), QueueMeta (copy), BedwarsKit (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), default (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy), OverwatchTools (copy), SuspectDetections (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local Resolved = p1.Resolved

    if Resolved == nil then
        Resolved = false
    end

    local v3, v4 = useState(Resolved)
    local SpectateMode2 = p1.SpectateMode

    if SpectateMode2 == nil then
        SpectateMode2 = SpectateMode.PLAYER
    end

    local v5, v6 = useState(SpectateMode2)
    local v7, v8 = useState(nil)
    local v9, v10 = useState(nil)
    local v11 = UDim2.fromOffset(750, 100)
    local SpectatingPlayer, ReportTicket = p1.SpectatingPlayer, p1.ReportTicket
    local v12 = if ReportTicket == nil then ReportTicket else ReportTicket.reported
    local v13 = if v12 ~= nil then v12 elseif SpectatingPlayer == nil then SpectatingPlayer else SpectatingPlayer.UserId

    useEffect(function() -- line: 62
        -- upvalues: v10 (copy), SpectatingPlayer (copy), KnitClient (copy)
        if not SpectatingPlayer then
            return nil
        end

        local function v14() -- line: 66
            -- upvalues: v10 (copy), SpectatingPlayer (copy), KnitClient (copy)
            return v10({
                target = SpectatingPlayer,
                active = KnitClient.Controllers.KitController:getActiveKits(SpectatingPlayer)
            })
        end

        local connection = SpectatingPlayer:GetAttributeChangedSignal("PlayingAsKits"):Connect(v14)

        v10({
            target = SpectatingPlayer,
            active = KnitClient.Controllers.KitController:getActiveKits(SpectatingPlayer)
        })

        return function() -- line: 74
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, { SpectatingPlayer })
    useEffect(function() -- line: 78
        -- upvalues: v8 (copy), v13 (copy), Players (copy), default (copy)
        if v13 == nil then
            return nil
        end

        local v15 = true

        task.spawn(function() -- line: 83
            -- upvalues: v15 (ref), v8 (copy), v13 (copy), Players (copy), default (copy)
            local GetSuspectInfo = default.Client:Get("GetSuspectInfo")
            local v16 = false

            while true do
                if v15 then
                    if v16 and not Players:GetPlayerByUserId(v13) then
                        task.wait(10)
                        continue
                    end

                    local v17, v18 = GetSuspectInfo:CallServerAsync(v13):await()

                    if not v15 then
                        break
                    end

                    if v17 and (not v16 or v18 and Players:GetPlayerByUserId(v13)) then
                        v8({
                            userId = v13,
                            data = v18
                        })
                    end

                    v16 = true
                    task.wait(10)
                    continue
                end

                return
            end

            return nil
        end)

        return function() -- line: 103
            -- upvalues: v15 (ref)
            v15 = false
        end
    end, { v13 })

    if v13 == nil then
        return src.createFragment()
    end

    local v19 = if (if v7 == nil then v7 else v7.userId) == v13 then v7.data else nil
    local v20 = if not v9 or v9.target ~= SpectatingPlayer then {} else v9.active
    local v21 = if (if SpectatingPlayer == nil then SpectatingPlayer else SpectatingPlayer.UserId) == v13 then SpectatingPlayer else nil
    local v22 = v21 and v20[1]
    local v23

    if v22 ~= nil then
        v23 = v22
    else
        local v24 = if v19 == nil then v19 else v19.kit

        v23 = if v24 ~= nil then v24 else BedwarsKit.NONE
    end

    local v25 = if v21 == nil then v21 else v21.DisplayName
    local v26

    if v25 ~= nil then
        v26 = v25
    else
        local v27 = if v19 == nil then v19 else v19.displayName

        v26 = if v27 ~= nil then v27 else "Loading"
    end

    local team

    if v19 ~= nil then
        team = v19.team

        if team ~= nil then
            team = team.name
        end
    else
        team = v19
    end

    if team == nil then
        local Team

        if v21 ~= nil then
            Team = v21.Team

            if Team ~= nil then
                Team = Team.Name
            end
        else
            Team = v21
        end

        team = Team
    end

    local function v28() -- line: 168
        -- upvalues: v4 (copy), v26 (ref), Flamework (copy), ColorUtil (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), BedwarsImageId (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy)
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
            OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 179
                -- upvalues: v4 (copy), v26 (ref), Flamework (copy), ColorUtil (copy), KnitClient (copy), BedwarsImageId (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy)
                KnitClient.Controllers.SpectateController:setSpectateMode(SpectateMode.ALL)
                Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):resolveCurrentTicket(ReportTicketResult.BANNED)
                v4(true)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    image = BedwarsImageId.EASY_GAMES_LOGO,
                    message = "<b>Resolved <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">" .. v26 .. "</font> as <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 34, 34)) .. "\">BANNED</font></b>"
                })
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 188
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local function v29(p3) -- line: 193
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

    local function v30(p4) -- line: 208
        local v32 = math.floor(p4 / 86400)
        local v34 = math.floor(p4 % 86400 / 3600)
        local v36 = math.floor(p4 % 3600 / 60)

        return (if v32 > 0 then tostring(v32) .. "d " else "") .. (if v34 > 0 then tostring(v34) .. "h " else "") .. (if v36 > 0 then tostring(v36) .. "m " else "")
    end

    local t3 = {
        ResetOnSpawn = false,
        DisplayOrder = 1001
    }
    local t4 = {}
    local _ = #t4
    local t5 = {
        Size = v11,
        Position = UDim2.fromScale(0.5, 0.01),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t6 = {
        src.createElement(ScaleComponent, {
            PowerRelationshipPastMaximum = 0.6,
            MaximumSize = Vector2.new(v11.X.Offset * 1.2, v11.Y.Offset * 1.2),
            ScreenPadding = Vector2.new(30, 30)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder"
        })
    }
    local v37 = #t6
    local t7 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.7)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        })
    }
    local _ = #t8
    local t9 = {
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
            Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(v13) .. "&w=150&h=150"
        })
    }
    local v38 = #t10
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
        RichText = true,
        TextSize = 10,
        Size = UDim2.fromScale(1, 0),
        Text = if team == "" or not team then "" else string.upper(team) .. " TEAM",
        Font = Enum.Font.Roboto
    }
    local team2

    if v19 ~= nil then
        team2 = v19.team

        if team2 ~= nil then
            team2 = team2.color
        end
    else
        team2 = v19
    end

    if team2 ~= nil then
        t13.TextColor3 = team2
    else
        local v39 = if v21 == nil then v21 else v21.TeamColor.Color

        t13.TextColor3 = if v39 == nil then ColorUtil.WHITE else v39
    end

    t13.TextXAlignment = "Left"
    t13.BackgroundTransparency = 1
    t13.LayoutOrder = 1
    t12.Tag = src.createElement("TextLabel", t13)
    t12.DisplayName = src.createElement("TextLabel", {
        AutomaticSize = "Y",
        RichText = true,
        TextSize = 14,
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0),
        Text = "<b>" .. v26 .. "</b>",
        Font = Enum.Font.Roboto,
        TextColor3 = ColorUtil.WHITE
    })

    local t14 = {
        AutomaticSize = "Y",
        Size = UDim2.fromScale(1, 0)
    }

    if v21 ~= nil then
        v21 = v21.Name
    end

    local v40

    if v21 ~= nil then
        v40 = v21
    else
        local v41 = if v19 == nil then v19 else v19.username

        v40 = if v41 ~= nil then v41 else ""
    end

    t14.Text = "@" .. v40
    t14.RichText = true
    t14.TextSize = 10
    t14.Font = Enum.Font.Roboto
    t14.TextColor3 = ColorUtil.WHITE
    t14.TextTransparency = 0.3
    t14.TextXAlignment = "Left"
    t14.BackgroundTransparency = 1
    t14.LayoutOrder = 3
    t12.Username = src.createElement("TextLabel", t14)
    t10[v38 + 1] = src.createElement(Empty, t11, t12)
    t8.SuspectInfo = src.createElement("Frame", t9, t10)

    local t15 = {
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.75, 1),
        BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    }
    local t17 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 8,
                Horizontal = 12
            }
        }),
        src.createElement("UIGridLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            FillDirectionMaxCells = ReportTicket and 4 or 3,
            CellSize = UDim2.new(0.33, 0, ReportTicket and 0.25 or 0.3333333333333333, 0),
            CellPadding = UDim2.fromOffset(0, 0)
        })
    }
    local v43 = #t17
    local v44 = ReportTicket and src.createFragment({
        src.createElement(v29, {
            Title = "# Reports",
            Value = tostring(ReportTicket.reports)
        }),
        src.createElement(v29, {
            Title = "# Priority Reports",
            Value = tostring(ReportTicket.priorityReports)
        })
    })

    if v44 then
        t17[v43 + 1] = v44
    end

    local v46 = #t17
    local t20 = {
        Title = "# Punishments"
    }
    local v47 = if v19 == nil then v19 else v19.numPunishments

    if v47 == nil then
        v47 = "-"
    end

    t20.Value = tostring(v47)
    t17[v46 + 1] = src.createElement(v29, t20)
    t17[v46 + 2] = src.createElement(v29, {
        Title = "Kit",
        Value = BedwarsKitMeta[v23].name
    })

    local t21 = {
        Title = "# Wins"
    }
    local v48 = if v19 == nil then v19 else v19.wins

    if v48 == nil then
        v48 = "-"
    end

    t21.Value = tostring(v48)
    t17[v46 + 3] = src.createElement(v29, t21)

    local t22 = {
        Title = "# Matches"
    }
    local v49 = if v19 == nil then v19 else v19.numMatchesPlayed

    if v49 == nil then
        v49 = "-"
    end

    t22.Value = tostring(v49)
    t17[v46 + 4] = src.createElement(v29, t22)

    local t23 = {
        Title = "W/L"
    }
    local v50 = if v19 == nil then v19 else v19.wlRatio

    if v50 == nil then
        v50 = "-"
    end

    t23.Value = tostring(v50)
    t17[v46 + 5] = src.createElement(v29, t23)

    local t24 = {
        Title = "K/D"
    }
    local v51 = if v19 == nil then v19 else v19.kdRatio

    if v51 == nil then
        v51 = "-"
    end

    t24.Value = tostring(v51)
    t17[v46 + 6] = src.createElement(v29, t24)

    local v52 = p1.QueueType and src.createElement(v29, {
        Title = "QueueType",
        Value = QueueMeta[p1.QueueType].title
    })

    if v52 then
        t17[v46 + 7] = v52
    end

    local v53 = #t17
    local v54 = v19 and src.createElement(v29, {
        Title = "BW Age",
        Value = v30(v19.bwAccAge)
    })

    if v54 then
        t17[v53 + 1] = v54
    end

    local v55 = #t17
    local v56 = ReportTicket and src.createFragment({
        src.createElement(v29, {
            Title = "First Reported",
            Value = DateTime.fromUnixTimestampMillis(ReportTicket.firstReported):FormatUniversalTime("lll", "en-us")
        }),
        src.createElement(v29, {
            Title = "Last Reported",
            Value = DateTime.fromUnixTimestampMillis(ReportTicket.lastReported):FormatUniversalTime("lll", "en-us")
        })
    })

    if v56 then
        t17[v55 + 1] = v56
    end

    t8.SuspectStats = src.createElement("Frame", t15, t17)
    t6.TopHudContainer = src.createElement(Empty, t7, t8)

    if v19 ~= nil then
        v19 = v19.detections
    end

    local t25 = {
        Detections = v19,
        LayoutOrder = 2
    }

    t6[v37 + 1] = src.createElement(SuspectDetections, t25)
    t6.ActionButtonsGap = src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.05)
    })

    local v57

    if SpectatingPlayer then
        local t26 = {
            target = SpectatingPlayer
        }
        local v58 = false

        for v59, v60 in v20 do
            if hasSpectatorResource(v60, v59 - 1, v20) then
                v58 = true
                break
            end
        end

        t26.resourceKit = v58
        v57 = src.createElement(OverwatchTools, t26)
    else
        v57 = SpectatingPlayer
    end

    local t27 = {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.3)
    }
    local t28 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.012, 0)
        })
    }
    local v61 = #t28

    if v57 then
        t28[v61 + 1] = v57
    end

    local v62 = #t28

    if ReportTicket then
        if v3 then
            ReportTicket = src.createElement(Button, {
                Text = "<b>NEXT REPORT</b>",
                LayoutOrder = 4,
                Size = UDim2.fromScale(0.3, 1),
                BackgroundColor3 = Color3.fromRGB(8, 224, 33),
                OnClick = function() -- OnClick | line: 590
                    -- upvalues: Flamework (copy), BedwarsImageId (copy)
                    Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):getNextTicket()
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                        message = "<b>Retrieving next report ticket</b>",
                        image = BedwarsImageId.EASY_GAMES_LOGO
                    })
                end
            })
        else
            local createFragment = src.createFragment
            local v63 = src.createElement(Button, {
                Text = "<b>BAN</b>",
                LayoutOrder = 4,
                Size = UDim2.fromScale(0.12, 1),
                BackgroundColor3 = Color3.fromRGB(255, 34, 34),
                OnClick = function() -- OnClick | line: 551
                    -- upvalues: v28 (copy)
                    v28()
                end
            })
            local createElement2 = src.createElement
            local t30 = {
                Text = "<b>SKIP</b>",
                LayoutOrder = 5,
                Size = UDim2.fromScale(0.12, 1),
                BackgroundColor3 = Color3.fromRGB(35, 149, 255)
            }
            local v64 = v26

            function t30.OnClick() -- line: 560
                -- upvalues: v4 (copy), v64 (copy), Flamework (copy), ColorUtil (copy), KnitClient (copy), BedwarsImageId (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy)
                KnitClient.Controllers.SpectateController:setSpectateMode(SpectateMode.ALL)
                Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):resolveCurrentTicket(ReportTicketResult.PENDING)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    image = BedwarsImageId.EASY_GAMES_LOGO,
                    message = "<b><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(35, 149, 255)) .. "\">SKIPPED</font> <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">" .. v64 .. "</font></b>"
                })
                v4(true)
            end

            ReportTicket = createFragment({
                v63,
                createElement2(Button, t30),
                src.createElement(Button, {
                    Text = "<b>INNOCENT</b>",
                    LayoutOrder = 6,
                    Size = UDim2.fromScale(0.15, 1),
                    BackgroundColor3 = Color3.fromRGB(8, 224, 33),
                    OnClick = function() -- OnClick | line: 575
                        -- upvalues: v4 (copy), v64 (copy), Flamework (copy), ColorUtil (copy), KnitClient (copy), BedwarsImageId (copy), ReportTicketResult (copy), Theme (copy), SpectateMode (copy)
                        KnitClient.Controllers.SpectateController:setSpectateMode(SpectateMode.ALL)
                        Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):resolveCurrentTicket(ReportTicketResult.AQUITTED)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                            image = BedwarsImageId.EASY_GAMES_LOGO,
                            message = "<b>Resolved <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">" .. v64 .. "</font> as <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(8, 224, 33)) .. "\">INNOCENT</font></b>"
                        })
                        v4(true)
                    end
                })
            })
        end
    end

    if ReportTicket then
        t28[v62 + 1] = ReportTicket
    end

    local _ = #t28

    t28.SpectateModeToggle = src.createElement("ImageButton", {
        Size = UDim2.fromScale(0.14, 1),
        [src.Event.Activated] = function() -- line: 605
            -- upvalues: v5 (copy), v6 (copy), KnitClient (copy), v1 (copy), SpectateMode (copy)
            local v66 = (v5 + 1) % #v1.keys(SpectateMode)

            KnitClient.Controllers.SpectateController:setSpectateMode(v66)
            v6(v66)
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
    t6.ActionButtons = src.createElement(Empty, t27, t28)
    t4.OverwatchHud = src.createElement(Empty, t5, t6)

    return src.createFragment({
        OverwatchHudGui = src.createElement("ScreenGui", t3, t4)
    })
end

local v67 = src2.new(src)(v2)

return {
    OverwatchHud = src3.connect(function(p5, p6) -- line: 654
        -- upvalues: OfflinePlayerUtil (copy)
        local v68 = p5.Game.spectating and p5.Game.spectatingPlayer
        local t33 = {}

        for v69, v70 in p6 do
            t33[v69] = v70
        end

        t33.QueueType = p5.Game.queueType
        t33.SpectatingPlayer = if v68 then OfflinePlayerUtil.getPlayer(v68) else nil

        return t33
    end)(v67)
}
