-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, StringUtil = out.ButtonComponent, out.ColorUtil, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BPRewardDisplayMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-reward", "battle-pass-reward-display-meta").BPRewardDisplayMeta
local BattlePassRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-rewards").BattlePassRewards
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local RewardDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-display-type").RewardDisplayType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1) -- line: 19
    -- upvalues: Flamework (copy), ButtonComponent (copy), ColorUtil (copy), StringUtil (copy), KnitClient (copy), src (copy), BedwarsAppIds (copy), BPRewardDisplayMeta (copy), BattlePassRewards (copy), BattlePassUtils (copy), GiftType (copy), EmoteMeta (copy), RewardDisplayType (copy), Theme (copy)
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.store = nil
    t1.battlepass = nil

    local v4 = BattlePassRewards[p1.battlepass]

    local function v5(p2, p3) -- line: 28
        -- upvalues: EmoteMeta (copy), RewardDisplayType (copy)
        local emote = p3.emote

        if not emote then
            local comingSoon = p3.comingSoon

            if comingSoon ~= nil then
                comingSoon = comingSoon.rewardDisplayType
            end

            emote = comingSoon == RewardDisplayType.EMOTE
        end

        if emote then
            local v6 = EmoteMeta[p3.emote]

            if not v6 or v6.animation then
                p2.animatedEmotes += 1
            else
                p2.imageEmotes += 1
            end
        else
            local killEffect = p3.killEffect

            if not killEffect then
                local comingSoon = p3.comingSoon

                if comingSoon ~= nil then
                    comingSoon = comingSoon.rewardDisplayType
                end

                killEffect = comingSoon == RewardDisplayType.KILL_EFFECT
            end

            if killEffect then
                p2.killEffects += 1
            else
                local kit = p3.kit

                if not kit then
                    local comingSoon = p3.comingSoon

                    if comingSoon ~= nil then
                        comingSoon = comingSoon.rewardDisplayType
                    end

                    kit = comingSoon == RewardDisplayType.KIT
                end

                if kit then
                    p2.kits += 1
                else
                    local kitSkin = p3.kitSkin

                    if not kitSkin then
                        local comingSoon = p3.comingSoon

                        if comingSoon ~= nil then
                            comingSoon = comingSoon.rewardDisplayType
                        end

                        kitSkin = comingSoon == RewardDisplayType.KIT_SKIN
                    end

                    if kitSkin then
                        p2.kitSkins += 1
                    else
                        local lobbyGadget = p3.lobbyGadget

                        if not lobbyGadget then
                            local comingSoon = p3.comingSoon

                            if comingSoon ~= nil then
                                comingSoon = comingSoon.rewardDisplayType
                            end

                            lobbyGadget = comingSoon == RewardDisplayType.LOBBY_GADGET
                        end

                        if lobbyGadget then
                            p2.lobbyGadgets += 1
                        elseif p3.title then
                            p2.titles += 1
                        else
                            local bedBreakEffect = p3.bedBreakEffect

                            if not bedBreakEffect then
                                local comingSoon = p3.comingSoon

                                if comingSoon ~= nil then
                                    comingSoon = comingSoon.rewardDisplayType
                                end

                                bedBreakEffect = comingSoon == RewardDisplayType.BED_BREAK_EFFECT
                            end

                            if bedBreakEffect then
                                p2.bedBreakEffects += 1
                            else
                                local winEffect = p3.winEffect

                                if not winEffect then
                                    local comingSoon = p3.comingSoon

                                    if comingSoon ~= nil then
                                        comingSoon = comingSoon.rewardDisplayType
                                    end

                                    winEffect = comingSoon == RewardDisplayType.WIN_EFFECT
                                end

                                if winEffect then
                                    p2.winEffects += 1
                                else
                                    local crate = p3.crate

                                    if not crate then
                                        local comingSoon = p3.comingSoon

                                        if comingSoon ~= nil then
                                            comingSoon = comingSoon.rewardDisplayType
                                        end

                                        crate = comingSoon == RewardDisplayType.CRATE
                                    end

                                    if crate then
                                        p2.crates += 1
                                    else
                                        local bedSkin = p3.bedSkin

                                        if not bedSkin then
                                            local comingSoon = p3.comingSoon

                                            if comingSoon ~= nil then
                                                comingSoon = comingSoon.rewardDisplayType
                                            end

                                            bedSkin = comingSoon == RewardDisplayType.BED_SKIN
                                        end

                                        if bedSkin then
                                            p2.bedSkins += 1
                                        else
                                            local itemSkin = p3.itemSkin

                                            if not itemSkin then
                                                local comingSoon = p3.comingSoon

                                                if comingSoon ~= nil then
                                                    comingSoon = comingSoon.rewardDisplayType
                                                end

                                                itemSkin = comingSoon == RewardDisplayType.ITEM_SKIN
                                            end

                                            if itemSkin then
                                                p2.itemSkins += 1
                                            elseif p3.bedCoins ~= nil then
                                                local bedCoins = p3.bedCoins

                                                if bedCoins == nil then
                                                    bedCoins = 0
                                                end

                                                p2.bedCoins += bedCoins
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        return p2
    end

    local v7 = {
        titles = 0,
        killEffects = 0,
        bedBreakEffects = 0,
        winEffects = 0,
        imageEmotes = 0,
        animatedEmotes = 0,
        kitSkins = 0,
        kits = 0,
        lobbyGadgets = 0,
        crates = 0,
        bedSkins = 0,
        itemSkins = 0,
        bedCoins = 0
    }

    for i = 1, #v4 do
        v7 = v5(v7, v4[i], i - 1, v4)
    end

    local t2 = {}
    local bedCoins = v7.bedCoins
    local borderColor = BPRewardDisplayMeta[RewardDisplayType.BED_COINS].borderColor

    if not (bedCoins <= 0) then
        local v8 = StringUtil.formatNumberWithCommas(bedCoins) .. " " .. (if bedCoins == 1 then "BedCoin" else "BedCoins")

        if borderColor then
            v8 = "<font color=\"" .. ColorUtil.richTextColor(borderColor) .. "\">" .. v8 .. "</font>"
        end

        table.insert(t2, v8)
    end

    local kits = v7.kits
    local borderColor2 = BPRewardDisplayMeta[RewardDisplayType.KIT].borderColor

    if not (kits <= 0) then
        local v9 = StringUtil.formatNumberWithCommas(kits) .. " " .. (if kits == 1 then "Kit" else "Kits")

        if borderColor2 then
            v9 = "<font color=\"" .. ColorUtil.richTextColor(borderColor2) .. "\">" .. v9 .. "</font>"
        end

        table.insert(t2, v9)
    end

    local kitSkins = v7.kitSkins
    local borderColor3 = BPRewardDisplayMeta[RewardDisplayType.KIT_SKIN].borderColor

    if not (kitSkins <= 0) then
        local v10 = StringUtil.formatNumberWithCommas(kitSkins) .. " " .. (if kitSkins == 1 then "Kit Skin" else "Kit Skins")

        if borderColor3 then
            v10 = "<font color=\"" .. ColorUtil.richTextColor(borderColor3) .. "\">" .. v10 .. "</font>"
        end

        table.insert(t2, v10)
    end

    local crates = v7.crates
    local borderColor4 = BPRewardDisplayMeta[RewardDisplayType.CRATE].borderColor

    if not (crates <= 0) then
        local v11 = StringUtil.formatNumberWithCommas(crates) .. " " .. (if crates == 1 then "Crate" else "Crates")

        if borderColor4 then
            v11 = "<font color=\"" .. ColorUtil.richTextColor(borderColor4) .. "\">" .. v11 .. "</font>"
        end

        table.insert(t2, v11)
    end

    local killEffects = v7.killEffects
    local borderColor5 = BPRewardDisplayMeta[RewardDisplayType.KILL_EFFECT].borderColor

    if not (killEffects <= 0) then
        local v12 = StringUtil.formatNumberWithCommas(killEffects) .. " " .. (if killEffects == 1 then "Kill Effect" else "Kill Effects")

        if borderColor5 then
            v12 = "<font color=\"" .. ColorUtil.richTextColor(borderColor5) .. "\">" .. v12 .. "</font>"
        end

        table.insert(t2, v12)
    end

    local bedBreakEffects = v7.bedBreakEffects
    local borderColor6 = BPRewardDisplayMeta[RewardDisplayType.BED_BREAK_EFFECT].borderColor

    if not (bedBreakEffects <= 0) then
        local v13 = StringUtil.formatNumberWithCommas(bedBreakEffects) .. " " .. (if bedBreakEffects == 1 then "Bed Break Effect" else "Bed Break Effects")

        if borderColor6 then
            v13 = "<font color=\"" .. ColorUtil.richTextColor(borderColor6) .. "\">" .. v13 .. "</font>"
        end

        table.insert(t2, v13)
    end

    local winEffects = v7.winEffects
    local borderColor7 = BPRewardDisplayMeta[RewardDisplayType.WIN_EFFECT].borderColor

    if not (winEffects <= 0) then
        local v14 = StringUtil.formatNumberWithCommas(winEffects) .. " " .. (if winEffects == 1 then "Win Effect" else "Win Effects")

        if borderColor7 then
            v14 = "<font color=\"" .. ColorUtil.richTextColor(borderColor7) .. "\">" .. v14 .. "</font>"
        end

        table.insert(t2, v14)
    end

    local lobbyGadgets = v7.lobbyGadgets
    local borderColor8 = BPRewardDisplayMeta[RewardDisplayType.LOBBY_GADGET].borderColor

    if not (lobbyGadgets <= 0) then
        local v15 = StringUtil.formatNumberWithCommas(lobbyGadgets) .. " " .. (if lobbyGadgets == 1 then "Lobby Gadget" else "Lobby Gadgets")

        if borderColor8 then
            v15 = "<font color=\"" .. ColorUtil.richTextColor(borderColor8) .. "\">" .. v15 .. "</font>"
        end

        table.insert(t2, v15)
    end

    local bedSkins = v7.bedSkins
    local borderColor9 = BPRewardDisplayMeta[RewardDisplayType.BED_SKIN].borderColor

    if not (bedSkins <= 0) then
        local v16 = StringUtil.formatNumberWithCommas(bedSkins) .. " " .. (if bedSkins == 1 then "Bed Skin" else "Bed Skins")

        if borderColor9 then
            v16 = "<font color=\"" .. ColorUtil.richTextColor(borderColor9) .. "\">" .. v16 .. "</font>"
        end

        table.insert(t2, v16)
    end

    local itemSkins = v7.itemSkins
    local borderColor10 = BPRewardDisplayMeta[RewardDisplayType.ITEM_SKIN].borderColor

    if not (itemSkins <= 0) then
        local v17 = StringUtil.formatNumberWithCommas(itemSkins) .. " " .. (if itemSkins == 1 then "Item Skin" else "Item Skins")

        if borderColor10 then
            v17 = "<font color=\"" .. ColorUtil.richTextColor(borderColor10) .. "\">" .. v17 .. "</font>"
        end

        table.insert(t2, v17)
    end

    local animatedEmotes = v7.animatedEmotes
    local borderColor11 = BPRewardDisplayMeta[RewardDisplayType.EMOTE].borderColor

    if not (animatedEmotes <= 0) then
        local v18 = StringUtil.formatNumberWithCommas(animatedEmotes) .. " " .. (if animatedEmotes == 1 then "Animated Emote" else "Animated Emotes")

        if borderColor11 then
            v18 = "<font color=\"" .. ColorUtil.richTextColor(borderColor11) .. "\">" .. v18 .. "</font>"
        end

        table.insert(t2, v18)
    end

    local imageEmotes = v7.imageEmotes
    local borderColor12 = BPRewardDisplayMeta[RewardDisplayType.EMOTE].borderColor

    if not (imageEmotes <= 0) then
        local v19 = StringUtil.formatNumberWithCommas(imageEmotes) .. " " .. (if imageEmotes == 1 then "Image Emote" else "Image Emotes")

        if borderColor12 then
            v19 = "<font color=\"" .. ColorUtil.richTextColor(borderColor12) .. "\">" .. v19 .. "</font>"
        end

        table.insert(t2, v19)
    end

    local titles = v7.titles

    if not (titles <= 0) then
        table.insert(t2, StringUtil.formatNumberWithCommas(titles) .. " " .. (if titles == 1 then "Title" else "Titles"))
    end

    local v21

    if #t2 == 0 then
        v21 = ""
    elseif #t2 == 1 then
        v21 = t2[1] .. "!"
    elseif #t2 == 2 then
        v21 = t2[1] .. " & " .. t2[2] .. "!"
    else
        local t3 = {}
        local n1 = 0

        for v22, v23 in t2 do
            if v22 - 1 < #t2 - 1 == true then
                n1 += 1
                t3[n1] = v23
            end
        end

        v21 = table.concat(t3, ", ") .. ", & " .. t2[#t2 - 1 + 1] .. "!"
    end

    local t4 = {
        BackgroundTransparency = 1,
        Size = p1.Size
    }

    for v24, v25 in t1 do
        t4[v24] = v25
    end

    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            Padding = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            TextXAlignment = "Center",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.4),
            Text = "<b>" .. v21 .. "</b>",
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v26 = #t5
    local v27 = not p1.store.BattlePass.paid and BattlePassUtils.isActiveBattlePassPaid() and src.createElement(ButtonComponent, {
        Text = "🎟️  BUY BATTLE PASS",
        TextSize = 18,
        Size = UDim2.new(1, 0, 0, 32),
        OnClick = function() -- OnClick | line: 261
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.BattlePassController:promptBattlePassPurchase()
        end,
        CornerRadius = UDim.new(0, 5),
        BackgroundColor3 = Theme.backgroundSuccess
    })

    if v27 then
        t5[v26 + 1] = v27
    end

    local v28 = #t5
    local v29 = BattlePassUtils.isActiveBattlePassPaid() and src.createElement(ButtonComponent, {
        Text = "🎁  GIFT BATTLE PASS",
        TextSize = 18,
        Size = UDim2.new(1, 0, 0, 32),
        OnClick = function() -- OnClick | line: 275
            -- upvalues: Flamework (copy), BedwarsAppIds (copy), GiftType (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = GiftType.BattlePass
            })
        end,
        CornerRadius = UDim.new(0, 5),
        BackgroundColor3 = ColorUtil.hexColor(13934614)
    })

    if v29 then
        t5[v28 + 1] = v29
    end

    return src.createFragment({
        BattlePassPurchaseButtons = src.createElement("Frame", t4, t5)
    })
end

return {
    BattlePassPurchaseButtons = src2.new(src)(v1)
}
