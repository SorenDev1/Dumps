-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, ImageId = out.AutoSizedText, out.ColorUtil, out.Empty, out.ImageId
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "reward", "ui", "reward-showcase").RewardShowcase
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local KitContractUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-utils").KitContractUtils
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 17
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), ImageId (copy), TooltipContainer (copy), src (copy), RewardShowcase (copy), BedwarsImageId (copy), KitContractRewards (copy), KitContractUtils (copy), RewardUtils (copy), Theme (copy)
    local _, _ = p2.useState, p2.useEffect
    local rewards = KitContractRewards[p1.SelectedKit].rewards
    local v2 = KitContractUtils.getProgressBarPercentage(p1.Reward.tier, p1.SelectedKit, p1.KitStats)
    local v3 = KitContractUtils.getRewardFromTier(rewards, p1.Reward.tier)

    if v3 ~= nil then
        v3 = v3.requiresPurchaseUnlock
    end

    local purchasedUnlock = p1.KitContractProfile.purchasedUnlock
    local v4 = v2 > 0 and v2 < 1
    local v5 = v2 >= 1 and (not v3 or purchasedUnlock)
    local t1 = {}

    for v6, v7 in p1 do
        t1[v6] = v7
    end

    t1.store = nil
    t1.Reward = nil
    t1.KitStats = nil
    t1.KitContractProfile = nil
    t1.SelectedKit = nil
    t1.OnSelectCard = nil
    t1.ActiveCard = nil

    local t2 = {}

    for v8, v9 in t1 do
        t2[v8] = v9
    end

    local t3 = {}
    local v10 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 0.95),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.05, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Top
        })
    }
    local v11 = #t5
    local v12 = p1.ActiveCard.tier == p1.Reward.tier and src.createElement("UIStroke", {
        Thickness = 2,
        Color = ColorUtil.WHITE
    })

    if v12 then
        t5[v11 + 1] = v12
    end

    local _ = #t5

    t5.KitContractRewardCardHeader = src.createElement("Frame", {
        LayoutOrder = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.2),
        BackgroundColor3 = Theme.backgroundTertiary
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        ProgressBar = src.createElement("Frame", {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 0.2),
            BackgroundColor3 = Theme.textPrimary
        }, {
            Bar = src.createElement("Frame", {
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.fromScale(v2, 1),
                BackgroundColor3 = KitContractUtils.ProgressColor
            }),
            src.createElement("Frame")
        }),
        Tier = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            TextWrapped = true,
            Size = UDim2.fromScale(1, 0.75),
            Text = tostring(p1.Reward.tier),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 2)
            })
        })
    })

    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.8)
    }
    local t10 = {}
    local v13 = #t10
    local requiresPurchaseUnlock = p1.Reward.requiresPurchaseUnlock

    requiresPurchaseUnlock = requiresPurchaseUnlock and src.createFragment({
        DarkOverlay = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 10,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK,
            BackgroundTransparency = v4 and 0.8 or 0.5
        })
    })

    if requiresPurchaseUnlock then
        t10[v13 + 1] = requiresPurchaseUnlock
    end

    local _ = #t10
    local t13 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t16 = {
        src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 1),
            ImageTransparency = 1,
            BackgroundColor3 = ColorUtil.darken(Theme.backgroundPrimary, 0.6),
            BorderSizePixel = 0,
            [src.Event.MouseButton1Click] = function() -- line: 142
                -- upvalues: p1 (copy)
                p1.OnSelectCard(p1.Reward.tier)
            end,
            [src.Event.MouseEnter] = function(p3) -- line: 145
                p3.BackgroundTransparency = 0.5
            end,
            [src.Event.MouseLeave] = function(p4) -- line: 148
                p4.BackgroundTransparency = 0.4
            end,
            BackgroundTransparency = 0.5
        }, {
            src.createElement(RewardShowcase, {
                Size = UDim2.fromScale(0.95, 0.95),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Reward = p1.Reward,
                DisableTooltip = v3 and not purchasedUnlock,
                GroupTransparency = v4 and 0 or 0.4
            })
        })
    }
    local _ = #t16
    local t17, v14, v15, v16

    if not v3 or purchasedUnlock then
        t17 = {}
        v14 = #t17
        v15 = v5 and src.createFragment({
            RewardStatusImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(0.9, 0.5),
                Size = UDim2.fromScale(0.9, 0.9),
                Image = ImageId.CHECK_CIRCLE_SOLID,
                ImageColor3 = KitContractUtils.ProgressColor
            }, {
                src.createElement("UIPadding", {
                    PaddingRight = UDim.new(0, 10),
                    PaddingTop = UDim.new(0, 10)
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
        v16 = false
    else
        v16 = true
    end

    local v17

    if v16 then
        local t24 = {
            BackgroundTransparency = 1,
            ZIndex = 11,
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.LOCK_ART,
            ScaleType = Enum.ScaleType.Fit,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local t25 = {}
        local v18 = #t25
        local t26 = {}
        local v19 = #t26
        local comingSoonReward = p1.Reward.comingSoonReward

        if comingSoonReward ~= nil then
            comingSoonReward = comingSoonReward.text
        end

        if comingSoonReward == nil then
            comingSoonReward = RewardUtils.getRewardName(p1.Reward)

            if comingSoonReward == nil then
                comingSoonReward = ""
            end
        end

        local t27 = {
            Text = comingSoonReward,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextSize = 16,
            Limits = Vector2.new(300, 60)
        }

        t26[v19 + 1] = src.createElement(AutoSizedText, t27)

        local v20 = RewardUtils.getRewardType(p1.Reward)

        if v20 == nil then
            v20 = ""
        end

        local t28 = {
            Text = v20,
            FontFace = Font.fromName("Roboto"),
            TextColor3 = Color3.fromRGB(191, 191, 191),
            TextSize = 14,
            Limits = Vector2.new(300, 60)
        }

        t26[v19 + 2] = src.createElement(AutoSizedText, t28)
        t26[v19 + 3] = src.createElement(AutoSizedText, {
            Text = "* Purchase unlock for tiers 5-10 to obtain rewards!",
            TextSize = 14,
            FontFace = Font.fromName("Roboto"),
            TextColor3 = Color3.fromRGB(191, 191, 191),
            Limits = Vector2.new(300, 60)
        })
        t25[v18 + 1] = src.createElement(TooltipContainer, {}, t26)
        v17 = src.createElement("ImageLabel", t24, t25)
    else
        if v15 then
            t17[v14 + 1] = v15
        end

        t17[#t17 + 1] = src.createElement("TextLabel", {
            Text = "FREE",
            TextScaled = true,
            TextXAlignment = "Center",
            BackgroundTransparency = 1,
            TextColor3 = ColorUtil.WHITE,
            Size = UDim2.fromScale(0.9, 0.9),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UIStroke", {
                Transparency = 0.3,
                Color = ColorUtil.BLACK
            })
        })
        v17 = src.createFragment(t17)
    end

    local t29 = {
        Size = UDim2.fromScale(1, 0.2),
        Position = UDim2.fromScale(0.5, 0.9),
        AnchorPoint = Vector2.new(0.5, 1)
    }
    local t30 = {}

    t30[#t30 + 1] = v17
    t16.BottomSection = src.createElement(Empty, t29, t30)
    t10.KitContractRewardListCardShowcase = src.createElement("Frame", t13, t16)
    t5.KitContractRewardListCardShowcaseContainer = src.createElement(Empty, t9, t10)
    t3[v10 + 1] = src.createElement(Empty, t4, t5)

    return src.createFragment({
        ["KitContractRewardsListCard" .. tostring(p1.Reward.tier)] = src.createElement(Empty, t2, t3)
    })
end

return {
    KitContractRewardsListCard = src2.new(src)(v1)
}
