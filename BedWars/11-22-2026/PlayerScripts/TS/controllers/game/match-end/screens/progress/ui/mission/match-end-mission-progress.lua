-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, MathExtras = out.ColorUtil, out.DeviceUtil, out.Empty, out.MathExtras
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local LabelledText = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "global", "labelled-text", "labelled-text").LabelledText
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local MissionIntervalType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission").MissionIntervalType
local MissionContext = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission-context").MissionContext
local MissionGenerator = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission-generator-type").MissionGenerator
local getMissionIcon, getMissionType

local function v1(p1, p2) -- line: 19
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), MathExtras (copy), src (copy), RunService (copy), LabelledText (copy), EventType (copy), MissionIntervalType (copy), MissionContext (copy), MissionGenerator (copy), getMissionIcon (ref), getMissionType (ref)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)
    local v4 = src.createRef()

    useEffect(function() -- line: 24
        -- upvalues: p1 (copy), v3 (copy), DeviceUtil (copy), MathExtras (copy), RunService (copy), EventType (copy), MissionIntervalType (copy), MissionContext (copy), MissionGenerator (copy)
        local t1 = {}
        local Missions = p1.Missions

        local function v5(p3) -- line: 27
            -- upvalues: t1 (copy), MissionContext (copy), MissionGenerator (copy)
            local v6 = MissionContext.getMission(p3.missionId)
            local t2 = {
                id = p3.missionId,
                description = p3.description,
                currProgress = p3.startProgress,
                goalProgress = p3.goalProgress
            }
            local v7 = if v6 == nil then v6 else v6.rewardAmount

            t2.rewardAmount = if v7 == nil then 1 else v7
            t2.intervalType = p3.intervalType

            if v6 ~= nil then
                v6 = v6.playerLevelReq
            end

            t2.playerLevelReq = if v6 == nil then 0 else v6
            t2.tempStartProgress = p3.startProgress
            t2.tempEndProgress = p3.currentProgress
            t2.event = p3.event
            t2.generator = MissionGenerator.BATTLEPASS
            table.insert(t1, t2)
        end

        for v8, v9 in Missions do
            v5(v9, v8 - 1, Missions)
        end

        if DeviceUtil.isHoarceKat() then
            local v10 = false
            local n1 = 0

            while true do
                if v10 then
                    n1 += 1
                else
                    v10 = true
                end

                if n1 < 1 then
                    table.insert(t1, {
                        id = "1",
                        description = "Win 5 games",
                        currProgress = 0,
                        goalProgress = 5,
                        rewardAmount = 1,
                        playerLevelReq = 0,
                        tempStartProgress = 0,
                        tempEndProgress = 3,
                        intervalType = MissionIntervalType.DAILY,
                        generator = MissionGenerator.BATTLEPASS
                    })
                    continue
                end

                break
            end

            local n2 = 0
            local v11 = false

            while true do
                if v11 then
                    n2 += 1
                else
                    v11 = true
                end

                if n2 < 2 then
                    table.insert(t1, {
                        id = "1",
                        description = "Deal 800 damage",
                        currProgress = 200,
                        goalProgress = 800,
                        rewardAmount = 1,
                        playerLevelReq = 0,
                        tempStartProgress = 200,
                        tempEndProgress = 400,
                        intervalType = MissionIntervalType.WEEKLY,
                        generator = MissionGenerator.BATTLEPASS
                    })
                    continue
                end

                break
            end

            table.insert(t1, {
                id = "1",
                description = "Win 5 games",
                currProgress = 0,
                goalProgress = 5,
                rewardAmount = 1,
                playerLevelReq = 0,
                tempStartProgress = 0,
                tempEndProgress = 3,
                intervalType = MissionIntervalType.DAILY,
                event = EventType.EGG_HUNT_2025,
                generator = MissionGenerator.BATTLEPASS
            })
        end

        v3(t1)

        local n3 = 0
        local connection

        connection = RunService.Heartbeat:Connect(function(p4) -- line: 142
            -- upvalues: t1 (copy), n3 (ref), connection (ref), v3 (copy), MathExtras (copy)
            n3 += p4 / 2

            if n3 >= 1 then
                n3 = 1
                connection:Disconnect()
            end

            for v13, v14 in t1 do
                local _ = v13 - 1

                if v14.currProgress < v14.goalProgress then
                    v14.currProgress = MathExtras:lerp(v14.tempStartProgress, v14.tempEndProgress, n3)
                end

                v3(t1)
            end
        end)
    end, {})

    local t6 = {
        Size = p1.Size,
        [src.Ref] = v4,
        LayoutOrder = p1.LayoutOrder,
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = 0.7,
        BorderSizePixel = 0
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v15, v16 in FrameProps do
            t6[v15] = v16
        end
    end

    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local v17 = #t7
    local t8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t9 = {}
    local v18 = #t9
    local t10 = {
        Text = "No mission progress to display.",
        TextSize = 25,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 0.9),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        TextColor3 = Color3.fromRGB(158, 158, 158),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    }
    local v19 = if v2 == nil then v2 else #v2

    if v19 == nil then
        v19 = 0
    end

    t10.Visible = v19 <= 0
    t9[v18 + 1] = src.createElement("TextLabel", t10)
    t7.NoMissionFrame = src.createElement("Frame", t8, t9)

    local t11 = {
        Size = UDim2.fromScale(1, 1) - UDim2.fromOffset(0, 20),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        AutomaticCanvasSize = Enum.AutomaticSize.X
    }
    local _UDim2 = UDim2
    local v20 = if DeviceUtil.isSmallScreen() then 53 else 85
    local v21 = if v2 == nil then v2 else #v2

    if v21 == nil then
        v21 = 0
    end

    t11.CanvasSize = _UDim2.fromOffset(0, v20 * v21)
    t11.BackgroundTransparency = 1
    t11.BorderSizePixel = 0
    t11.ScrollingDirection = Enum.ScrollingDirection.Y
    t11.ScrollBarThickness = 4
    t11.ScrollBarImageTransparency = 0.3
    t11.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)

    if v2 ~= nil then
        local function v22(p5) -- line: 234
            -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), LabelledText (copy), getMissionIcon (ref), getMissionType (ref)
            local v23 = getMissionIcon(p5)
            local v24 = getMissionType(p5)
            local t12 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.95, 0, 0, DeviceUtil.isSmallScreen() and 30 or 60),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }
            local t13 = {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            }
            local v25 = #t13
            local t14 = {
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 0.4),
                Position = UDim2.fromScale(0, 1),
                AnchorPoint = Vector2.new(0, 1),
                BackgroundColor3 = ColorUtil.BLACK
            }
            local t15 = {
                MissionDescription = src.createElement(LabelledText, {
                    FrameProps = {
                        Size = UDim2.fromScale(0, 1),
                        AutomaticSize = Enum.AutomaticSize.X
                    },
                    Image = v23,
                    ImageLeft = v23 ~= nil,
                    Text = "<b>" .. p5.description .. "</b>",
                    TextProps = {
                        TextScaled = false,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextSize = DeviceUtil.isSmallScreen() and 13 or 16
                    },
                    Padding = UDim.new(0, 5)
                })
            }
            local _ = #t15
            local t18 = {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1)
            }

            if v24 ~= nil then
                v24 = string.upper(v24)
            end

            t18.Text = tostring(v24)
            t18.TextXAlignment = Enum.TextXAlignment.Right
            t18.TextTransparency = 0.2
            t18.TextColor3 = ColorUtil.WHITE
            t18.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            t18.TextSize = DeviceUtil.isSmallScreen() and 12 or 15
            t15.MissionType = src.createElement("TextLabel", t18)
            t13.MissionTopContainer = src.createElement("Frame", t14, t15)
            t13[v25 + 1] = src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 5)
            })
            t13.ProgressBar = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 8 or 16)
            }, {
                CurrProgress = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    Size = UDim2.fromScale(math.clamp(p5.currProgress / p5.goalProgress, 0, 1), 1),
                    BackgroundColor3 = ColorUtil.hexColor(12172543)
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 6)
                    })
                }),
                TotalProgress = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    ZIndex = 1,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = ColorUtil.hexColor(6580135)
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 6)
                    })
                })
            })
            t13[v25 + 2] = src.createElement(Empty, {
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0, 10)
            })
            t13.MissionBottomContainer = src.createElement("Frame", {
                BackgroundTransparency = 1,
                LayoutOrder = 4,
                Size = UDim2.fromScale(1, 0.2),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                MissionPercentProgress = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.2,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0, 0),
                    Position = UDim2.fromScale(0, 0),
                    Text = tostring((math.floor(p5.currProgress / p5.goalProgress * 100))) .. "%",
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextSize = DeviceUtil.isSmallScreen() and 12 or 16,
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                MissionGoalProgress = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.2,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.fromScale(1, 0),
                    Text = tostring((math.floor(p5.currProgress))) .. "/" .. tostring(p5.goalProgress),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextSize = DeviceUtil.isSmallScreen() and 12 or 16
                })
            })

            return src.createFragment({
                MissionWrapper = src.createElement("Frame", t12, t13)
            })
        end

        local v31 = table.create(#v2)

        for v32, v33 in v2 do
            v31[v32] = v22(v33, v32 - 1, v2)
        end

        v2 = v31
    end

    local t26 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 25)
        })
    }
    local v34 = #t26

    if v2 then
        for v35, v36 in v2 do
            t26[v34 + v35] = v36
        end
    end

    t7[v17 + 1] = src.createElement("ScrollingFrame", t11, t26)

    return src.createElement("Frame", t6, t7)
end

function getMissionIcon(p6) -- line: 390
    -- upvalues: EventMeta (copy), MissionContext (copy)
    if p6.event == nil then
        local v37 = MissionContext.getMissionGeneratorClass(p6.generator)

        if v37 ~= nil then
            v37 = v37:getConfig().icon
        end

        return v37
    end

    local lobbyButtonConfig = EventMeta[p6.event].lobbyButtonConfig

    if lobbyButtonConfig ~= nil then
        lobbyButtonConfig = lobbyButtonConfig.icon
    end

    return lobbyButtonConfig
end

function getMissionType(p7) -- line: 405
    -- upvalues: MissionIntervalType (copy)
    if p7.event ~= nil then
        return "EVENT"
    end

    if p7.intervalType == MissionIntervalType.DAILY then
        return "DAILY"
    end

    if p7.intervalType == MissionIntervalType.WEEKLY then
        return "WEEKLY"
    end
end

local v38 = src2.new(src)(v1)

return {
    MatchEndMissionProgress = src3.connect(function(_, p9) -- line: 417
        local t27 = {}

        for v39, v40 in p9 do
            t27[v39] = v40
        end

        return t27
    end)(v38)
}
