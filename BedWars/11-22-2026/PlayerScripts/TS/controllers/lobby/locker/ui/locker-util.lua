-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local resolveRewardAvailability = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "reward", "reward-availability").resolveRewardAvailability
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta")
local getItemSkinDisplayName, getItemSkinMeta, ItemSkinMeta = v2.getItemSkinDisplayName, v2.getItemSkinMeta, v2.ItemSkinMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local BedBreakEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-meta").BedBreakEffectMeta
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-meta").KillEffectMeta
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-utils")
local getLobbyGadgetImage, isLobbyPet = v3.getLobbyGadgetImage, v3.isLobbyPet
local LockerItemCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-item-types").LockerItemCategory
local LockerPreviewUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-preview-util").LockerPreviewUtil
local LockerTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-meta").WinEffectMeta
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local getLockerCatalogAvailabilityOrder = RuntimeLib.import(script, script.Parent, "locker-catalog-filter").getLockerCatalogAvailabilityOrder
local t1 = {
    RANDOM_LOCKER_ITEM_ID = "random"
}
local t2 = {
    [LockerTab.KILL_EFFECTS] = true,
    [LockerTab.WIN_EFFECTS] = true,
    [LockerTab.BREAK_BED_EFFECTS] = true,
    [LockerTab.BED_SKIN] = true
}

function t1.isRandomLockerItem(p1) -- line: 48
    local v4 = (if p1 == nil then p1 else p1.random) == true

    if v4 then
        return v4
    end

    return (if p1 == nil then p1 else p1.itemEnum) == "random"
end

function t1.createRandomLockerItemDisplay(p2) -- line: 64
    -- upvalues: BedwarsImageId (copy)
    return {
        name = "Random",
        description = "A random unlocked cosmetic will be selected when the match starts.",
        itemEnum = "random",
        random = true,
        owned = true,
        imageId = BedwarsImageId.MULTIPLE_DICE_SOLID,
        lockerTab = p2
    }
end

function t1.isRandomizableTab(p3) -- line: 76
    -- upvalues: t2 (copy)
    return t2[p3] ~= nil
end

local function hasRandomCandidate(p4, p5) -- line: 81
    -- upvalues: getItemSkinMeta (copy), BedBreakEffectMeta (copy), BedBreakEffectType (copy), KillEffectMeta (copy), KillEffectType (copy), LockerTab (copy), WinEffectMeta (copy), WinEffectType (copy)
    if p4 == LockerTab.KILL_EFFECTS then
        local killEffects = p5.killEffects

        local function v5(p6) -- line: 85
            -- upvalues: KillEffectMeta (copy), KillEffectType (copy)
            if p6 == KillEffectType.NONE then
                return false
            end

            return KillEffectMeta[p6] ~= nil
        end

        for v6, v7 in killEffects do
            local _ = v6 - 1

            if v7 ~= KillEffectType.NONE and KillEffectMeta[v7] ~= nil then
                return true
            end
        end
    elseif p4 == LockerTab.WIN_EFFECTS then
        local winEffects = p5.winEffects

        local function v8(p7) -- line: 101
            -- upvalues: WinEffectMeta (copy), WinEffectType (copy)
            if p7 == WinEffectType.NONE then
                return false
            end

            return WinEffectMeta[p7] ~= nil
        end

        for v9, v10 in winEffects do
            local _ = v9 - 1

            if v10 ~= WinEffectType.NONE and WinEffectMeta[v10] ~= nil then
                return true
            end
        end
    elseif p4 == LockerTab.BREAK_BED_EFFECTS then
        local breakBedEffects = p5.breakBedEffects

        local function v11(p8) -- line: 117
            -- upvalues: BedBreakEffectMeta (copy), BedBreakEffectType (copy)
            if p8 == BedBreakEffectType.NONE then
                return false
            end

            return BedBreakEffectMeta[p8] ~= nil
        end

        for v12, v13 in breakBedEffects do
            local _ = v12 - 1

            if v13 ~= BedBreakEffectType.NONE and BedBreakEffectMeta[v13] ~= nil then
                return true
            end
        end
    elseif p4 == LockerTab.BED_SKIN then
        local bedSkins = p5.bedSkins

        local function v14(p9) -- line: 133
            -- upvalues: getItemSkinMeta (copy)
            local v15 = getItemSkinMeta(p9)

            return v15 ~= nil and not v15.kitSkinOnly
        end

        for v16, v17 in bedSkins do
            local _ = v16 - 1
            local v18 = getItemSkinMeta(v17)

            if v18 ~= nil and not v18.kitSkinOnly then
                return true
            end
        end
    end

    return false
end

t1.hasRandomCandidate = hasRandomCandidate

