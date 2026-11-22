-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AchievementId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local getGameMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-meta").getGameMeta
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AchievementIcon = RuntimeLib.import(script, script.Parent.Parent, "achievement-icon").AchievementIcon
local KitVarietyProgress = RuntimeLib.import(script, script.Parent.Parent, "progress", "kit-variety", "kit-variety-progress").KitVarietyProgress

local function v1(p1, p2) -- line: 19
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), AchievementId (copy), AchievementUtil (copy), getGameMeta (copy), getQueueMeta (copy), BedwarsImageId (copy), Theme (copy), AchievementIcon (copy), KitVarietyProgress (copy)
    local _ = p2.useState
    local AchievementId2, AchievementMeta = p1.AchievementId, p1.AchievementMeta
    local v2

    if AchievementId2 then
        local v3 = p1.ProfileData.achievementProgressValues[AchievementId2]

        v2 = if v3 == 0 then "" elseif v3 == v3 and v3 then AchievementUtil.getProgressString(AchievementId2, v3) else ""
    else
        v2 = ""
    end

    local v4 = p1.AchievementId == AchievementId.KIT_VARIETY_1 or p1.AchievementId == AchievementId.KIT_VARIETY_2 or p1.AchievementId == AchievementId.KIT_VARIETY_3
    local t1 = {
        Size = UDim2.fromScale(1, 0.96)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v5, v6 in FrameProps do
            t1[v5] = v6
        end
    end

    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement(AchievementIcon, {
            Darkened = false,
            Id = p1.AchievementId,
            Simple = DeviceUtil.isSmallScreen(),
            FrameProps = {
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 0.4)
            }
        })
    }
    local _ = #t2
    local v7 = (if AchievementMeta == nil then AchievementMeta else AchievementMeta.title) ~= nil

    v7 = v7 and src.createFragment({
        AchievementTitle = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            TextWrapped = true,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.2),
            Text = AchievementMeta.title,
            FontFace = Font.fromName("LuckiestGuy", Enum.FontWeight.Regular),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Center
        }, {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(1e999, DeviceUtil.isSmallScreen() and 20 or 35)
            })
        })
    })

    local t6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.55),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            Padding = UDim.new(0.03, 0),
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        })
    }
    local v8 = #t7

    if v7 then
        t7[v8 + 1] = v7
    end

    local v9 = #t7
    local t8 = {
        Size = UDim2.fromScale(1, 0.3)
    }
    local v10

    if AchievementMeta ~= nil then
        local goal = AchievementMeta.goal

        if goal ~= nil then
            goal = goal.value
        end

        if goal == nil then
            goal = 0
        end

        v10 = AchievementMeta.description(goal)
    else
        v10 = AchievementMeta
    end

    t8.Text = tostring(v10)
    t8.TextScaled = true
    t8.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t8.TextColor3 = ColorUtil.WHITE
    t8.BackgroundTransparency = 1
    t8.TextWrapped = true
    t8.TextXAlignment = Enum.TextXAlignment.Center
    t8.LayoutOrder = 1
    t7.AchievementDesc = src.createElement("TextLabel", t8, {
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(1e999, 60)
        }),
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = DeviceUtil.isSmallScreen() and 20 or 30
        })
    })

    local v12 = (if AchievementMeta == nil then AchievementMeta else AchievementMeta.details) ~= nil

    if v12 then
        local t10 = {
            Size = UDim2.fromScale(1, 0.2)
        }

        t10.Text = if AchievementMeta == nil then AchievementMeta else AchievementMeta.details
        t10.TextScaled = true
        t10.FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
        t10.RichText = true
        t10.TextColor3 = ColorUtil.WHITE
        t10.TextTransparency = 0.3
        t10.BackgroundTransparency = 1
        t10.TextWrapped = true
        t10.TextXAlignment = Enum.TextXAlignment.Center
        t10.LayoutOrder = 2
        v12 = src.createFragment({
            AchievementDetails = src.createElement("TextLabel", t10)
        })
    end

    if v12 then
        t7[v9 + 1] = v12
    end

    local v13 = #t7
    local v14 = (if AchievementMeta == nil then AchievementMeta else AchievementMeta.queues) ~= nil

    if not v14 then
        v14 = (if AchievementMeta == nil then AchievementMeta else AchievementMeta.games) ~= nil
    end

    if v14 then
        local v15 = (if AchievementMeta == nil then AchievementMeta else AchievementMeta.queues) ~= nil

        if v15 then
            local t11 = {}
            local v16 = #t11
            local v17

            if AchievementMeta ~= nil then
                local queues = AchievementMeta.queues

                local function v18(p3) -- line: 193
                    -- upvalues: getQueueMeta (copy)
                    return getQueueMeta(p3).title
                end

                local v19 = table.create(#queues)

                for v20, v21 in queues do
                    local _ = v20 - 1

                    v19[v20] = getQueueMeta(v21).title
                end

                v17 = table.concat(v19, ", ")
            else
                v17 = AchievementMeta
            end

            local t12 = {
                Text = "Applicable queues: <b>" .. v17 .. "</b>",
                Font = Enum.Font.SourceSans,
                RichText = true,
                TextSize = 16,
                Limits = Vector2.new(280, 60)
            }

            t11[v16 + 1] = src.createElement(AutoSizedText, t12)
            v15 = src.createElement(TooltipContainer, {}, t11)
        end

        local t13 = {
            BackgroundTransparency = 1,
            ImageTransparency = 0.3,
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0.1),
            Image = BedwarsImageId.INFO_ICON,
            ImageColor3 = Theme.textPrimary
        }
        local t14 = {
            src.createElement("UISizeConstraint", {
                MinSize = Vector2.new(0, 16)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }
        local v22 = #t14

        if v15 then
            t14[v22 + 1] = v15
        end

        local v23 = #t14
        local v24 = (if AchievementMeta == nil then AchievementMeta else AchievementMeta.games) ~= nil

        if v24 then
            local t15 = {}
            local v25 = #t15
            local v26

            if AchievementMeta ~= nil then
                local games = AchievementMeta.games

                local function v27(p4) -- line: 245
                    -- upvalues: getGameMeta (copy)
                    return getGameMeta(p4).title
                end

                local v28 = table.create(#games)

                for v29, v30 in games do
                    local _ = v29 - 1

                    v28[v29] = getGameMeta(v30).title
                end

                v26 = table.concat(v28, ", ")
            else
                v26 = AchievementMeta
            end

            local t16 = {
                Text = "Applicable game modes: <b>" .. v26 .. "</b>",
                Font = Enum.Font.SourceSans,
                RichText = true,
                TextSize = 16,
                Limits = Vector2.new(280, 60)
            }

            t15[v25 + 1] = src.createElement(AutoSizedText, t16)
            v24 = src.createElement(TooltipContainer, {}, t15)
        end

        if v24 then
            t14[v23 + 1] = v24
        end

        v14 = src.createFragment({
            AchievementGameQueueInfo = src.createElement("ImageLabel", t13, t14)
        })
    end

    if v14 then
        t7[v13 + 1] = v14
    end

    local _ = #t7
    local t17 = {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.2)
    }
    local t18 = {
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(1e999, 40)
        })
    }
    local v31 = #t18
    local v32 = v4 and src.createElement(KitVarietyProgress, {
        FrameProps = {
            Size = UDim2.fromScale(1, 1)
        },
        ProfileData = p1.ProfileData
    })

    if v32 then
        t18[v31 + 1] = v32
    end

    local v33 = #t18
    local v34 = v2 ~= "" and src.createElement("TextLabel", {
        TextScaled = true,
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 1),
        Text = v2,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
        TextColor3 = ColorUtil.WHITE,
        TextXAlignment = Enum.TextXAlignment.Center
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 24
        })
    })

    if v34 then
        t18[v33 + 1] = v34
    end

    local v35 = #t18
    local v36 = if AchievementMeta == nil then AchievementMeta else AchievementMeta.sub

    if v36 then
        local sub = AchievementMeta.sub

        local function v37(p5, p6) -- line: 321
            -- upvalues: p1 (copy), ColorUtil (copy), Empty (copy), src (copy), AchievementUtil (copy), BedwarsImageId (copy)
            local v38 = AchievementUtil.getMeta(p5)
            local v39 = p1.ProfileData.achievements[p5]
            local t19 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                LayoutOrder = p6
            }
            local t20 = {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 5),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center
                })
            }
            local v40 = #t20
            local t21 = {
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.15, 1)
            }
            local t22 = {}
            local v41 = #t22
            local t23 = {}

            t23.Size = if if v39 == nil then v39 else v39.achieved then UDim2.fromScale(0.7, 1) else UDim2.fromScale(1, 1)
            t23.Image = if if v39 == nil then v39 else v39.achieved then BedwarsImageId.CHECK_SOLID else BedwarsImageId.X
            t23.ImageColor3 = if if v39 == nil then v39 else v39.achieved then ColorUtil.WHITE else ColorUtil.BLACK

            if v39 ~= nil then
                v39 = v39.achieved
            end

            t23.ImageTransparency = v39 and 0 or 0.5
            t23.BackgroundTransparency = 1
            t23.ScaleType = Enum.ScaleType.Fit
            t23.AnchorPoint = Vector2.new(0.5, 0.5)
            t23.Position = UDim2.fromScale(0.5, 0.5)
            t22[v41 + 1] = src.createElement("ImageLabel", t23, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
            t20[v40 + 1] = src.createElement(Empty, t21, t22)

            local t24 = {
                Size = UDim2.fromScale(0.85, 1) - UDim2.fromOffset(0, 5)
            }
            local goal = v38.goal

            if goal ~= nil then
                goal = goal.value
            end

            if goal == nil then
                goal = 0
            end

            t24.Text = v38.description(goal)
            t24.TextScaled = true
            t24.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            t24.TextColor3 = ColorUtil.WHITE
            t24.BackgroundTransparency = 1
            t24.TextXAlignment = Enum.TextXAlignment.Left
            t24.LayoutOrder = 1
            t20[v40 + 2] = src.createElement("TextLabel", t24)

            return src.createElement("Frame", t19, t20)
        end

        local v42 = table.create(#sub)

        for v43, v44 in sub do
            v42[v43] = v37(v44, v43 - 1, sub)
        end

        local t25 = {
            LayoutOrder = 4,
            Size = UDim2.fromScale(1, 1)
        }
        local t26 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, 5),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center
            })
        }
        local v45 = #t26

        for v46, v47 in v42 do
            t26[v45 + v46] = v47
        end

        v36 = src.createElement(Empty, t25, t26)
    end

    if v36 then
        t18[v35 + 1] = v36
    end

    t7.AchievementProgress = src.createElement(Empty, t17, t18)
    t2.AchievementInfo = src.createElement("Frame", t6, t7)

    return src.createFragment({
        SidebarCenter = src.createElement(Empty, t1, t2)
    })
end

return {
    AchievementsSidebarCenter = src2.new(src)(v1)
}
