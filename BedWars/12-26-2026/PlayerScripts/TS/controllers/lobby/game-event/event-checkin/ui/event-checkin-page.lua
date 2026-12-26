-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ButtonComponent, ColorUtil, ConfettiExplosion = out.AutoCanvasScrollingFrame, out.ButtonComponent, out.ColorUtil, out.ConfettiExplosion
local Countdown, DeviceUtil, Empty, Padding = out.Countdown, out.DeviceUtil, out.Empty, out.Padding
local ResetTime, ShineEffect, AudioManager = out.ResetTime, out.ShineEffect, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "reward", "ui", "reward-showcase").RewardShowcase
local getCheckInSystemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "checkin-system", "checkin-system-meta").getCheckInSystemMeta
local CheckInUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "checkin-system", "checkin-util").CheckInUtil
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 29
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), ColorUtil (copy), ConfettiExplosion (copy), Countdown (copy), DeviceUtil (copy), Empty (copy), Padding (copy), ResetTime (copy), ShineEffect (copy), AudioManager (copy), KnitClient (copy), src (copy), RewardShowcase (copy), getCheckInSystemMeta (copy), CheckInUtil (copy), EventMeta (copy), EventUtil (copy), BedwarsImageId (copy), default (copy), GameSound (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4 = EventMeta[p1.EventType]
    local v5 = getCheckInSystemMeta(p1.CheckInSystem)
    local v6 = if p1.checkInData then CheckInUtil.hasCheckedIn(p1.checkInData, p1.CheckInSystem) else false
    local _math = math
    local v7 = os.time()
    local timePeriod = v5.timePeriod

    if timePeriod ~= nil then
        timePeriod = timePeriod.startTime
    end

    if timePeriod == nil then
        timePeriod = v4.startDate
    end

    local v8 = (v7 - timePeriod) / 86400
    local v9 = _math.ceil(v8)
    local checkInData = p1.checkInData

    if checkInData ~= nil then
        checkInData = #checkInData.checkIns
    end

    if checkInData == nil then
        checkInData = 0
    end

    local v10 = v9 - checkInData
    local v11 = ResetTime.new(v4.startDate):getNextDailyResetTime()

    useEffect(function() -- line: 59
        -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy)
        if not p1.checkInData and not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.CheckinController:requestCheckInData(p1.CheckInSystem)
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.01, 0)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.02, 0),
            PaddingBottom = UDim.new(0.02, 0),
            PaddingLeft = UDim.new(0.02, 0),
            PaddingRight = UDim.new(0.02, 0)
        })
    }
    local v12 = #t2
    local t3 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.875)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        })
    }
    local _ = #t4
    local rewards = v5.rewards

    if rewards ~= nil then
        local function v13(p3, p4) -- line: 97
            -- upvalues: p1 (copy), v2 (copy), ColorUtil (copy), ConfettiExplosion (copy), src (copy), RewardShowcase (copy), BedwarsImageId (copy), Theme (copy)
            local checkInData = p1.checkInData

            if checkInData ~= nil then
                checkInData = #checkInData.checkIns
            end

            if checkInData == nil then
                checkInData = 0
            end

            local v14 = p4 < checkInData
            local v15 = checkInData == p4
            local v16 = p4 >= 0 and p4 == checkInData - 1
            local t5 = {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Theme.backgroundPrimary
            }
            local t9 = {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 3)
                }),
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Color = if v15 then Color3.fromRGB(155, 202, 240) else Color3.fromRGB(155, 159, 240),
                    Transparency = v14 and 1 or 0
                }),
                src.createElement("Frame", {
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    Size = UDim2.fromScale(1, 0.15),
                    BackgroundColor3 = if v15 then Color3.fromRGB(155, 202, 240) else Color3.fromRGB(155, 159, 240)
                }, {
                    src.createElement("TextLabel", {
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        TextYAlignment = "Center",
                        TextXAlignment = "Center",
                        ZIndex = 3,
                        Size = UDim2.fromScale(1, 0.8),
                        Text = tostring(p4 + 1),
                        TextColor3 = ColorUtil.WHITE,
                        Font = Enum.Font.SourceSansBold
                    })
                })
            }
            local v20 = #t9
            local v21 = v14 and src.createFragment({
                Background = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.3,
                    ZIndex = 4,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = ColorUtil.BLACK
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 3)
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        ZIndex = 4,
                        Size = UDim2.fromScale(0.4, 0.4),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = BedwarsImageId.CIRCLE_CHECK_SOLID,
                        ScaleType = Enum.ScaleType.Fit
                    })
                })
            })

            if v21 then
                t9[v20 + 1] = v21
            end

            local v22 = #t9

            v16 = v16 and v2 and src.createElement(ConfettiExplosion, {
                Lifetime = 1.45,
                ZIndex = 100,
                Size = UDim2.fromScale(7, 7),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })

            if v16 then
                t9[v22 + 1] = v16
            end

            t9[#t9 + 1] = src.createElement(RewardShowcase, {
                ZIndex = 3,
                Size = UDim2.fromScale(0.67, 0.67),
                Reward = p3,
                Position = UDim2.fromScale(0.5, 0.6),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })
            t9.GradientGlow = src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 1,
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, ColorUtil.BLACK),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(95, 202, 255))
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0.65)
                    })
                })
            })

            return src.createFragment({
                RewardCard = src.createElement("Frame", t5, t9)
            })
        end

        local v24 = table.create(#rewards)

        for v25, v26 in rewards do
            v24[v25] = v13(v26, v25 - 1, rewards)
        end

        rewards = v24
    end

    local t10 = {
        ScrollingFrameProps = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 1)
        }
    }
    local t11 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 2,
                Horizontal = 2
            }
        }),
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 5,
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            CellSize = UDim2.new(0, 112.52, 0, 93.12),
            CellPadding = UDim2.fromOffset(16, 16)
        })
    }
    local v27 = #t11

    for v28, v29 in rewards do
        t11[v27 + v28] = v29
    end

    t4.RewardList = src.createElement(AutoCanvasScrollingFrame, t10, t11)
    t2[v12 + 1] = src.createElement(Empty, t3, t4)

    local t12 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.95, 0.1)
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.025, 0)
        })
    }
    local v30 = #t13
    local t14 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.7, 1)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.025, 0)
        })
    }
    local v31 = #t15
    local v32 = v6 and src.createElement(Countdown, {
        EndTime = v11,
        TextLabel = {
            LayoutOrder = 3,
            RichText = false,
            Size = UDim2.fromScale(0.3, 1)
        }
    })

    if v32 then
        t15[v31 + 1] = v32
    end

    local _ = #t15
    local t16 = {
        BackgroundTransparency = 0,
        LayoutOrder = 3,
        Selectable = true,
        Size = UDim2.fromScale(0.4, 1),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Text = if not EventUtil.isEventRunning(p1.EventType) then "Event Ended" elseif v6 then "CHECKED IN" else "CHECK IN",
        BackgroundColor3 = if v6 then ColorUtil.darken(Theme.backgroundSuccess, 0.75) else Theme.backgroundSuccess,
        OnClick = function(_, _) -- OnClick | line: 282
            -- upvalues: p1 (copy), v3 (copy), AudioManager (copy), KnitClient (copy), EventUtil (copy), GameSound (copy)
            if not EventUtil.isEventRunning(p1.EventType) then
                return nil
            end

            KnitClient.Controllers.CheckinController:recordCheckIn(p1.CheckInSystem):andThen(function(p7) -- line: 287
                -- upvalues: v3 (copy), AudioManager (copy), GameSound (copy)
                if p7 then
                    task.spawn(function() -- line: 289
                        -- upvalues: AudioManager (copy), GameSound (copy)
                        AudioManager:playAudio(GameSound.TEAM_UPGRADE_PURCHASE)
                    end)
                    v3(true)
                end
            end)
        end,
        TextColor3 = ColorUtil.WHITE,
        TextTransparency = v6 and 0.3 or 0,
        Disabled = v6 or not EventUtil.isEventRunning(p1.EventType),
        CornerRadius = UDim.new(0, 3)
    }
    local t17 = {}
    local v33 = #t17
    local v34 = not v6 and src.createElement(ShineEffect)

    if v34 then
        t17[v33 + 1] = v34
    end

    local v35 = #t17
    local v36 = not v6 and src.createFragment({
        CustomButtonStroke = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = ColorUtil.WHITE
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromHex("#5DFF4F")),
                        ColorSequenceKeypoint.new(1, Color3.fromHex("#5DFF4F"))
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    })
                })
            })
        })
    })

    if v36 then
        t17[v35 + 1] = v36
    end

    t15.CheckInButton = src.createElement(ButtonComponent, t16, t17)
    t15.CheckInDesc = src.createElement("TextLabel", {
        Text = "(Automatically checks in when you play a match)",
        RichText = true,
        TextScaled = true,
        Font = "GothamBlack",
        BackgroundTransparency = 1,
        TextXAlignment = "Left",
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.3, 1),
        TextColor3 = ColorUtil.WHITE
    })
    t13[v30 + 1] = src.createElement(Empty, t14, t15)
    t13[v30 + 2] = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.3, 1)
    }, {
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.8, 1),
            Position = UDim2.fromScale(1, 0),
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = Theme.backgroundPrimary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement("Frame", {
                LayoutOrder = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.35, 0.7),
                BackgroundColor3 = Theme.backgroundTertiary
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 3)
                }),
                src.createElement("TextLabel", {
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.8, 0.7),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Text = tostring(v10),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            }),
            CatchUpDayButton = src.createElement(ButtonComponent, {
                Text = "CATCH UP",
                BackgroundTransparency = 0,
                LayoutOrder = 2,
                Selectable = true,
                Size = UDim2.fromScale(0.45, 0.7),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.5),
                BackgroundColor3 = Theme.mcGold,
                OnClick = function(_, _) -- OnClick | line: 395
                    -- upvalues: p1 (copy), v10 (copy), v6 (copy), Flamework (copy), AudioManager (copy), EventUtil (copy), default (copy), GameSound (copy)
                    if EventUtil.isEventRunning(p1.EventType) then
                        if v6 then
                            if v10 > 0 then
                                default.Client:Get("CatchUpMissedCheckIn"):CallServerAsync(p1.CheckInSystem):andThen(function(p10) -- line: 407
                                    -- upvalues: AudioManager (copy), GameSound (copy)
                                    if p10 then
                                        AudioManager:playAudio(GameSound.TEAM_UPGRADE_PURCHASE)
                                    end
                                end)
                            else
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                                    message = "You haven't missed any days!"
                                })
                            end

                            return
                        end

                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                            message = "Check In First!"
                        })
                    end

                    return nil
                end,
                Disabled = not EventUtil.isEventRunning(p1.EventType),
                TextColor3 = ColorUtil.WHITE,
                CornerRadius = UDim.new(0, 3)
            })
        })
    })
    t2[v12 + 2] = src.createElement(Empty, t12, t13)

    return src.createFragment({
        CheckInpage = src.createElement(Empty, t1, t2)
    })
end

local v38 = src2.new(src)(v1)

return {
    EventCheckinPage = src3.connect(function(p11, p12) -- line: 434
        local t22 = {}

        for v39, v40 in p12 do
            t22[v39] = v40
        end

        t22.checkInData = p11.Lobby.checkInData[p12.CheckInSystem]

        return t22
    end)(v38)
}