local function isLockerCategoryRandomized(p10, p11) -- line: 152
    -- upvalues: ClientStore (copy), LockerItemCategory (copy)
    local randomSelections = (p11 or ClientStore:getState().Locker).randomSelections

    if randomSelections then
        if p10 == LockerItemCategory.KILL_EFFECT then
            return randomSelections.killEffect == true
        end

        if p10 == LockerItemCategory.WIN_EFFECT then
            return randomSelections.winEffect == true
        end

        if p10 == LockerItemCategory.BED_BREAK_EFFECT then
            return randomSelections.bedBreakEffect == true
        end

        if p10 == LockerItemCategory.BED_SKIN then
            return randomSelections.bedSkin == true
        end
    end

    return false
end

t1.isLockerCategoryRandomized = isLockerCategoryRandomized

function t1.isLockerTabRandomized(p12, p13) -- line: 175
    -- upvalues: LockerItemCategory (copy), LockerTab (copy), isLockerCategoryRandomized (copy)
    if p12 == LockerTab.KILL_EFFECTS then
        return isLockerCategoryRandomized(LockerItemCategory.KILL_EFFECT, p13)
    end

    if p12 == LockerTab.WIN_EFFECTS then
        return isLockerCategoryRandomized(LockerItemCategory.WIN_EFFECT, p13)
    end

    if p12 == LockerTab.BREAK_BED_EFFECTS then
        return isLockerCategoryRandomized(LockerItemCategory.BED_BREAK_EFFECT, p13)
    end

    if p12 == LockerTab.BED_SKIN then
        return isLockerCategoryRandomized(LockerItemCategory.BED_SKIN, p13)
    end

    return false
end

local t3 = {
    LockerTab.KILL_EFFECTS,
    LockerTab.BREAK_BED_EFFECTS,
    LockerTab.BED_SKIN,
    LockerTab.LOBBY_GADGETS,
    LockerTab.PETS,
    LockerTab.EMOTES
}

t1.PREVIEW_TABS = t3

local function createBedSkinLockerItemDisplay(p14, p15) -- line: 195
    -- upvalues: getItemSkinDisplayName (copy), getItemSkinMeta (copy)
    local v19 = getItemSkinMeta(p14)
    local t4 = {
        name = getItemSkinDisplayName(p14)
    }
    local renderImage = v19.renderImage

    t4.imageId = if renderImage == nil then "" else renderImage
    t4.itemEnum = p14
    t4.lockerTab = p15

    return t4
end

