-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local AchievementsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-meta").AchievementsMeta
local ArmorTrimEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-meta").ArmorTrimEffectMeta
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local ArmorTrimType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimType
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local BPRewardDisplayMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-reward", "battle-pass-reward-display-meta").BPRewardDisplayMeta
local ChatTagColorDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-chat-tag-color").ChatTagColorDefinition
local getClanPodiumBannerMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-meta").getClanPodiumBannerMeta
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BedBreakEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-meta").BedBreakEffectMeta
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local KillEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-meta").KillEffectMeta
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta
local getLobbyGadgetImage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-utils").getLobbyGadgetImage
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local WinEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-meta").WinEffectMeta
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta
local CrateMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-meta").CrateMeta
local RewardDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-display-type").RewardDisplayType
local t1 = {}

function t1.getRewardColors(p1) -- line: 36
    -- upvalues: BPRewardDisplayMeta (copy), getConsumableMeta (copy), EmoteMeta (copy), getCrateItemRarityMeta (copy), CrateMeta (copy), RewardDisplayType (copy)
    if p1.kit ~= nil then
        return BPRewardDisplayMeta[RewardDisplayType.KIT]
    end

    if p1.killEffect ~= nil then
        return BPRewardDisplayMeta[RewardDisplayType.KILL_EFFECT]
    end

    if p1.winEffect ~= nil then
        return BPRewardDisplayMeta[RewardDisplayType.WIN_EFFECT]
    end

    if p1.emote ~= nil and EmoteMeta[p1.emote].animation then
        return BPRewardDisplayMeta[RewardDisplayType.EMOTE]
    end

    if p1.lobbyGadget ~= nil then
        return BPRewardDisplayMeta[RewardDisplayType.LOBBY_GADGET]
    end

    if p1.kitSkin ~= nil then
        return BPRewardDisplayMeta[RewardDisplayType.KIT_SKIN]
    end

    if p1.crate == nil then
        if p1.bedBreakEffect ~= nil then
            return BPRewardDisplayMeta[RewardDisplayType.BED_BREAK_EFFECT]
        end

        if p1.bedCoins ~= nil then
            return BPRewardDisplayMeta[RewardDisplayType.BED_COINS]
        end

        if p1.bedSkin ~= nil then
            return BPRewardDisplayMeta[RewardDisplayType.BED_SKIN]
        end

        if p1.itemSkin ~= nil then
            return BPRewardDisplayMeta[RewardDisplayType.ITEM_SKIN]
        end

        if p1.consumable == nil then
            return {
                borderColor = Color3.fromRGB(103, 103, 103),
                backgroundColor = Color3.fromRGB(48, 48, 48)
            }
        end

        local v3 = getCrateItemRarityMeta(getConsumableMeta(p1.consumable.consumableType).rarity)

        return {
            borderColor = v3.gradient.colorTop,
            backgroundColor = v3.gradient.colorBottom
        }
    end

    local v4 = CrateMeta[p1.crate]

    if not v4.consumableRequirement then
        return BPRewardDisplayMeta[RewardDisplayType.CRATE]
    end

    local v6 = getCrateItemRarityMeta(getConsumableMeta(v4.consumableRequirement).rarity)

    return {
        borderColor = v6.gradient.colorTop,
        backgroundColor = v6.gradient.colorBottom
    }
end

