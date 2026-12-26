-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, DeviceUtil = out.ColorUtil, out.Countdown, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "top-bar", "ui", "top-bar-theme").TopBarTheme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local MinigameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-util").MinigameUtil
local v2 = Color3.fromRGB(20, 40, 80)
local t1 = {
    {
        text = "1st",
        top = Color3.fromRGB(255, 240, 150),
        bottom = Color3.fromRGB(235, 160, 20)
    },
    {
        text = "2nd",
        top = Color3.fromRGB(245, 250, 255),
        bottom = Color3.fromRGB(165, 180, 200)
    },
    {
        text = "3rd",
        top = Color3.fromRGB(245, 180, 120),
        bottom = Color3.fromRGB(175, 95, 45)
    }
}
local v3 = Color3.fromRGB(255, 215, 80)

local function shadeGradient(p1, p2) -- line: 37
    -- upvalues: src (copy)
    return src.createElement("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new(p1, p2)
    })
end

local function loopTween(p3, p4, p5) -- line: 44
    -- upvalues: TweenService (copy)
    if p3 then
        local v4 = TweenService:Create(p3, p4, p5)

        v4:Play()

        return function() -- line: 50
            -- upvalues: v4 (copy)
            return v4:Cancel()
        end
    end

    return function() -- line: 46
    end
end

local function v5(p6, p7) -- line: 59
    -- upvalues: ColorUtil (copy), src (copy), images (copy), v2 (copy), t1 (copy), v3 (copy), shadeGradient (copy), loopTween (copy)
    local useEffect = p7.useEffect
    local v6 = t1[p6.Place + 1]
    local v7 = p6.Place == 0
    local Height = p6.Height
    local v8 = if v7 then 1.2 else 1
    local v9 = src.createRef()
    local v10 = src.createRef()
    local v11 = src.createRef()
    local v12 = src.createRef()

    useEffect(function() -- line: 70
        -- upvalues: Height (copy), v7 (copy), v9 (copy), v10 (copy), v11 (copy), v12 (copy), loopTween (copy)
        if not v7 then
            return nil
        end

        local v13 = UDim2.fromOffset(Height * 0.4, Height * 0.4)

        local function v14(p8) -- line: 75
            return TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, p8)
        end

        local t2 = {
            loopTween(v9:getValue(), TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, false, 1.4), {
                Offset = Vector2.new(1, 0)
            }),
            loopTween(v10:getValue(), TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                Transparency = 0
            }),
            loopTween(v11:getValue(), v14(0), {
                Rotation = 90,
                Size = v13
            }),
            (loopTween(v12:getValue(), v14(0.7), {
                Rotation = -90,
                Size = v13
            }))
        }

        return function() -- line: 89
            -- upvalues: t2 (copy)
            local function v15(p9) -- line: 90
                return p9()
            end

            for v16, v17 in t2 do
                local _ = v16 - 1

                v17()
            end

            return nil
        end
    end, {})

    local function v18(p10, p11) -- line: 99
        -- upvalues: src (copy), images (copy), v3 (copy)
        return src.createElement("ImageLabel", {
            Size = UDim2.fromOffset(0, 0),
            Position = p11,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = images.locker.armor_trims.sparkle_solid,
            ImageColor3 = v3,
            BackgroundTransparency = 1,
            ZIndex = 4,
            [src.Ref] = p10
        })
    end

    local t3 = {
        TextScaled = true,
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.fromOffset(Height * 0.85 * v8, Height * 0.42 * v8),
        AnchorPoint = Vector2.new(0.3, 0.5),
        Text = v6.text,
        TextColor3 = v2,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 3),
            PaddingRight = UDim.new(0, 3)
        }),
        shadeGradient(v6.top, v6.bottom)
    }
    local v19 = #t4
    local v20 = v7 and src.createElement("UIStroke", {
        Color = v3,
        Thickness = 2.5,
        Transparency = 0.7,
        [src.Ref] = v10
    })

    if v20 then
        t4[v19 + 1] = v20
    end

    local v21 = #t4
    local v22 = v7 and src.createFragment({
        Shine = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 3,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }),
            src.createElement("UIGradient", {
                Rotation = 20,
                Offset = Vector2.new(-1, 0),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.4, 1),
                    NumberSequenceKeypoint.new(0.5, 0.35),
                    NumberSequenceKeypoint.new(0.6, 1),
                    NumberSequenceKeypoint.new(1, 1)
                }),
                [src.Ref] = v9
            })
        })
    })

    if v22 then
        t4[v21 + 1] = v22
    end

    local v23 = #t4
    local v24 = v7 and v18(v11, UDim2.fromScale(1, 0))

    if v24 then
        t4[v23 + 1] = v24
    end

    local v25 = #t4
    local v26 = v7 and v18(v12, UDim2.fromScale(0, 1))

    if v26 then
        t4[v25 + 1] = v26
    end

    return src.createFragment({
        PlaceBadge = src.createElement("TextLabel", t3, t4)
    })
