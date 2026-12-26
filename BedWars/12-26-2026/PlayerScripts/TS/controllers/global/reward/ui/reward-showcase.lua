-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ItemSkinViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "collection", "item-skins", "item-skin-viewport").ItemSkinViewport
local LobbyTitle = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "title", "ui", "lobby-title").LobbyTitle
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local BedCoinShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent, "battle-pass", "ui", "RewardShowcase", "bed-coin-showcase").BedCoinShowcase
local ClanTagChatColorShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent, "clan", "RewardShowcase", "clan-tag-chat-color-showcase").ClanTagChatColorShowcase
local EmoteShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent, "battle-pass", "ui", "RewardShowcase", "emote-showcase").EmoteShowcase
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "kit-shop", "ui", "misc", "kit-viewport").KitViewport

local function v1(p1) -- line: 19
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), ItemSkinViewport (copy), LobbyTitle (copy), BedwarsKitSkinMeta (copy), RewardUtils (copy), BedCoinShowcase (copy), ClanTagChatColorShowcase (copy), EmoteShowcase (copy), KitViewport (copy)
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Reward = nil
    t1.GroupTransparency = nil
    t1.DisableTooltip = nil
    t1[src.Children] = nil

    local itemSkin = p1.Reward.itemSkin
    local v4

    if itemSkin ~= nil then
        v4 = itemSkin
    else
        local bedSkin = p1.Reward.bedSkin

        if bedSkin then
            local v5 = RewardUtils.getRewardImageId(p1.Reward)

            if v5 == "" then
                v5 = false
            end

            bedSkin = not v5
        end

        if bedSkin then
            v4 = p1.Reward.bedSkin
        end
    end

    local clanShopContribution = p1.Reward.clanShopContribution
    local consumable

    if clanShopContribution ~= 0 and clanShopContribution == clanShopContribution and clanShopContribution then
        consumable = p1.Reward.clanShopContribution
    else
        local consumable2 = p1.Reward.consumable

        if consumable2 ~= nil then
            consumable2 = consumable2.amount
        end

        if consumable2 ~= 0 and consumable2 == consumable2 and consumable2 then
            consumable = p1.Reward.consumable

            if consumable ~= nil then
                consumable = consumable.amount
            end
        else
            local eventCurrency = p1.Reward.eventCurrency

            if eventCurrency ~= nil then
                eventCurrency = eventCurrency.amount
            end

            if eventCurrency ~= 0 and eventCurrency == eventCurrency and eventCurrency then
                consumable = p1.Reward.eventCurrency

                if consumable ~= nil then
                    consumable = consumable.amount
                end
            else
                local battlepassXP = p1.Reward.battlepassXP

                if battlepassXP ~= nil then
                    battlepassXP = battlepassXP.amount
                end

                if battlepassXP == 0 then
                    consumable = -1
                else
                    local battlepassXP2

                    if battlepassXP == battlepassXP and battlepassXP then
                        battlepassXP2 = p1.Reward.battlepassXP

                        if battlepassXP2 ~= nil then
                            battlepassXP2 = battlepassXP2.amount
                        end

                        consumable = battlepassXP2
                    else
                        consumable = -1
                    end
                end
            end
        end
    end

    local t2 = {
        Size = UDim2.fromScale(1, 1)
    }

    for v6, v7 in t1 do
        t2[v6] = v7
    end

    local v8 = not p1.DisableTooltip

    if v8 then
        local t3 = {}
        local v9 = #t3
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

        local t4 = {
            Text = comingSoonReward,
            Font = Enum.Font.SourceSansBold,
            TextSize = 16,
            Limits = Vector2.new(300, 60)
        }

        t3[v9 + 1] = src.createElement(AutoSizedText, t4)

        local v10 = RewardUtils.getRewardType(p1.Reward) ~= ""

        if v10 then
            local v11 = RewardUtils.getRewardType(p1.Reward)

            if v11 == nil then
                v11 = ""
            end

            local t5 = {
                Text = v11,
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                TextSize = 14,
                Limits = Vector2.new(300, 60)
            }

            v10 = src.createElement(AutoSizedText, t5)
        end

        if v10 then
            t3[v9 + 2] = v10
        end

        v8 = src.createElement(TooltipContainer, {}, t3)
    end

    local t6 = {}
    local v12 = #t6

    if v8 then
        t6[v12 + 1] = v8
    end

    local v13 = #t6
    local v14

    if p1.Reward.title then
        local t7 = {
            TitleType = p1.Reward.title
        }
        local GroupTransparency = p1.GroupTransparency

        if GroupTransparency == nil then
            GroupTransparency = 0
        end

        local t8 = {
            TextTransparency = GroupTransparency
        }

        t8.ZIndex = p1.ZIndex
        t7.TextLabelProps = t8
        v14 = src.createElement(LobbyTitle, t7)
    else
        local v15 = false
        local v16 = false
        local v17 = false
        local v18 = false
        local v19 = false
        local v20 = false
        local v21 = false
        local v22 = false
        local v23 = false
        local v24 = false

        if p1.Reward.kit then
            v24 = true
        else
            v15 = true
        end

        if v15 then
            if p1.Reward.kitSkin then
                v17 = true
            else
                v16 = true
            end
        end

        v15 = false

        if v16 then
            if p1.Reward.emote then
                v18 = true
            else
                v15 = true
            end
        end

        v16 = false

        if v15 then
            if v4 then
                v16 = true
            else
                v19 = true
            end
        end

        v15 = false

        if v16 then
            if DeviceUtil.isHoarceKat() then
                v19 = true
            else
                v15 = true
            end
        end

        v16 = false

        local v25

        if v15 then
            v25 = src.createElement(ItemSkinViewport, {
                ItemSkin = v4,
                ViewportTransparency = p1.GroupTransparency
            })
            v16 = true
        end

        v15 = false

        local bedCoins

        if v19 then
            bedCoins = p1.Reward.bedCoins

            if bedCoins == 0 then
                v20 = true
            else
                v15 = true
            end
        end

        v19 = false

        if v15 then
            if bedCoins == bedCoins then
                v19 = true
            else
                v20 = true
            end
        end

        v15 = false

        if v19 then
            if bedCoins then
                v15 = true
            else
                v20 = true
            end
        end

        v19 = false

        if v20 then
            if p1.Reward.comingSoonReward then
                v21 = true
            else
                v19 = true
            end
        end

        v20 = false

        if v19 then
            if p1.Reward.clanTagChatColor ~= nil then
                v20 = true
            else
                v22 = true
            end
        end

        v19 = false

        local v26

        if v20 then
            v26 = src.createElement(ClanTagChatColorShowcase, {
                ClanTagChatColor = p1.Reward.clanTagChatColor,
                Transparency = p1.GroupTransparency,
                ZIndex = p1.ZIndex
            })
            v19 = true
        end

        v20 = false

        local v27

        if v22 then
            v27 = RewardUtils.getRewardImageId(p1.Reward)

            if v27 == "" then
                v23 = true
            else
                v20 = true
            end
        end

        v22 = false

        if v20 then
            if v27 then
                v22 = true
            else
                v23 = true
            end
        end

        if v23 then
            v26 = src.createFragment({
                RewardText = src.createElement("TextLabel", {
                    RichText = true,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.8, 0.4),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Text = "<b>" .. RewardUtils.getRewardName(p1.Reward) .. "</b>",
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextTransparency = p1.GroupTransparency,
                    ZIndex = p1.ZIndex
                })
            })
            v19 = true
        end

        if v22 then
            v26 = src.createFragment({
                RewardShowcase = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    Image = RewardUtils.getRewardImageId(p1.Reward),
                    Size = UDim2.fromScale(1, 1),
                    ScaleType = Enum.ScaleType.Fit,
                    ImageTransparency = p1.GroupTransparency,
                    ZIndex = p1.ZIndex
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center
                    })
                })
            })
            v19 = true
        end

        v22 = false

        local v28

        if v19 then
            v28 = v26
            v22 = true
        end

        v19 = false

        if v21 then
            v28 = src.createFragment({
                ComingSoon = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    BorderSizePixel = 0,
                    AutoLocalize = true,
                    Text = p1.Reward.comingSoonReward.text,
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Regular),
                    ZIndex = p1.ZIndex
                })
            })
            v22 = true
        end

        local v29

        if v22 then
            v29 = v28
            v19 = true
        end

        if v15 then
            v29 = src.createElement(BedCoinShowcase, {
                showText = true,
                amount = p1.Reward.bedCoins,
                Transparency = p1.GroupTransparency,
                ZIndex = p1.ZIndex
            })
            v19 = true
        end

        if v19 then
            v25 = v29
            v16 = true
        end

        v19 = false

        local v30

        if v16 then
            v30 = v25
            v19 = true
        end

        if v18 then
            v30 = src.createElement(EmoteShowcase, {
                PlaySound = true,
                Size = UDim2.fromScale(1, 1),
                Emote = p1.Reward.emote,
                Transparency = p1.GroupTransparency,
                ZIndex = p1.ZIndex
            })
            v19 = true
        end

        if v19 then
            v14 = v30
            v24 = false
        end

        if v17 then
            v14 = src.createElement(KitViewport, {
                Kit = BedwarsKitSkinMeta[p1.Reward.kitSkin].kit,
                Skin = p1.Reward.kitSkin,
                ImageTransparency = p1.GroupTransparency,
                ZIndex = p1.ZIndex
            })
            v24 = false
        end

        if v24 then
            v14 = src.createElement(KitViewport, {
                Kit = p1.Reward.kit,
                ImageTransparency = p1.GroupTransparency,
                ZIndex = p1.ZIndex
            })
        end
    end

    t6[v13 + 1] = v14

    local v31 = #t6
    local v32 = consumable > 0 and src.createFragment({
        RewardText = src.createElement("TextLabel", {
            TextScaled = true,
            TextXAlignment = "Right",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.275),
            Position = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(1, 1),
            Text = "x" .. tostring(consumable),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            ZIndex = p1.ZIndex
        }, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Transparency = 0.4,
                Color = Color3.fromRGB(0, 0, 0)
            })
        })
    })

    if v32 then
        t6[v31 + 1] = v32
    end

    local v33 = #t6
    local v34 = p1[src.Children]

    if v34 then
        for v35, v36 in v34 do
            if type(v35) == "number" then
                t6[v33 + v35] = v36
            else
                t6[v35] = v36
            end
        end
    end

    return src.createFragment({
        RewardShowcase = src.createElement(Empty, t2, t6)
    })
end

return {
    RewardShowcase = src2.new(src)(v1)
}
