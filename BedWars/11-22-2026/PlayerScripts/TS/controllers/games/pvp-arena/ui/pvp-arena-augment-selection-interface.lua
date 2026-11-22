-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, Countdown, DarkBackground, DeviceUtil = out.Button, out.Countdown, out.DarkBackground, out.DeviceUtil
local Empty, Padding, ScaleComponent, AudioManager = out.Empty, out.Padding, out.ScaleComponent, out.AudioManager
local TimedProgressBar, UIUtil = out.TimedProgressBar, out.UIUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PvPArenaAugmentCard = RuntimeLib.import(script, script.Parent, "pvp-arena-augment-card").PvPArenaAugmentCard

local function v1(p1, p2) -- line: 23
    -- upvalues: Button (copy), Countdown (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), Padding (copy), ScaleComponent (copy), AudioManager (copy), TimedProgressBar (copy), UIUtil (copy), Maid (copy), src (copy), Players (copy), BedwarsImageId (copy), default (copy), GameSound (copy), PvPArenaAugmentCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local userIdAugmentMap = p1.userIdAugmentMap

    if userIdAugmentMap ~= nil then
        userIdAugmentMap = userIdAugmentMap[Players.LocalPlayer.UserId]

        if userIdAugmentMap ~= nil then
            userIdAugmentMap = #userIdAugmentMap
        end
    end

    if userIdAugmentMap == nil then
        userIdAugmentMap = 0
    end

    local v4 = useState(userIdAugmentMap)
    local v5, v6 = useState(false)
    local v7 = src.createRef()
    local v8 = src.createRef()
    local v9 = src.createRef()

    useEffect(function() -- line: 44
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v7 (copy), v8 (copy), v9 (copy), UIUtil (copy), Players (copy)
        local userIdAugmentMap = p1.userIdAugmentMap

        if userIdAugmentMap ~= nil then
            userIdAugmentMap = userIdAugmentMap[Players.LocalPlayer.UserId]

            if userIdAugmentMap ~= nil then
                userIdAugmentMap = #userIdAugmentMap
            end
        end

        if userIdAugmentMap == nil then
            userIdAugmentMap = 0
        end

        if userIdAugmentMap <= v4 then
            return nil
        end

        v3(false)

        local v10 = v8:getValue()
        local v11 = v9:getValue()

        if not v10 or not v11 then
            return nil
        end

        UIUtil:setContainerTransparency(v10, 1, {
            onSetTweenInfo = TweenInfo.new(0.3)
        })
        UIUtil:setContainerTransparency(v11, 1, {
            onSetTweenInfo = TweenInfo.new(0.3)
        })

        local v12 = v7:getValue()

        task.delay(1, function() -- line: 73
            -- upvalues: v12 (copy), UIUtil (copy)
            if v12 then
                UIUtil:setContainerTransparency(v12, 1, {
                    onSetTweenInfo = TweenInfo.new(0.3)
                })
            end
        end)
    end, { p1.userIdAugmentMap })
    useEffect(function() -- line: 81
        -- upvalues: p1 (copy), v6 (copy), Maid (copy)
        local v13 = Maid.new()
        local v14 = task.delay(#p1.Augments * 0.33, function() -- line: 83
            -- upvalues: v6 (copy)
            v6(true)
        end)

        v13:GiveTask(function() -- line: 86
            -- upvalues: v14 (copy)
            if v14 then
                task.cancel(v14)
            end
        end)

        return function() -- line: 91
            -- upvalues: v13 (copy)
            v13:DoCleaning()
        end
    end, {})

    local t1 = {}
    local v15 = #t1
    local t2 = {
        ResetOnSpawn = false,
        Enabled = not v2,
        DisplayOrder = 900,
        [src.Ref] = v7
    }
    local t3 = {}
    local v16 = #t3
    local t4 = {
        AppId = "PvPArenaAugmentVotingInterface",
        BackgroundTransparency = 0.4,
        DisableCloseOnClick = true,
        OnClick = function() -- OnClick | line: 108
            return false
        end,
        ImageButtonProps = {
            Modal = true
        }
    }
    local t5 = {}
    local _ = #t5
    local t6 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(914, 915),
        Position = UDim2.fromScale(0.5, 0.47),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t8 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(914, 915),
            PowerRelationshipPastMaximum = DeviceUtil.isSmallScreen() and 1 or 0.7,
            ScreenPadding = Vector2.new(403, DeviceUtil.isSmallScreen() and 50 or 168)
        })
    }
    local v17 = #t8
    local t9 = {
        Size = UDim2.fromScale(1, 0.9),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.125)
        }, {
            src.createElement("UIListLayout", {
                SortOrder = "LayoutOrder",
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement("TextLabel", {
                Text = "SELECT YOUR RELIC",
                Size = UDim2.fromScale(1, 0.7),
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                TextColor3 = Color3.fromRGB(240, 240, 240),
                Font = "SourceSansBold",
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                [src.Ref] = v9
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 48
                })
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(1, 0.25),
                LayoutOrder = 1,
                [src.Ref] = v8
            }, {
                src.createElement(TimedProgressBar, {
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.65, 0.7),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    EndTime = p1.SelectionEndTime,
                    ProgressBarConfig = {
                        Flip = true,
                        GradientRotation = 180,
                        BarGradient = ColorSequence.new(Color3.fromHex("33B6FF"), Color3.fromHex("C8EBFF"))
                    }
                }),
                src.createElement(Countdown, {
                    EndTime = p1.SelectionEndTime,
                    TextLabel = {
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.1, 1),
                        Position = UDim2.fromScale(0.8, 0.5),
                        AnchorPoint = Vector2.new(0, 0.5)
                    },
                    CountdownConfig = {
                        minutes = false,
                        hours = false,
                        days = false
                    }
                })
            })
        })
    }
    local _ = #t10
    local Augments = p1.Augments

    local function v18(p3, p4) -- line: 205
        -- upvalues: p1 (copy), v4 (copy), v5 (copy), src (copy), Players (copy), PvPArenaAugmentCard (copy)
        local t11 = {
            Augment = p3
        }

        if not p1.userIdAugmentMap or not p1.userIdAugmentMap[Players.LocalPlayer.UserId] then
            t11.Active = false
        else
            local v19 = #p1.userIdAugmentMap[Players.LocalPlayer.UserId]

            if v19 == nil then
                v19 = 0
            end

            t11.Active = not (v19 < v4) and p1.userIdAugmentMap[Players.LocalPlayer.UserId][v4 + 1] == p3
        end

        t11.Position = UDim2.fromScale(0.5, 0.33 * p4)
        t11.OnClickEnabled = v5
        t11.CardNumber = p4

        return src.createElement(PvPArenaAugmentCard, t11)
    end

    local v20 = table.create(#Augments)

    for v21, v22 in Augments do
        v20[v21] = v18(v22, v21 - 1, Augments)
    end

    local t12 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.825)
    }
    local t13 = {}
    local v23 = #t13

    for v24, v25 in v20 do
        t13[v23 + v24] = v25
    end

    t10.PvPArenaAugmentContainer = src.createElement("Frame", t12, t13)
    t8[v17 + 1] = src.createElement(Empty, t9, t10)
    t8[v17 + 2] = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.1),
        Position = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 50)
        }),
        src.createElement(Button, {
            Size = UDim2.fromOffset(200, 75),
            OnClick = function() -- OnClick | line: 272
                -- upvalues: v5 (copy), default (copy)
                if not v5 then
                    return nil
                end

                default.Client:Get("PvPArenaAugmentRerollRequest"):SendToServer()
            end
        }, {
            src.createElement(Padding, {
                Padding = {
                    Left = 10,
                    Right = 10,
                    Top = 10,
                    Bottom = 10
                }
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                Padding = UDim.new(0.1, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(0.5, 1),
                Image = BedwarsImageId.ROTATE_RIGHT_SOLID,
                ScaleType = Enum.ScaleType.Fit,
                ImageTransparency = p1.Rerolls > 0 and 0 or 0.5
            }),
            src.createElement("TextLabel", {
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                TextScaled = true,
                BackgroundTransparency = 1,
                Text = tostring(p1.Rerolls) .. " Rerolls",
                Size = UDim2.fromScale(0.5, 1),
                TextColor3 = Color3.fromRGB(240, 240, 240),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextTransparency = p1.Rerolls > 0 and 0 or 0.5
            })
        }),
        src.createElement(Button, {
            Text = "<b>Hide Relic Voting</b>",
            LayoutOrder = 2,
            Size = UDim2.fromOffset(200, 75),
            TextLabel = {
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            },
            OnClick = function() -- OnClick | line: 319
                -- upvalues: v3 (copy), AudioManager (copy), GameSound (copy)
                v3(true)
                AudioManager:playAudio(GameSound.UI_CLICK_2)
            end
        })
    })
    t5.PvPArenaAugmentVotingInterface = src.createElement("Frame", t6, t8)
    t3[v16 + 1] = src.createElement(DarkBackground, t4, t5)
    t1[v15 + 1] = src.createElement("ScreenGui", t2, t3)

    local t19 = {
        ResetOnSpawn = false,
        DisplayOrder = 901
    }

    if v2 then
        local userIdAugmentMap = p1.userIdAugmentMap

        if userIdAugmentMap ~= nil then
            userIdAugmentMap = userIdAugmentMap[Players.LocalPlayer.UserId]

            if userIdAugmentMap ~= nil then
                userIdAugmentMap = #userIdAugmentMap
            end
        end

        if userIdAugmentMap == nil then
            userIdAugmentMap = 0
        end

        t19.Enabled = userIdAugmentMap <= v4
    else
        t19.Enabled = v2
    end

    t1[v15 + 2] = src.createElement("ScreenGui", t19, {
        src.createElement(Button, {
            Text = "<b>Show Relic Voting</b>",
            LayoutOrder = 2,
            Size = UDim2.fromOffset(200, 50),
            Position = UDim2.fromScale(0.5, 0.875),
            AnchorPoint = Vector2.new(0.5, 1),
            TextLabel = {
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            },
            OnClick = function() -- OnClick | line: 359
                -- upvalues: v3 (copy), AudioManager (copy), GameSound (copy)
                v3(false)
                AudioManager:playAudio(GameSound.UI_CLICK_2)
            end
        })
    })

    return src.createFragment(t1)
end

local v33 = src2.new(src)(v1)

return {
    PvPArenaAugmentSelectionInterface = src3.connect(function(p5, p6) -- line: 369
        local t21 = {}

        for v34, v35 in p6 do
            t21[v34] = v35
        end

        local pvpArena = p5.Bedwars.pvpArena

        t21.userIdAugmentMap = if pvpArena ~= nil then pvpArena.userIdAugmentMap else pvpArena

        return t21
    end)(v33)
}
