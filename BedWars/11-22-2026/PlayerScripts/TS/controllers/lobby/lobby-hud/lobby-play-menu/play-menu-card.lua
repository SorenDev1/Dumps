-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, AudioManager, TooltipContainer, UIUtil = out.Padding, out.AudioManager, out.TooltipContainer, out.UIUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getPlayMenuCardTagMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "play-menu", "play-menu-tag-meta").getPlayMenuCardTagMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 19
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), TooltipContainer (copy), UIUtil (copy), Maid (copy), src (copy), TweenService (copy), BedwarsImageId (copy), getPlayMenuCardTagMeta (copy), GameSound (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v2, v3 = useState(false)
    local v4, v5 = useState(nil)
    local v6 = src.createRef()
    local v7 = src.createRef()
    local v8 = src.createRef()
    local v9 = src.createRef()
    local v10 = src.createRef()
    local v11 = src.createRef()

    useEffect(function() -- line: 30
        -- upvalues: p1 (copy), v8 (copy), DeviceUtil (copy), UIUtil (copy)
        if p1.GamepadShouldAutoSelect and DeviceUtil.isGamepadControls() then
            UIUtil:selectGui((v8:getValue()))
        end
    end, { p1.GamepadShouldAutoSelect })
    useEffect(function() -- line: 36
        -- upvalues: p1 (copy), v6 (copy), v7 (copy), v8 (copy), UIUtil (copy), Maid (copy), TweenService (copy)
        local v13 = v6:getValue()
        local v14 = v7:getValue()
        local v15 = v8:getValue()

        if not (v13 and v14 and v15) then
            return nil
        end

        local v16 = Maid.new()

        v13.Position = UDim2.fromScale(0.5, -0.5)

        local v17 = UIUtil:setContainerTransparency(v13, 1, {
            onSetTweenInfo = TweenInfo.new(0)
        })

        v16:GiveTask(v17)
        v14.Transparency = 1
        v14.BackgroundTransparency = 1
        v14.ImageTransparency = 1
        v15.Transparency = 1
        v15.BackgroundTransparency = 1
        v15.ImageTransparency = 1
        v16:GiveTask(task.delay(p1.Index * 0.1 + 0.1, function() -- line: 55
            -- upvalues: v13 (copy), v16 (copy), v17 (copy), TweenService (copy)
            v17:DoCleaning()

            local v19 = TweenService:Create(v13, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Position = UDim2.fromScale(0.5, 0.5)
            })

            v19:Play()
            v16:GiveTask(function() -- line: 61
                -- upvalues: v19 (copy)
                v19:Cancel()
                v19:Destroy()
            end)
        end))

        return function() -- line: 66
            -- upvalues: v16 (copy)
            v16:DoCleaning()
        end
    end, { p1.Page })

    local function v20() -- line: 70
        -- upvalues: p1 (copy), v5 (copy), v7 (copy), v8 (copy), Maid (copy), TweenService (copy)
        local CardData = p1.CardData

        if CardData ~= nil then
            CardData = CardData.backgroundImages
        end

        if CardData ~= nil and #p1.CardData.backgroundImages ~= 0 then
            local v21 = v7:getValue()
            local v22 = v8:getValue()

            if #p1.CardData.backgroundImages ~= 1 and v21 and v22 then
                v5(p1.CardData.backgroundImages[1])

                local v23 = Maid.new()

                v23:GiveTask(task.spawn(function() -- line: 90
                    -- upvalues: v22 (copy), v23 (copy), p1 (copy), v5 (copy), TweenService (copy)
                    task.wait(p1.Index)

                    local n1 = 0

                    while true do
                        local backgroundImages = p1.CardData.backgroundImages
                        local v24 = n1 + 1
                        local v25 = backgroundImages[n1 % #p1.CardData.backgroundImages + 1]

                        v22.Image = v25
                        v22.ImageTransparency = 1

                        local v26 = TweenService:Create(v22, TweenInfo.new(1), {
                            ImageTransparency = 0
                        })

                        v26:Play()
                        v23:GiveTask(v26.Completed:Once(function() -- line: 105
                            -- upvalues: v25 (copy), v26 (copy), v5 (copy)
                            v5(v25)
                            v26:Destroy()
                        end))
                        v23:GiveTask(function() -- line: 109
                            -- upvalues: v26 (copy)
                            v26:Cancel()
                            v26:Destroy()
                        end)

                        local v27 = task.wait(5)

                        if v27 ~= 0 and v27 == v27 and v27 then
                            n1 = v24
                            continue
                        end

                        break
                    end
                end))

                return function() -- line: 117
                    -- upvalues: v23 (copy)
                    v23:Destroy()
                end
            end

            v5(p1.CardData.backgroundImages[1])
        end

        return nil
    end

    local CardData = p1.CardData

    if CardData ~= nil then
        CardData = CardData.backgroundImages
    end

    useEffect(v20, { CardData })
    useEffect(function() -- line: 126
        -- upvalues: p1 (copy), v2 (copy)
        if v2 and p1.OnHover then
            p1.OnHover(p1.QueueVariant, p1.CardData)
        end
    end, { v2 })
    useEffect(function() -- line: 131
        -- upvalues: v2 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), v10 (copy), v11 (copy), ColorUtil (copy), Maid (copy), TweenService (copy)
        local v28 = v6:getValue()
        local v29 = v8:getValue()
        local v30 = v7:getValue()
        local v31 = v9:getValue()
        local v32 = v10:getValue()
        local v33 = v11:getValue()
        local v34 = Maid.new()

        if v28 then
            local v36 = TweenService:Create(v28, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                Size = UDim2.fromScale(v2 and 1.05 or 1, v2 and 1.05 or 1)
            })

            v36:Play()
            v34:GiveTask(function() -- line: 144
                -- upvalues: v36 (copy)
                v36:Cancel()
                v36:Destroy()
            end)
        end

        if v29 then
            local v38 = TweenService:Create(v29, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                Size = UDim2.fromScale(v2 and 1.15 or 1, v2 and 1.15 or 1)
            })

            v38:Play()
            v34:GiveTask(function() -- line: 154
                -- upvalues: v38 (copy)
                v38:Cancel()
                v38:Destroy()
            end)
        end

        if v30 then
            local v40 = TweenService:Create(v30, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                Size = UDim2.fromScale(v2 and 1.15 or 1, v2 and 1.15 or 1)
            })

            v40:Play()
            v34:GiveTask(function() -- line: 164
                -- upvalues: v40 (copy)
                v40:Cancel()
                v40:Destroy()
            end)
        end

        if v31 then
            local v42 = TweenService:Create(v31, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                BackgroundColor3 = if v2 then ColorUtil.WHITE else ColorUtil.BLACK
            })

            v42:Play()
            v34:GiveTask(function() -- line: 174
                -- upvalues: v42 (copy)
                v42:Cancel()
                v42:Destroy()
            end)
        end

        if v32 then
            local v44 = TweenService:Create(v32, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                TextColor3 = if v2 then ColorUtil.brighten(ColorUtil.BLACK, 0.15) else ColorUtil.WHITE
            })

            v44:Play()
            v34:GiveTask(function() -- line: 184
                -- upvalues: v44 (copy)
                v44:Cancel()
                v44:Destroy()
            end)
        end

        if v33 then
            local v46 = TweenService:Create(v33, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                TextColor3 = if v2 then ColorUtil.brighten(ColorUtil.BLACK, 0.15) else ColorUtil.WHITE
            })

            v46:Play()
            v34:GiveTask(function() -- line: 194
                -- upvalues: v46 (copy)
                v46:Cancel()
                v46:Destroy()
            end)
        end

        return function() -- line: 199
            -- upvalues: v34 (copy)
            v34:DoCleaning()
        end
    end, { v2 })
    useEffect(function() -- line: 203
        -- upvalues: v3 (copy)
        v3(false)
    end, { p1.Page })

    local t7 = {}

    for v47, v48 in p1 do
        t7[v47] = v48
    end

    t7.CardData = nil
    t7.Index = nil
    t7.Page = nil
    t7.Tag = nil
    t7.PlayerLevelReq = nil
    t7.QueueVariant = nil
    t7.OnHover = nil
    t7.OnClick = nil
    t7.GamepadShouldAutoSelect = nil

    local v49 = if p1.Tag then getPlayMenuCardTagMeta(p1.Tag) else nil
    local t8 = {}

    for v50, v51 in t7 do
        t8[v50] = v51
    end

    local t9 = {}
    local _ = #t9
    local t10 = {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        [src.Ref] = v6
    }
    local t11 = {}
    local v52 = #t11
    local t12 = {
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t15 = {
        src.createElement("ImageLabel", {
            [src.Ref] = v7,
            Image = v4,
            ScaleType = Enum.ScaleType.Crop,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ImageTransparency = p1.PlayerLevelReq == nil and 0 or 0.5
        }),
        src.createElement("ImageButton", {
            [src.Ref] = v8,
            Image = v4,
            ScaleType = Enum.ScaleType.Crop,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            [src.Event.Activated] = function() -- line: 262
                -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)

                if p1.OnClick then
                    p1.OnClick(p1.QueueVariant, p1.CardData)
                end
            end,
            [src.Event.MouseEnter] = function() -- line: 268
                -- upvalues: v3 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_HOVER)
                v3(true)
            end,
            [src.Event.MouseLeave] = function() -- line: 272
                -- upvalues: v3 (copy)
                v3(false)
            end,
            [src.Event.MouseButton1Click] = function() -- line: 275
                -- upvalues: v3 (copy)
                v3(false)
            end
        })
    }
    local v54 = #t15
    local v55 = v2 and src.createElement("UIStroke", {
        Transparency = 0,
        Thickness = 3,
        Color = Color3.fromRGB(255, 240, 69)
    }, {
        src.createElement("UIGradient", {
            Rotation = -90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 0.75)
            })
        })
    })

    if v55 then
        t15[v54 + 1] = v55
    end

    local v56 = #t15
    local t16 = {
        Size = UDim2.fromScale(1, 0.1)
    }
    local t17 = {}
    local v57 = #t17
    local v58 = v49 ~= nil and src.createElement("TextLabel", {
        TextScaled = true,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        TextTransparency = 0,
        Size = UDim2.fromScale(v49.sizeXScale, 1),
        Text = p1.Tag,
        TextColor3 = ColorUtil.WHITE,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        BackgroundColor3 = v49.backgroundColor3
    }, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05),
            PaddingRight = UDim.new(0.05)
        })
    })

    if v58 then
        t17[v57 + 1] = v58
    end

    t15.CardHeader = src.createElement(Empty, t16, t17)

    local t18 = {
        Size = UDim2.fromScale(1, 0.25),
        Position = UDim2.fromScale(0, 0.75),
        BackgroundColor3 = ColorUtil.BLACK,
        Transparency = 0.5,
        BorderSizePixel = 0,
        [src.Ref] = v9
    }
    local t19 = {}
    local v59 = #t19
    local t20 = {
        Size = UDim2.fromScale(0.98, 0.6)
    }
    local _UDim2 = UDim2
    local CardData2 = p1.CardData

    if CardData2 ~= nil then
        CardData2 = CardData2.subtitle
    end

    t20.Position = _UDim2.fromScale(0.5, CardData2 == nil and 0.5 or 0.1)

    local CardData3 = p1.CardData

    if CardData3 ~= nil then
        CardData3 = CardData3.subtitle
    end

    t20.AnchorPoint = Vector2.new(0.5, CardData3 == nil and 0.5 or 0)

    local CardData4 = p1.CardData

    t20.Text = if CardData4 ~= nil then CardData4.title else CardData4
    t20.TextScaled = true
    t20.TextColor3 = ColorUtil.WHITE
    t20.TextXAlignment = Enum.TextXAlignment.Center
    t20.TextYAlignment = Enum.TextYAlignment.Center
    t20.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t20.BackgroundTransparency = 1
    t20.TextTransparency = 0
    t20[src.Ref] = v10
    t19[v59 + 1] = src.createElement("TextLabel", t20)

    local CardData5 = p1.CardData

    if CardData5 ~= nil then
        CardData5 = CardData5.subtitle
    end

    local v60 = CardData5 ~= nil and src.createElement("TextLabel", {
        Size = UDim2.fromScale(1, 0.3),
        Position = UDim2.fromScale(0.5, 0.9),
        AnchorPoint = Vector2.new(0.5, 1),
        Text = p1.CardData.subtitle,
        TextScaled = true,
        TextColor3 = ColorUtil.WHITE,
        Transparency = 0.3,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        BackgroundTransparency = 1,
        TextTransparency = 0,
        [src.Ref] = v11
    })

    if v60 then
        t19[v59 + 2] = v60
    end

    t15.CardFooter = src.createElement("Frame", t18, t19)

    local v61 = p1.PlayerLevelReq ~= nil and src.createElement("Frame", {
        Transparency = 0.2,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.15),
            Image = BedwarsImageId.LOCK_ART
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            TextTransparency = 0,
            Size = UDim2.fromScale(0.7, 0.15),
            Text = "PLAYER LEVEL <font color=\"" .. ColorUtil.richTextColor(ColorUtil.WHITE) .. "\">" .. tostring(p1.PlayerLevelReq) .. "</font>",
            TextColor3 = ColorUtil.darken(ColorUtil.WHITE, 0.68),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    })

    if v61 then
        t15[v56 + 1] = v61
    end

    t11.ClippedInnerCardContainer = src.createElement(Empty, t12, t15)

    local v65 = p1.CardData.helperIcons or p1.CardData.helperElements

    if v65 then
        local t23 = {
            Size = UDim2.fromScale(1, 0.65),
            Position = UDim2.fromScale(0, 0.1)
        }
        local t24 = {
            src.createElement(Padding, {
                Padding = UDim.new(0, 10)
            })
        }
        local _ = #t24
        local helperIcons = p1.CardData.helperIcons

        if helperIcons ~= nil then
            helperIcons = helperIcons.text

            if helperIcons ~= nil then
                local function v66(p3) -- line: 439
                    -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy)
                    return src.createElement("TextLabel", {
                        TextSize = 14,
                        BackgroundTransparency = 0.25,
                        ZIndex = 10,
                        Text = p3[1],
                        Size = UDim2.new(0, 14, 0, 14),
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        BackgroundColor3 = ColorUtil.BLACK,
                        Font = Enum.Font.SourceSansBold
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(1, 0)
                        }),
                        src.createElement(TooltipContainer, {}, {
                            src.createElement(AutoSizedText, {
                                TextSize = 14,
                                Text = p3[2],
                                Font = Enum.Font.SourceSansBold,
                                Limits = Vector2.new(300, 120)
                            })
                        })
                    })
                end

                local v67 = table.create(#helperIcons)

                for v68, v69 in helperIcons do
                    v67[v68] = v66(v69, v68 - 1, helperIcons)
                end

                helperIcons = v67
            end
        end

        local t25 = {
            Size = UDim2.new(1, 0, 0, 16),
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 1)
        }
        local t26 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 4)
            })
        }
        local v70 = #t26

        if helperIcons then
            for v71, v72 in helperIcons do
                t26[v70 + v71] = v72
            end
        end

        local v73 = #t26
        local helperIcons2 = p1.CardData.helperIcons

        if helperIcons2 ~= nil then
            helperIcons2 = helperIcons2.images

            if helperIcons2 ~= nil then
                local function v74(p4) -- line: 496
                    -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy)
                    return src.createElement("Frame", {
                        BackgroundTransparency = 0.25,
                        ZIndex = 10,
                        Size = UDim2.new(0, 20, 0, 20),
                        BackgroundColor3 = ColorUtil.BLACK
                    }, {
                        HelperIconImage = src.createElement("ImageLabel", {
                            BackgroundTransparency = 1,
                            ZIndex = 10,
                            Size = UDim2.new(0, 14, 0, 14),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Image = p4[1],
                            ScaleType = Enum.ScaleType.Fit
                        }, {
                            src.createElement(TooltipContainer, {}, {
                                src.createElement(AutoSizedText, {
                                    TextSize = 14,
                                    Text = p4[2],
                                    Font = Enum.Font.SourceSansBold,
                                    Limits = Vector2.new(300, 60)
                                })
                            })
                        })
                    })
                end

                local v75 = table.create(#helperIcons2)

                for v76, v77 in helperIcons2 do
                    v75[v76] = v74(v77, v76 - 1, helperIcons2)
                end

                helperIcons2 = v75
            end
        end

        if helperIcons2 then
            for v78, v79 in helperIcons2 do
                t26[v73 + v78] = v79
            end
        end

        local v80 = #t26
        local helperElements = p1.CardData.helperElements

        if helperElements then
            for v81, v82 in helperElements do
                t26[v80 + v81] = v82
            end
        end

        t24.HelperIconsList = src.createElement(Empty, t25, t26)
        v65 = src.createElement(Empty, t23, t24)
    end

    if v65 then
        t11[v52 + 1] = v65
    end

    local v83 = #t11
    local CardData6 = p1.CardData

    if CardData6 ~= nil then
        CardData6 = CardData6.AbsolutePosElements
    end

    if CardData6 then
        for v84, v85 in CardData6 do
            t11[v83 + v84] = v85
        end
    end

    t9.InnerCardContainer = src.createElement(Empty, t10, t11)

    return src.createElement(Empty, t8, t9)
end

return {
    PlayMenuCard = src2.new(src)(v1)
}