end

local v27 = src2.new(src)(v5)

local function getTeamChip(p12) -- line: 181
    -- upvalues: KnitClient (copy)
    local v28 = KnitClient.Controllers.MinigameTeamController:getTeam(p12)

    return if v28 then {
        color = v28.color
    } else nil
end

local function MinigameScoreBar(p13) -- line: 196
    -- upvalues: ColorUtil (copy), Countdown (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), src (copy), TopBarTheme (copy), v2 (copy), t1 (copy), v27 (copy)
    local v29 = if DeviceUtil.isSmallScreen() then 34 else 46

    local function v30(p14, p15, p16) -- line: 198
        -- upvalues: v29 (copy), src (copy)
        return src.createFragment({
            [p14] = src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(v29 * 0.7, v29 * 0.7),
                Text = p15,
                LayoutOrder = p16
            })
        })
    end

    local v31

    if p13.Scores then
        v31 = v1.entries(p13.Scores)

        local function v32(p17, p18) -- line: 215
            -- upvalues: p13 (copy)
            local v33 = p17[2]
            local v34 = p18[2]

            if p13.LowerIsBetter then
                return v33 < v34
            end

            return v34 < v33
        end

        table.sort(v31, v32)
    else
        v31 = {}
    end

    local v35 = #v31 > 1
    local t5 = {
        AutomaticSize = "XY",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(0, 0),
        Position = UDim2.new(0.5, 0, 0, if p13.EndTime == nil then v29 / 2 else v29 / 4),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, v29 / 3)
        })
    }
    local v36 = #t6
    local v37 = p13.EndTime ~= nil and src.createFragment({
        Timer = src.createElement("Frame", {
            AutomaticSize = "X",
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromOffset(0, v29),
            BackgroundColor3 = TopBarTheme.backgroundColor,
            BackgroundTransparency = TopBarTheme.backgroundTransparency
        }, {
            src.createElement("UICorner", {
                CornerRadius = TopBarTheme.cornerRadius
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, v29 / 3),
                PaddingRight = UDim.new(0, v29 / 3)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, v29 / 6)
            }),
            v30("TimerIcon", "⏳", 1),
            src.createElement(Countdown, {
                EndTime = p13.EndTime,
                TextLabel = {
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(v29 * 1.8, v29 * 0.75)
                },
                CountdownConfig = {
                    minutes = true,
                    hours = false,
                    days = false
                }
            }, {
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Color = v2
                })
            })
        })
    })

    if v37 then
        t6[v36 + 1] = v37
    end

    local _ = #t6

    local function v38(p19, p20) -- line: 289
        -- upvalues: p13 (copy), v30 (copy), v29 (copy), v31 (ref), v35 (copy), ColorUtil (copy), KnitClient (copy), src (copy), v2 (copy), t1 (copy), v27 (copy)
        local v39 = p19[1]
        local v40 = p19[2]
        local v41

        if p13.GetChip then
            v41 = p13.GetChip(v39)
        else
            local v42 = KnitClient.Controllers.MinigameTeamController:getTeam(v39)

            if v42 then
                v41 = {
                    color = v42.color
                }
            end
        end

        if not v41 then
            return nil
        end

        local t7 = {}
        local n1 = 0

        for v43, v44 in v31 do
            local _ = v43 - 1
            local v45 = v44[2]

            if (if p13.LowerIsBetter then v45 < v40 else v40 < v45) == true then
                n1 += 1
                t7[n1] = v44
            end
        end

        local v46 = #t7
        local v47 = if p13.FormatScore then p13.FormatScore(v40, v39) else tostring(v40)
        local v48 = v39 == p13.Mine
        local t8 = {
            AutomaticSize = "X",
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(0, v29),
            LayoutOrder = p20
        }
        local t9 = {}
        local v49 = #t9
        local t10 = {
            AutomaticSize = "X",
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(v29 * 2, v29),
            BackgroundColor3 = ColorUtil.WHITE
        }
        local v50 = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, v29 / 4)
        })
        local v51 = v41.color:Lerp(ColorUtil.WHITE, 0.3)
        local v52 = v41.color:Lerp(Color3.fromRGB(0, 0, 0), 0.2)
        local t11 = {
            v50,
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new(v51, v52)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, v29 / 5),
                PaddingRight = UDim.new(0, v29 / 4)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, v29 / 10)
            })
        }
        local v53 = #t11
        local v54 = v48 and src.createElement("UIStroke", {
            Thickness = 3,
            Color = ColorUtil.WHITE
        })

        if v54 then
            t11[v53 + 1] = v54
        end

        local v55 = #t11
        local v56 = v41.image ~= nil and src.createFragment({
            Image = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromOffset(v29 * 0.8, v29 * 0.8),
                Image = v41.image
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.5, 0)
                })
            })
        })

        if v56 then
            t11[v55 + 1] = v56
        end

        t11[#t11 + 1] = v30("ScoreIcon", p13.ScoreIcon, 2)

        local _ = #t11
        local t12 = {
            AutomaticSize = "X",
            Size = UDim2.fromOffset(0, v29)
        }

        t12.Text = if v47 == nil then "--" else v47
        t12.TextSize = v29 * 0.7
        t12.TextColor3 = ColorUtil.WHITE
        t12.FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy)
        t12.BackgroundTransparency = 1
        t12.LayoutOrder = 3
        t11.Score = src.createElement("TextLabel", t12, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = v2
            })
        })
        t9.Chip = src.createElement("Frame", t10, t11)

        local v57 = v35

        if v35 then
            v57 = v47 ~= nil and v46 < #t1 and src.createFragment({
                ["Place" .. tostring(v46)] = src.createElement(v27, {
                    Place = v46,
                    Height = v29
                })
            })
        end

        if v57 then
            t9[v49 + 1] = v57
        end

        local v58 = #t9
        local v59 = v48 and src.createFragment({
            YouTag = src.createElement("TextLabel", {
                Text = "YOU",
                TextScaled = true,
                BorderSizePixel = 0,
                ZIndex = 2,
                Size = UDim2.fromOffset(v29 * 1.1, v29 * 0.45),
                Position = UDim2.fromScale(0.5, 1),
                AnchorPoint = Vector2.new(0.5, 0.4),
                TextColor3 = v2,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.5, 0)
                })
            })
        })

        if v59 then
            t9[v58 + 1] = v59
        end

        return src.createFragment({
            ["Chip" .. tostring(v39)] = src.createElement("Frame", t8, t9)
        })
    end

    local t13 = {}
    local n2 = 0

    for v60, v61 in v31 do
        local v62 = v38(v61, v60 - 1, v31)

        if v62 ~= nil then
            n2 += 1
            t13[n2] = v62
        end
    end

    local t14 = {
        AutomaticSize = "X",
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromOffset(0, v29)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, v29 / 4)
        })
    }
    local v63 = #t15

    for v64, v65 in t13 do
        t15[v63 + v64] = v65
    end

    t6.Teams = src.createElement("Frame", t14, t15)

    return src.createFragment({
        ScoreBar = src.createElement("Frame", t5, t6)
    })
