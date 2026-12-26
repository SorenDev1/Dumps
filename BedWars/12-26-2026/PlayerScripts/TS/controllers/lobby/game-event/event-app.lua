-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ButtonComponent, ColorUtil, Countdown = out.AutoSizedText, out.ButtonComponent, out.ColorUtil, out.Countdown
local DarkBackground, Empty, Padding, ScaleComponent = out.DarkBackground, out.Empty, out.Padding, out.ScaleComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local GameReset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game-reset", "game-reset").GameReset
local GlobalTeamEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-event-meta").GlobalTeamEvents
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EventCheckinPage = RuntimeLib.import(script, script.Parent, "event-checkin", "ui", "event-checkin-page").EventCheckinPage
local Summer2025EventInfoPage = RuntimeLib.import(script, script.Parent, "event-info-page", "summer-2025-event-info-page").Summer2025EventInfoPage
local EventMissions = RuntimeLib.import(script, script.Parent, "event-missions", "ui", "event-missions").EventMissions
local EventAppNavbar = RuntimeLib.import(script, script.Parent, "event-navbar", "event-app-navbar").EventAppNavbar
local EventShop = RuntimeLib.import(script, script.Parent, "event-shop", "ui", "event-shop").EventShop
local EventTeams = RuntimeLib.import(script, script.Parent, "event-teams", "ui", "event-teams").EventTeams
local GlobalTeamEventRewardsGUI = RuntimeLib.import(script, script.Parent, "event-teams", "ui", "global-team-event-rewards-gui").GlobalTeamEventRewardsGUI
local CornucopiaCommunityPage = RuntimeLib.import(script, script.Parent, "events", "thanksgiving-2026", "ui", "cornucopia-community-page").CornucopiaCommunityPage
local CornucopiaMilestonesPage = RuntimeLib.import(script, script.Parent, "events", "thanksgiving-2026", "ui", "cornucopia-milestones-page").CornucopiaMilestonesPage
local GlobalTeamTimedGoalsGUI = RuntimeLib.import(script, script.Parent, "event-teams", "ui", "timed-goal", "global-team-event-timed-goals-gui").GlobalTeamTimedGoalsGUI

