-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ButtonComponent, ColorUtil, Empty = out.AutoSizedText, out.ButtonComponent, out.ColorUtil, out.Empty
local IconButton, TooltipContainer = out.IconButton, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BPRewardDisplayMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-reward", "battle-pass-reward-display-meta").BPRewardDisplayMeta
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local RewardDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-display-type").RewardDisplayType
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, _) -- line: 23
    -- upvalues: Flamework (copy), AutoSizedText (copy), ButtonComponent (copy), ColorUtil (copy), Empty (copy), IconButton (copy), TooltipContainer (copy), KnitClient (copy), v1 (copy), src (copy), BedwarsAppIds (copy), BPRewardDisplayMeta (copy), BattlePassUtils (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), RewardDisplayType (copy), RewardUtils (copy), Theme (copy)
    local v3 = p1.Reward.level <= p1.BattlePass.level
    local v4 = p1.Reward.level > BattlePassUtils.MAX_LEVEL
    local v5 = p1.Reward.comingSoon ~= nil or p1.Reward.comingSoonReward ~= nil

    local function v6() -- line: 33
        -- upvalues: p1 (copy), v1 (copy), BPRewardDisplayMeta (copy), RewardDisplayType (copy), RewardUtils (copy)
        if p1.Reward.comingSoonReward then
            return "Reward"
        end

        local comingSoon = p1.Reward.comingSoon

        if comingSoon then
            local v7

            for v8, v9 in (v1.values(RewardDisplayType)) do
                local _ = v8 - 1

                if comingSoon.rewardDisplayType == v9 == true then
                    v7 = v9
                    break
                end

                v7 = nil
            end

            if v7 then
                return BPRewardDisplayMeta[v7].name
            end
        end

        return RewardUtils.getRewardType(p1.Reward)
    end

    local t1 = {}

    for v10, v11 in p1 do
        t1[v10] = v11
    end

    t1.BattlePass = nil
    t1.Reward = nil

    local t2 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0.4,
        ZIndex = 100,
        BackgroundColor3 = ColorUtil.BLACK
    }

    for v12, v13 in t1 do
        t2[v12] = v13
    end

    local t3 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 16),
            PaddingBottom = UDim.new(0, 16),
            PaddingLeft = UDim.new(0, 16),
            PaddingRight = UDim.new(0, 16)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
    }
    local _ = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 18,
            LayoutOrder = 1,
            ZIndex = 100,
            Size = UDim2.new(1, 0, 0, 18),
            AutomaticSize = Enum.AutomaticSize.X,
            Text = tostring((v6())),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Theme.textPrimary,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 22,
            LayoutOrder = 2,
            ZIndex = 100,
            Size = UDim2.new(1, 0, 0, 18),
            AutomaticSize = Enum.AutomaticSize.X,
            Text = if p1.Reward.comingSoon then "Coming Soon" else RewardUtils.getRewardName(p1.Reward),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local v17 = #t7
    local t8 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, 18),
        AutomaticSize = Enum.AutomaticSize.XY
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local v18 = #t9
    local v19 = not v3

    v19 = v19 and src.createFragment({
        RequiresLevelText = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextTransparency = 0.3,
            TextSize = 16,
            LayoutOrder = 1,
            ZIndex = 100,
            Size = UDim2.new(1, 0, 0, 16),
            AutomaticSize = Enum.AutomaticSize.X,
            Text = "Requires Level " .. tostring(p1.Reward.level),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto
        })
    })

    if v19 then
        t9[v18 + 1] = v19
    end

    t9[#t9 + 1] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextTransparency = 0.3,
        TextSize = 16,
        LayoutOrder = 2,
        ZIndex = 100,
        Size = UDim2.new(1, 0, 0, 16),
        AutomaticSize = Enum.AutomaticSize.X,
        Text = if v5 then "Coming Soon"
            elseif not p1.BattlePass.paid and p1.Reward.paid then "Requires Battle Pass"
            elseif v3 then "Claimed"
            else "",
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.Roboto
    })
    t7[v17 + 1] = src.createElement("Frame", t8, t9)
    t3.CardInfo = src.createElement(Empty, t4, t7)

    local t13 = {
        ZIndex = 120,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 32),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v21 = #t14
    local paid = p1.BattlePass.paid

    if paid then
        paid = not v3

        if paid then
            paid = not v4

            if paid then
                paid = not v5
                paid = paid and src.createElement(ButtonComponent, {
                    TextSize = 14,
                    LayoutOrder = 1,
                    ZIndex = 120,
                    Selectable = true,
                    Text = "PURCHASE " .. tostring(p1.Reward.level - p1.BattlePass.level) .. " LEVELS",
                    Size = UDim2.new(0.85, 0, 0, 32),
                    OnClick = function() -- OnClick | line: 195
                        -- upvalues: p1 (copy), KnitClient (copy)
                        KnitClient.Controllers.BattlePassController:promptPurchaseToLevel(p1.Reward.level)
                    end,
                    CornerRadius = UDim.new(0, 5),
                    BackgroundColor3 = Theme.backgroundSuccess
                })
            end
        end
    end

    if paid then
        t14[v21 + 1] = paid
    end

    local v23 = #t14
    local v24 = not p1.BattlePass.paid and p1.Reward.paid and src.createElement(ButtonComponent, {
        Text = "PURCHASE BATTLE PASS",
        TextSize = 14,
        LayoutOrder = 1,
        ZIndex = 120,
        Selectable = true,
        Size = UDim2.new(0.85, 0, 0, 32),
        OnClick = function() -- OnClick | line: 212
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.BattlePassController:promptBattlePassPurchase()
        end,
        CornerRadius = UDim.new(0, 5),
        BackgroundColor3 = Theme.backgroundSuccess
    })

    if v24 then
        t14[v23 + 1] = v24
    end

    local v25 = #t14
    local kit = p1.Reward.kit

    kit = kit and src.createElement(IconButton, {
        ZIndex = 120,
        LayoutOrder = 2,
        Selectable = true,
        Size = UDim2.new(0.1, 0, 0, 32),
        OnClick = function() -- OnClick | line: 228
            -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                SelectedKit = p1.Reward.kit
            })
        end,
        Image = BedwarsImageId.EYE_REGULAR,
        IconProps = {
            ScaleType = "Fit"
        }
    }, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Open Kit Shop",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 14,
                Text = getBedwarsKitMeta(p1.Reward.kit).name,
                Font = Enum.Font.SourceSansSemibold,
                Limits = Vector2.new(300, 500)
            })
        })
    })

    if kit then
        t14[v25 + 1] = kit
    end

    t3.CardButtons = src.createElement(Empty, t13, t14)

    return src.createFragment({
        RewardInfoCard = src.createElement("Frame", t2, t3)
    })
end

return {
    BattlePassRewardInfoCard = src2.new(src)(v2)
}
