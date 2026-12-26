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

        local v23 = table.create(#v20)

        for v24, v25 in v20 do
            local _ = v24 - 1

            v23[v24] = {
                emote = v25
            }
        end

        return v23
    end

    if p16 == LockerTab.KILL_EFFECTS then
        local v26 = v1.values(KillEffectType)

        local function v27(p18) -- line: 229
            return {
                killEffect = p18
            }
        end

        local v29 = table.create(#v26)

        for v30, v31 in v26 do
            local _ = v30 - 1

            v29[v30] = {
                killEffect = v31
            }
        end

        return v29
    end

    if p16 == LockerTab.WIN_EFFECTS then
        local v32 = v1.values(WinEffectType)

        local function v33(p19) -- line: 244
            return {
                winEffect = p19
            }
        end

        local v35 = table.create(#v32)

        for v36, v37 in v32 do
            local _ = v36 - 1

            v35[v36] = {
                winEffect = v37
            }
        end

        return v35
    end

    if p16 == LockerTab.TITLES then
        local v38 = v1.values(TitleType)

        local function v39(p20) -- line: 259
            return {
                title = p20
            }
        end

        local v41 = table.create(#v38)

        for v42, v43 in v38 do
            local _ = v42 - 1

            v41[v42] = {
                title = v43
            }
        end

        return v41
    end

    if p16 == LockerTab.LOBBY_GADGETS then
        local v44 = v1.values(LobbyGadgetType)

        local function v45(p21) -- line: 274
            -- upvalues: isLobbyPet (copy)
            return not isLobbyPet(p21)
        end

        local t5 = {}
        local n1 = 0

        for v46, v47 in v44 do
            local _ = v46 - 1

            if not isLobbyPet(v47) == true then
                n1 += 1
                t5[n1] = v47
            end
        end

        local function v48(p22) -- line: 287
            return {
                lobbyGadget = p22
            }
        end

        local v50 = table.create(#t5)

        for v51, v52 in t5 do
            local _ = v51 - 1

            v50[v51] = {
                lobbyGadget = v52
            }
        end

        return v50
    end

    if p16 == LockerTab.PETS then
        local v53 = v1.values(LobbyGadgetType)
        local t6 = {}
        local n2 = 0

        for v54, v55 in v53 do
            if isLobbyPet(v55, v54 - 1, v53) == true then
                n2 += 1
                t6[n2] = v55
            end
        end

        local function v56(p23) -- line: 312
            return {
                lobbyGadget = p23
            }
        end

        local v58 = table.create(#t6)

        for v59, v60 in t6 do
            local _ = v59 - 1

            v58[v59] = {
                lobbyGadget = v60
            }
        end

        return v58
    end

    if p16 == LockerTab.BREAK_BED_EFFECTS then
        local v61 = v1.values(BedBreakEffectType)

        local function v62(p24) -- line: 327
            return {
                bedBreakEffect = p24
            }
        end

        local v64 = table.create(#v61)

        for v65, v66 in v61 do
            local _ = v65 - 1

            v64[v65] = {
                bedBreakEffect = v66
            }
        end

        return v64
    end

    if p16 == LockerTab.BADGES then
        local v67 = v1.values(BadgeType)

        local function v68(p25) -- line: 342
            -- upvalues: BadgeType (copy)
            return if p25 ~= BadgeType.NONE then {
                achievement = p25
            } else nil
        end

        local t7 = {}
        local n3 = 0

        for v69, v70 in v67 do
            local _ = v69 - 1
            local t8 = if v70 == BadgeType.NONE then nil else {
                achievement = v70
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

    local v71 = v1.entries(ItemSkinMeta)

    local function v72(p26) -- line: 362
        -- upvalues: ItemType (copy)
        local v73 = p26[1]
        local v74 = p26[2]

        return if v74.itemType == ItemType.BED and not v74.kitSkinOnly then {
            bedSkin = v73
        } else nil
    end

    local t9 = {}
    local n4 = 0

    for v75, v76 in v71 do
        local _ = v75 - 1
        local v77 = v76[1]
        local v78 = v76[2]
        local t10 = if v78.itemType == ItemType.BED and not v78.kitSkinOnly then {
            bedSkin = v77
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
    local v79 = getItemSkinMeta(bedSkin)
    local t11 = {
        name = getItemSkinDisplayName(bedSkin)
    }
    local renderImage = v79.renderImage

    t11.imageId = if renderImage == nil then "" else renderImage
    t11.itemEnum = bedSkin
    t11.lockerTab = p28

    return t11
end

local function addUnownedCatalogItems(p29, p30) -- line: 400
    -- upvalues: resolveRewardAvailability (copy), getLockerCatalogRewards (copy), createCatalogLockerItemDisplay (copy)
    local t12 = {}

    for v80, v81 in p30 do
        local _ = v80 - 1

        if v81.itemEnum ~= nil then
            t12[v81.itemEnum] = true
        end
    end

    local v82 = getLockerCatalogRewards(p29)

    local function v83(p31) -- line: 413
        -- upvalues: p29 (copy), p30 (copy), t12 (copy), resolveRewardAvailability (copy), createCatalogLockerItemDisplay (copy)
        local v84 = createCatalogLockerItemDisplay(p31, p29)
        local v85 = (if v84 == nil then v84 else v84.itemEnum) == nil

        if not v85 then
            v85 = v84.none

            if not v85 then
                v85 = t12[v84.itemEnum] ~= nil
            end
        end

        if v85 then
            return nil
        end

        local v86 = resolveRewardAvailability(p31)
        local description

        if v86.status == "unobtainable" then
            description = v86.description

            if description == nil then
                description = "This reward is no longer obtainable."
            end
        end

        local t13 = {}

        for v87, v88 in v84 do
            t13[v87] = v88
        end

        t13.owned = false
        t13.availabilityStatus = v86.status
        t13.availabilityDescription = description
        table.insert(p30, t13)
        t12[v84.itemEnum] = true
    end

    for v89, v90 in v82 do
        v83(v90, v89 - 1, v82)
    end

    return p30
end

function t1.buildElementGrid(p32, p33, p34, p35, p36, p37) -- line: 460
    -- upvalues: v1 (copy), getConsumableMeta (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy), BedwarsImageId (copy), EmoteType (copy), LobbyGadgetType (copy), isLobbyPet (copy), LockerTab (copy), getLockerCatalogAvailabilityOrder (copy), t2 (copy), hasRandomCandidate (copy), createLockerItemDisplay (ref), addUnownedCatalogItems (copy)
    local v91 = p36 ~= nil and p36
    local v92 = p37 ~= nil and p37
    local t14 = {}

    if p32 == LockerTab.EMOTES then
        local t15 = {}
        local v93 = #t15
        local emotes = p33.emotes

        table.move(emotes, 1, #emotes, v93 + 1, t15)

        local NONE = EmoteType.NONE

        if table.find(t15, NONE) == nil then
            table.insert(t15, EmoteType.NONE)
        end

        t14 = {}

        local n5 = 0

        for v94, v95 in t15 do
            local _ = v94 - 1
            local v96 = createLockerItemDisplay({
                emote = v95
            })

            if v96 ~= nil then
                n5 += 1
                t14[n5] = v96
            end
        end
    elseif p32 == LockerTab.KILL_EFFECTS then
        local killEffects = p33.killEffects

        t14 = {}

        local n6 = 0

        for v97, v98 in killEffects do
            local _ = v97 - 1
            local v99 = createLockerItemDisplay({
                killEffect = v98
            })

            if v99 ~= nil then
                n6 += 1
                t14[n6] = v99
            end
        end
    elseif p32 == LockerTab.WIN_EFFECTS then
        local winEffects = p33.winEffects

        t14 = {}

        local n7 = 0

        for v100, v101 in winEffects do
            local _ = v100 - 1
            local v102 = createLockerItemDisplay({
                winEffect = v101
            })

            if v102 ~= nil then
                n7 += 1
                t14[n7] = v102
            end
        end
    elseif p32 == LockerTab.TITLES then
        local titles = p33.titles

        t14 = {}

        local n8 = 0

        for v103, v104 in titles do
            local _ = v103 - 1
            local v105 = createLockerItemDisplay({
                title = v104
            })

            if v105 ~= nil then
                n8 += 1
                t14[n8] = v105
            end
        end
    elseif p32 == LockerTab.LOBBY_GADGETS or p32 == LockerTab.PETS then
        local lobbyGadgets = p33.lobbyGadgets

        t14 = {}

        local n9 = 0

        for v106, v107 in lobbyGadgets do
            local _ = v106 - 1
            local v108 = if isLobbyPet(v107) == (p32 == LockerTab.PETS) then createLockerItemDisplay({
                lobbyGadget = v107
            }) else nil

            if v108 ~= nil then
                n9 += 1
                t14[n9] = v108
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

        local v109 = v1.entries(p34)

        local function v110(p38) -- line: 592
            -- upvalues: getConsumableMeta (copy), LockerTab (copy)
            local v111 = p38[1]
            local v112 = p38[2]
            local v113 = getConsumableMeta(v112.consumable)

            if not v113 or not v113.displayInLocker then
                return nil
            end

            local t17 = {
                name = v113.displayName
            }
            local image = v113.image

            t17.imageId = if image == nil then "" else image
            t17.itemEnum = v112.consumable
            t17.description = v113.description
            t17.lockerTab = LockerTab.CONSUMABLES
            t17.amount = v112.amount
            t17.consumableId = v111
            t17.expireTime = v112.expireTime

            return t17
        end

        t14 = {}

        local n10 = 0

        for v114, v115 in v109 do
            local v116 = v110(v115, v114 - 1, v109)

            if v116 ~= nil then
                n10 += 1
                t14[n10] = v116
            end
        end
    elseif p32 == LockerTab.BREAK_BED_EFFECTS then
        local breakBedEffects = p33.breakBedEffects

        t14 = {}

        local n11 = 0

        for v117, v118 in breakBedEffects do
            local _ = v117 - 1
            local v119 = createLockerItemDisplay({
                breakBedEffect = v118
            })

            if v119 ~= nil then
                n11 += 1
                t14[n11] = v119
            end
        end
    elseif p32 == LockerTab.BADGES then
        local badges = p33.badges

        t14 = {}

        local n12 = 0

        for v120, v121 in badges do
            local _ = v120 - 1
            local v122 = createLockerItemDisplay({
                achievementBadge = v121
            })

            if v122 ~= nil then
                n12 += 1
                t14[n12] = v122
            end
        end
    elseif p32 == LockerTab.BED_SKIN then
        for v123, v124 in p33.bedSkins do
            local _ = v123 - 1
            local v125 = getItemSkinMeta(v124)
            local t18 = {
                name = getItemSkinDisplayName(v124)
            }
            local renderImage = v125.renderImage

            t18.imageId = if renderImage == nil then "" else renderImage
            t18.itemEnum = v124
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

    local function v126(p39) -- line: 691
        local t20 = {}

        for v127, v128 in p39 do
            t20[v127] = v128
        end

        t20.owned = true

        return t20
    end

    local v130 = table.create(#t14)

    for v131, v132 in t14 do
        local _ = v131 - 1
        local t21 = {}

        for v133, v134 in v132 do
            t21[v133] = v134
        end

        t21.owned = true
        v130[v131] = t21
    end

    if v92 then
        addUnownedCatalogItems(p32, v130)
    end

    if v91 and t2[p32] ~= nil and hasRandomCandidate(p32, p33) then
        table.insert(v130, {
            name = "Random",
            description = "A random unlocked cosmetic will be selected when the match starts.",
            itemEnum = "random",
            random = true,
            owned = true,
            imageId = BedwarsImageId.MULTIPLE_DICE_SOLID,
            lockerTab = p32
        })
    end

    local function v135(p40, p41) -- line: 715
        -- upvalues: getLockerCatalogAvailabilityOrder (copy)
        local v136 = p40.none == true

        if v136 ~= (p41.none == true) then
            return v136
        end

        local v137 = p40.random == true

        if v137 ~= (p41.random == true) then
            return v137
        end

        local v138 = p40.owned ~= false

        if v138 ~= (p41.owned ~= false) then
            return v138
        end

        local v139 = p40.availabilityStatus or "unknown"
        local v140 = p41.availabilityStatus or "unknown"

        if v139 == v140 then
            return p40.name < p41.name
        end

        return getLockerCatalogAvailabilityOrder(v139) < getLockerCatalogAvailabilityOrder(v140)
    end

    table.sort(v130, v135)

    return v130
end

function createLockerItemDisplay(p42, p43) -- line: 743
    -- upvalues: AchievementUtil (copy), BadgeType (copy), BedBreakEffectMeta (copy), BedBreakEffectType (copy), EmoteMeta (copy), EmoteType (copy), KillEffectMeta (copy), KillEffectType (copy), LobbyGadgetMeta (copy), LobbyGadgetType (copy), getLobbyGadgetImage (copy), isLobbyPet (copy), LockerTab (copy), TitleMeta (copy), TitleType (copy), WinEffectMeta (copy), WinEffectType (copy)
    if p42.emote then
        local emote = p42.emote
        local v141 = EmoteMeta[emote]

        if not v141 or v141.disabled or emote == EmoteType.NONE and p43 then
            return nil
        end

        local t23 = {
            name = v141.name
        }
        local image = v141.image

        t23.imageId = if image == nil then "" else image
        t23.itemEnum = emote
        t23.lockerTab = LockerTab.EMOTES
        t23.none = emote == EmoteType.NONE

        return t23
    end

    if p42.killEffect then
        local killEffect = p42.killEffect
        local v142 = KillEffectMeta[killEffect]

        if not v142 or killEffect == KillEffectType.NONE and p43 then
            return nil
        end

        local t24 = {
            name = v142.name
        }
        local image = v142.image

        t24.imageId = if image == nil then "" else image
        t24.itemEnum = killEffect
        t24.lockerTab = LockerTab.KILL_EFFECTS
        t24.none = killEffect == KillEffectType.NONE

        return t24
    end

    if p42.winEffect then
        local winEffect = p42.winEffect
        local v143 = WinEffectMeta[winEffect]

        if not v143 or winEffect == WinEffectType.NONE and p43 then
            return nil
        end

        local t25 = {
            name = v143.name
        }
        local image = v143.image

        t25.imageId = if image == nil then "" else image
        t25.itemEnum = winEffect
        t25.lockerTab = LockerTab.WIN_EFFECTS
        t25.none = winEffect == WinEffectType.NONE

        return t25
    end

    if p42.title then
        local title = p42.title
        local v144 = TitleMeta[title]

        if not v144 or title == TitleType.NONE and p43 then
            return nil
        end

        local name = v144.name

        if name == nil then
            name = v144.text
        end

        if v144.name == "None" then
            name = "None"
        end

        local t26 = {
            imageId = "",
            name = name
        }
        local t27 = {}

        for v145, v146 in v144 do
            t27[v145] = v146
        end

        t26.title = t27
        t26.itemEnum = title
        t26.lockerTab = LockerTab.TITLES
        t26.none = title == TitleType.NONE

        return t26
    end

    if p42.lobbyGadget then
        local lobbyGadget = p42.lobbyGadget
        local v147 = LobbyGadgetMeta[lobbyGadget]

        if not v147 or lobbyGadget == LobbyGadgetType.NONE and p43 then
            return nil
        end

        local v148

        if v147.items then
            local v149 = getLobbyGadgetImage(lobbyGadget)

            if v149 == nil then
                v149 = ""
            end

            v148 = v149
        end

        local t28 = {
            name = v147.name
        }
        local image = v147.image

        if image ~= nil then
            v148 = image
        elseif v148 == nil then
            v148 = ""
        end

        t28.imageId = v148
        t28.itemEnum = lobbyGadget
        t28.lockerTab = if isLobbyPet(lobbyGadget) then LockerTab.PETS else LockerTab.LOBBY_GADGETS
        t28.none = lobbyGadget == LobbyGadgetType.NONE

        return t28
    end

    if p42.breakBedEffect then
        local breakBedEffect = p42.breakBedEffect
        local v150 = BedBreakEffectMeta[breakBedEffect]

        if breakBedEffect == BedBreakEffectType.NONE and p43 then
            return nil
        end

        local t29 = {
            name = v150.name
        }
        local image = v150.image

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

        local v151 = AchievementUtil.getMeta(achievementBadge)

        if v151 ~= nil then
            v151 = v151.title
        end

        if v151 == nil then
            v151 = ""
        end

        return {
            name = v151,
            imageId = "",
            itemEnum = achievementBadge,
            lockerTab = LockerTab.BADGES
        }
    end
end

t1.createLockerItemDisplay = createLockerItemDisplay

function t1.getEquippedLockerCosmeticDisplay(p44, p45) -- line: 932
    -- upvalues: ClientStore (copy), AchievementUtil (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy), BedwarsImageId (copy), BadgeType (copy), BedBreakEffectMeta (copy), BedBreakEffectType (copy), KillEffectMeta (copy), KillEffectType (copy), LobbyGadgetMeta (copy), LobbyGadgetType (copy), getLobbyGadgetImage (copy), LockerItemCategory (copy), LockerTab (copy), TitleMeta (copy), TitleType (copy), WinEffectMeta (copy), WinEffectType (copy), isLockerCategoryRandomized (copy)
    local v152 = if p44 == LockerItemCategory.KILL_EFFECT then LockerTab.KILL_EFFECTS
        elseif p44 == LockerItemCategory.WIN_EFFECT then LockerTab.WIN_EFFECTS
        elseif p44 == LockerItemCategory.BED_BREAK_EFFECT then LockerTab.BREAK_BED_EFFECTS
        else LockerTab.BED_SKIN
    local v153 = p45 or ClientStore:getState().Locker

    if isLockerCategoryRandomized(p44, p45) then
        return {
            name = "Random",
            description = "A random unlocked cosmetic will be selected when the match starts.",
            itemEnum = "random",
            random = true,
            owned = true,
            imageId = BedwarsImageId.MULTIPLE_DICE_SOLID,
            lockerTab = v152
        }
    end

    if p44 == LockerItemCategory.KILL_EFFECT then
        local selectedKillEffect = if if p45 == nil then p45 else p45.selectedKillEffect then p45.selectedKillEffect else ClientStore:getState().Locker.selectedKillEffect
        local v154 = KillEffectMeta[selectedKillEffect]
        local t31 = {
            name = v154.name
        }
        local image = v154.image

        t31.imageId = if image == nil then "" else image
        t31.itemEnum = selectedKillEffect
        t31.lockerTab = LockerTab.KILL_EFFECTS
        t31.none = selectedKillEffect == KillEffectType.NONE

        return t31
    end

    if p44 == LockerItemCategory.WIN_EFFECT then
        local selectedWinEffect = if if p45 == nil then p45 else p45.selectedWinEffect then p45.selectedWinEffect else ClientStore:getState().Locker.selectedWinEffect
        local v155 = WinEffectMeta[selectedWinEffect]
        local t32 = {
            name = v155.name
        }
        local image = v155.image

        t32.imageId = if image == nil then "" else image
        t32.itemEnum = selectedWinEffect
        t32.lockerTab = LockerTab.WIN_EFFECTS
        t32.none = selectedWinEffect == WinEffectType.NONE

        return t32
    end

    if p44 == LockerItemCategory.TITLE then
        local v156 = if not (if p45 == nil then p45 else p45.selectedTitle) then ClientStore:getState().Locker.selectedTitle elseif p45 == nil then p45 else p45.selectedTitle
        local v157 = TitleMeta[v156]
        local name = v157.name

        if name == nil then
            name = v157.text
        end

        local t33 = {
            name = name,
            imageId = "",
            itemEnum = v156,
            lockerTab = LockerTab.TITLES
        }

        t33.none = v156 == TitleType.NONE

        return t33
    end

    if p44 == LockerItemCategory.LOBBY_GADGET or p44 == LockerItemCategory.PET then
        local v158 = if p44 == LockerItemCategory.PET then v153.selectedPet else v153.selectedLobbyGadget
        local v159 = LobbyGadgetMeta[v158]

        if not v159 then
            print("[Locker Util] Attempeted to index an unknown Lobby Gadget: " .. v158)
        end

        local v160 = if v159 == nil then v159 else v159.name

        if v160 == nil then
            v160 = ""
        end

        local t34 = {}

        t34.name = v160

        local v161

        if v159 then
            v161 = getLobbyGadgetImage(v158)

            if v161 == nil then
                v161 = ""
            end
        else
            v161 = ""
        end

        t34.imageId = v161
        t34.itemEnum = v158
        t34.lockerTab = if p44 == LockerItemCategory.PET then LockerTab.PETS else LockerTab.LOBBY_GADGETS
        t34.none = v158 == LobbyGadgetType.NONE

        return t34
    end

    if p44 == LockerItemCategory.BED_BREAK_EFFECT then
        local v162 = if not (if p45 == nil then p45 else p45.selectedBreakBedEffect) then ClientStore:getState().Locker.selectedBreakBedEffect elseif p45 == nil then p45 else p45.selectedBreakBedEffect
        local v163 = BedBreakEffectMeta[v162]
        local t35 = {}

        t35.name = if v163 == nil then v163 else v163.name

        if v163 ~= nil then
            v163 = v163.image
        end

        t35.imageId = if v163 == nil then "" else v163
        t35.itemEnum = v162
        t35.lockerTab = LockerTab.BREAK_BED_EFFECTS
        t35.none = v162 == BedBreakEffectType.NONE

        return t35
    end

    if p44 == LockerItemCategory.BADGE then
        local v164 = if not (if p45 == nil then p45 else p45.featuredBadges[1]) then ClientStore:getState().Locker.featuredBadges[1] elseif p45 == nil then p45 else p45.featuredBadges[1]

        if v164 == BadgeType.NONE or v164 == nil then
            return {
                name = "None",
                imageId = "",
                none = true,
                itemEnum = BadgeType.NONE,
                lockerTab = LockerTab.BADGES
            }
        end

        local v165 = AchievementUtil.getMeta(v164)
        local v166 = if v165 == nil then v165 else v165.title

        if v166 == nil then
            v166 = ""
        end

        local t36 = {}

        t36.name = v166

        local goal = v165.goal

        if goal ~= nil then
            goal = goal.value
        end

        t36.description = v165.description(goal)
        t36.imageId = ""
        t36.itemEnum = v164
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

    local v167 = getItemSkinMeta(bedSkin)
    local t37 = {
        name = getItemSkinDisplayName(bedSkin)
    }
    local renderImage = v167.renderImage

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

    local function v168() -- line: 1242
        -- upvalues: PlayerGui (ref)
        if PlayerGui then
            PlayerGui.Enabled = false
        end
    end

    local function v169() -- line: 1247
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
            onOpen = v168,
            onClose = v169
        })
    elseif p51 == LockerTab.BREAK_BED_EFFECTS then
        KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
            bedBreakEffect = if p50 == nil then p50 else p50.itemEnum
        }, {
            fromLocker = true,
            onOpen = v168,
            onClose = v169
        })
    elseif p51 == LockerTab.BED_SKIN then
        KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
            bedSkin = if p50 == nil then p50 else p50.itemEnum
        }, {
            fromLocker = true,
            onOpen = v168,
            onClose = v169
        })
    elseif p51 ~= LockerTab.LOBBY_GADGETS and p51 ~= LockerTab.PETS then
        if p51 == LockerTab.EMOTES then
            KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
                emote = if p50 == nil then p50 else p50.itemEnum
            }, {
                fromLocker = true,
                onOpen = v168,
                onClose = v169
            })
        end
    else
        KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
            lobbyGadget = if p50 == nil then p50 else p50.itemEnum
        }, {
            fromLocker = true,
            onOpen = v168,
            onClose = v169
        })
    end
end

return {
    LockerUtil = t1
}