local function v2(p1, p2) -- line: 33
    -- upvalues: AutoSizedText (copy), ButtonComponent (copy), ColorUtil (copy), Countdown (copy), DarkBackground (copy), Empty (copy), Padding (copy), ScaleComponent (copy), KnitClient (copy), v1 (copy), src (copy), ClientStore (copy), EventMeta (copy), EventType (copy), GameReset (copy), GlobalTeamEvents (copy), Theme (copy), EventCheckinPage (copy), Summer2025EventInfoPage (copy), EventMissions (copy), EventAppNavbar (copy), EventShop (copy), EventTeams (copy), GlobalTeamEventRewardsGUI (copy), CornucopiaCommunityPage (copy), CornucopiaMilestonesPage (copy), GlobalTeamTimedGoalsGUI (copy)
    local useState = p2.useState
    local v3 = EventMeta[p1.event]
    local v4 = p1.eventDataProfile.events[p1.event]
    local v5 = os.time() > v3.endDate
    local v6 = #v3.shops ~= 0
    local customPagesConfig = v3.customPagesConfig

    if customPagesConfig ~= nil then
        customPagesConfig = customPagesConfig.infoPage
    end

    local customPagesConfig2 = v3.customPagesConfig

    if customPagesConfig2 ~= nil then
        customPagesConfig2 = customPagesConfig2.setTeamPage
    end

    local v7 = #v3.missionGenerators ~= 0
    local v8

    if v3.globalTeamEventKey ~= nil then
        local v9 = ClientStore:getState().Event.profileData.events[p1.event]

        if v9 ~= nil then
            v9 = v9.globalTeamKey
        end

        v8 = v9
    end

    local v10, v11 = useState(function() -- line: 60
        -- upvalues: p1 (copy), v3 (copy), v6 (copy), customPagesConfig (ref), customPagesConfig2 (ref), v7 (copy), v5 (copy), EventType (copy), GlobalTeamEvents (copy)
        if p1.tab ~= nil then
            return p1.tab
        end

        if customPagesConfig2 and not v5 then
            return "team"
        end

        if (v5 or not v7) and v6 then
            return "shop"
        end

        if customPagesConfig then
            return "info"
        end

        if v3.checkInSystem then
            return "checkin"
        end

        if p1.event == EventType.THANKSGIVING_2026 then
            return "cornucopia-milestones"
        end

        if not v3.globalTeamEventKey then
            return "missions"
        end

        if GlobalTeamEvents[v3.globalTeamEventKey].timedGoals then
            return "global-team-timed-goals"
        end

        return "global-team-milestones"
    end)
    local v14 = (function() -- line: 84
        -- upvalues: v3 (copy), v10 (copy)
        local v13 = string.lower(v10)

        if v13 == "shop" then
            local shopPageDesc = v3.shopPageDesc

            if shopPageDesc == nil then
                shopPageDesc = "The shop will stay open for a week after the event ends."
            end

            return shopPageDesc
        end

        if v13 == "missions" then
            local missionPageDesc = v3.missionPageDesc

            if missionPageDesc == nil then
                missionPageDesc = "Complete Missions to earn currency to spend in the Event Shop!"
            end

            return missionPageDesc
        end

        if v13 == "checkin" then
            return "Don’t miss out! Swing by every day for something awesome 🎁"
        end

        return ""
    end)()
    local v15 = v1.values(p1.eventDataProfile.events)

    local function v16(p3, p4) -- line: 109
        local t1 = {}
        local v17 = #t1
        local v18 = #p3

        table.move(p3, 1, v18, v17 + 1, t1)

        local v19 = v17 + v18
        local itemsPurchased = p4.itemsPurchased

        table.move(itemsPurchased, 1, #itemsPurchased, v19 + 1, t1)

        return t1
    end

    local v20 = {}

    for i = 1, #v15 do
        v20 = v16(v20, v15[i], i - 1, v15)
    end

    local t2 = {
        DisplayOrder = 21,
        ResetOnSpawn = false
    }
    local t3 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local _ = #t3
    local t4 = {
        BackgroundTransparency = 0.05,
        Selectable = false,
        AutoButtonColor = false,
        Active = true,
        Modal = true,
        Size = UDim2.fromOffset(690, 480),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Theme.backgroundSecondary,
        ScaleType = Enum.ScaleType.Crop
    }
    local t5 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(1035, 720),
            ScreenPadding = Vector2.new(80, 80)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        }),
        src.createElement(EventAppNavbar, {
            EventDataProfile = p1.eventDataProfile,
            EventType = p1.event,
            Page = v10,
            SetPage = v11
        })
    }
    local _ = #t5
    local t6 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.9)
    }
    local t9 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = string.lower(v10) == "team" and 0 or 8,
                Horizontal = string.lower(v10) == "team" and 0 or 8
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.02, 0)
        })
    }
    local v21 = #t9
    local v22 = v14 ~= "" and src.createFragment({
        PageDescription = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextTransparency = 0.3,
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.04),
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Text = v14,
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })

    if v22 then
        t9[v21 + 1] = v22
    end

    local v23 = #t9

    if v4 then
        local v24 = string.lower(v10) == "info"

        if v24 then
            local customPagesConfig = v3.customPagesConfig

            if customPagesConfig ~= nil then
                customPagesConfig = customPagesConfig.infoPage

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.description
                end
            end

            local v25 = customPagesConfig ~= nil

            if v25 then
                local t10 = {
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0, 70)
                }
                local t11 = {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        VerticalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0, 10)
                    }),
                    src.createElement(AutoSizedText, {
                        Text = "Event Info",
                        TextSize = 20,
                        BackgroundTransparency = 1,
                        ZIndex = 2,
                        LayoutOrder = 1,
                        Font = Enum.Font.SourceSansBold,
                        TextColor3 = ColorUtil.WHITE,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        TextXAlignment = Enum.TextXAlignment.Left
                    })
                }
                local v26 = #t11
                local customPagesConfig = v3.customPagesConfig

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.infoPage

                    if customPagesConfig ~= nil then
                        customPagesConfig = customPagesConfig.description
                    end
                end

                local t12 = {
                    Text = customPagesConfig,
                    Font = Enum.Font.SourceSans,
                    TextColor3 = ColorUtil.WHITE,
                    Limits = Vector2.new(690, 600),
                    TextSize = 16,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    LayoutOrder = 2
                }

                t11[v26 + 1] = src.createElement(AutoSizedText, t12)
                v25 = src.createElement(Empty, t10, t11)
            end

            local t13 = {
                Size = UDim2.fromScale(1, 1)
            }
            local t14 = {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 16)
                })
            }
            local v27 = #t14

            if v25 then
                t14[v27 + 1] = v25
            end

            local v28 = #t14
            local customPagesConfig2 = v3.customPagesConfig

            if customPagesConfig2 ~= nil then
                customPagesConfig2 = customPagesConfig2.infoPage

                if customPagesConfig2 ~= nil then
                    customPagesConfig2 = customPagesConfig2.playButtonQueue
                end
            end

            customPagesConfig2 = customPagesConfig2 and src.createElement(ButtonComponent, {
                Text = "Play Event Queue",
                LayoutOrder = 3,
                OnClick = function() -- OnClick | line: 293
                    -- upvalues: v3 (copy), KnitClient (copy)
                    KnitClient.Controllers.QueueController:joinQueue(v3.customPagesConfig.infoPage.playButtonQueue)
                end
            })

            if customPagesConfig2 then
                t14[v28 + 1] = customPagesConfig2
            end

            local v29 = #t14
            local customPagesConfig3 = v3.customPagesConfig

            if customPagesConfig3 ~= nil then
                customPagesConfig3 = customPagesConfig3.infoPage

                if customPagesConfig3 ~= nil then
                    customPagesConfig3 = customPagesConfig3.LNYEnvelopes
                end
            end

            local v30 = customPagesConfig3 ~= nil and src.createElement(Empty, {
                LayoutOrder = 4,
                Size = UDim2.new(1, 0, 0, 240)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 10)
                }),
                src.createElement(AutoSizedText, {
                    Text = "Daily Envelope Collection",
                    TextSize = 20,
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    LayoutOrder = 1,
                    Font = Enum.Font.SourceSansBold,
                    TextColor3 = ColorUtil.WHITE,
                    Limits = Vector2.new(300, 60),
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                src.createElement(Countdown, {
                    PreText = "Resets in: ",
                    EndTime = GameReset.resetTime:getNextDailyResetTime(),
                    TextLabel = {
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, 18),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
                    },
                    CountdownConfig = {
                        minutes = true,
                        hours = true,
                        days = false
                    }
                })
            })

            if v30 then
                t14[v29 + 1] = v30
            end

            local v31 = #t14
            local v32 = p1.event == EventType.SUMMER_2025 and src.createElement(Summer2025EventInfoPage, {
                AppId = "Summer2025EventInfoPage"
            })

            if v32 then
                t14[v31 + 1] = v32
            end

            v24 = src.createFragment({
                EventInfo = src.createElement(Empty, t13, t14)
            })
        end

        local t16 = {
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, v14 == "" and 1 or 0.94)
        }
        local t17 = {}
        local v33 = #t17

        if v24 then
            t17[v33 + 1] = v24
        end

        local v34 = #t17
        local v35 = string.lower(v10) == "team" and not v5 and src.createElement(EventTeams, {
            EventType = p1.event
        })

        if v35 then
            t17[v34 + 1] = v35
        end

        local v36 = #t17
        local v37 = string.lower(v10) == "shop" and src.createElement(EventShop, {
            Shop = v3.shops[1],
            EventShopItemsPurchased = v4.itemsPurchased,
            AllTimeItemsPurchased = v20,
            EventType = p1.event
        })

        if v37 then
            t17[v36 + 1] = v37
        end

        local v38 = #t17
        local v39 = not v5 and string.lower(v10) == "missions" and p1.activeMissions and src.createElement(EventMissions, {
            MissionsMap = p1.activeMissions,
            ClaimedMissions = v4.missionsClaimed,
            EventType = p1.event
        })

        if v39 then
            t17[v38 + 1] = v39
        end

        local v40 = #t17
        local v41 = string.lower(v10) == "global-team-milestones" and src.createElement(GlobalTeamEventRewardsGUI, {
            EventType = p1.event,
            GlobalTeamKey = v8
        })

        if v41 then
            t17[v40 + 1] = v41
        end

        local v42 = #t17
        local v43 = string.lower(v10) == "cornucopia-milestones" and src.createElement(CornucopiaMilestonesPage)

        if v43 then
            t17[v42 + 1] = v43
        end

        local v44 = #t17
        local v45 = string.lower(v10) == "cornucopia-community" and src.createElement(CornucopiaCommunityPage)

        if v45 then
            t17[v44 + 1] = v45
        end

        local v46 = #t17
        local v47 = string.lower(v10) == "global-team-timed-goals" and v8 and src.createElement(GlobalTeamTimedGoalsGUI, {
            EventType = p1.event,
            GlobalTeamKey = v8
        })

        if v47 then
            t17[v46 + 1] = v47
        end

        local v48 = #t17
        local v49 = string.lower(v10) == "checkin" and v3.checkInSystem and src.createElement(EventCheckinPage, {
            AppId = "EventCheckinPage",
            CheckInSystem = v3.checkInSystem,
            EventType = p1.event
        })

        if v49 then
            t17[v48 + 1] = v49
        end

        v4 = src.createElement(Empty, t16, t17)
    end

    if v4 then
        t9[v23 + 1] = v4
    end

    t5.Content = src.createElement(Empty, t6, t9)
    t3.EventApp = src.createElement("ImageButton", t4, t5)

    return src.createFragment({
        EventShop = src.createElement("ScreenGui", t2, t3)
    })
end

local v50 = src2.new(src)(v2)

return {
    EventApp = src3.connect(function(p5, p6) -- line: 447
        local t18 = {}

        for v51, v52 in p6 do
            t18[v51] = v52
        end

        t18.eventDataProfile = p5.Event.profileData
        t18.activeMissions = p5.Event.activeMissions[p6.event]

        return t18
    end)(v50)
}
