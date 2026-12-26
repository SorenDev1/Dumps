-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, AudioManager, StringUtil = out.Padding, out.AudioManager, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Logger = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").Logger
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GlobalTeamsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-util").GlobalTeamsUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EventAppNavlink = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "event-navbar", "event-app-navlink").EventAppNavlink
local GlobalTeamEventGoalsOverview = RuntimeLib.import(script, script.Parent, "global-team-event-timed-goals-overview").GlobalTeamEventGoalsOverview
local GlobalTeamEventTimedGoalsRiddleCard = RuntimeLib.import(script, script.Parent, "global-team-event-timed-goals-riddle-card").GlobalTeamEventTimedGoalsRiddleCard
local GlobalTeamTimedGoalRewardBox = RuntimeLib.import(script, script.Parent, "global-team-timed-goal-reward-box").GlobalTeamTimedGoalRewardBox

local function v2(p1, p2) -- line: 27
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), StringUtil (copy), KnitClient (copy), v1 (copy), Logger (copy), src (copy), ClientStore (copy), GlobalTeamsUtil (copy), default (copy), GameSound (copy), Theme (copy), EventAppNavlink (copy), GlobalTeamEventGoalsOverview (copy), GlobalTeamEventTimedGoalsRiddleCard (copy), GlobalTeamTimedGoalRewardBox (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local n1 = 0
    local v3 = GlobalTeamsUtil.getGlobalTeamEventKeyFromEventType(p1.EventType)

    if v3 then
        local v4 = GlobalTeamsUtil.getGlobalTeamEventMeta(v3)
        local v5, v6 = useState({})
        local v7, v8 = useState(0)
        local v9, v10 = useState(nil)
        local timedGoal

        if v9 ~= nil then
            timedGoal = v9.timedGoal

            if timedGoal ~= nil then
                timedGoal = #timedGoal.rewards
            end
        else
            timedGoal = v9
        end

        if timedGoal == nil then
            timedGoal = 1
        end

        local v11, v12 = useState(1500 / timedGoal)
        local v13, v14 = useState(0)
        local v15, v16 = useState(nil)
        local v17, v18 = useState(ClientStore:getState().Event.profileData.events[p1.EventType])
        local v19 = useState(src.createRef())
        local v20 = GlobalTeamsUtil.getTimedGoalsForTeam(p1.EventType, p1.GlobalTeamKey)

        if v20 then
            local v21 = false
            local v22 = #v20 - 1
            local v23

            while true do
                if v21 then
                    v22 -= 1
                else
                    v21 = true
                end

                if v22 >= 0 then
                    v23 = v20[v22 + 1]

                    if GlobalTeamsUtil.isTimedGoalActive(v23) then
                        break
                    end

                    continue
                end

                v23 = nil
                break
            end

            if not v23 then
                local _ = v20[1]
            end

            useEffect(function() -- line: 94
                -- upvalues: p1 (copy), v3 (copy), v4 (copy), v6 (copy), v9 (copy), v10 (copy), v16 (copy), v17 (copy), v18 (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), ClientStore (copy), GlobalTeamsUtil (copy), default (copy)
                local v24 = true
                local v25 = if DeviceUtil.isHoarceKat() then ClientStore:getState().Event.globalTeamEventDataMap[v3] else KnitClient.Controllers.GlobalTeamsController:getLocalGlobalEventData(v3)

                v16(v25)

                local v26 = v17

                if v17 ~= nil then
                    v26 = v17.claimedGlobalTeamRewards
                end

                if v26 == nil then
                    v26 = {}
                end

                v6(v26)
                v18(ClientStore:getState().Event.profileData.events[p1.EventType])

                local timedGoals = v4.timedGoals
                local GlobalTeamKey = p1.GlobalTeamKey
                local v27 = v1.values(timedGoals[GlobalTeamKey])

                local function v28(p3) -- line: 114
                    -- upvalues: GlobalTeamsUtil (copy)
                    return GlobalTeamsUtil.isTimedGoalActive(p3)
                end

                local v29

                for v30, v31 in v27 do
                    local _ = v30 - 1

                    if GlobalTeamsUtil.isTimedGoalActive(v31) == true then
                        v29 = v31
                        break
                    end

                    v29 = nil
                end

                if v29 then
                    local v32

                    if v25 ~= nil then
                        v32 = v25.globalTeams[p1.GlobalTeamKey]

                        if v32 ~= nil then
                            v32 = v32.timedGoalsData

                            if v32 ~= nil then
                                v32 = v32[v29.key]
                            end
                        end
                    else
                        v32 = v25
                    end

                    local t1 = {
                        timedGoal = v29
                    }

                    t1.score = if v32 == nil then 0 else v32
                    v10(t1)
                end

                local connection = if not DeviceUtil.isHoarceKat() then default.Client:Get("GlobalTeamScoresUpdatedServerToClient"):Connect(function(p4) -- line: 155
                    -- upvalues: v24 (ref), p1 (copy), v9 (copy), v10 (copy), v16 (copy)
                    if v24 then
                        return nil
                    end

                    v16(p4.globalTeamEventData)

                    local v33 = p4.globalTeamEventData.globalTeams[p1.GlobalTeamKey]

                    if v33 ~= nil then
                        local timedGoalsData = v33.timedGoalsData

                        if timedGoalsData ~= nil then
                            for v34, v35 in timedGoalsData do
                                local v36 = v9

                                if v9 ~= nil then
                                    v36 = v9.timedGoal.key
                                end

                                if v36 == v34 then
                                    v10({
                                        timedGoal = v9.timedGoal,
                                        score = v35
                                    })
                                end
                            end
                        end
                    end
                end) else nil

                return function() -- line: 185
                    -- upvalues: v24 (ref), connection (copy)
                    v24 = false

                    if connection ~= nil then
                        connection:Disconnect()
                    end
                end
            end, {})
            useEffect(function() -- line: 194
                -- upvalues: p1 (copy), v8 (copy), v9 (copy), v12 (copy), v14 (copy), v17 (copy), v19 (copy)
                local v37 = v9

                if v9 ~= nil then
                    v37 = v9.timedGoal
                end

                local v38 = v9

                if v9 ~= nil then
                    v38 = v9.score
                end

                if not v37 or v38 == nil then
                    return
                elseif v17 then
                    local timedGoals = v17.timedGoals

                    if timedGoals ~= nil then
                        timedGoals = timedGoals[p1.GlobalTeamKey]

                        if timedGoals ~= nil then
                            timedGoals = timedGoals[v37.key]
                        end
                    end

                    if timedGoals == nil then
                        timedGoals = 0
                    end

                    v8(timedGoals)
                end

                local v40 = 1500 / #v37.rewards

                v12(v40)

                local n2 = 0

                for v41, v42 in v37.rewards do
                    local _ = v41 - 1

                    if v42.globalTeamScoreRequired <= v38 then
                        n2 += 1
                    end
                end

                local n3 = -1

                for v43, v44 in v37.rewards do
                    local _ = v43 - 1

                    if v38 < v44.globalTeamScoreRequired == true then
                        n3 = v43 - 1
                        break
                    end
                end

                local v45 = n3 - 1

                if v37.rewards[#v37.rewards - 1 + 1].globalTeamScoreRequired <= v38 then
                    n3 = #v37.rewards - 1
                    v45 = #v37.rewards - 1
                end

                local v46 = v37.rewards[n3 + 1].globalTeamScoreRequired - (if v45 >= 0 then v37.rewards[v45 + 1].globalTeamScoreRequired else 0)
                local v47 = if v46 == 0 then 0 else (v38 - (if v45 >= 0 then v37.rewards[v45 + 1].globalTeamScoreRequired else 0)) / v46
                local v48 = n2 * v40 + v47 * v40

                v14(v48)

                local v49 = v19:getValue()

                if v49 then
                    v49.CanvasPosition = Vector2.new(0, 1500 - v48 + v40)
                end
            end, { v9 })

            local function v50(p5, p6) -- line: 267
                -- upvalues: n1 (ref), v3 (copy), v5 (copy), v6 (copy), AudioManager (copy), default (copy), GameSound (copy)
                if table.find(v5, p6) ~= nil or tick() - n1 < 0.5 then
                    return nil
                end

                n1 = tick()

                if not default.Client:Get("TryToClaimGlobalTimedGoalReward"):CallServer({
                    globalTeamEventKey = v3,
                    timedGoalKey = p5,
                    rewardId = p6
                }) then
                    return nil
                end

                AudioManager:playAudio(GameSound.UI_REWARD)

                local t2 = {}
                local v51 = #t2
                local v52 = #v5

                table.move(v5, 1, v52, v51 + 1, t2)
                t2[v51 + v52 + 1] = p6
                v6(t2)
            end

            local t3 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Theme.backgroundPrimary
            }
            local t4 = {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.03, 0),
                    PaddingBottom = UDim.new(0.03, 0),
                    PaddingLeft = UDim.new(0.02, 0),
                    PaddingRight = UDim.new(0.02, 0)
                })
            }
            local _ = #t4
            local t5 = {
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 1)
            }
            local t6 = {}
            local v53 = #t6
            local t7 = {
                Size = UDim2.fromScale(0.265, 1)
            }
            local t8 = {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 8),
                    VerticalFlex = Enum.UIFlexAlignment.SpaceBetween
                }),
                src.createElement(GlobalTeamEventGoalsOverview, {
                    CurrentTimedGoalData = v9
                }),
                src.createElement(GlobalTeamEventTimedGoalsRiddleCard, {
                    CurrentTimedGoalData = v9
                })
            }
            local _ = #t8

            local function v54(p7, _) -- line: 338
                -- upvalues: p1 (copy), v9 (copy), v10 (copy), v15 (copy), src (copy), EventAppNavlink (copy)
                local t9 = {
                    Text = p7.name,
                    SubText = os.date("%m/%d", p7.startTime) .. " - " .. os.date("%m/%d", p7.endTime),
                    Page = p7.key
                }
                local v55 = v9

                if v9 ~= nil then
                    v55 = v9.timedGoal.key
                end

                t9.ActivePage = if v55 == nil then "" else v55

                t9.OnClick = function() -- line: 353
                    -- upvalues: p7 (copy), p1 (copy), v10 (copy), v15 (copy)
                    local t10 = {
                        timedGoal = p7
                    }
                    local v56 = v15

                    if v15 ~= nil then
                        v56 = v15.globalTeams[p1.GlobalTeamKey]

                        if v56 ~= nil then
                            v56 = v56.timedGoalsData

                            if v56 ~= nil then
                                v56 = v56[p7.key]
                            end
                        end
                    end

                    t10.score = if v56 == nil then 0 else v56
                    v10(t10)
                end

                t9.ThemeColor = Color3.fromRGB(255, 214, 36)

                return src.createElement(EventAppNavlink, t9)
            end

            local v58 = table.create(#v20)

            for v59, v60 in v20 do
                v58[v59] = v54(v60, v59 - 1, v20)
            end

            local t11 = {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.2),
                Position = UDim2.fromScale(0.05, 0.725),
                AnchorPoint = Vector2.new(0, 0.5)
            }
            local t12 = {
                src.createElement("UIGridLayout", {
                    FillDirection = "Horizontal",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    FillDirectionMaxCells = 2,
                    CellSize = UDim2.fromScale(0.45, 0.45),
                    CellPadding = UDim2.fromScale(0.02, 0.02)
                })
            }
            local v61 = #t12

            for v62, v63 in v58 do
                t12[v61 + v62] = v63
            end

            t8.TimedGoalsNavbar = src.createElement(Empty, t11, t12)
            t6.SideTab = src.createElement(Empty, t7, t8)

            local v64

            if v9 ~= nil then
                local t13 = {
                    ScrollingFrameProps = {
                        LayoutOrder = 2,
                        Selectable = false,
                        Size = UDim2.fromScale(1, 1),
                        CanvasSize = UDim2.new(1, 0, 0, 1580)
                    },
                    ScrollingFrameRef = v19
                }
                local t14 = {}
                local _ = #t14
                local t15 = {
                    BackgroundTransparency = 0,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 1)
                }
                local t16 = {
                    src.createElement(Padding, {
                        Padding = {
                            Vertical = 60,
                            Right = 60,
                            Left = 80
                        }
                    }),
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        SortOrder = "LayoutOrder",
                        HorizontalAlignment = "Right",
                        Padding = UDim.new(0, 10)
                    })
                }
                local _ = #t16
                local rewards = v9.timedGoal.rewards

                local function v65(p9, p10) -- line: 457
                    -- upvalues: v11 (copy), ColorUtil (copy), StringUtil (copy), src (copy)
                    return src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromOffset(0, 1500 - (p10 + 1) * v11),
                        Size = UDim2.fromScale(1, 0.015)
                    }, {
                        GlobalTeamEventRewardScoreRequirement = src.createElement("TextLabel", {
                            BackgroundTransparency = 1,
                            TextScaled = true,
                            TextXAlignment = "Right",
                            Text = StringUtil.formatNumberWithCommas(p9.globalTeamScoreRequired),
                            Size = UDim2.fromScale(1, 1),
                            TextColor3 = ColorUtil.WHITE,
                            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                        })
                    })
                end

                local v67 = table.create(#rewards)

                for v68, v69 in rewards do
                    v67[v68] = v65(v69, v68 - 1, rewards)
                end

                local t17 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 100,
                    Size = UDim2.new(0.3, 0, 0, 1500)
                }
                local t18 = {}
                local v70 = #t18

                for v71, v72 in v67 do
                    t18[v70 + v71] = v72
                end

                t16.GlobalTeamEventRewardScoreRequirementsColumn = src.createElement("Frame", t17, t18)

                local rewards2 = v9.timedGoal.rewards

                local function v73(_, p12) -- line: 493
                    -- upvalues: v9 (copy), v11 (copy), ColorUtil (copy), src (copy)
                    if p12 == #v9.timedGoal.rewards - 1 then
                        return nil
                    end

                    return src.createElement("Frame", {
                        BackgroundTransparency = 0.6,
                        BorderSizePixel = 0,
                        ZIndex = 100,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromOffset(0, 1500 - (p12 + 1) * v11),
                        Size = UDim2.new(1, 0, 0, 2),
                        BackgroundColor3 = ColorUtil.BLACK
                    })
                end

                local t19 = {}
                local n4 = 0

                for v74, v75 in rewards2 do
                    local v76 = v73(v75, v74 - 1, rewards2)

                    if v76 ~= nil then
                        n4 += 1
                        t19[n4] = v76
                    end
                end

                local t20 = {
                    BorderSizePixel = 5,
                    BackgroundTransparency = 0,
                    LayoutOrder = 200,
                    Size = UDim2.new(0, 75, 0, 1500),
                    BackgroundColor3 = Theme.backgroundTertiary,
                    Position = UDim2.fromScale(0.5, 0),
                    AnchorPoint = Vector2.new(0.5, 0)
                }
                local t21 = {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0.1, 0)
                    }),
                    GlobalTeamEventRewardProgressBar = src.createElement("Frame", {
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0,
                        Size = UDim2.new(0.9, 0, 0, v13),
                        Position = UDim2.fromScale(0.5, 1),
                        AnchorPoint = Vector2.new(0.5, 1),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0.1, 0)
                        }),
                        src.createElement("UIGradient", {
                            Rotation = 90,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 193, 73)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(153, 116, 44))
                            })
                        })
                    })
                }
                local v77 = #t21

                for v78, v79 in t19 do
                    t21[v77 + v78] = v79
                end

                t16.GlobalTeamEventRewardProgressBarContainer = src.createElement("Frame", t20, t21)

                local rewards3 = v9.timedGoal.rewards

                local function v80(p13, p14) -- line: 555
                    -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v50 (copy), src (copy), GlobalTeamTimedGoalRewardBox (copy)
                    local t22 = {
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromOffset(0, 1500 - (p14 + 1) * v11),
                        Size = UDim2.new(1, 0, 0, 80)
                    }
                    local t23 = {}
                    local v81 = #t23
                    local t24 = {
                        RewardData = p13,
                        Score = v9.score
                    }
                    local globalTeamRewardId = p13.globalTeamRewardId

                    t24.Claimed = table.find(v5, globalTeamRewardId) ~= nil
                    t24.GlobalTeamEventKey = v3

                    t24.OnClaimClick = function() -- line: 571
                        -- upvalues: p13 (copy), v9 (copy), v50 (copy)
                        return v50(v9.timedGoal.key, p13.globalTeamRewardId)
                    end

                    t24.HasEnoughPoints = v9.score >= p13.globalTeamScoreRequired
                    t24.PersonalScoreContribution = v7
                    t23[v81 + 1] = src.createElement(GlobalTeamTimedGoalRewardBox, t24)

                    return src.createElement("Frame", t22, t23)
                end

                local v83 = table.create(#rewards3)

                for v84, v85 in rewards3 do
                    v83[v84] = v80(v85, v84 - 1, rewards3)
                end

                local t25 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 300,
                    Size = UDim2.new(0.4, 0, 0, 1500),
                    BackgroundColor3 = ColorUtil.BLACK
                }
                local t26 = {}
                local v86 = #t26

                for v87, v88 in v83 do
                    t26[v86 + v87] = v88
                end

                t16.GlobalTeamEventRewardBoxesColumn = src.createElement("Frame", t25, t26)
                t14.GlobalTeamFrameContainer = src.createElement(Empty, t15, t16)
                v64 = src.createFragment({
                    GlobalTeamRewardsList = src.createElement(AutoCanvasScrollingFrame, t13, t14)
                })
            else
                v64 = src.createFragment({
                    GlobalTeamEventTimedGoalsErrorText = src.createElement("TextLabel", {
                        Text = "No timed goal selected",
                        BackgroundTransparency = 1,
                        TextScaled = true,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(1, 1),
                        TextColor3 = ColorUtil.WHITE,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                    })
                })
            end

            t6[v53 + 1] = v64
            t4.TimedGoalsContent = src.createElement(Empty, t5, t6)

            return src.createFragment({
                GlobalTeamTimedGoalsGUI = src.createElement("Frame", t3, t4)
            })
        end

        Logger:default():Debug("Missing allTimedGoals")

        return src.createFragment({
            NoTimedGoals = src.createElement(Empty)
        })
    end

    Logger:default():Debug("Missing globalTeamEventKey")

    return src.createFragment({
        NoGlobalTeamEvent = src.createElement(Empty)
    })
end

return {
    GlobalTeamTimedGoalsGUI = src2.new(src)(v2)
}