local function getLockerCatalogRewards(p16) -- line: 210
    -- upvalues: v1 (copy), ItemSkinMeta (copy), ItemType (copy), BadgeType (copy), BedBreakEffectType (copy), EmoteType (copy), KillEffectType (copy), LobbyGadgetType (copy), isLobbyPet (copy), LockerTab (copy), TitleType (copy), WinEffectType (copy)
    if p16 == LockerTab.EMOTES then
        local v20 = v1.values(EmoteType)

        local function v21(p17) -- line: 214
            return {
                emote = p17
            }
        end

        local v22 = table.create(#v20)

        for v23, v24 in v20 do
            local _ = v23 - 1

            v22[v23] = {
                emote = v24
            }
        end

        return v22
    end

    if p16 == LockerTab.KILL_EFFECTS then
        local v25 = v1.values(KillEffectType)

        local function v26(p18) -- line: 229
            return {
                killEffect = p18
            }
        end

        local v27 = table.create(#v25)

        for v28, v29 in v25 do
            local _ = v28 - 1

            v27[v28] = {
                killEffect = v29
            }
        end

        return v27
    end

    if p16 == LockerTab.WIN_EFFECTS then
        local v30 = v1.values(WinEffectType)

        local function v31(p19) -- line: 244
            return {
                winEffect = p19
            }
        end

        local v32 = table.create(#v30)

        for v33, v34 in v30 do
            local _ = v33 - 1

            v32[v33] = {
                winEffect = v34
            }
        end

        return v32
    end

    if p16 == LockerTab.TITLES then
        local v35 = v1.values(TitleType)

        local function v36(p20) -- line: 259
            return {
                title = p20
            }
        end

        local v37 = table.create(#v35)

        for v38, v39 in v35 do
            local _ = v38 - 1

            v37[v38] = {
                title = v39
            }
        end

        return v37
    end

    if p16 == LockerTab.LOBBY_GADGETS then
        local v40 = v1.values(LobbyGadgetType)

        local function v41(p21) -- line: 274
            -- upvalues: isLobbyPet (copy)
            return not isLobbyPet(p21)
        end

        local t5 = {}
        local n1 = 0

        for v42, v43 in v40 do
            local _ = v42 - 1

            if not isLobbyPet(v43) == true then
                n1 += 1
                t5[n1] = v43
            end
        end

        local function v44(p22) -- line: 287
            return {
                lobbyGadget = p22
            }
        end

        local v45 = table.create(#t5)

        for v46, v47 in t5 do
            local _ = v46 - 1

            v45[v46] = {
                lobbyGadget = v47
            }
        end

        return v45
    end

    if p16 == LockerTab.PETS then
        local v48 = v1.values(LobbyGadgetType)
        local t6 = {}
        local n2 = 0

        for v49, v50 in v48 do
            if isLobbyPet(v50, v49 - 1, v48) == true then
                n2 += 1
                t6[n2] = v50
            end
        end

        local function v51(p23) -- line: 312
            return {
                lobbyGadget = p23
            }
        end

        local v52 = table.create(#t6)

        for v53, v54 in t6 do
            local _ = v53 - 1

            v52[v53] = {
                lobbyGadget = v54
            }
        end

        return v52
    end

    if p16 == LockerTab.BREAK_BED_EFFECTS then
        local v55 = v1.values(BedBreakEffectType)

        local function v56(p24) -- line: 327
            return {
                bedBreakEffect = p24
            }
        end

        local v57 = table.create(#v55)

        for v58, v59 in v55 do
            local _ = v58 - 1

            v57[v58] = {
                bedBreakEffect = v59
            }
        end

        return v57
    end

    if p16 == LockerTab.BADGES then
        local v60 = v1.values(BadgeType)

        local function v61(p25) -- line: 342
            -- upvalues: BadgeType (copy)
            return if p25 ~= BadgeType.NONE then {
                achievement = p25
            } else nil
        end

        local t7 = {}
        local n3 = 0

        for v62, v63 in v60 do
            local _ = v62 - 1
            local t8 = if v63 == BadgeType.NONE then nil else {
                achievement = v63
            }

            if t8 ~= nil then
                n3 += 1
                t7[n3] = t8
            end
        end

        return t7
    end

    if p16 ~= LockerTab.BED_SKIN then
        return {}
    end

    local v64 = v1.entries(ItemSkinMeta)

    local function v65(p26) -- line: 362
        -- upvalues: ItemType (copy)
        local v66 = p26[1]
        local v67 = p26[2]

        return if v67.itemType == ItemType.BED and not v67.kitSkinOnly then {
            bedSkin = v66
        } else nil
    end

    local t9 = {}
    local n4 = 0

    for v68, v69 in v64 do
        local _ = v68 - 1
        local v70 = v69[1]
        local v71 = v69[2]
        local t10 = if v71.itemType == ItemType.BED and not v71.kitSkinOnly then {
            bedSkin = v70
        } else nil

        if t10 ~= nil then
            n4 += 1
            t9[n4] = t10
        end
    end

    return t9
end

local createLockerItemDisplay

local function createCatalogLockerItemDisplay(p27, p28) -- line: 386
    -- upvalues: getItemSkinDisplayName (copy), getItemSkinMeta (copy), createLockerItemDisplay (ref)
    if p27.bedSkin == nil then
        return createLockerItemDisplay({
            emote = p27.emote,
            killEffect = p27.killEffect,
            winEffect = p27.winEffect,
            title = p27.title,
            lobbyGadget = p27.lobbyGadget,
            breakBedEffect = p27.bedBreakEffect,
            achievementBadge = p27.achievement
        })
    end

    local bedSkin = p27.bedSkin
    local v72 = getItemSkinMeta(bedSkin)
    local t11 = {
        name = getItemSkinDisplayName(bedSkin)
    }
    local renderImage = v72.renderImage

    t11.imageId = if renderImage == nil then "" else renderImage
    t11.itemEnum = bedSkin
    t11.lockerTab = p28

    return t11
end

local function addUnownedCatalogItems(p29, p30) -- line: 400
    -- upvalues: resolveRewardAvailability (copy), getLockerCatalogRewards (copy), createCatalogLockerItemDisplay (copy)
    local t12 = {}

    for v73, v74 in p30 do
        local _ = v73 - 1

        if v74.itemEnum ~= nil then
            t12[v74.itemEnum] = true
        end
    end

    local v75 = getLockerCatalogRewards(p29)

    local function v76(p31) -- line: 413
        -- upvalues: p29 (copy), p30 (copy), t12 (copy), resolveRewardAvailability (copy), createCatalogLockerItemDisplay (copy)
        local v77 = createCatalogLockerItemDisplay(p31, p29)
        local v78 = (if v77 == nil then v77 else v77.itemEnum) == nil

        if not v78 then
            v78 = v77.none

            if not v78 then
                v78 = t12[v77.itemEnum] ~= nil
            end
        end

        if v78 then
            return nil
        end

        local v79 = resolveRewardAvailability(p31)
        local description

        if v79.status == "unobtainable" then
            description = v79.description

            if description == nil then
                description = "This reward is no longer obtainable."
            end
        end

        local t13 = {}

        for v80, v81 in v77 do
            t13[v80] = v81
        end

        t13.owned = false
        t13.availabilityStatus = v79.status
        t13.availabilityDescription = description
        table.insert(p30, t13)
        t12[v77.itemEnum] = true
    end

    for v82, v83 in v75 do
        v76(v83, v82 - 1, v75)
    end

    return p30
end

function t1.buildElementGrid(p32, p33, p34, p35, p36, p37) -- line: 460
    -- upvalues: v1 (copy), getConsumableMeta (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy), BedwarsImageId (copy), EmoteType (copy), LobbyGadgetType (copy), isLobbyPet (copy), LockerTab (copy), getLockerCatalogAvailabilityOrder (copy), t2 (copy), hasRandomCandidate (copy), createLockerItemDisplay (ref), addUnownedCatalogItems (copy)
    local v84 = p36 ~= nil and p36
    local v85 = p37 ~= nil and p37
    local t14 = {}

    if p32 == LockerTab.EMOTES then
        local t15 = {}
        local v86 = #t15
        local emotes = p33.emotes

        table.move(emotes, 1, #emotes, v86 + 1, t15)

        local NONE = EmoteType.NONE

        if table.find(t15, NONE) == nil then
            table.insert(t15, EmoteType.NONE)
        end

        t14 = {}

        local n5 = 0

        for v87, v88 in t15 do
            local _ = v87 - 1
            local v89 = createLockerItemDisplay({
                emote = v88
            })

            if v89 ~= nil then
                n5 += 1
                t14[n5] = v89
            end
        end
    elseif p32 == LockerTab.KILL_EFFECTS then
        local killEffects = p33.killEffects

        t14 = {}

        local n6 = 0

        for v90, v91 in killEffects do
            local _ = v90 - 1
            local v92 = createLockerItemDisplay({
                killEffect = v91
            })

            if v92 ~= nil then
                n6 += 1
                t14[n6] = v92
            end
        end
    elseif p32 == LockerTab.WIN_EFFECTS then
        local winEffects = p33.winEffects

        t14 = {}

        local n7 = 0

        for v93, v94 in winEffects do
            local _ = v93 - 1
            local v95 = createLockerItemDisplay({
                winEffect = v94
            })

            if v95 ~= nil then
                n7 += 1
                t14[n7] = v95
            end
        end
    elseif p32 == LockerTab.TITLES then
        local titles = p33.titles

        t14 = {}

        local n8 = 0

        for v96, v97 in titles do
            local _ = v96 - 1
            local v98 = createLockerItemDisplay({
                title = v97
            })

            if v98 ~= nil then
                n8 += 1
                t14[n8] = v98
            end
        end
    elseif p32 == LockerTab.LOBBY_GADGETS or p32 == LockerTab.PETS then
        local lobbyGadgets = p33.lobbyGadgets

        t14 = {}

        local n9 = 0

        for v99, v100 in lobbyGadgets do
            local _ = v99 - 1
            local v101 = if isLobbyPet(v100) == (p32 == LockerTab.PETS) then createLockerItemDisplay({
                lobbyGadget = v100
            }) else nil

            if v101 ~= nil then
                n9 += 1
                t14[n9] = v101
            end
        end

        if p32 == LockerTab.PETS and not p35 then
            table.insert(t14, {
                name = "None",
                imageId = "",
                none = true,
                itemEnum = LobbyGadgetType.NONE,
                lockerTab = p32
            })
        end
    elseif p32 == LockerTab.CONSUMABLES then
        if not p34 then
            return {}
        end

        local v102 = v1.entries(p34)

        local function v103(p38) -- line: 592
            -- upvalues: getConsumableMeta (copy), LockerTab (copy)
            local v104 = p38[1]
            local v105 = p38[2]
            local v106 = getConsumableMeta(v105.consumable)

            if not v106 or not v106.displayInLocker then
                return nil
            end

            local t17 = {
                name = v106.displayName
            }
            local image = v106.image

            t17.imageId = if image == nil then "" else image
            t17.itemEnum = v105.consumable
            t17.description = v106.description
            t17.lockerTab = LockerTab.CONSUMABLES
            t17.amount = v105.amount
            t17.consumableId = v104
            t17.expireTime = v105.expireTime

            return t17
        end

        t14 = {}

        local n10 = 0

        for v107, v108 in v102 do
            local v109 = v103(v108, v107 - 1, v102)

            if v109 ~= nil then
                n10 += 1
                t14[n10] = v109
            end
        end
    elseif p32 == LockerTab.BREAK_BED_EFFECTS then
        local breakBedEffects = p33.breakBedEffects

        t14 = {}

        local n11 = 0

        for v110, v111 in breakBedEffects do
            local _ = v110 - 1
            local v112 = createLockerItemDisplay({
                breakBedEffect = v111
            })

            if v112 ~= nil then
                n11 += 1
                t14[n11] = v112
            end
        end
    elseif p32 == LockerTab.BADGES then
        local badges = p33.badges

        t14 = {}

        local n12 = 0

        for v113, v114 in badges do
            local _ = v113 - 1
            local v115 = createLockerItemDisplay({
                achievementBadge = v114
            })

            if v115 ~= nil then
                n12 += 1
                t14[n12] = v115
            end
        end
    elseif p32 == LockerTab.BED_SKIN then
        for v116, v117 in p33.bedSkins do
            local _ = v116 - 1
            local v118 = getItemSkinMeta(v117)
            local t18 = {
                name = getItemSkinDisplayName(v117)
            }
            local renderImage = v118.renderImage

            t18.imageId = if renderImage == nil then "" else renderImage
            t18.itemEnum = v117
            t18.lockerTab = p32
            table.insert(t14, t18)
        end

        table.insert(t14, {
            name = "None",
            imageId = "",
            itemEnum = "none",
            none = true,
            lockerTab = p32
        })
    end

    local function v119(p39) -- line: 691
        local t20 = {}

        for v120, v121 in p39 do
            t20[v120] = v121
        end

        t20.owned = true

        return t20
    end

    local v122 = table.create(#t14)

    for v123, v124 in t14 do
        local _ = v123 - 1
        local t21 = {}

        for v125, v126 in v124 do
            t21[v125] = v126
        end

        t21.owned = true
        v122[v123] = t21
    end

    if v85 then
        addUnownedCatalogItems(p32, v122)
    end

    if v84 and t2[p32] ~= nil and hasRandomCandidate(p32, p33) then
        table.insert(v122, {
            name = "Random",
            description = "A random unlocked cosmetic will be selected when the match starts.",
            itemEnum = "random",
            random = true,
            owned = true,
            imageId = BedwarsImageId.MULTIPLE_DICE_SOLID,
            lockerTab = p32
        })
    end

    local function v127(p40, p41) -- line: 715
        -- upvalues: getLockerCatalogAvailabilityOrder (copy)
        local v128 = p40.none == true

        if v128 ~= (p41.none == true) then
            return v128
        end

        local v129 = p40.random == true

        if v129 ~= (p41.random == true) then
            return v129
        end

        local v130 = p40.owned ~= false

        if v130 ~= (p41.owned ~= false) then
            return v130
        end

        local v131 = p40.availabilityStatus or "unknown"
        local v132 = p41.availabilityStatus or "unknown"

        if v131 == v132 then
            return p40.name < p41.name
        end

        return getLockerCatalogAvailabilityOrder(v131) < getLockerCatalogAvailabilityOrder(v132)
    end

    table.sort(v122, v127)

    return v122
end

function createLockerItemDisplay(p42, p43) -- line: 743
    -- upvalues: AchievementUtil (copy), BadgeType (copy), BedBreakEffectMeta (copy), BedBreakEffectType (copy), EmoteMeta (copy), EmoteType (copy), KillEffectMeta (copy), KillEffectType (copy), LobbyGadgetMeta (copy), LobbyGadgetType (copy), getLobbyGadgetImage (copy), isLobbyPet (copy), LockerTab (copy), TitleMeta (copy), TitleType (copy), WinEffectMeta (copy), WinEffectType (copy)
    if p42.emote then
        local emote = p42.emote
        local v133 = EmoteMeta[emote]

        if not v133 or v133.disabled or emote == EmoteType.NONE and p43 then
            return nil
        end

        local t23 = {
            name = v133.name
        }
        local image = v133.image

        t23.imageId = if image == nil then "" else image
        t23.itemEnum = emote
        t23.lockerTab = LockerTab.EMOTES
        t23.none = emote == EmoteType.NONE

        return t23
    end

    if p42.killEffect then
        local killEffect = p42.killEffect
        local v134 = KillEffectMeta[killEffect]

        if not v134 or killEffect == KillEffectType.NONE and p43 then
            return nil
        end

        local t24 = {
            name = v134.name
        }
        local image = v134.image

        t24.imageId = if image == nil then "" else image
        t24.itemEnum = killEffect
        t24.lockerTab = LockerTab.KILL_EFFECTS
        t24.none = killEffect == KillEffectType.NONE

        return t24
    end

    if p42.winEffect then
        local winEffect = p42.winEffect
        local v135 = WinEffectMeta[winEffect]

        if not v135 or winEffect == WinEffectType.NONE and p43 then
            return nil
        end

        local t25 = {
            name = v135.name
        }
        local image = v135.image

        t25.imageId = if image == nil then "" else image
        t25.itemEnum = winEffect
        t25.lockerTab = LockerTab.WIN_EFFECTS
        t25.none = winEffect == WinEffectType.NONE

        return t25
    end

    if p42.title then
        local title = p42.title
        local v136 = TitleMeta[title]

        if not v136 or title == TitleType.NONE and p43 then
            return nil
        end

        local name = v136.name

        if name == nil then
            name = v136.text
        end

        if v136.name == "None" then
            name = "None"
        end

        local t26 = {
            imageId = "",
            name = name
        }
        local t27 = {}

        for v137, v138 in v136 do
            t27[v137] = v138
        end

        t26.title = t27
        t26.itemEnum = title
        t26.lockerTab = LockerTab.TITLES
        t26.none = title == TitleType.NONE

        return t26
    end

    if p42.lobbyGadget then
        local lobbyGadget = p42.lobbyGadget
        local v139 = LobbyGadgetMeta[lobbyGadget]

        if not v139 or lobbyGadget == LobbyGadgetType.NONE and p43 then
            return nil
        end

        local v140

        if v139.items then
            local v141 = getLobbyGadgetImage(lobbyGadget)

            if v141 == nil then
                v141 = ""
            end

            v140 = v141
        end

        local t28 = {
            name = v139.name
        }
        local image = v139.image

        if image ~= nil then
            v140 = image
        elseif v140 == nil then
            v140 = ""
        end

        t28.imageId = v140
        t28.itemEnum = lobbyGadget
        t28.lockerTab = if isLobbyPet(lobbyGadget) then LockerTab.PETS else LockerTab.LOBBY_GADGETS
        t28.none = lobbyGadget == LobbyGadgetType.NONE

        return t28
    end

    if p42.breakBedEffect then
        local breakBedEffect = p42.breakBedEffect
        local v142 = BedBreakEffectMeta[breakBedEffect]

        if breakBedEffect == BedBreakEffectType.NONE and p43 then
            return nil
        end

        local t29 = {
            name = v142.name
        }
        local image = v142.image

        t29.imageId = if image == nil then "" else image
        t29.itemEnum = breakBedEffect
        t29.lockerTab = LockerTab.BREAK_BED_EFFECTS
        t29.none = breakBedEffect == BedBreakEffectType.NONE

        return t29
    end

    if p42.achievementBadge then
        local achievementBadge = p42.achievementBadge

        if achievementBadge == BadgeType.NONE then
            return {
                name = "None",
                imageId = "",
                none = true,
                itemEnum = achievementBadge,
                lockerTab = LockerTab.BADGES
            }
        end

        local v143 = AchievementUtil.getMeta(achievementBadge)

        if v143 ~= nil then
            v143 = v143.title
        end

        if v143 == nil then
            v143 = ""
        end

        return {
            name = v143,
            imageId = "",
            itemEnum = achievementBadge,
            lockerTab = LockerTab.BADGES
        }
    end
end

t1.createLockerItemDisplay = createLockerItemDisplay

function t1.getEquippedLockerCosmeticDisplay(p44, p45) -- line: 932
    -- upvalues: ClientStore (copy), AchievementUtil (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy), BedwarsImageId (copy), BadgeType (copy), BedBreakEffectMeta (copy), BedBreakEffectType (copy), KillEffectMeta (copy), KillEffectType (copy), LobbyGadgetMeta (copy), LobbyGadgetType (copy), getLobbyGadgetImage (copy), LockerItemCategory (copy), LockerTab (copy), TitleMeta (copy), TitleType (copy), WinEffectMeta (copy), WinEffectType (copy), isLockerCategoryRandomized (copy)
    local v144 = if p44 == LockerItemCategory.KILL_EFFECT then LockerTab.KILL_EFFECTS
        elseif p44 == LockerItemCategory.WIN_EFFECT then LockerTab.WIN_EFFECTS
        elseif p44 == LockerItemCategory.BED_BREAK_EFFECT then LockerTab.BREAK_BED_EFFECTS
        else LockerTab.BED_SKIN
    local v145 = p45 or ClientStore:getState().Locker

    if isLockerCategoryRandomized(p44, p45) then
        return {
            name = "Random",
            description = "A random unlocked cosmetic will be selected when the match starts.",
            itemEnum = "random",
            random = true,
            owned = true,
            imageId = BedwarsImageId.MULTIPLE_DICE_SOLID,
            lockerTab = v144
        }
    end

    if p44 == LockerItemCategory.KILL_EFFECT then
        local selectedKillEffect = if if p45 == nil then p45 else p45.selectedKillEffect then p45.selectedKillEffect else ClientStore:getState().Locker.selectedKillEffect
        local v146 = KillEffectMeta[selectedKillEffect]
        local t31 = {
            name = v146.name
        }
        local image = v146.image

        t31.imageId = if image == nil then "" else image
        t31.itemEnum = selectedKillEffect
        t31.lockerTab = LockerTab.KILL_EFFECTS
        t31.none = selectedKillEffect == KillEffectType.NONE

        return t31
    end

    if p44 == LockerItemCategory.WIN_EFFECT then
        local selectedWinEffect = if if p45 == nil then p45 else p45.selectedWinEffect then p45.selectedWinEffect else ClientStore:getState().Locker.selectedWinEffect
        local v147 = WinEffectMeta[selectedWinEffect]
        local t32 = {
            name = v147.name
        }
        local image = v147.image

        t32.imageId = if image == nil then "" else image
        t32.itemEnum = selectedWinEffect
        t32.lockerTab = LockerTab.WIN_EFFECTS
        t32.none = selectedWinEffect == WinEffectType.NONE

        return t32
    end

    if p44 == LockerItemCategory.TITLE then
        local v148 = if not (if p45 == nil then p45 else p45.selectedTitle) then ClientStore:getState().Locker.selectedTitle elseif p45 == nil then p45 else p45.selectedTitle
        local v149 = TitleMeta[v148]
        local name = v149.name

        if name == nil then
            name = v149.text
        end

        local t33 = {
            name = name,
            imageId = "",
            itemEnum = v148,
            lockerTab = LockerTab.TITLES
        }

        t33.none = v148 == TitleType.NONE

        return t33
    end

    if p44 == LockerItemCategory.LOBBY_GADGET or p44 == LockerItemCategory.PET then
        local v150 = if p44 == LockerItemCategory.PET then v145.selectedPet else v145.selectedLobbyGadget
        local v151 = LobbyGadgetMeta[v150]

        if not v151 then
            print("[Locker Util] Attempeted to index an unknown Lobby Gadget: " .. v150)
        end

        local v152 = if v151 == nil then v151 else v151.name

        if v152 == nil then
            v152 = ""
        end

        local t34 = {}

        t34.name = v152

        local v153

        if v151 then
            v153 = getLobbyGadgetImage(v150)

            if v153 == nil then
                v153 = ""
            end
        else
            v153 = ""
        end

        t34.imageId = v153
        t34.itemEnum = v150
        t34.lockerTab = if p44 == LockerItemCategory.PET then LockerTab.PETS else LockerTab.LOBBY_GADGETS
        t34.none = v150 == LobbyGadgetType.NONE

        return t34
    end

    if p44 == LockerItemCategory.BED_BREAK_EFFECT then
        local v154 = if not (if p45 == nil then p45 else p45.selectedBreakBedEffect) then ClientStore:getState().Locker.selectedBreakBedEffect elseif p45 == nil then p45 else p45.selectedBreakBedEffect
        local v155 = BedBreakEffectMeta[v154]
        local t35 = {}

        t35.name = if v155 == nil then v155 else v155.name

        if v155 ~= nil then
            v155 = v155.image
        end

        t35.imageId = if v155 == nil then "" else v155
        t35.itemEnum = v154
        t35.lockerTab = LockerTab.BREAK_BED_EFFECTS
        t35.none = v154 == BedBreakEffectType.NONE

        return t35
    end

    if p44 == LockerItemCategory.BADGE then
        local v156 = if not (if p45 == nil then p45 else p45.featuredBadges[1]) then ClientStore:getState().Locker.featuredBadges[1] elseif p45 == nil then p45 else p45.featuredBadges[1]

        if v156 == BadgeType.NONE or v156 == nil then
            return {
                name = "None",
                imageId = "",
                none = true,
                itemEnum = BadgeType.NONE,
                lockerTab = LockerTab.BADGES
            }
        end

        local v157 = AchievementUtil.getMeta(v156)
        local v158 = if v157 == nil then v157 else v157.title

        if v158 == nil then
            v158 = ""
        end

        local t36 = {}

        t36.name = v158

        local goal = v157.goal

        if goal ~= nil then
            goal = goal.value
        end

        t36.description = v157.description(goal)
        t36.imageId = ""
        t36.itemEnum = v156
        t36.lockerTab = LockerTab.BADGES

        return t36
    end

    if p44 ~= LockerItemCategory.BED_SKIN then
        return {
            name = "None",
            imageId = "",
            itemEnum = "none",
            none = true
        }
    end

    local bedSkin = if if p45 == nil then p45 else p45.bedSkin then p45.bedSkin else ClientStore:getState().Locker.bedSkin

    if not bedSkin then
        return {
            name = "None",
            imageId = "",
            itemEnum = nil,
            none = true,
            lockerTab = LockerTab.BED_SKIN
        }
    end

    local v159 = getItemSkinMeta(bedSkin)
    local t37 = {
        name = getItemSkinDisplayName(bedSkin)
    }
    local renderImage = v159.renderImage

    t37.imageId = if renderImage == nil then "" else renderImage
    t37.itemEnum = bedSkin
    t37.lockerTab = LockerTab.BED_SKIN

    return t37
end

function t1.isPreviewTab(p46) -- line: 1169
    -- upvalues: t3 (copy)
    return table.find(t3, p46) ~= nil
end

function t1.previewElement(p47, p48, p49) -- line: 1175
    -- upvalues: KnitClient (copy), BedBreakEffectType (copy), KillEffectType (copy), LobbyGadgetType (copy), LockerPreviewUtil (copy), LockerTab (copy)
    if not LockerPreviewUtil.canPreviewLockerElement(p47, p48) then
        KnitClient.Controllers.LockerPreviewController:cleanup()

        return nil
    end

    if p47 then
        if p48 == LockerTab.KILL_EFFECTS then
            local itemEnum = p47.itemEnum

            if itemEnum == KillEffectType.NONE then
                KnitClient.Controllers.LockerPreviewController:cleanup()
            else
                KnitClient.Controllers.LockerPreviewController:preview({
                    killEffect = itemEnum
                }, p49)
            end
        elseif p48 == LockerTab.BREAK_BED_EFFECTS then
            local itemEnum = p47.itemEnum

            if itemEnum == BedBreakEffectType.NONE then
                KnitClient.Controllers.LockerPreviewController:cleanup()
            else
                KnitClient.Controllers.LockerPreviewController:preview({
                    bedBreakEffect = itemEnum
                }, p49)
            end
        elseif p48 == LockerTab.BED_SKIN then
            local itemEnum = p47.itemEnum

            if itemEnum == "none" then
                KnitClient.Controllers.LockerPreviewController:cleanup()
            else
                KnitClient.Controllers.LockerPreviewController:preview({
                    bedSkin = itemEnum
                }, p49)
            end
        elseif p48 == LockerTab.LOBBY_GADGETS or p48 == LockerTab.PETS then
            local itemEnum = p47.itemEnum

            if itemEnum == LobbyGadgetType.NONE then
                KnitClient.Controllers.LockerPreviewController:cleanup()
            else
                KnitClient.Controllers.LockerPreviewController:preview({
                    lobbyGadget = itemEnum
                }, p49)
            end
        elseif p48 == LockerTab.EMOTES then
            local itemEnum = p47.itemEnum

            KnitClient.Controllers.LockerPreviewController:preview({
                emote = itemEnum
            }, p49)
        else
            KnitClient.Controllers.LockerPreviewController:cleanup()
        end
    else
        KnitClient.Controllers.LockerPreviewController:cleanup()
    end
end

function t1.openFullscreenPreview(p50, p51) -- line: 1231
    -- upvalues: KnitClient (copy), Players (copy), BedwarsAppIds (copy), LockerPreviewUtil (copy), LockerTab (copy)
    if not LockerPreviewUtil.canPreviewLockerElement(p50, p51) then
        KnitClient.Controllers.LockerPreviewController:cleanup()

        return nil
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui ~= nil then
        PlayerGui = PlayerGui:FindFirstChild(BedwarsAppIds.LOCKER)
    end

    local function v160() -- line: 1242
        -- upvalues: PlayerGui (ref)
        if PlayerGui then
            PlayerGui.Enabled = false
        end
    end

    local function v161() -- line: 1247
        -- upvalues: PlayerGui (ref)
        if PlayerGui then
            PlayerGui.Enabled = true
        end
    end

    if p51 == LockerTab.KILL_EFFECTS then
        KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
            killEffect = if p50 == nil then p50 else p50.itemEnum
        }, {
            fromLocker = true,
            onOpen = v160,
            onClose = v161
        })
    elseif p51 == LockerTab.BREAK_BED_EFFECTS then
        KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
            bedBreakEffect = if p50 == nil then p50 else p50.itemEnum
        }, {
            fromLocker = true,
            onOpen = v160,
            onClose = v161
        })
    elseif p51 == LockerTab.BED_SKIN then
        KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
            bedSkin = if p50 == nil then p50 else p50.itemEnum
        }, {
            fromLocker = true,
            onOpen = v160,
            onClose = v161
        })
    elseif p51 ~= LockerTab.LOBBY_GADGETS and p51 ~= LockerTab.PETS then
        if p51 == LockerTab.EMOTES then
            KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
                emote = if p50 == nil then p50 else p50.itemEnum
            }, {
                fromLocker = true,
                onOpen = v160,
                onClose = v161
            })
        end
    else
        KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
            lobbyGadget = if p50 == nil then p50 else p50.itemEnum
        }, {
            fromLocker = true,
            onOpen = v160,
            onClose = v161
        })
    end
end

return {
    LockerUtil = t1
}