function t1.getRewardName(p2) -- line: 84
    -- upvalues: AchievementsMeta (copy), ArmorTrimEffectMeta (copy), ArmorTrimMeta (copy), ChatTagColorDefinition (copy), getClanPodiumBannerMeta (copy), getConsumableMeta (copy), EventCurrencyMeta (copy), getItemSkinMeta (copy), BedwarsKitSkinMeta (copy), getBedwarsKitMeta (copy), BedBreakEffectMeta (copy), EmoteMeta (copy), KillEffectMeta (copy), LobbyGadgetMeta (copy), TitleMeta (copy), WinEffectMeta (copy), CrateMeta (copy)
    local name

    if p2.kit ~= nil then
        name = getBedwarsKitMeta(p2.kit).name
    elseif p2.killEffect ~= nil then
        name = KillEffectMeta[p2.killEffect].name
    elseif p2.winEffect ~= nil then
        name = WinEffectMeta[p2.winEffect].name
    elseif p2.emote ~= nil then
        name = EmoteMeta[p2.emote].name
    elseif p2.title ~= nil then
        local name2 = TitleMeta[p2.title].name

        if name2 == nil then
            name2 = TitleMeta[p2.title].text
        end

        name = name2
    elseif p2.lobbyGadget ~= nil then
        name = LobbyGadgetMeta[p2.lobbyGadget].name
    elseif p2.kitSkin ~= nil then
        name = BedwarsKitSkinMeta[p2.kitSkin].name
    elseif p2.crate ~= nil then
        name = CrateMeta[p2.crate].displayName
    elseif p2.clanShopContribution ~= nil then
        name = "Clan Shop Coins"
    elseif p2.bedBreakEffect ~= nil then
        name = BedBreakEffectMeta[p2.bedBreakEffect].name
    elseif p2.bedCoins ~= nil then
        name = tostring(p2.bedCoins) .. " Bed Coins"
    elseif p2.battlepassXP ~= nil then
        name = tostring(p2.battlepassXP.amount) .. " Battle Pass XP"
    elseif p2.eventCurrency ~= nil then
        name = tostring(p2.eventCurrency.amount) .. " " .. EventCurrencyMeta[p2.eventCurrency.currency].name .. "s"
    elseif p2.consumable ~= nil then
        name = getConsumableMeta(p2.consumable.consumableType).displayName
    elseif p2.comingSoonReward ~= nil then
        name = p2.comingSoonReward.text
    elseif p2.bedSkin ~= nil then
        local name2 = getItemSkinMeta(p2.bedSkin).name

        if name2 == nil then
            name2 = "Bed Skin"
        end

        name = name2
    elseif p2.itemSkin ~= nil then
        name = getItemSkinMeta(p2.itemSkin).name

        if name == nil then
            name = "Item Skin"
        end
    else
        name = if p2.achievement ~= nil then AchievementsMeta[p2.achievement].title
            elseif p2.armorTrimEffectUnlock ~= nil then (if p2.armorTrimEffectUnlock.trim == nil then "" else ArmorTrimMeta[p2.armorTrimEffectUnlock.trim].name .. " - ") .. ArmorTrimEffectMeta[p2.armorTrimEffectUnlock.effect].name .. " Armor Trim Effect"
            elseif p2.clanPodiumBanner ~= nil then getClanPodiumBannerMeta(p2.clanPodiumBanner).title
            elseif p2.clanTagChatColor ~= nil then ChatTagColorDefinition[p2.clanTagChatColor].name
            else ""
    end

    if p2.duration ~= nil then
        name ..= " (" .. (tostring((math.round(p2.duration / 86400))) .. "d") .. ")"
    end

    return name
end

function t1.getRewardType(p3) -- line: 153
    -- upvalues: getConsumableMeta (copy), EmoteMeta (copy), LobbyGadgetMeta (copy)
    if p3.kit ~= nil then
        return "Kit"
    end

    if p3.killEffect ~= nil then
        return "Kill Effect"
    end

    if p3.winEffect ~= nil then
        return "Win Effect"
    end

    if p3.emote == nil then
        if p3.title ~= nil then
            return "Lobby Title"
        end

        if p3.lobbyGadget == nil then
            if p3.kitSkin ~= nil then
                return "Kit Skin"
            end

            if p3.crate ~= nil then
                return "Crate"
            end

            if p3.eventCurrency ~= nil then
                return ""
            end

            if p3.clanShopContribution ~= nil then
                return "Clan Shop Coins"
            end

            if p3.bedBreakEffect ~= nil then
                return "Bed Break Effect"
            end

            if p3.bedCoins ~= nil or p3.battlepassXP ~= nil then
                return ""
            end

            if p3.consumable ~= nil then
                return getConsumableMeta(p3.consumable.consumableType).displayName
            end

            if p3.comingSoonReward ~= nil then
                return p3.comingSoonReward.text
            end

            if p3.bedSkin ~= nil then
                return "Bed Skin"
            end

            if p3.itemSkin ~= nil then
                return "Item Skin"
            end

            if p3.achievement ~= nil then
                return "Achievement"
            end

            if p3.armorTrimEffectUnlock ~= nil then
                return "Armor Trim Effect"
            end

            if p3.clanPodiumBanner ~= nil then
                return "Clan Podium Banner"
            end

            return if p3.clanTagChatColor ~= nil then "Clan Chat Tag Color" else nil
        end

        local v9 = LobbyGadgetMeta[p3.lobbyGadget]

        if v9 ~= nil then
            v9 = v9.pet
        end

        if v9 == nil then
            return "Lobby Gadget"
        end

        return "Pet"
    end

    if EmoteMeta[p3.emote].animation then
        return "Animated Emote"
    end

    return "Emote"
end

