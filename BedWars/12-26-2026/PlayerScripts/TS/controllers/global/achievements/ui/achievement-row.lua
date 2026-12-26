-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, Empty = out.Button, out.Empty
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local RewardTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "reward-tile").RewardTile
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AchievementIcon = RuntimeLib.import(script, script.Parent, "achievement-icon").AchievementIcon

local function v1(p1, p2) -- line: 17
    -- upvalues: Button (copy), Empty (copy), ColorUtil (copy), src (copy), RewardTile (copy), ClientStore (copy), AchievementUtil (copy), BedwarsImageId (copy), default (copy), Theme (copy), AchievementIcon (copy)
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

    if v4 ~= nil then
        local _ = v4.dateAchieved
    end

    local v6 = if v4 then AchievementUtil.hasUnclaimedRewards(p1.Id, v4) else false
    local n1 = 0
    local sub = v2.sub

    if sub ~= nil then
        for v7, v8 in sub do
            local _ = v7 - 1
            local v9 = p1.ProfileData.achievements[v8]

            if v9 ~= nil then
                v9 = v9.achieved
            end

            if v9 then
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
        local v10 = p1.ProfileData.achievementProgressValues[p1.Id]

        if v10 ~= 0 and v10 == v10 and v10 then
            local _ = v10 / v2.goal.value
        end

        local _math = math

        if v10 == nil then
            v10 = 0
        end

        local value = v2.goal.value
        local _ = tostring((_math.min(v10, value))) .. "/" .. tostring(v2.goal.value)
    end

    local rewards = v2.rewards
    local t1 = {
        Size = UDim2.new(1, 0, 0, 90),
        BackgroundColor3 = if p1.ViewingOnProfile then Theme.backgroundSecondary elseif v5 then Theme.backgroundPrimary else Theme.backgroundTertiaryCard,
        BorderSizePixel = 0,
        BackgroundTransparency = v5 and 0 or 0.3,
        [src.Event.Activated] = function() -- line: 105
            -- upvalues: p1 (copy)
            if not p1.ViewingOnProfile then
                p1.OnSelect()
            end
        end,
        AutoButtonColor = not p1.ViewingOnProfile,
        LayoutOrder = p1.LayoutOrder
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
    local v13 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement(AchievementIcon, {
            Simple = true,
            Id = p1.Id,
            Darkened = not v5,
            FrameProps = {
                ZIndex = 2,
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.1, 1)
            }
        }),
        AchievementTitle = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            TextWrapped = true,
            LayoutOrder = 1,
            ZIndex = 12,
            Size = UDim2.fromScale(0.2, 1),
            Text = v2.title,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = if v5 then ColorUtil.WHITE else Theme.textPrimary,
            TextXAlignment = Enum.TextXAlignment.Center
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            }),
            src.createElement("UIStroke", {
                Thickness = 1,
                Transparency = 0.5,
                Color = ColorUtil.BLACK
            })
        })
    }
    local v14 = #t5
    local t7 = {
        Size = UDim2.fromScale(0.45, 1)
    }
    local goal = v2.goal

    if goal ~= nil then
        goal = goal.value
    end

    if goal == nil then
        goal = 0
    end

    t7.Text = v2.description(goal)
    t7.TextScaled = true
    t7.FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
    t7.TextColor3 = if v5 then ColorUtil.WHITE else Theme.textPrimary
    t7.BackgroundTransparency = 1
    t7.TextTransparency = 0.3
    t7.TextWrapped = true
    t7.TextXAlignment = Enum.TextXAlignment.Center
    t7.LayoutOrder = 2
    t7.ZIndex = 12
    t5.AchievementDesc = src.createElement("TextLabel", t7, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })

    if rewards then
        local t8 = {
            LayoutOrder = 3,
            Size = UDim2.fromScale(0.16, 1)
        }
        local t9 = {}
        local v15 = #t9
        local rewards2 = v2.rewards

        if rewards2 ~= nil then
            local function v16(p3) -- line: 211
                -- upvalues: v4 (copy), Empty (copy), ColorUtil (copy), src (copy), RewardTile (copy), BedwarsImageId (copy), Theme (copy)
                local t10 = {
                    Size = UDim2.fromScale(1, 1)
                }
                local t11 = {}
                local v17 = #t11
                local t12 = {
                    Size = UDim2.new(1, 4, 1, 4),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                }
                local v18 = v4

                if v4 ~= nil then
                    v18 = v4.rewardsClaimed
                end

                t12.BackgroundColor3 = if v18 then Theme.backgroundPrimary else Theme.backgroundSecondary

                local v19 = v4

                if v4 ~= nil then
                    v19 = v4.rewardsClaimed
                end

                t12.BackgroundTransparency = v19 and 0.5 or 0.8
                t12.ZIndex = 2

                local t13 = {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 5)
                    })
                }
                local v20 = #t13
                local t14 = {
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    Size = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    ScaleType = Enum.ScaleType.Fit,
                    Image = BedwarsImageId.CHECK_SOLID,
                    ImageColor3 = ColorUtil.WHITE
                }
                local v21 = v4

                if v4 ~= nil then
                    v21 = v4.rewardsClaimed
                end

                t14.Visible = v21 == true
                t13[v20 + 1] = src.createElement("ImageLabel", t14, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
                t13[v20 + 2] = src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
                t11[v17 + 1] = src.createElement("Frame", t12, t13)
                t11[v17 + 2] = src.createElement(RewardTile, {
                    ZIndex = 0,
                    Reward = p3
                })

                return src.createElement(Empty, t10, t11)
            end

            local v23 = table.create(#rewards2)

            for v24, v25 in rewards2 do
                v23[v24] = v16(v25, v24 - 1, rewards2)
            end

            rewards2 = v23
        end

        local t15 = {
            Size = UDim2.fromScale(1, 1),
            Visible = not v6
        }
        local t16 = {
            src.createElement("UIGridLayout", {
                FillDirectionMaxCells = 5,
                CellSize = UDim2.new(0.5, 0, 1, 0),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center
            })
        }
        local v26 = #t16

        if rewards2 then
            for v27, v28 in rewards2 do
                t16[v26 + v27] = v28
            end
        end

        t9[v15 + 1] = src.createElement(Empty, t15, t16)
        t9[v15 + 2] = src.createElement(Button, {
            Text = "CLAIM REWARDS",
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            OnClick = function() -- OnClick | line: 300
                -- upvalues: p1 (copy), ClientStore (copy), default (copy)
                default.Client:Get("ClaimAchievementRewards"):SendToServer({
                    id = p1.Id
                })
                ClientStore:dispatch({
                    type = "LobbyClaimAchievementRewards",
                    id = p1.Id
                })
            end,
            CornerRadius = UDim.new(0, 5),
            TextLabel = {
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            },
            Visible = v6,
            BackgroundColor3 = Theme.backgroundSuccess
        })
        rewards = src.createElement(Empty, t8, t9)
    end

    if rewards then
        t5[v14 + 1] = rewards
    end

    t3[v13 + 1] = src.createElement(Empty, t4, t5)

    return src.createFragment({
        AchievementContainer = src.createElement("ImageButton", t1, t3)
    })
end

local v30 = src2.new(src)(v1)

return {
    AchievementRow = src3.connect(function(p4, p5) -- line: 328
        local t18 = {}

        for v31, v32 in p5 do
            t18[v31] = v32
        end

        t18.store = p4

        return t18
    end)(v30)
}
