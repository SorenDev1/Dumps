-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, NumberSpinner, AudioManager = out.ColorUtil, out.Empty, out.NumberSpinner, out.AudioManager
local Promise = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").Promise
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BlitzRankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "blitz-rank", "blitz-rank-meta").BlitzRankMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 19
    -- upvalues: ColorUtil (copy), Empty (copy), NumberSpinner (copy), AudioManager (copy), Promise (copy), src (copy), TweenService (copy), BlitzRankMeta (copy), BedwarsImageId (copy), RankMeta (copy), GameSound (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = if p1.RankChangeData.useBlitzRankMeta then BlitzRankMeta else RankMeta
    local RankChangeData = p1.RankChangeData
    local v3, v4 = useState(v2[RankChangeData.oldDivision.division])
    local v5 = p1.RankChangeData.matchesPlayed == 5
    local v6, v7, v8, v9, v10, v11, v12

    useEffect(function() -- line: 27
        -- upvalues: p1 (copy), RankChangeData (copy), v2 (copy), v3 (copy), v4 (copy), v6 (ref), v7 (ref), v8 (ref), v9 (ref), v10 (ref), v11 (ref), v12 (ref), v5 (copy), NumberSpinner (copy), AudioManager (copy), Promise (copy), TweenService (copy), GameSound (copy)
        local v13 = true
        local v14 = v3
        local rankPoints = RankChangeData.oldDivision.rankPoints
        local v15 = rankPoints
        local rpDelta = RankChangeData.rpDelta
        local v16 = rpDelta
        local v17 = rpDelta > 0
        local v18 = rpDelta < 0
        local v19 = v6:getValue()
        local v20 = v7:getValue()
        local v21 = v8:getValue()
        local v22 = v9:getValue()
        local v23 = v10:getValue()
        local v24 = v11:getValue()
        local v25 = v12:getValue()
        local v26 = NumberSpinner.fromGuiObject(v20)

        v26.Decimals = 0
        v26.Prefix = ""
        v26.Suffix = "/ " .. tostring(100)
        v26.Value = rankPoints

        local function v27(p3, p4, p5) -- line: 50
            -- upvalues: v21 (copy), v26 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
            v26.Duration = p3
            v26.Value = p4
            TweenService:Create(v21, TweenInfo.new(p3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(math.min(p4 / 100, 1), 1)
            }):Play()

            if p5 ~= false then
                AudioManager:playAudio(GameSound.BATTLE_PASS_PROGRESS_EXP_GAIN)
            end
        end

        local function v30(p6) -- line: 63
            -- upvalues: v14 (ref), v15 (ref), v22 (copy), v23 (copy), v24 (copy), v27 (copy), v18 (copy), v17 (copy), p1 (copy), v2 (copy), v4 (copy), v5 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
            local v31 = p1.RankChangeData.oldDivision.division
            local v32 = false
            local v33

            if v17 then
                v15 = 0
                v27(0.03, v15, false)
                AudioManager:playAudio(GameSound.PROMOTION_INDICATION)
                v31 = v14.nextRank
            elseif v18 then
                v15 = 100
                v27(0.03, v15, false)
                v31 = v14.prevRank
            end

            local v34 = TweenService:Create(v22, TweenInfo.new(0.25), {
                ImageTransparency = 1
            })
            local v35 = TweenService:Create(v23, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                ImageTransparency = 0.3,
                Size = UDim2.fromScale(1.4, 1.4)
            })
            local v36 = TweenService:Create(v23, TweenInfo.new(50, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), {
                Rotation = 360
            })
            local v37 = TweenService:Create(v23, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                ImageTransparency = 1,
                Size = UDim2.fromScale(1, 1)
            })
            local v38 = TweenService:Create(v24, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Visible = true,
                Position = UDim2.fromScale(0.5, 0)
            })
            local PromotionCongratulationsMessage = v24:FindFirstChild("PromotionCongratulationsMessage")
            local v39, v40

            if p6 == "" then
                v39 = if v17 then "<b>YOU HAVE BEEN PROMOTED</b>" else "<b>YOU HAVE BEEN DEMOTED</b>"
                v40 = false
            elseif p6 then
                v40 = true
            else
                v39 = if v17 then "<b>YOU HAVE BEEN PROMOTED</b>" else "<b>YOU HAVE BEEN DEMOTED</b>"
                v40 = false
            end

            if v40 then
                PromotionCongratulationsMessage.Text = p6
            else
                PromotionCongratulationsMessage.Text = v39
            end

            local PromotionRankMessage = v24:FindFirstChild("PromotionRankMessage")
            local v41 = TweenService:Create(PromotionCongratulationsMessage, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                TextTransparency = 1
            })
            local v42 = TweenService:Create(PromotionRankMessage, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                TextTransparency = 1
            })
            local v43 = TweenService:Create(v22, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                Size = UDim2.fromScale(1, 1)
            })
            local v44 = TweenService:Create(v22, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                ImageTransparency = 0
            })

            v34:Play()

            local connection = v34.Completed:Connect(function() -- line: 119
                -- upvalues: v31 (ref), v38 (copy), v43 (copy), v44 (copy), v14 (ref), v22 (copy), v2 (copy), v4 (copy), AudioManager (copy), GameSound (copy)
                v4(v2[v31])
                v14 = v2[v31]
                v38:Play()
                AudioManager:playAudio(GameSound.PROMOTION_RANKUP)
                v22.Size = UDim2.fromScale(1.7, 1.7)
                v43:Play()
                v44:Play()
            end)
            local connection2 = v44.Completed:Connect(function() -- line: 128
                -- upvalues: v32 (ref), v33 (ref), v35 (copy), v36 (copy), v18 (copy), AudioManager (copy), GameSound (copy)
                v32 = true

                if v18 then
                    return nil
                end

                v35:Play()
                v35.Completed:Connect(function() -- line: 134
                    -- upvalues: v33 (ref), v36 (copy), AudioManager (copy), GameSound (copy)
                    v36:Play()
                    v33 = AudioManager:playAudio(GameSound.PROMOTION_SHINE_LOOP, {
                        looped = true
                    })
                end)
            end)

            repeat
                local v45 = not v32 and task.wait()
            until v45 == 0 or v45 ~= v45 or not v45

            if v5 then
                return nil
            end

            task.wait(3)
            v42:Play()
            v41:Play()

            if v33 then
                v33:Stop()
                v33:Destroy()
            end

            v37:Play()
            v36:Destroy()
            v42.Completed:Connect(function() -- line: 168
                -- upvalues: PromotionCongratulationsMessage (copy), PromotionRankMessage (copy), connection (copy), connection2 (copy), v24 (copy)
                connection:Disconnect()
                connection2:Disconnect()
                PromotionCongratulationsMessage.TextTransparency = 0
                PromotionRankMessage.TextTransparency = 0
                v24.Visible = false
                v24.Position = UDim2.fromScale(0.5, 0.5)
            end)
        end

        local v46, v47

        local function v48() -- line: 183
            -- upvalues: v13 (ref), v14 (ref), v15 (ref), v16 (ref), v25 (copy), v30 (copy), v46 (ref), v47 (ref), v17 (copy), NumberSpinner (copy), Promise (copy)
            local v49 = NumberSpinner.fromGuiObject(v25)

            v49.Duration = 0
            v49.Decimals = 0
            v49.Prefix = ""
            v49.Suffix = "  " .. (if v17 then "+" else "") .. " " .. tostring(v16) .. " RP"
            v49.Value = v15
            Promise.defer(function() -- line: 190
                -- upvalues: v49 (copy), v13 (ref), v14 (ref), v15 (ref), v16 (ref), v30 (copy), v46 (ref), v47 (ref)
                task.wait(1)
                v49.Duration = 2

                while true do
                    local v52 = v16

                    if v52 ~= 0 and v52 == v52 then
                        v52 = v52 and v13
                    end

                    if v52 ~= 0 and v52 == v52 and v52 then
                        if not (v15 + v16 < 0) or v14.noInstantDemote then
                            v49.Value = v15 + v16
                            v15 += v16
                            v16 = 0
                            continue
                        end

                        break
                    end

                    wait(4)
                    v47()

                    return
                end

                v49.Value = 0
                v16 -= v15
                v30()
                v46()

                return nil
            end)
        end

        v46 = function() -- line: 218
            -- upvalues: v13 (ref), v14 (ref), v15 (ref), v16 (ref), v27 (copy), v30 (copy), v47 (ref), v48 (copy), v17 (copy), Promise (copy)
            Promise.defer(function() -- line: 219
                -- upvalues: v13 (ref), v14 (ref), v15 (ref), v16 (ref), v27 (copy), v30 (copy), v47 (ref), v48 (copy), v17 (copy)
                task.wait(1)

                while true do
                    local v57 = v16
                    local v58
                    local v59 = v57

                    if v57 == 0 then
                    elseif v57 == v57 and v57 then
                        v58 = v13 and not v14.noRPLimit
                        v59 = v58
                    end

                    local v60, v61, v62

                    if v59 == 0 then
                        v62 = true
                    elseif v59 == v59 and v59 then
                        if v17 then
                            v61 = 100 - v15
                            v60 = math.min(v16, v61)
                        else
                            v61 = -v15
                            v60 = math.max(v16, v61)
                        end

                        v62 = false
                    else
                        v62 = true
                    end

                    if v62 then
                        break
                    end

                    if v13 and v60 ~= 0 then
                        v15 += v60
                        v16 -= v60
                        v27(0.5, v15)
                        task.wait(0.5)
                    end

                    if v17 and (v15 == 100 or v61 <= v16) or not v17 and v16 < v61 then
                        v30()
                    end
                end

                local v65 = v16

                if v65 ~= 0 and v65 == v65 then
                    v65 = v65 and v14.noRPLimit
                end

                if v65 ~= 0 and v65 == v65 and v65 then
                    v15 = 0
                    v48()

                    return nil
                end

                wait(4)
                v47()
            end)
        end

        if v5 then
            Promise.defer(function() -- line: 263
                -- upvalues: v30 (copy)
                v30("YOU HAVE PLACED INTO")
            end)
        elseif v14.noRPLimit then
            v48()
        elseif not v14.noRPLimit then
            v46()
        end

        v47 = function() -- line: 271
            -- upvalues: v19 (copy), TweenService (copy)
            TweenService:Create(v19, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Transparency = 1,
                Position = UDim2.fromScale(0.5, 2)
            }):Play()
        end

        return function() -- line: 278
            -- upvalues: v13 (ref)
            v13 = false
        end
    end, {})
    v6 = src.createRef()
    v9 = src.createRef()
    v10 = src.createRef()
    v11 = src.createRef()
    v7 = src.createRef()
    v8 = src.createRef()
    v12 = src.createRef()

    local t2 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.45),
        Size = UDim2.fromScale(0.6, 0.6),
        BackgroundTransparency = 1,
        [src.Ref] = v6
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v66, v67 in FrameProps do
            t2[v66] = v67
        end
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        TextAndRankImage = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0.57, 0)
        }, {
            src.createElement(Empty, {
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(0.6, 0, 0.25, 0),
                [src.Ref] = v11,
                Visible = false
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 0.05)
                }),
                PromotionCongratulationsMessage = src.createElement("TextLabel", {
                    TextScaled = true,
                    RichText = true,
                    BackgroundTransparency = 1,
                    Text = "<b>YOU HAVE BEEN PROMOTED</b>",
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0.375, 0),
                    TextColor3 = ColorUtil.WHITE
                }),
                PromotionRankMessage = src.createElement("TextLabel", {
                    TextScaled = true,
                    RichText = true,
                    BackgroundTransparency = 1,
                    Font = "GothamBold",
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0.575, 0),
                    Text = "<b>" .. string.upper(v3.name) .. "</b>",
                    TextColor3 = v3.color
                })
            }),
            src.createElement(Empty, {
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                Size = UDim2.new(1, 0, 0.75, 0)
            }, {
                RankIcon = src.createElement("ImageLabel", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = v3.imageSize,
                    Image = v3.image,
                    BackgroundTransparency = 1,
                    ImageTransparency = v5 and 1 or 0,
                    ScaleType = "Fit",
                    [src.Ref] = v9,
                    ZIndex = 2
                }),
                src.createElement("ImageLabel", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.new(1, 0, 1, 0),
                    Image = BedwarsImageId.SHINING_SPINNER,
                    BackgroundTransparency = 1,
                    ImageTransparency = 1,
                    ImageColor3 = v3.color,
                    ScaleType = "Fit",
                    [src.Ref] = v10,
                    ZIndex = 1
                })
            })
        })
    }
    local v69 = #t3
    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0.22, 0),
        Visible = not v3.noRPLimit or v5
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 8)
        })
    }
    local v70 = #t10
    local t11 = {
        Size = UDim2.new(1, 0, 0.3, 0)
    }
    local t12 = {
        CurrentRank = src.createElement("TextLabel", {
            Font = "Roboto",
            TextXAlignment = "Left",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            Size = UDim2.new(0.5, 0, 1, 0),
            Text = "<b>" .. v3.name .. "</b>",
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v71 = #t12
    local v72 = v3.nextRank ~= nil and src.createFragment({
        NextRank = src.createElement("TextLabel", {
            Font = "Roboto",
            TextXAlignment = "Right",
            TextScaled = true,
            RichText = true,
            TextTransparency = 0.4,
            BackgroundTransparency = 1,
            Size = UDim2.new(0.5, 0, 1, 0),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Text = "<b>" .. v2[v3.nextRank].name .. "</b>",
            TextColor3 = ColorUtil.WHITE
        })
    })

    if v72 then
        t12[v71 + 1] = v72
    end

    t10[v70 + 1] = src.createElement(Empty, t11, t12)
    t10.ProgressBarBackground = src.createElement("Frame", {
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0.4, 0),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        ProgressBar = src.createElement("Frame", {
            Size = UDim2.new(RankChangeData.oldDivision.rankPoints / 100, 0, 1, 0),
            BackgroundColor3 = ColorUtil.WHITE,
            BorderSizePixel = 0,
            [src.Ref] = v8
        }, {
            src.createElement("UIGradient", {
                Rotation = -90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, v3.color),
                    ColorSequenceKeypoint.new(1, ColorUtil.brighten(v3.color, 0.5))
                })
            })
        })
    })
    t10.ProgressNumber = src.createElement("TextLabel", {
        Size = UDim2.new(1, 0, 0.3, 0),
        Text = "<b>" .. tostring(RankChangeData.oldDivision.rankPoints) .. " / 100</b>",
        TextColor3 = ColorUtil.WHITE,
        Font = "Roboto",
        TextXAlignment = "Right",
        TextScaled = false,
        RichText = true,
        BackgroundTransparency = 1,
        [src.Ref] = v7
    })
    t3.ProgressContainer = src.createElement(Empty, t9, t10)
    t3[v69 + 1] = src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0.15, 0),
        Visible = not v5
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        EloGainedCount = src.createElement("TextLabel", {
            Size = UDim2.new(1, 0, 0.6, 0),
            Text = if RankChangeData.demotionShieldActive then "DEMOTION SHIELD ACTIVE" else "<b>" .. (if RankChangeData.rpDelta > 0 then "+" else "") .. " " .. tostring(RankChangeData.rpDelta) .. " <font color=\"#ffffff\">RP</font></b>",
            TextColor3 = ColorUtil.hexColor(16773227),
            Font = "Roboto",
            TextScaled = true,
            TextSize = 24,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            ZIndex = 2,
            [src.Ref] = v12
        }),
        MetricDescription = src.createElement("TextLabel", {
            Text = "<b>RANK POINTS</b>",
            Font = "Roboto",
            TextTransparency = 0.4,
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            ZIndex = 2,
            Size = UDim2.new(1, 0, 0.4, 0),
            TextColor3 = ColorUtil.WHITE
        })
    })

    return src.createElement(Empty, t2, t3)
end

return {
    RankedProgressBarCore = src2.new(src)(v1)
}