end

local function v66(p21, p22) -- line: 464
    -- upvalues: DeviceUtil (copy), KnitClient (copy), src (copy), Players (copy), MinigameUtil (copy), MinigameScoreBar (copy)
    local useState, useEffect = p22.useState, p22.useEffect
    local v67 = if DeviceUtil.isHoarceKat() then nil else MinigameUtil:getMinigameTeamIdByPlayer(Players.LocalPlayer)
    local v68, v69 = useState(nil)
    local v70 = useState(if p21.Minigame.duration == nil then nil else os.time() + p21.Minigame.duration)

    useEffect(function() -- line: 471
        -- upvalues: v69 (copy), DeviceUtil (copy), KnitClient (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local MinigameController = KnitClient.Controllers.MinigameController

        if MinigameController.scoreSnapshot then
            v69(MinigameController.scoreSnapshot)
        end

        local connection = MinigameController.scoreUpdateSignal:Connect(function(p23) -- line: 479
            -- upvalues: v69 (copy)
            v69(p23)
        end)

        return function() -- line: 482
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    return src.createFragment({
        SnowballDodgeballHud = src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 99,
            IgnoreGuiInset = true
        }, {
            src.createElement(MinigameScoreBar, {
                ScoreIcon = "👤",
                Scores = v68,
                Mine = v67,
                EndTime = v70,
                FormatScore = function(p24, p25) -- FormatScore | line: 497
                    -- upvalues: KnitClient (copy)
                    local v71 = KnitClient.Controllers.MinigameTeamController:getTeam(p25)

                    if v71 ~= nil then
                        v71 = #v71.players
                    end

                    if v71 == nil then
                        return (tostring(p24))
                    end

                    return tostring(p24) .. "/" .. tostring(v71)
                end
            })
        })
    })
end

return {
    MinigameScoreBar = MinigameScoreBar,
    MinigameTeamScoreHud = src2.new(src)(v66)
}
