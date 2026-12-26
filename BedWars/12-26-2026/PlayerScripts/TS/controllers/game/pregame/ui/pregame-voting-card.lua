-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local EmptyButton, ShineEffect, ShineEffectVariation, TooltipContainer = out.EmptyButton, out.ShineEffect, out.ShineEffectVariation, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local MapDataUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-data-util").MapDataUtil
local getMapMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-meta").getMapMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset

local function joinWithAnd(p1) -- line: 24
    local v1 = #p1

    if v1 == 0 then
        return nil
    end

    if v1 == 1 then
        return p1[1]
    end

    local v2 = p1[1]
    local n1 = 1
    local v3 = false

    while true do
        if v3 then
            n1 += 1
        else
            v3 = true
        end

        if not (n1 < v1) then
            break
        end

        v2 ..= if n1 == v1 - 1 then ", & " .. p1[n1 + 1] else ", " .. p1[n1 + 1]
    end

    return v2
end

local function v4(p2, p3) -- line: 50
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), ShineEffect (copy), ShineEffectVariation (copy), TooltipContainer (copy), KnitClient (copy), src (copy), Players (copy), TweenService (copy), MapDataUtil (copy), getMapMeta (copy), BedwarsImageId (copy), Theme (copy), EnvironmentPreset (copy), joinWithAnd (copy)
    local useState, useEffect, useMemo = p3.useState, p3.useEffect, p3.useMemo
    local v5, v6 = useState(p2.Selected ~= nil)
    local v7, v8 = useState(not not (DeviceUtil.isMobileControls() or DeviceUtil.isSmallScreen()))
    local v9, v10 = useState(ColorUtil.WHITE)
    local v11 = p2.voteState[p2.votingOptionIndex + 1]
    local mapName = v11.pregameVotingOption.mapName
    local v12 = getMapMeta(mapName)
    local v13 = MapDataUtil.getMapDisplayName(mapName)
    local v14 = MapDataUtil.getMapImage(mapName)
    local v15 = MapDataUtil.getMapCredits(mapName)
    local voterUserIds = v11.voterUserIds
    local v16 = src.createRef()
    local v17 = src.createRef()
    local v18 = src.createRef()
    local v19 = src.createRef()
    local v20 = useMemo(function() -- line: 69
        -- upvalues: mapName (copy), v12 (copy), BedwarsImageId (copy), EnvironmentPreset (copy)
        local t1 = {}

        if mapName == "to4_Halloween-Map-2025" then
            table.insert(t1, {
                image = BedwarsImageId.STAR_SOLID,
                tooltip = {
                    name = "Special Event Map"
                }
            })
        end

        local v21 = v12

        if v12 ~= nil then
            v21 = v12.defaultEnvironment

            if v21 ~= nil then
                v21 = v21.preset
            end
        end

        if v21 == EnvironmentPreset.Night then
            table.insert(t1, {
                image = BedwarsImageId.CRESCENT_MOON_ICON,
                tooltip = {
                    name = "Night Time"
                }
            })
        elseif v21 == EnvironmentPreset.Winter then
            table.insert(t1, {
                image = BedwarsImageId.SNOWFLAKE_ICON,
                tooltip = {
                    name = "Winter"
                }
            })
        end

        return t1
    end, { v12 })

    useEffect(function() -- line: 111
        -- upvalues: p2 (copy), v5 (copy), v16 (copy), TweenService (copy)
        local v22 = v16:getValue()

        if not v22 then
            return nil
        end

        local v23 = p2.winHighlightIndex == p2.votingOptionIndex

        TweenService:Create(v22, TweenInfo.new(0.1, Enum.EasingStyle.Circular), {
            Transparency = (v23 or p2.winHighlightIndex == nil and v5 and not p2.rouletteMode) and 0 or 1
        }):Play()
    end, {
        v5,
        p2.winHighlightIndex,
        p2.rouletteMode
    })
    useEffect(function() -- line: 122
        -- upvalues: v7 (copy), v19 (copy), TweenService (copy)
        local v25 = v19:getValue()

        if not v25 then
            return nil
        end

        if v7 then
            TweenService:Create(v25, TweenInfo.new(0.3), {
                Position = UDim2.fromScale(0, 0.7)
            }):Play()
        else
            TweenService:Create(v25, TweenInfo.new(0.3), {
                Position = UDim2.fromScale(0, 1)
            }):Play()
        end
    end, { v7 })
    useEffect(function() -- line: 137
        -- upvalues: p2 (copy), v8 (copy), v18 (copy), TweenService (copy)
        local v26 = v18:getValue()

        if not v26 then
            return nil
        end

        local v27 = p2.winHighlightIndex == p2.votingOptionIndex
        local winHighlightIndex = p2.winHighlightIndex

        if winHighlightIndex ~= 0 and winHighlightIndex == winHighlightIndex then
            winHighlightIndex = winHighlightIndex and not v27
        end

        if winHighlightIndex ~= 0 and winHighlightIndex == winHighlightIndex and winHighlightIndex then
            TweenService:Create(v26, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                BackgroundTransparency = 0.7
            }):Play()
        end

        local winHighlightIndex2 = p2.winHighlightIndex

        if winHighlightIndex2 ~= 0 and winHighlightIndex2 == winHighlightIndex2 then
            winHighlightIndex2 = winHighlightIndex2 and v27
        end

        if winHighlightIndex2 ~= 0 and winHighlightIndex2 == winHighlightIndex2 and winHighlightIndex2 then
            v8(true)
        end
    end, { p2.winHighlightIndex })
    useEffect(function() -- line: 161
        -- upvalues: p2 (copy), v6 (copy)
        if not p2.Selected then
            v6(false)
        end
    end, { p2.Selected })
    useEffect(function() -- line: 166
        -- upvalues: p2 (copy), v10 (copy), ColorUtil (copy)
        local WHITE = ColorUtil.WHITE

        if p2.winHighlightIndex == p2.votingOptionIndex then
            WHITE = Color3.fromRGB(255, 227, 110)
        elseif p2.Selected then
            WHITE = Color3.fromRGB(115, 255, 115)
        end

        v10(WHITE)
    end, {
        p2.winHighlightIndex,
        p2.votingOptionIndex,
        p2.Selected
    })

    local t6 = {
        [src.Ref] = v18,
        LayoutOrder = p2.votingOptionIndex,
        Size = UDim2.fromScale(1, 1),
        Selectable = true,
        [src.Event.MouseButton1Click] = function() -- line: 180
            -- upvalues: p2 (copy), DeviceUtil (copy), KnitClient (copy)
            if p2.rouletteMode then
                return nil
            end

            local OnClick = p2.OnClick

            if OnClick ~= nil then
                OnClick()
            end

            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.PregameVotingController:voteForPregameOption(p2.votingOptionIndex)
            end
        end,
        [src.Event.MouseEnter] = function() -- line: 192
            -- upvalues: p2 (copy), v6 (copy), v8 (copy)
            v8(true)

            if p2.rouletteMode then
                return nil
            end

            v6(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 199
            -- upvalues: p2 (copy), v6 (copy), v8 (copy)
            if p2.winHighlightIndex ~= p2.votingOptionIndex then
                v8(false)
            end

            if not p2.Selected and not p2.rouletteMode then
                v6(false)
            end
        end
    }
    local t7 = {
        src.createElement(ShineEffect, {
            Loop = false,
            OnHover = true,
            Color = ColorUtil.WHITE,
            Variation = ShineEffectVariation.solid
        })
    }
    local v28 = #t7
    local t8 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        Size = UDim2.fromScale(1, 0.25),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t9 = {
        src.createElement("UIListLayout", {
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Horizontal
        }),
        src.createElement("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.5),
                NumberSequenceKeypoint.new(1, 1)
            })
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 10)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.fromScale(0.7, 0.5),
            Text = v13,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        })
    }
    local v29 = #t9

    local function v30(p4) -- line: 247
        -- upvalues: AutoSizedText (copy), TooltipContainer (copy), src (copy)
        local v31 = p4.tooltip ~= nil

        if v31 then
            local t10 = {
                src.createElement(AutoSizedText, {
                    TextSize = 26,
                    Text = p4.tooltip.name,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                })
            }
            local v32 = #t10
            local v33 = p4.tooltip.description ~= nil and src.createElement(AutoSizedText, {
                TextSize = 24,
                Text = p4.tooltip.description,
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                TextXAlignment = Enum.TextXAlignment.Left,
                Limits = Vector2.new(300, 150)
            })

            if v33 then
                t10[v32 + 1] = v33
            end

            v31 = src.createElement(TooltipContainer, {}, t10)
        end

        local t11 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.5, 0.5),
            Image = p4.image,
            ImageColor3 = p4.color,
            ScaleType = Enum.ScaleType.Fit
        }
        local t12 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }
        local v34 = #t12

        if v31 then
            t12[v34 + 1] = v31
        end

        return src.createElement("ImageLabel", t11, t12)
    end

    local v36 = table.create(#v20)

    for v37, v38 in v20 do
        v36[v37] = v30(v38, v37 - 1, v20)
    end

    local t13 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.3, 1)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 10)
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0, 10)
        })
    }
    local v39 = #t14

    for v40, v41 in v36 do
        t14[v39 + v40] = v41
    end

    t9[v29 + 1] = src.createElement(Empty, t13, t14)
    t7.Header = src.createElement("Frame", t8, t9)
    t7.BackgroundMapImage = src.createElement("ImageLabel", {
        ZIndex = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = v14,
        ScaleType = Enum.ScaleType.Crop
    }, {
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = v9,
            [src.Ref] = v16
        }, {
            src.createElement("UIGradient", {
                Rotation = -90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        })
    })

    local t15 = {
        Size = UDim2.fromScale(1, 0.08),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 0.98)
    }
    local t16 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 10)
        })
    }
    local _ = #t16
    local t17 = {
        Size = UDim2.fromScale(0.85, 1),
        Font = Enum.Font.Gotham,
        TextColor3 = ColorUtil.WHITE
    }

    if v15 then
        local function v42(p5) -- line: 353
            return (tostring(p5))
        end

        local v44 = table.create(#v15)

        for v45, v46 in v15 do
            local _ = v45 - 1

            v44[v45] = tostring(v46)
        end

        t17.Text = "By " .. tostring((joinWithAnd(v44)))
    else
        t17.Text = ""
    end

    t17.TextScaled = true
    t17.TextXAlignment = "Left"
    t17.TextTransparency = 0.2
    t17.BackgroundTransparency = 1
    t16.MapCredits = src.createElement("TextLabel", t17)
    t7[v28 + 1] = src.createElement(Empty, t15, t16)

    local v48 = (if v12 == nil then v12 else v12.description) ~= nil

    if v48 then
        local t18 = {
            ClipsDescendants = true,
            Size = UDim2.fromScale(1, 1)
        }
        local t19 = {}
        local v49 = #t19
        local t20 = {
            [src.Ref] = v19,
            Size = UDim2.fromScale(1, 0.3),
            BackgroundColor3 = ColorUtil.BLACK,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0, 1)
        }
        local t21 = {
            src.createElement("UIGradient", {
                Rotation = -90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.5),
                    NumberSequenceKeypoint.new(1, 1)
                })
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.1, 0),
                PaddingRight = UDim.new(0.1, 0),
                PaddingBottom = UDim.new(0.3, 0)
            })
        }
        local v50 = #t21
        local t22 = {
            TextStrokeTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Font = Enum.Font.Gotham,
            TextColor3 = ColorUtil.WHITE
        }

        t22.Text = if v12 == nil then v12 else v12.description
        t22.BackgroundTransparency = 1
        t22.TextWrapped = true
        t22.TextScaled = true
        t21[v50 + 1] = src.createElement("TextLabel", t22)
        t19[v49 + 1] = src.createElement("Frame", t20, t21)
        v48 = src.createFragment({
            MapDescriptionContainer = src.createElement(Empty, t18, t19)
        })
    end

    if v48 then
        t7[v28 + 2] = v48
    end

    local v51 = #t7

    local function v52(p6, p7, p8) -- line: 428
        -- upvalues: p2 (copy), v17 (copy), ColorUtil (copy), DeviceUtil (copy), src (copy), Players (copy), Theme (copy)
        local voteState = p2.voteState
        local t23 = {}
        local n2 = 0

        for v53, v54 in voteState do
            if v53 - 1 < p2.votingOptionIndex == true then
                n2 += 1
                t23[n2] = v54
            end
        end

        local function v55(p9, _) -- line: 443
            return #p9.voterUserIds
        end

        local v57 = table.create(#t23)

        for v58, v59 in t23 do
            local _ = v58 - 1

            v57[v58] = #v59.voterUserIds
        end

        local v60

        if #v57 > 0 then
            local function v61(p11, p12) -- line: 455
                return p11 + p12
            end

            if #v57 == 0 then
                error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
            end

            v60 = v57[1]

            for i = 2, #v57 do
                local v62 = v57[i]
                local _ = i - 1

                v60 += v62
            end
        else
            v60 = 0
        end

        local n3 = 0
        local v63 = false
        local v64

        while true do
            local v65 = n3

            if v63 then
                n3 += 1
                v65 = n3
            else
                v63 = true
            end

            if n3 < #p2.voteState then
                local voteState = p2.voteState

                local function v66(p13, _) -- line: 488
                    return #p13.voterUserIds
                end

                local v68 = table.create(#voteState)

                for v69, v70 in voteState do
                    local _ = v69 - 1

                    v68[v69] = #v70.voterUserIds
                end

                if #v68 == 0 then
                    error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
                end

                local v71 = v68[1]

                for i = 2, #v68 do
                    local v72 = v68[i]

                    if not (i - 1 > v65) then
                        v71 += v72
                    end
                end

                if p2.rouletteSelectedVoterIndex - v71 < 0 then
                    v64 = v65
                    break
                end

                n3 = v65
                continue
            end

            v64 = 0
            break
        end

        local v73 = p2.rouletteSelectedVoterIndex - v60
        local v74 = #p8 > 11
        local v75 = #p8 - 11
        local v76 = v74 and p7 == 10

        if v74 and p7 >= 11 then
            return nil
        end

        local v77 = not DeviceUtil.isHoarceKat() and p6 == Players.LocalPlayer.UserId
        local t24 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.10964912280701754, 1)
        }
        local t25 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }
        local v78 = #t25
        local t26 = {
            BackgroundTransparency = 0.1,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.WHITE,
            Image = if v76 then nil else "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p6) .. "&w=48&h=48"
        }
        local t27 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        }
        local v79 = #t27
        local v80 = not p2.rouletteMode

        v80 = v80 and src.createElement("UIStroke", {
            [src.Ref] = v17,
            Thickness = 2,
            Color = if v77 then Theme.mcGreen else ColorUtil.WHITE,
            Transparency = v77 and 0 or 0.3
        })

        if v80 then
            t27[v79 + 1] = v80
        end

        local v81 = #t27
        local v82

        if p2.Selected ~= nil then
            local rouletteMode = p2.rouletteMode

            if rouletteMode then
                v82 = false

                if (v73 == p7 or v73 >= 11 and v73 < v75 + 11 and p7 == 10) and v64 == p2.votingOptionIndex then
                    v82 = src.createElement("UIStroke", {
                        [src.Ref] = v17,
                        Thickness = 3,
                        Color = ColorUtil.BLACK,
                        Transparency = 0
                    })
                end
            else
                v82 = rouletteMode
            end
        else
            v82 = false
        end

        if v82 then
            t27[v81 + 1] = v82
        end

        local v83 = #t27

        v76 = v76 and src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            Font = "SourceSansBold",
            Size = UDim2.fromScale(0.8, 0.8),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextColor3 = Theme.Gray,
            Text = "+" .. tostring(#p8 - 11 + 1)
        })

        if v76 then
            t27[v83 + 1] = v76
        end

        t25[v78 + 1] = src.createElement("ImageLabel", t26, t27)

        return src.createElement("Frame", t24, t25)
    end

    local t30 = {}
    local n4 = 0

    for v85, v86 in voterUserIds do
        local v87 = v52(v86, v85 - 1, voterUserIds)

        if v87 ~= nil then
            n4 += 1
            t30[n4] = v87
        end
    end

    local t31 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 0.1),
        Position = UDim2.fromScale(0.9835886214442013, 0.99),
        AnchorPoint = Vector2.new(1, 0.5)
    }
    local t32 = {
        src.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.03)
        })
    }
    local v88 = #t32

    for v89, v90 in t30 do
        t32[v88 + v89] = v90
    end

    t7[v51 + 1] = src.createElement("Frame", t31, t32)

    return src.createFragment({
        ["PreGameVotingCard_" .. mapName] = src.createElement(EmptyButton, t6, t7)
    })
end

return {
    PregameVotingCard = src2.new(src)(v4)
}
