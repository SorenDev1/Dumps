-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DarkBackground, DeviceUtil = out.ButtonComponent, out.ColorUtil, out.DarkBackground, out.DeviceUtil
local Empty, Padding, AudioManager, TimedProgressBar = out.Empty, out.Padding, out.AudioManager, out.TimedProgressBar
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local tableutil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tableutil")
local MatchDraftPlayerRow = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "game", "pregame", "draft", "ui", "match-draft-player-row").MatchDraftPlayerRow
local CircleCountdown = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "circle-countdown").CircleCountdown
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KitPoolFrame = RuntimeLib.import(script, script.Parent, "kit-pool-frame").KitPoolFrame
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v2(p1, p2) -- line: 29
    -- upvalues: Flamework (copy), ButtonComponent (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), TimedProgressBar (copy), v1 (copy), src (copy), Players (copy), Workspace (copy), tableutil (copy), MatchDraftPlayerRow (copy), CircleCountdown (copy), BedwarsKit (copy), default (copy), GameSound (copy), KitPoolFrame (copy), images (copy)
    local _, _, _, useMemo = p2.useEffect, p2.useState, p2.useValue, p2.useMemo
    local myTeam = p1.store.Game.myTeam
    local v3

    for v4, v5 in p1.store.Game.teams do
        local _ = v4 - 1

        if v5.id ~= (if myTeam == nil then myTeam else myTeam.id) == true then
            v3 = v5
            break
        end

        v3 = nil
    end

    if not myTeam or not v3 then
        return src.createFragment()
    end

    local v6 = src.createRef()
    local v7 = src.createRef()
    local v8 = src.createRef()

    local function v9(p3) -- line: 60
        -- upvalues: Flamework (copy), DeviceUtil (copy), AudioManager (copy), default (copy), GameSound (copy)
        if not p3 or DeviceUtil.isHoarceKat() then
            return nil
        end

        local v10 = default.Client:Get("SwapKit"):CallServer(p3)

        if if v10 == nil then v10 else v10.success then
            AudioManager:playAudio(GameSound.UI_CLICK)

            return
        end

        local v11 = if v10 == nil then v10 else v10.message

        if v11 ~= "" and v11 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = v10.message
            })

            return nil
        end

        return nil
    end

    local function v12() -- line: 87
        -- upvalues: Flamework (copy), DeviceUtil (copy), AudioManager (copy), default (copy), GameSound (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v13 = default.Client:Get("RerollKit"):CallServer()

        if if v13 == nil then v13 else v13.success then
            AudioManager:playAudio(GameSound.UI_CLICK)

            return
        end

        local v14 = if v13 == nil then v13 else v13.message

        if v14 ~= "" and v14 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = v13.message
            })

            return nil
        end

        return nil
    end

    local v15 = tableutil.Reverse(p1.store.ARKDraft.kitPool)
    local v16 = #v15
    local n1 = 0
    local v17 = false

    while true do
        if v17 then
            n1 += 1
        else
            v17 = true
        end

        if n1 < 8 - v16 then
            table.insert(v15, {
                othersCooldownExpireTime = -1,
                prevSelectionUserCooldownExpireTime = -1,
                prevSelectionUser = -1,
                kit = BedwarsKit.NONE
            })
            continue
        end

        break
    end

    local t2 = {
        DisplayOrder = 1500,
        IgnoreGuiInset = true
    }
    local t3 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local _ = #t3
    local t4 = {
        AutoButtonColor = false,
        Modal = true,
        Size = UDim2.fromScale(1, 1),
        Image = images.ui.kit_selection.kit_draft_icon,
        ScaleType = Enum.ScaleType.Crop
    }
    local t5 = {
        ARKSDraftAppBackgroundTint = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            HeaderPane = src.createElement("Frame", {
                Transparency = 0.2,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 0.25),
                BackgroundColor3 = ColorUtil.BLACK
            }),
            LeftPane = src.createElement("Frame", {
                Transparency = 0.2,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.25, 0.75),
                Position = UDim2.fromScale(0, 0.25),
                BackgroundColor3 = ColorUtil.BLACK
            }),
            RightPane = src.createElement("Frame", {
                Transparency = 0.2,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.25, 0.75),
                Position = UDim2.fromScale(1, 0.25),
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = ColorUtil.BLACK
            }),
            CenterBodyPane = src.createElement("Frame", {
                Transparency = 0.2,
                BorderSizePixel = 0,
                ZIndex = 1,
                Size = UDim2.fromScale(0.5, 0.75),
                Position = UDim2.fromScale(0.5, 0.25),
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundColor3 = ColorUtil.BLACK
            })
        }),
        BackgroundGradient = src.createElement("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK,
            [src.Ref] = v6
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.625, 1),
                    NumberSequenceKeypoint.new(1, 0.3)
                }),
                Color = ColorSequence.new(ColorUtil.WHITE)
            })
        }),
        HeaderContainer = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.25),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0)
        }, {
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.5, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                PhaseTitleContainer = src.createElement(Empty, {
                    Size = UDim2.fromScale(1, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.fromScale(0.5, 0),
                    [src.Ref] = v7
                }),
                useMemo(function() -- line: 213
                    -- upvalues: p1 (copy), Empty (copy), TimedProgressBar (copy), src (copy), Workspace (copy), CircleCountdown (copy), GameSound (copy)
                    return src.createFragment({
                        CountdownSection = src.createElement(Empty, {
                            Size = UDim2.fromScale(1, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.68)
                        }, {
                            src.createElement(Empty, {
                                Size = UDim2.new(0.45, 0, 0.15, 0),
                                AnchorPoint = Vector2.new(0, 0.5),
                                Position = UDim2.fromScale(0, 0.5)
                            }, {
                                src.createElement("UIPadding", {
                                    PaddingRight = UDim.new(0.1, 0),
                                    PaddingLeft = UDim.new(0.1, 0)
                                }),
                                src.createElement(TimedProgressBar, {
                                    Rotation = 180,
                                    Size = UDim2.fromScale(1, 1),
                                    StartTime = Workspace:GetServerTimeNow(),
                                    EndTime = p1.store.Game.startTime,
                                    BackgroundColor3 = Color3.fromRGB(64, 5, 5),
                                    ProgressBarConfig = {
                                        GradientRotation = 180,
                                        Flip = true,
                                        BarGradient = ColorSequence.new({
                                            ColorSequenceKeypoint.new(0, Color3.fromRGB(66, 0, 0)),
                                            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 56, 56))
                                        })
                                    }
                                })
                            }),
                            src.createElement(CircleCountdown, {
                                OnlyPlaySoundLastNSec = 10,
                                EndTime = p1.store.Game.startTime,
                                FrameProps = {
                                    ZIndex = 3,
                                    Size = UDim2.fromScale(0.2, 0.9),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    AnchorPoint = Vector2.new(0.5, 0.5)
                                },
                                PlayCustomSoundAtTime = {
                                    timeLeftSec = 3,
                                    sound = GameSound.LTM_GOAL_MOVING_SOUND
                                }
                            }),
                            src.createElement(Empty, {
                                Size = UDim2.new(0.45, 0, 0.15, 0),
                                AnchorPoint = Vector2.new(1, 0.5),
                                Position = UDim2.fromScale(1, 0.5)
                            }, {
                                src.createElement("UIPadding", {
                                    PaddingRight = UDim.new(0.1, 0),
                                    PaddingLeft = UDim.new(0.1, 0)
                                }),
                                src.createElement(TimedProgressBar, {
                                    Size = UDim2.fromScale(1, 1),
                                    StartTime = Workspace:GetServerTimeNow(),
                                    EndTime = p1.store.Game.startTime,
                                    BackgroundColor3 = Color3.fromRGB(64, 5, 5),
                                    ProgressBarConfig = {
                                        GradientRotation = 180,
                                        Flip = true,
                                        BarGradient = ColorSequence.new({
                                            ColorSequenceKeypoint.new(0, Color3.fromRGB(66, 0, 0)),
                                            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 56, 56))
                                        })
                                    }
                                })
                            })
                        })
                    })
                end, { p1.store.Game.startTime })
            })
        })
    }
    local _ = #t5
    local t8 = {
        Size = UDim2.fromScale(1, 0.75),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.25)
    }
    local t9 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0.04, 0),
            PaddingLeft = UDim.new(0.04, 0),
            PaddingRight = UDim.new(0.04, 0)
        })
    }
    local _ = #t9
    local v19 = if myTeam == nil then myTeam else myTeam.members
    local v20 = v1.values(v19)

    local function v21(p4) -- line: 304
        -- upvalues: p1 (copy), myTeam (copy), DeviceUtil (copy), src (copy), Players (copy), MatchDraftPlayerRow (copy)
        local v22 = not not (DeviceUtil.isHoarceKat() or p4.userId == Players.LocalPlayer.UserId)
        local kitSelection = p1.store.ARKDraft.kitSelection
        local userId = p4.userId
        local t10 = {}
        local t11 = {
            KitLockedIn = true,
            Player = p4,
            Kit = kitSelection[tostring(userId)]
        }

        t11.TeamColor = if myTeam ~= nil then myTeam.color else myTeam
        t10.CardData = t11
        t10.LayoutOrder = v22 and 0 or 1
        t10.HideBanBox = true

        return src.createElement(MatchDraftPlayerRow, t10)
    end

    local v25 = table.create(#v20)

    for v26, v27 in v20 do
        v25[v26] = v21(v27, v26 - 1, v20)
    end

    local t12 = {
        Size = UDim2.fromScale(0.22, 1),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0)
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0.02, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v28 = #t13

    for v29, v30 in v25 do
        t13[v28 + v29] = v30
    end

    t9.Team1Column = src.createElement(Empty, t12, t13)

    local t14 = {
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0),
        [src.Ref] = v8
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            Padding = UDim.new(0.01, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v31 = #t15
    local t16 = {
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 0.9)
    }
    local t17 = {
        src.createElement("TextLabel", {
            Text = "Available Kits",
            RichText = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextStrokeTransparency = 1,
            TextWrapped = true,
            TextScaled = true,
            Size = UDim2.fromScale(1, 0.1),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0.1),
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextColor3 = ColorUtil.WHITE
        })
    }
    local _ = #t17

    local function v32(_, p6) -- line: 388
        return p6 < 4
    end

    local t18 = {}
    local n2 = 0

    for v33, v34 in v15 do
        if v33 - 1 < 4 == true then
            n2 += 1
            t18[n2] = v34
        end
    end

    local function v35(p7, p8) -- line: 401
        -- upvalues: v9 (copy), src (copy), Players (copy), BedwarsKit (copy), KitPoolFrame (copy)
        local t19 = {
            Kit = if p7.kit == BedwarsKit.NONE then nil else p7.kit,
            FrameProps = {
                Size = UDim2.fromScale(0.25, 1),
                Position = UDim2.fromScale(0.25 * p8, 0),
                AnchorPoint = Vector2.new(0, 0)
            },
            OnClick = function() -- OnClick | line: 409
                -- upvalues: p7 (copy), v9 (copy)
                return v9(p7.kit)
            end,
            CooldownExpireTime = if (if p7 == nil then p7 else p7.prevSelectionUser) == Players.LocalPlayer.UserId then p7.prevSelectionUserCooldownExpireTime else p7.othersCooldownExpireTime
        }

        return src.createElement(KitPoolFrame, t19)
    end

    local v37 = table.create(#t18)

    for v38, v39 in t18 do
        v37[v38] = v35(v39, v38 - 1, t18)
    end

    local t20 = {
        Size = UDim2.fromScale(1, 0.3),
        Position = UDim2.fromScale(0, 0.2)
    }
    local t21 = {}
    local v40 = #t21

    for v41, v42 in v37 do
        t21[v40 + v41] = v42
    end

    t17.UpperContainer = src.createElement(Empty, t20, t21)

    local function v43(_, p10) -- line: 436
        return p10 >= 4
    end

    local t22 = {}
    local n3 = 0

    for v44, v45 in v15 do
        if v44 - 1 >= 4 == true then
            n3 += 1
            t22[n3] = v45
        end
    end

    local function v46(p11, p12) -- line: 449
        -- upvalues: v9 (copy), src (copy), Players (copy), BedwarsKit (copy), KitPoolFrame (copy)
        local t23 = {
            Kit = if p11.kit == BedwarsKit.NONE then nil else p11.kit,
            FrameProps = {
                Size = UDim2.fromScale(0.25, 1),
                Position = UDim2.fromScale(0.25 * p12, 0),
                AnchorPoint = Vector2.new(0, 0)
            },
            OnClick = function() -- OnClick | line: 459
                -- upvalues: p11 (copy), v9 (copy)
                return v9(p11.kit)
            end,
            CooldownExpireTime = if (if p11 == nil then p11 else p11.prevSelectionUser) == Players.LocalPlayer.UserId then p11.prevSelectionUserCooldownExpireTime else p11.othersCooldownExpireTime
        }

        return src.createElement(KitPoolFrame, t23)
    end

    local v48 = table.create(#t22)

    for v49, v50 in t22 do
        v48[v49] = v46(v50, v49 - 1, t22)
    end

    local t24 = {
        Size = UDim2.fromScale(1, 0.3),
        Position = UDim2.fromScale(0, 0.5)
    }
    local t25 = {}
    local v51 = #t25

    for v52, v53 in v48 do
        t25[v51 + v52] = v53
    end

    t17.BottomContainer = src.createElement(Empty, t24, t25)
    t15.KitSelectionListContainer = src.createElement(Empty, t16, t17)

    local t26 = {
        Size = UDim2.fromScale(0.4, 0.1)
    }

    t26.Text = "Reroll (" .. tostring(if DeviceUtil.isHoarceKat() then 0 else p1.store.ARKDraft.playerRerolls[tostring(Players.LocalPlayer.UserId)]) .. "/2)"
    t26.BackgroundColor3 = ColorUtil.WHITE
    t26.BackgroundTransparency = 0.5

    t26.OnClick = function() -- line: 502
        -- upvalues: v12 (copy)
        return v12()
    end

    t26.TextScaled = true
    t26.LayoutOrder = 1
    t15[v31 + 1] = src.createElement(ButtonComponent, t26, {
        src.createElement(Padding, {
            Padding = UDim.new(0.15, 0)
        })
    })
    t9.KitSelection = src.createElement(Empty, t14, t15)
    t5.BodyContainer = src.createElement(Empty, t8, t9)
    t3.ARKSDraftAppBackground = src.createElement("ImageButton", t4, t5)

    return src.createElement("ScreenGui", t2, t3)
end

local v55 = src2.new(src)(v2)

return {
    AllRandomKitDraftApp = src3.connect(function(p13, p14) -- line: 518
        local t27 = {}

        for v56, v57 in p14 do
            t27[v56] = v57
        end

        t27.store = p13

        return t27
    end)(v55)
}
