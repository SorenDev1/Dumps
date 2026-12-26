-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DarkBackground, DeviceUtil = out.AutoSizedText, out.ColorUtil, out.DarkBackground, out.DeviceUtil
local Empty, AudioManager, TimedProgressBar, TooltipContainer = out.Empty, out.AudioManager, out.TimedProgressBar, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local KitShopItemList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "kit-shop", "ui", "lobby-kit-shop", "kit-shop-item-list").KitShopItemList
local CircleCountdown = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "circle-countdown").CircleCountdown
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local getBedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").getBedwarsClassMeta
local COMBINED_KIT_SELECTION_LENGTH = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "combined-kit", "combined-kit-constants").COMBINED_KIT_SELECTION_LENGTH
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 31
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), TimedProgressBar (copy), TooltipContainer (copy), KnitClient (copy), Maid (copy), src (copy), TweenService (copy), Workspace (copy), KitShopItemList (copy), CircleCountdown (copy), getQueueMeta (copy), BedwarsKit (copy), BedwarsKitMeta (copy), getBedwarsClassMeta (copy), COMBINED_KIT_SELECTION_LENGTH (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy), images (copy)
    local useEffect, useState, useMemo, useValue = p2.useEffect, p2.useState, p2.useMemo, p2.useValue
    local v2, v3 = useState(1)
    local v4 = useValue(v2)
    local v5, v6 = useState(if p1.SelectedKits then p1.SelectedKits[v2 + 1] else nil)
    local SelectedKits = p1.SelectedKits

    if not SelectedKits then
        SelectedKits = table.create(COMBINED_KIT_SELECTION_LENGTH, BedwarsKit.RANDOM)
    end

    local v7, v8 = useState(SelectedKits)
    local v9, v10 = useState("")
    local v11 = src.createRef()
    local t1 = {}

    local function v12(p3) -- line: 43
        -- upvalues: v4 (copy), v6 (copy), v8 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKit (copy)
        if not p3 then
            return false
        end

        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.CombinedKitDraftController:onKitSelect(p3, v4.value):andThen(function(p4) -- line: 49
                -- upvalues: v8 (copy), BedwarsKit (copy)
                local function v13(p5) -- line: 51
                    -- upvalues: BedwarsKit (copy)
                    if p5 == BedwarsKit.NONE then
                        return BedwarsKit.RANDOM
                    end

                    return p5
                end

                local v15 = table.create(#p4)

                for v16, v17 in p4 do
                    local _ = v16 - 1

                    if v17 == BedwarsKit.NONE then
                        v15[v16] = BedwarsKit.RANDOM
                    else
                        v15[v16] = v17
                    end
                end

                v8(v15)
            end)
        end

        v6(p3)

        return true
    end

    useEffect(function() -- line: 67
        -- upvalues: v2 (copy), v4 (copy)
        v4.value = v2
    end, { v2 })
    useEffect(function() -- line: 70
        -- upvalues: v3 (copy), v4 (copy), v5 (copy), v8 (copy), BedwarsKit (copy), COMBINED_KIT_SELECTION_LENGTH (copy)
        v8(function(p6) -- line: 71
            -- upvalues: v4 (copy), v5 (copy), BedwarsKit (copy)
            local t2 = {}
            local v18 = #t2

            table.move(p6, 1, #p6, v18 + 1, t2)

            local v19 = v5 or BedwarsKit.RANDOM
            local v20 = v4.value + 1

            if v19 == BedwarsKit.NONE then
                v19 = BedwarsKit.RANDOM
            end

            t2[v20] = v19

            return t2
        end)
        v3(function(p7) -- line: 80
            -- upvalues: v4 (copy), COMBINED_KIT_SELECTION_LENGTH (copy)
            local v21 = (p7 + 1) % COMBINED_KIT_SELECTION_LENGTH

            v4.value = v21

            return v21
        end)
    end, { v5 })
    useEffect(function() -- line: 86
        -- upvalues: v11 (copy), Maid (copy), TweenService (copy)
        local v22 = v11:getValue()

        if not v22 then
            return nil
        end

        local v23 = Maid.new()
        local v24 = TweenService:Create(v22, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0.25
        })
        local v25 = TweenService:Create(v22, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0.5
        })

        v23:GiveTask(v24.Completed:Connect(function() -- line: 98
            -- upvalues: v23 (copy), v25 (copy)
            v23:GiveTask(task.delay(0.5, function() -- line: 99
                -- upvalues: v25 (copy)
                v25:Play()
            end))
        end))
        v23:GiveTask(function() -- line: 103
            -- upvalues: v24 (copy)
            v24:Cancel()
            v24:Destroy()
        end)
        v23:GiveTask(v25.Completed:Connect(function() -- line: 107
            -- upvalues: v23 (copy), v24 (copy)
            v23:GiveTask(task.delay(0.5, function() -- line: 108
                -- upvalues: v24 (copy)
                v24:Play()
            end))
        end))
        v23:GiveTask(function() -- line: 112
            -- upvalues: v25 (copy)
            v25:Cancel()
            v25:Destroy()
        end)
        v24:Play()

        return function() -- line: 117
            -- upvalues: v22 (copy), v23 (copy)
            v23:Destroy()
            v22.Transparency = 0
        end
    end, {})
    useEffect(function() -- line: 122
        -- upvalues: t1 (copy), Maid (copy), TweenService (copy)
        local v26 = Maid.new()

        for _, v27 in t1 do
            local v28 = v27.ref:getValue()

            if v28 then
                local v29 = TweenService:Create(v28, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Transparency = 0.5
                })
                local v30 = TweenService:Create(v28, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Transparency = 0
                })

                v26:GiveTask(function() -- line: 135
                    -- upvalues: v28 (copy)
                    v28.Transparency = 0
                end)
                v26:GiveTask(v29.Completed:Connect(function() -- line: 138
                    -- upvalues: v26 (copy), v30 (copy)
                    v26:GiveTask(task.delay(0.5, function() -- line: 139
                        -- upvalues: v30 (copy)
                        v30:Play()
                    end))
                end))
                v26:GiveTask(function() -- line: 143
                    -- upvalues: v29 (copy)
                    v29:Cancel()
                    v29:Destroy()
                end)
                v26:GiveTask(v30.Completed:Connect(function() -- line: 147
                    -- upvalues: v26 (copy), v29 (copy)
                    v26:GiveTask(task.delay(0.5, function() -- line: 148
                        -- upvalues: v29 (copy)
                        v29:Play()
                    end))
                end))
                v26:GiveTask(function() -- line: 152
                    -- upvalues: v30 (copy)
                    v30:Cancel()
                    v30:Destroy()
                end)
                v29:Play()
            end
        end

        return function() -- line: 158
            -- upvalues: v26 (copy)
            v26:Destroy()
        end
    end, { v7, v2 })

    local v31 = useMemo(function() -- line: 162
        -- upvalues: p1 (copy)
        return p1.CustomMatch ~= nil
    end, { p1.CustomMatch })
    local v32 = useMemo(function() -- line: 165
        -- upvalues: p1 (copy), getQueueMeta (copy)
        local _math = math
        local startTime = p1.store.Game.startTime

        if startTime == nil then
            startTime = 0
        end

        local v33 = _math.max(startTime, 0)
        local queueType = p1.store.Game.queueType

        if queueType == nil then
            return v33
        end

        local _math2 = math
        local kitModelPreloadTime = getQueueMeta(queueType).kitModelPreloadTime

        if kitModelPreloadTime == nil then
            kitModelPreloadTime = 0
        end

        return v33 - _math2.max(kitModelPreloadTime, 0)
    end, {
        p1.store.Game.queueType,
        p1.store.Game.startTime
    })

    useEffect(function() -- line: 183
        -- upvalues: v10 (copy), v31 (copy), v32 (copy), Maid (copy)
        local v34 = Maid.new()

        if not v31 then
            v34:GiveTask(task.delay(v32 - os.time(), function() -- line: 186
                -- upvalues: v10 (copy)
                v10("Starting Match...")
            end))
        end

        v10(v31 and "Select your Kits..." or "Match Begins in...")

        return function() -- line: 191
            -- upvalues: v34 (copy)
            v34:Destroy()
        end
    end, { v31, v32 })

    local t3 = {
        DisplayOrder = 1500,
        IgnoreGuiInset = true
    }
    local t4 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local _ = #t4
    local t5 = {
        AutoButtonColor = false,
        Size = UDim2.fromScale(1, 1),
        Image = images.ui.kit_selection.kit_draft_icon,
        ScaleType = Enum.ScaleType.Crop
    }
    local t6 = {
        src.createElement("Frame", {
            Transparency = 0.5,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }),
        BackgroundGradient = src.createElement("Frame", {
            [src.Ref] = v11,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.WHITE,
            Transparency = 0.5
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
        Header = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.2)
        }, {
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                TextTransparency = 0,
                ZIndex = 10,
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, p1.CustomMatch and 0.5 or 0.22),
                Size = UDim2.fromScale(0.2, 0.4),
                Text = v9,
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Center,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }),
            if v31 then src.createFragment({
                GoBackIcon = src.createElement("ImageButton", {
                    LayoutOrder = 0,
                    Size = UDim2.fromScale(0.25, 0.25),
                    Image = BedwarsImageId.ARROW_LEFT,
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    ScaleType = Enum.ScaleType.Fit,
                    Rotation = 180,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.fromScale(0.95, 0.5),
                    ImageTransparency = 0.2,
                    BackgroundTransparency = 1,
                    [src.Event.MouseButton1Click] = function() -- line: 324
                        -- upvalues: KnitClient (copy)
                        KnitClient.Controllers.CombinedKitDraftController:unmountUI()
                    end
                })
            }) else useMemo(function() -- line: 246
                -- upvalues: v32 (copy), Empty (copy), TimedProgressBar (copy), src (copy), Workspace (copy), CircleCountdown (copy), GameSound (copy)
                return src.createFragment({
                    CountdownSection = src.createElement(Empty, {
                        Size = UDim2.fromScale(0.7, 0.5),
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
                                EndTime = v32,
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
                            EndTime = v32,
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
                                EndTime = v32,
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
            end, { v32 })
        })
    }
    local v37 = #t6
    local t10 = {
        Size = UDim2.fromScale(0.25, 0.8),
        Position = UDim2.fromScale(0, 0.2),
        AnchorPoint = Vector2.new(0, 0)
    }
    local t11 = {}
    local v38 = #t11

    local function v39(p8, p9) -- line: 339
        -- upvalues: v2 (copy), v3 (copy), v4 (copy), t1 (copy), AutoSizedText (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), TooltipContainer (copy), src (copy), BedwarsKitMeta (copy), getBedwarsClassMeta (copy), GameSound (copy), Theme (copy)
        local v40 = BedwarsKitMeta[p8]
        local v41 = if v40.kitClass == nil then nil else getBedwarsClassMeta(v40.kitClass)
        local v42 = src.createRef()

        table.insert(t1, {
            ref = v42,
            index = p9
        })

        local t13 = {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = if p9 == v2 then ColorUtil.darken(Theme.backgroundPrimary, 0.6) else ColorUtil.darken(Theme.backgroundPrimary, 0.2),
            BorderSizePixel = 0,
            Image = BedwarsKitMeta[p8].renderImage,
            [src.Event.MouseButton1Click] = function() -- line: 353
                -- upvalues: p9 (copy), v3 (copy), v4 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
                v4.value = p9
                v3(p9)
            end
        }
        local t14 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.03, 0)
            }),
            src.createElement("UIStroke", {
                Color = Color3.fromRGB(255, 255, 255),
                Thickness = p9 == v2 and 3 or 0,
                [src.Ref] = v42
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            KitNumber = src.createElement(Empty, {
                ZIndex = 10,
                Size = UDim2.fromScale(1, 0.16),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.035, 0)
                }),
                src.createElement(Empty, {
                    LayoutOrder = 0
                }),
                src.createElement("TextLabel", {
                    TextScaled = true,
                    TextXAlignment = "Left",
                    BackgroundTransparency = 1,
                    TextTransparency = 0,
                    ZIndex = 10,
                    LayoutOrder = 2,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.fromScale(0.8, 0.8),
                    Text = "Kit " .. tostring(p9 + 1),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            })
        }
        local _ = #t14
        local t18 = {
            BackgroundTransparency = 0.55,
            ZIndex = 10,
            Size = UDim2.fromScale(1, 0.16),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }
        local t19 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.035, 0)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.03, 0)
            }),
            src.createElement(Empty, {
                LayoutOrder = 0
            })
        }
        local v49 = #t19

        if v41 then
            v41 = v41.imageId ~= "" and src.createFragment({
                KitClass = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ScaleType = "Fit",
                    ImageTransparency = 0,
                    ZIndex = 10,
                    LayoutOrder = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(0.12, 0.75),
                    Image = v41.imageId
                }, {
                    src.createElement(TooltipContainer, {}, {
                        src.createElement(AutoSizedText, {
                            TextSize = 16,
                            Text = v41.display,
                            Font = Enum.Font.SourceSansBold
                        })
                    }),
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            })
        end

        if v41 then
            t19[v49 + 1] = v41
        end

        t19[#t19 + 1] = src.createElement("TextLabel", {
            TextScaled = true,
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            TextTransparency = 0,
            ZIndex = 10,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.fromScale(0.8, 0.8),
            Text = v40.name,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
        t14.KitNameTag = src.createElement("Frame", t18, t19)

        return src.createElement("ImageButton", t13, t14)
    end

    local v51 = table.create(#v7)

    for v52, v53 in v7 do
        v51[v52] = v39(v53, v52 - 1, v7)
    end

    local t20 = {
        Size = UDim2.fromScale(0.35, 0.75),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t21 = {
        src.createElement("UIListLayout", {
            VerticalFlex = "SpaceAround",
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.01, 0)
        })
    }
    local v54 = #t21

    for v55, v56 in v51 do
        t21[v54 + v55] = v56
    end

    t11[v38 + 1] = src.createElement(Empty, t20, t21)
    t6[v37 + 1] = src.createElement(Empty, t10, t11)
    t6[v37 + 2] = src.createElement(Empty, {
        Size = UDim2.fromScale(0.7, 0.8),
        Position = UDim2.fromScale(1, 0.2),
        AnchorPoint = Vector2.new(1, 0)
    }, {
        KitSelection = src.createElement(Empty, {
            Size = UDim2.fromScale(0.9, 1),
            Position = UDim2.fromScale(0.4, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Top",
                Padding = UDim.new(0.01, 0)
            }),
            src.createElement(KitShopItemList, {
                SelectionMode = "SELECTION_ONLY",
                Size = UDim2.fromScale(1, 0.9),
                store = p1.store,
                SelectedKit = v5,
                SetSelectedKit = v12
            })
        })
    })
    t4.CombinedKitDraftApp = src.createElement("ImageButton", t5, t6)

    return src.createElement("ScreenGui", t3, t4)
end

local v57 = src2.new(src)(v1)

return {
    CombinedKitDraftApp = src3.connect(function(p10, p11) -- line: 522
        local t22 = {}

        for v58, v59 in p11 do
            t22[v58] = v59
        end

        t22.store = p10
        t22.CustomMatch = p10.Game.customMatch

        return t22
    end)(v57)
}