function t1.getRewardImageId(p4) -- line: 211
    -- upvalues: AchievementsMeta (copy), ArmorTrimEffectMeta (copy), getClanPodiumBannerMeta (copy), getConsumableMeta (copy), EventCurrencyMeta (copy), getItemSkinMeta (copy), BedwarsKitSkinMeta (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), BedBreakEffectMeta (copy), EmoteMeta (copy), KillEffectMeta (copy), getLobbyGadgetImage (copy), WinEffectMeta (copy), CrateMeta (copy)
    if p4.kit ~= nil then
        return getBedwarsKitMeta(p4.kit).renderImage
    end

    if p4.killEffect ~= nil then
        return KillEffectMeta[p4.killEffect].image
    end

    if p4.emote ~= nil then
        return EmoteMeta[p4.emote].image
    end

    if p4.lobbyGadget ~= nil then
        return (getLobbyGadgetImage(p4.lobbyGadget))
    end

    if p4.kitSkin ~= nil then
        return BedwarsKitSkinMeta[p4.kitSkin].renderImage
    end

    if p4.crate ~= nil then
        return CrateMeta[p4.crate].image
    end

    if p4.winEffect ~= nil then
        return WinEffectMeta[p4.winEffect].image
    end

    if p4.eventCurrency ~= nil then
        return EventCurrencyMeta[p4.eventCurrency.currency].icon
    end

    if p4.clanShopContribution ~= nil then
        return BedwarsImageId.CLAN_CP_COIN
    end

    if p4.bedBreakEffect ~= nil then
        return BedBreakEffectMeta[p4.bedBreakEffect].image
    end

    if p4.bedCoins ~= nil then
        return BedwarsImageId.BED_COIN_ICON
    end

    if p4.winEffect ~= nil then
        return WinEffectMeta[p4.winEffect]
    end

    if p4.consumable ~= nil then
        return getConsumableMeta(p4.consumable.consumableType).image
    end

    if p4.bedSkin ~= nil then
        return getItemSkinMeta(p4.bedSkin).renderImage
    end

    if p4.itemSkin ~= nil then
        return getItemSkinMeta(p4.itemSkin).renderImage
    end

    if p4.battlepassXP ~= nil then
        return BedwarsImageId.TICKET
    end

    if p4.achievement == nil then
        if p4.clanPodiumBanner ~= nil then
            return getClanPodiumBannerMeta(p4.clanPodiumBanner).iconId
        end

        return if p4.armorTrimEffectUnlock ~= nil then ArmorTrimEffectMeta[p4.armorTrimEffectUnlock.effect].image else nil
    end

    local icon = AchievementsMeta[p4.achievement].icon

    if icon == nil then
        return icon
    end

    return icon.image
end

