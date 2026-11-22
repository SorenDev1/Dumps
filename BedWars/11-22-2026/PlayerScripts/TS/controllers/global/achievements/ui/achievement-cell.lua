-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AchievementIcon = RuntimeLib.import(script, script.Parent, "achievement-icon").AchievementIcon

local function v1(p1, p2) -- line: 14
    -- upvalues: Empty (copy), ColorUtil (copy), src (copy), ClientStore (copy), AchievementUtil (copy), BedwarsImageId (copy), default (copy), Theme (copy), AchievementIcon (copy)
    local _, _ = p2.useState, p2.useEffect

    if p1.ViewingOnProfile then
        p1.Selected = false
    end

    local v2 = AchievementUtil.getMeta(p1.Id)
    local v3 = p1.ProfileData.achievementProgressValues[p1.Id]

    if v3 == nil then
        v3 = 0
    end

    if v3 ~= 0 and v3 == v3 and v3 then
        AchievementUtil.getProgressString(p1.Id, v3)
    end

    local v4 = p1.ProfileData.achievements[p1.Id]
    local v5 = if v4 == nil then v4 else v4.achieved

    if v5 == nil then
        v5 = false
    end

    local v6 = if v4 == nil then v4 else v4.dateAchieved
    local v7 = if v4 then AchievementUtil.hasUnclaimedRewards(p1.Id, v4) else false
    local n1 = 0
    local sub = v2.sub

    if sub ~= nil then
        for v8, v9 in sub do
            local _ = v8 - 1
            local v10 = p1.ProfileData.achievements[v9]

            if v10 ~= nil then
                v10 = v10.achieved
            end

            if v10 then
                n1 += 1
            end
        end
    end

    local sub2 = v2.sub

    if sub2 ~= nil then
        sub2 = #sub2
    end

    if sub2 == nil then
        sub2 = 0
    end

    if not p1.ViewingOnProfile and not (sub2 > 0) then
        local _ = v2.useProgressBar
    end

    if n1 ~= 0 and n1 == n1 and n1 then
        local _ = n1 / sub2
    end

    local _ = tostring(n1) .. "/" .. tostring(sub2)

    if v2.useProgressBar and v2.goal then
        local v11 = p1.ProfileData.achievementProgressValues[p1.Id]

        if v11 ~= 0 and v11 == v11 and v11 then
            local _ = v11 / v2.goal.value
        end

        local _math = math

        if v11 == nil then
            v11 = 0
        end

        local value = v2.goal.value
        local _ = tostring((_math.min(v11, value))) .. "/" .. tostring(v2.goal.value)
    end

    local v14 = v6 ~= nil and v5 and p1.ViewingOnProfile
    local t1 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = if p1.ViewingOnProfile then Theme.backgroundSecondary elseif v5 then Theme.backgroundPrimary else Theme.backgroundTertiaryCard,
        BorderSizePixel = 0,
        BackgroundTransparency = v5 and 0 or 0.3,
        [src.Event.Activated] = function() -- line: 102
            -- upvalues: p1 (copy)
            if not p1.ViewingOnProfile then
                p1.OnSelect()
            end
        end,
        AutoButtonColor = not p1.ViewingOnProfile
    }
    local t3 = {
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = ColorUtil.WHITE,
            Transparency = p1.Selected and 0.5 or 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8)
        })
    }
    local v15 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0.03, 0)
        })
    }
    local v16 = #t5
    local v17 = v14 and src.createFragment({
        AchievementDate = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            TextTransparency = 0.3,
            LayoutOrder = 0,
            ZIndex = 10,
            Size = UDim2.fromScale(1, 0.08),
            Text = v6 ~= "" and v6 or "",
            Font = Enum.Font.Roboto,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Right
        })
    })

    if v17 then
        t5[v16 + 1] = v17
    end

    local v18 = #t5

    t5[v18 + 1] = src.createElement(AchievementIcon, {
        Simple = true,
        Id = p1.Id,
        Darkened = not v5,
        FrameProps = {
            ZIndex = 2,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, v14 and 0.56 or 0.63)
        }
    })

    local t10 = {
        BackgroundTransparency = 1,
        ZIndex = 12,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, v14 and 0.3 or 0.34),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 0),
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        }),
        AchievementTitle = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            TextWrapped = true,
            LayoutOrder = 0,
            ZIndex = 12,
            Size = UDim2.fromScale(1, 0.4),
            Text = v2.title,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = if v5 then ColorUtil.WHITE else Theme.textPrimary,
            TextXAlignment = Enum.TextXAlignment.Center
        }, {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(1e999, 40)
            }),
            src.createElement("UIStroke", {
                Thickness = 1,
                Transparency = 0.5,
                Color = ColorUtil.BLACK
            })
        })
    }
    local _ = #t11
    local t13 = {
        Size = UDim2.fromScale(1, 0.6)
    }
    local goal = v2.goal

    if goal ~= nil then
        goal = goal.value
    end

    if goal == nil then
        goal = 0
    end

    t13.Text = v2.description(goal)
    t13.TextScaled = true
    t13.FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
    t13.TextColor3 = if v5 then ColorUtil.WHITE else Theme.textPrimary
    t13.BackgroundTransparency = 1
    t13.TextTransparency = 0.3
    t13.TextWrapped = true
    t13.TextXAlignment = Enum.TextXAlignment.Center
    t13.LayoutOrder = 1
    t13.ZIndex = 12
    t11.AchievementDesc = src.createElement("TextLabel", t13, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    t5[v18 + 2] = src.createElement("Frame", t10, t11)
    t3[v15 + 1] = src.createElement(Empty, t4, t5)
    t3[v15 + 2] = src.createElement("ImageButton", {
        Size = UDim2.fromScale(0.2, 0.2),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        [src.Event.Activated] = function() -- line: 239
            -- upvalues: p1 (copy), ClientStore (copy), default (copy)
            default.Client:Get("ClaimAchievementRewards"):SendToServer({
                id = p1.Id
            })
            ClientStore:dispatch({
                type = "LobbyClaimAchievementRewards",
                id = p1.Id
            })
        end,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromRGB(255, 165, 20),
        Visible = v7 and not p1.ViewingOnProfile,
        ZIndex = 13
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(40, 40)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 20)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 14,
            Size = UDim2.fromScale(0.6, 0.6),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = BedwarsImageId.GIFT_SOLID
        })
    })

    return src.createFragment({
        AchievementContainer = src.createElement("ImageButton", t1, t3)
    })
end

local v21 = src2.new(src)(v1)

return {
    AchievementCell = src3.connect(function(p3, p4) -- line: 276
        local t15 = {}

        for v22, v23 in p4 do
            t15[v22] = v23
        end

        t15.store = p3

        return t15
    end)(v21)
}
