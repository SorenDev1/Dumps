-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Countdown, Empty, Padding = out.Countdown, out.Empty, out.Padding
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local RewardList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "reward", "ui", "reward-list").RewardList
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata")
local EventCurrencyType, EventType = v2.EventCurrencyType, v2.EventType
local Summer2025Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "summer-2025", "summer-2025-constants").Summer2025Constants
local GameReset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game-reset", "game-reset").GameReset
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types")
local GlobalTeamEventKey, GlobalTeamKey = v3.GlobalTeamEventKey, v3.GlobalTeamKey
local GlobalTeamsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-util").GlobalTeamsUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PillCounter = RuntimeLib.import(script, script.Parent.Parent.Parent, "clan", "ui", "profile", "war-tab", "pill-counter").PillCounter
local GlobalTeamEventGoalsOverview = RuntimeLib.import(script, script.Parent.Parent, "event-teams", "ui", "timed-goal", "global-team-event-timed-goals-overview").GlobalTeamEventGoalsOverview
local GlobalTeamEventTimedGoalsRiddleCard = RuntimeLib.import(script, script.Parent.Parent, "event-teams", "ui", "timed-goal", "global-team-event-timed-goals-riddle-card").GlobalTeamEventTimedGoalsRiddleCard

local function v4(p1, p2) -- line: 26
    -- upvalues: Countdown (copy), Empty (copy), Padding (copy), v1 (copy), src (copy), RewardList (copy), EventCurrencyType (copy), EventType (copy), Summer2025Constants (copy), GameReset (copy), GlobalTeamEventKey (copy), GlobalTeamKey (copy), GlobalTeamsUtil (copy), BedwarsImageId (copy), Theme (copy), PillCounter (copy), GlobalTeamEventGoalsOverview (copy), GlobalTeamEventTimedGoalsRiddleCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v5, v6 = useState(nil)
    local summer2025CollectionData = p1.eventDataProfile.events[EventType.SUMMER_2025].summer2025CollectionData

    if summer2025CollectionData ~= nil then
        summer2025CollectionData = summer2025CollectionData.dailyCollectionMap[GameReset.resetTime:getDailyResetId()]
    end

    if summer2025CollectionData == nil then
        summer2025CollectionData = 0
    end

    useEffect(function() -- line: 42
        -- upvalues: p1 (copy), v6 (copy), v1 (copy), GlobalTeamEventKey (copy), GlobalTeamKey (copy), GlobalTeamsUtil (copy)
        local timedGoals = GlobalTeamsUtil.getGlobalTeamEventMeta(GlobalTeamEventKey.SUMMER_2025).timedGoals
        local SUMMER_2025_TEAM = GlobalTeamKey.SUMMER_2025_TEAM
        local v7 = v1.values(timedGoals[SUMMER_2025_TEAM])

        local function v8(p3) -- line: 49
            -- upvalues: GlobalTeamsUtil (copy)
            return GlobalTeamsUtil.isTimedGoalActive(p3)
        end

        local v9

        for v10, v11 in v7 do
            local _ = v10 - 1

            if GlobalTeamsUtil.isTimedGoalActive(v11) == true then
                v9 = v11
                break
            end

            v9 = nil
        end

        local v12 = p1.globalTeamDataMap[GlobalTeamEventKey.SUMMER_2025]

        if v12 ~= nil then
            v12 = v12.globalTeams[GlobalTeamKey.SUMMER_2025_TEAM]
        end

        if not (v12 and v9) then
            return
        end

        local timedGoalsData = v12.timedGoalsData

        if timedGoalsData ~= nil then
            timedGoalsData = timedGoalsData[v9.key]
        end

        local t1 = {
            timedGoal = v9
        }

        t1.score = if timedGoalsData == nil then 0 else timedGoalsData
        v6(t1)
    end, {})

    local createFragment = src.createFragment
    local t2 = {}
    local createElement = src.createElement
    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {
        src.createElement(Padding, {
            Padding = UDim.new(0, 8)
        }),
        (src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }))
    }

    t4.SideBar = src.createElement(Empty, {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.35, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        src.createElement(GlobalTeamEventGoalsOverview, {
            CurrentTimedGoalData = v5,
            FrameProps = {
                LayoutOrder = 1
            }
        }),
        src.createElement(GlobalTeamEventTimedGoalsRiddleCard, {
            CurrentTimedGoalData = v5,
            FrameProps = {
                LayoutOrder = 2
            }
        })
    })

    local createElement2 = src.createElement
    local t5 = {
        BorderSizePixel = 0,
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.625, 0.35),
        Position = UDim2.fromScale(0.025, 0.05),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t6 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0),
            PaddingTop = UDim.new(0.075, 0),
            PaddingBottom = UDim.new(0.075, 0)
        }),
        (src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }))
    }
    local createElement3 = src.createElement
    local t7 = {
        Size = UDim2.fromScale(0.5, 1)
    }
    local t8 = {
        (src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.025, 0)
        }))
    }
    local v13 = src.createElement("TextLabel", {
        Text = "Daily",
        TextScaled = true,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.2),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    t8.Title = v13

    local v14 = src.createElement(Countdown, {
        PreText = "Resets in: ",
        EndTime = GameReset.resetTime:getNextDailyResetTime(),
        TextLabel = {
            LayoutOrder = 2,
            TextTransparency = 0.3,
            Size = UDim2.new(1, 0, 0.12, 0),
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        },
        CountdownConfig = {
            minutes = true,
            hours = true,
            days = false
        }
    })

    t8 = {
        Title = v13,
        t8[1],
        v14
    }

    local v15 = src.createElement("TextLabel", {
        Text = "Buy treasure maps in matches to find treasure chests",
        TextScaled = true,
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.825, 0.19),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    t8.Description = v15

    local v16 = src.createElement(Empty, {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.04)
    })
    local createElement4 = src.createElement
    local t9 = {
        Tooltip = "Treasure Chests",
        DisableCountAnimation = true,
        Icon = BedwarsImageId.PIRATE_MAP_TREASURE_CHEST,
        Amount = summer2025CollectionData,
        MaxAmount = Summer2025Constants.dailyEventCurrencyTreasureLimit,
        FrameProps = {
            LayoutOrder = 5,
            Size = UDim2.new(0.6, 0, 0.3, 0)
        }
    }

    t6.LeftSide = createElement3(Empty, t7, {
        Title = t8.Title,
        Description = v15,
        t8[1],
        t8[2],
        v16,
        createElement4(PillCounter, t9)
    })
    t6.RightSide = src.createElement(Empty, {
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0, 0.5)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.025, 0)
        }),
        Title = src.createElement("TextLabel", {
            Text = "Rewards",
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.2),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        }),
        Description = src.createElement("TextLabel", {
            Text = "Open treasure chests for a chance of event currency and in-match resources",
            TextScaled = true,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.fromScale(0.95, 0.22),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        }),
        src.createElement(Empty, {
            LayoutOrder = 4,
            Size = UDim2.new(1, 0, 0.09, 0)
        }),
        src.createElement(RewardList, {
            Rewards = {
                {
                    eventCurrency = {
                        amount = 500,
                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                    }
                },
                {
                    eventCurrency = {
                        amount = 750,
                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                    }
                },
                {
                    eventCurrency = {
                        amount = 1000,
                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                    }
                }
            },
            FrameProps = {
                LayoutOrder = 5
            },
            UIGridlayoutProps = {
                HorizontalAlignment = Enum.HorizontalAlignment.Left
            }
        })
    })
    t4.DailyTreasureChests = createElement2("Frame", t5, t6)
    t2.Summer2025EventInfoPage = createElement(Empty, t3, t4)

    return createFragment(t2)
end

local v20 = src2.new(src)(v4)

return {
    Summer2025EventInfoPage = src3.connect(function(p4, p5) -- line: 271
        local t13 = {}

        for v21, v22 in p5 do
            t13[v21] = v22
        end

        t13.eventDataProfile = p4.Event.profileData
        t13.globalTeamDataMap = p4.Event.globalTeamEventDataMap

        return t13
    end)(v20)
}