function t1.playerOwnsReward(p5, p6) -- line: 260
    -- upvalues: DeviceUtil (copy), KnitClient (copy), KnitServer (copy), v1 (copy), RunService (copy), ArmorTrimType (copy), ArmorTrimUtil (copy)
    if DeviceUtil.isHoarceKat() then
        return false
    end

    if p6.kit == nil then
        if p6.killEffect == nil then
            if p6.winEffect == nil then
                if p6.emote == nil then
                    if p6.title == nil then
                        if p6.lobbyGadget == nil then
                            if p6.kitSkin == nil then
                                if p6.crate ~= nil or p6.clanShopContribution ~= nil then
                                    return false
                                end

                                if p6.bedBreakEffect == nil then
                                    if p6.bedCoins ~= nil or p6.eventCurrency ~= nil or p6.consumable ~= nil or p6.comingSoonReward ~= nil then
                                        return false
                                    end

                                    if p6.bedSkin == nil then
                                        if p6.itemSkin == nil then
                                            if p6.armorTrimEffectUnlock == nil or not RunService:IsServer() then
                                                return false
                                            end

                                            local Data = KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data
                                            local armorTrimEffectUnlock = p6.armorTrimEffectUnlock

                                            if armorTrimEffectUnlock.trim == nil then
                                                local allTrims = Data.armorTrimEffectUnlocks.allTrims

                                                if allTrims ~= nil then
                                                    local effect = armorTrimEffectUnlock.effect

                                                    allTrims = table.find(allTrims, effect) ~= nil
                                                end

                                                if allTrims then
                                                    return true
                                                end

                                                local v10 = v1.values(ArmorTrimType)
                                                local t2 = {}
                                                local n1 = 0

                                                for v11, v12 in v10 do
                                                    local _ = v11 - 1

                                                    if ArmorTrimUtil.isArmorTrimEffectGrantableForTrim(v12, armorTrimEffectUnlock.effect) == true then
                                                        n1 += 1
                                                        t2[n1] = v12
                                                    end
                                                end

                                                local v13 = #t2 > 0

                                                if not v13 then
                                                    return v13
                                                end

                                                v13 = true

                                                for v14, v15 in t2 do
                                                    local _ = v14 - 1

                                                    if not ArmorTrimUtil.isArmorTrimEffectUnlockedForTrim(Data.armorTrimEffectUnlocks, v15, armorTrimEffectUnlock.effect) then
                                                        v13 = false
                                                        break
                                                    end

                                                    v13 = true
                                                end

                                                return v13
                                            end

                                            if armorTrimEffectUnlock.kit == nil then
                                                return ArmorTrimUtil.isArmorTrimEffectUnlockedForTrim(Data.armorTrimEffectUnlocks, armorTrimEffectUnlock.trim, armorTrimEffectUnlock.effect)
                                            end

                                            local v16 = Data.armorTrimProgress[armorTrimEffectUnlock.kit]

                                            if v16 ~= nil then
                                                local v17

                                                for v18, v19 in v16 do
                                                    local _ = v18 - 1

                                                    if v19.trim == armorTrimEffectUnlock.trim == true then
                                                        v17 = v19
                                                        break
                                                    end

                                                    v17 = nil
                                                end

                                                v16 = v17
                                            end

                                            if not v16 then
                                                return false
                                            end

                                            local effects = v16.effects

                                            if effects ~= nil then
                                                local effect = armorTrimEffectUnlock.effect

                                                effects = table.find(effects, effect) ~= nil
                                            end

                                            if effects == nil then
                                                effects = false
                                            end

                                            return effects or ArmorTrimUtil.isArmorTrimEffectUnlockedForTrim(Data.armorTrimEffectUnlocks, armorTrimEffectUnlock.trim, armorTrimEffectUnlock.effect)
                                        end

                                        if not RunService:IsServer() then
                                            return KnitClient.Controllers.LockerController:ownsItemSkin(p6.itemSkin)
                                        end

                                        local itemSkins = KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.locker.itemSkins
                                        local itemSkin = p6.itemSkin

                                        return table.find(itemSkins, itemSkin) ~= nil
                                    end

                                    if not RunService:IsServer() then
                                        return KnitClient.Controllers.LockerController:ownsBedSkin(p6.bedSkin)
                                    end

                                    local bedSkins = KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.locker.bedSkins
                                    local bedSkin = p6.bedSkin

                                    return table.find(bedSkins, bedSkin) ~= nil
                                end

                                if not RunService:IsServer() then
                                    return KnitClient.Controllers.LockerController:ownsBedBreakEffect(p6.bedBreakEffect)
                                end

                                local breakBedEffects = KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.locker.breakBedEffects
                                local bedBreakEffect = p6.bedBreakEffect

                                return table.find(breakBedEffects, bedBreakEffect) ~= nil
                            end

                            if not RunService:IsServer() then
                                return KnitClient.Controllers.KitSkinController:ownsKitSkin(p6.kitSkin)
                            end

                            local v20

                            for v21, v22 in KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.kitSkins do
                                local _ = v21 - 1

                                if v22.skinType == p6.kitSkin == true then
                                    v20 = v22
                                    break
                                end

                                v20 = nil
                            end

                            return v20 ~= nil
                        end

                        if not RunService:IsServer() then
                            return KnitClient.Controllers.LockerController:ownsLobbyGadget(p6.lobbyGadget)
                        end

                        local lobbyGadgets = KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.locker.lobbyGadgets
                        local lobbyGadget = p6.lobbyGadget

                        return table.find(lobbyGadgets, lobbyGadget) ~= nil
                    end

                    if not RunService:IsServer() then
                        return KnitClient.Controllers.LockerController:ownsTitle(p6.title)
                    end

                    local titles = KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.locker.titles
                    local title = p6.title

                    return table.find(titles, title) ~= nil
                end

                if not RunService:IsServer() then
                    return KnitClient.Controllers.LockerController:ownsEmote(p6.emote)
                end

                local emotes = KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.locker.emotes
                local emote = p6.emote

                return table.find(emotes, emote) ~= nil
            end

            if not RunService:IsServer() then
                return KnitClient.Controllers.LockerController:ownsWinEffect(p6.winEffect)
            end

            local winEffects = KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.locker.winEffects
            local winEffect = p6.winEffect

            return table.find(winEffects, winEffect) ~= nil
        end

        if not RunService:IsServer() then
            return KnitClient.Controllers.LockerController:ownsKillEffect(p6.killEffect)
        end

        local killEffects = KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.locker.killEffects
        local killEffect = p6.killEffect

        return table.find(killEffects, killEffect) ~= nil
    end

    if not RunService:IsServer() then
        return KnitClient.Controllers.KitController:ownsKit(p6.kit)
    end

    local v23

    for v24, v25 in KnitServer.Services.PlayerProfileService:waitForProfile(p5).Data.kits do
        local _ = v24 - 1

        if v25.kitType == p6.kit == true then
            v23 = v25
            break
        end

        v23 = nil
    end

    return v23 ~= nil
end

return {
    RewardUtils = t1
}
