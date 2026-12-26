-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AchievementRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-rank").AchievementRank
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil

local function v1(p1, p2) -- line: 12
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), AchievementRank (copy), AchievementUtil (copy)
    local _ = p2.useState

    if not p1.Id then
        return src.createFragment()
    end

    local v2 = AchievementUtil.getMeta(p1.Id)

    if not v2 then
        return src.createFragment()
    end

    local v3 = AchievementUtil.getRankMeta(v2.rank or AchievementRank.COMMON)
    local v4 = AchievementUtil.getTierGroup(p1.Id)
    local v5

    if v4 ~= nil then
        v5 = -1

        for v6, v7 in v4 do
            local _ = v6 - 1

            if v7 == p1.Id == true then
                v5 = v6 - 1
                break
            end

            v5 = -1
        end
    else
        v5 = v4
    end

    if v5 == 0 then
        v3 = AchievementUtil.getRankMeta(AchievementRank.RARE)
    else
        local v8

        if v4 ~= nil then
            v8 = -1

            for v9, v10 in v4 do
                local _ = v9 - 1

                if v10 == p1.Id == true then
                    v8 = v9 - 1
                    break
                end

                v8 = -1
            end
        else
            v8 = v4
        end

        if v8 == 1 then
            v3 = AchievementUtil.getRankMeta(AchievementRank.EPIC)
        else
            if v4 ~= nil then
                local n1 = -1

                for v11, v12 in v4 do
                    local _ = v11 - 1

                    if v12 == p1.Id == true then
                        n1 = v11 - 1
                        break
                    end
                end

                v4 = n1
            end

            if v4 == 2 then
                v3 = AchievementUtil.getRankMeta(AchievementRank.LEGENDARY)
            end
        end
    end

    local icon = v2.icon

    if icon ~= nil then
        icon = icon.image
    end

    if icon == nil then
        icon = AchievementUtil.DEFAULT_ICON
    end

    local icon2

    if v2.icon then
        icon2 = v2.icon

        if icon2 ~= nil then
            icon2 = icon2.full
        end
    else
        icon2 = true
    end

    local frame, background = v3.frame, v3.background
    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v13, v14 in FrameProps do
            t1[v13] = v14
        end
    end

    local v15

    if icon2 then
        local t2 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = icon,
            ScaleType = Enum.ScaleType.Fit,
            ImageColor3 = ColorUtil.BLACK,
            Visible = p1.Darkened
        }
        local FrameProps = p1.FrameProps

        if FrameProps ~= nil then
            FrameProps = FrameProps.ZIndex
        end

        t2.ZIndex = if FrameProps == nil then 3 else FrameProps
        v15 = src.createFragment({
            AchievementIconDark = src.createElement("ImageLabel", t2)
        })
    else
        v15 = icon2
    end

    local t3 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    }
    local v16 = #t3

    if v15 then
        t3[v16 + 1] = v15
    end

    local v17 = #t3
    local v18

    if icon2 then
        local t4 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = icon,
            ImageTransparency = p1.Darkened and 0.5 or 0,
            ScaleType = Enum.ScaleType.Fit
        }
        local FrameProps = p1.FrameProps

        if FrameProps ~= nil then
            FrameProps = FrameProps.ZIndex
        end

        if FrameProps == nil then
            FrameProps = 0
        end

        t4.ZIndex = FrameProps + 2
        v18 = src.createFragment({
            AchievementIconImage = src.createElement("ImageLabel", t4)
        })
    else
        v18 = icon2
    end

    if v18 then
        t3[v17 + 1] = v18
    end

    local v19 = #t3
    local v20 = not icon2

    if v20 then
        local t5 = {
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local t6 = {}
        local _ = #t6
        local t7 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = icon,
            ImageTransparency = p1.Darkened and 0.5 or 0,
            ScaleType = Enum.ScaleType.Fit
        }
        local FrameProps = p1.FrameProps

        if FrameProps ~= nil then
            FrameProps = FrameProps.ZIndex
        end

        if FrameProps == nil then
            FrameProps = 0
        end

        t7.ZIndex = FrameProps + (p1.Darkened and 4 or 3)
        t6.AchievementIconSymbol = src.createElement("ImageLabel", t7)

        local t8 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = icon,
            ImageColor3 = ColorUtil.BLACK,
            ScaleType = Enum.ScaleType.Fit,
            Visible = p1.Darkened
        }
        local FrameProps2 = p1.FrameProps

        if FrameProps2 ~= nil then
            FrameProps2 = FrameProps2.ZIndex
        end

        if FrameProps2 == nil then
            FrameProps2 = 0
        end

        t8.ZIndex = FrameProps2 + 3
        t6.AchievementIconSymbolDark = src.createElement("ImageLabel", t8)

        local t9 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = frame,
            ImageTransparency = p1.Darkened and 0.5 or 0,
            ScaleType = Enum.ScaleType.Fit
        }
        local FrameProps3 = p1.FrameProps

        if FrameProps3 ~= nil then
            FrameProps3 = FrameProps3.ZIndex
        end

        if FrameProps3 == nil then
            FrameProps3 = 0
        end

        t9.ZIndex = FrameProps3 + (p1.Darkened and 3 or 2)
        t6.AchievementIconFrame = src.createElement("ImageLabel", t9)

        local t10 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = frame,
            ImageColor3 = ColorUtil.BLACK,
            ScaleType = Enum.ScaleType.Fit,
            Visible = p1.Darkened
        }
        local FrameProps4 = p1.FrameProps

        if FrameProps4 ~= nil then
            FrameProps4 = FrameProps4.ZIndex
        end

        if FrameProps4 == nil then
            FrameProps4 = 0
        end

        t10.ZIndex = FrameProps4 + 2
        t6.AchievementIconFrameDark = src.createElement("ImageLabel", t10)

        local t11 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = background,
            ImageTransparency = p1.Darkened and 0.5 or 0,
            ScaleType = Enum.ScaleType.Fit
        }
        local FrameProps5 = p1.FrameProps

        if FrameProps5 ~= nil then
            FrameProps5 = FrameProps5.ZIndex
        end

        if FrameProps5 == nil then
            FrameProps5 = 0
        end

        t11.ZIndex = FrameProps5 + 2
        t6.AchievementIconBackground = src.createElement("ImageLabel", t11)

        local t12 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = background,
            ImageColor3 = ColorUtil.BLACK,
            ScaleType = Enum.ScaleType.Fit,
            Visible = p1.Darkened
        }
        local FrameProps6 = p1.FrameProps

        if FrameProps6 ~= nil then
            FrameProps6 = FrameProps6.ZIndex
        end

        if FrameProps6 == nil then
            FrameProps6 = 0
        end

        t12.ZIndex = FrameProps6 + 1
        t6.AchievementIconBackgroundDark = src.createElement("ImageLabel", t12)
        v20 = src.createElement(Empty, t5, t6)
    end

    if v20 then
        t3[v19 + 1] = v20
    end

    local v21 = #t3
    local t13 = {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }

    t13.Position = UDim2.fromScale(0.5, 0.5) + UDim2.fromOffset(10, 15)
    t13.Image = if not icon2 then frame else icon
    t13.BackgroundTransparency = 1
    t13.ScaleType = Enum.ScaleType.Fit
    t13.ImageColor3 = ColorUtil.BLACK
    t13.ImageTransparency = 0.6

    local FrameProps2 = p1.FrameProps

    if FrameProps2 ~= nil then
        FrameProps2 = FrameProps2.ZIndex
    end

    if FrameProps2 == nil then
        FrameProps2 = 0
    end

    t13.ZIndex = FrameProps2 + 1
    t13.Visible = not p1.Simple
    t3.AchievementIconShadow = src.createElement("ImageLabel", t13)

    local ShowTooltip = p1.ShowTooltip

    if ShowTooltip then
        local t14 = {}
        local v22 = #t14
        local t15 = {
            Text = if v2 == nil then v2 else v2.title,
            Font = Enum.Font.SourceSansBold,
            TextSize = 16,
            Limits = Vector2.new(300, 60)
        }

        t14[v22 + 1] = src.createElement(AutoSizedText, t15)

        local t16 = {}

        if v2 ~= nil then
            local goal = v2.goal

            if goal ~= nil then
                goal = goal.value
            end

            t16.Text = v2.description(goal)
        else
            t16.Text = v2
        end

        t16.Font = Enum.Font.SourceSans
        t16.TextColor3 = Color3.fromRGB(191, 191, 191)
        t16.TextSize = 14
        t16.TextXAlignment = Enum.TextXAlignment.Left
        t16.Limits = Vector2.new(300, 60)
        t14[v22 + 2] = src.createElement(AutoSizedText, t16)
        ShowTooltip = src.createElement(TooltipContainer, {}, t14)
    end

    if ShowTooltip then
        t3[v21 + 1] = ShowTooltip
    end

    return src.createFragment({
        AchievementIcon = src.createElement(Empty, t1, t3)
    })
end

return {
    AchievementIcon = src2.new(src)(v1)
}
