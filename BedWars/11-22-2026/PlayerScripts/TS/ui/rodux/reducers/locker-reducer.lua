-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local isLobbyPet = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-utils").isLobbyPet
local LockerItemCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-item-types").LockerItemCategory
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local t1 = {
    bedSkin = nil,
    selectedKillEffect = KillEffectType.NONE,
    killEffects = { KillEffectType.NONE },
    selectedEmotes = {
        EmoteType.BED_BREAK
    },
    emotes = { EmoteType.BED_BREAK },
    selectedTitle = TitleType.NONE,
    titles = { TitleType.NONE },
    selectedLobbyGadget = LobbyGadgetType.NONE,
    selectedPet = LobbyGadgetType.NONE,
    lobbyGadgets = { LobbyGadgetType.NONE },
    selectedWinEffect = WinEffectType.NONE,
    winEffects = { WinEffectType.NONE },
    selectedBreakBedEffect = BedBreakEffectType.NONE,
    breakBedEffects = { BedBreakEffectType.NONE },
    featuredBadges = { BadgeType.NONE },
    badges = { BadgeType.NONE },
    bedSkins = {},
    selectedItemSkins = {},
    itemSkins = {},
    randomSelections = {
        bedSkin = false,
        killEffect = false,
        winEffect = false,
        bedBreakEffect = false,
        itemSkins = {}
    },
    limitedReward = {}
}

return {
    LockerReducer = function(p1, p2) -- LockerReducer | line: 46
        -- upvalues: v1 (copy), EmoteType (copy), isLobbyPet (copy), LockerItemCategory (copy), t1 (copy)
        local v2 = if p1 == nil then t1 else p1
        local t2 = {}

        for v3, v4 in v2 do
            t2[v3] = v4
        end

        local v5 = t2
        local type = p2.type
        local v6

        if type == "LockerUpdateAll" then
            v5 = p2.locker
        elseif type == "LockerSetOwnedItems" then
            local v7 = v1.entries(p2.items)

            local function v8(p3) -- line: 63
                -- upvalues: v5 (ref), isLobbyPet (copy), LockerItemCategory (copy)
                local v9 = p3[1]
                local v10 = p3[2]

                if v9 == LockerItemCategory.TITLE then
                    v5.titles = v10
                elseif v9 == LockerItemCategory.EMOTE then
                    v5.emotes = v10
                elseif v9 == LockerItemCategory.BED_BREAK_EFFECT then
                    v5.breakBedEffects = v10
                elseif v9 == LockerItemCategory.KILL_EFFECT then
                    v5.killEffects = v10
                elseif v9 == LockerItemCategory.LOBBY_GADGET then
                    local t3 = {}
                    local v11 = #t3
                    local lobbyGadgets = v5.lobbyGadgets
                    local t4 = {}
                    local n1 = 0

                    for v12, v13 in lobbyGadgets do
                        if isLobbyPet(v13, v12 - 1, lobbyGadgets) == true then
                            n1 += 1
                            t4[n1] = v13
                        end
                    end

                    local v14 = #t4

                    table.move(t4, 1, v14, v11 + 1, t3)

                    local v15 = v11 + v14

                    table.move(v10, 1, #v10, v15 + 1, t3)
                    v5.lobbyGadgets = t3
                elseif v9 == LockerItemCategory.PET then
                    local t5 = {}
                    local v16 = #t5
                    local lobbyGadgets = v5.lobbyGadgets

                    local function v17(p4) -- line: 108
                        -- upvalues: isLobbyPet (copy)
                        return not isLobbyPet(p4)
                    end

                    local t6 = {}
                    local n2 = 0

                    for v18, v19 in lobbyGadgets do
                        local _ = v18 - 1

                        if not isLobbyPet(v19) == true then
                            n2 += 1
                            t6[n2] = v19
                        end
                    end

                    local v20 = #t6

                    table.move(t6, 1, v20, v16 + 1, t5)

                    local v21 = v16 + v20

                    table.move(v10, 1, #v10, v21 + 1, t5)
                    v5.lobbyGadgets = t5
                elseif v9 == LockerItemCategory.WIN_EFFECT then
                    v5.winEffects = v10
                elseif v9 == LockerItemCategory.BADGE then
                    v5.badges = v10
                elseif v9 == LockerItemCategory.BED_SKIN then
                    v5.bedSkins = v10
                elseif v9 == LockerItemCategory.ITEM_SKIN then
                    v5.itemSkins = v10
                end
            end

            for v22, v23 in v7 do
                v8(v23, v22 - 1, v7)
            end
        elseif type == "LockerAddOwnedItems" then
            local v24 = v1.entries(p2.items)

            local function v25(p5) -- line: 153
                -- upvalues: v5 (ref), LockerItemCategory (copy)
                local v26 = p5[1]
                local v27 = p5[2]

                if v26 == LockerItemCategory.TITLE then
                    local t7 = {}
                    local v28 = #t7
                    local titles = v5.titles
                    local v29 = #titles

                    table.move(titles, 1, v29, v28 + 1, t7)

                    local v30 = v28 + v29

                    table.move(v27, 1, #v27, v30 + 1, t7)
                    v5.titles = t7
                elseif v26 == LockerItemCategory.EMOTE then
                    local t8 = {}
                    local v31 = #t8
                    local emotes = v5.emotes
                    local v32 = #emotes

                    table.move(emotes, 1, v32, v31 + 1, t8)

                    local v33 = v31 + v32

                    table.move(v27, 1, #v27, v33 + 1, t8)
                    v5.emotes = t8
                elseif v26 == LockerItemCategory.BED_BREAK_EFFECT then
                    local t9 = {}
                    local v34 = #t9
                    local breakBedEffects = v5.breakBedEffects
                    local v35 = #breakBedEffects

                    table.move(breakBedEffects, 1, v35, v34 + 1, t9)

                    local v36 = v34 + v35

                    table.move(v27, 1, #v27, v36 + 1, t9)
                    v5.breakBedEffects = t9
                elseif v26 == LockerItemCategory.KILL_EFFECT then
                    local t10 = {}
                    local v37 = #t10
                    local killEffects = v5.killEffects
                    local v38 = #killEffects

                    table.move(killEffects, 1, v38, v37 + 1, t10)

                    local v39 = v37 + v38

                    table.move(v27, 1, #v27, v39 + 1, t10)
                    v5.killEffects = t10
                elseif v26 ~= LockerItemCategory.LOBBY_GADGET and v26 ~= LockerItemCategory.PET then
                    if v26 == LockerItemCategory.WIN_EFFECT then
                        local t11 = {}
                        local v40 = #t11
                        local winEffects = v5.winEffects
                        local v41 = #winEffects

                        table.move(winEffects, 1, v41, v40 + 1, t11)

                        local v42 = v40 + v41

                        table.move(v27, 1, #v27, v42 + 1, t11)
                        v5.winEffects = t11
                    elseif v26 == LockerItemCategory.BADGE then
                        local t12 = {}
                        local v43 = #t12
                        local badges = v5.badges
                        local v44 = #badges

                        table.move(badges, 1, v44, v43 + 1, t12)

                        local v45 = v43 + v44

                        table.move(v27, 1, #v27, v45 + 1, t12)
                        v5.badges = t12
                    elseif v26 == LockerItemCategory.BED_SKIN then
                        local t13 = {}
                        local v46 = #t13
                        local bedSkins = v5.bedSkins
                        local v47 = #bedSkins

                        table.move(bedSkins, 1, v47, v46 + 1, t13)

                        local v48 = v46 + v47

                        table.move(v27, 1, #v27, v48 + 1, t13)
                        v5.bedSkins = t13
                    elseif v26 == LockerItemCategory.ITEM_SKIN then
                        local t14 = {}
                        local v49 = #t14
                        local itemSkins = v5.itemSkins
                        local v50 = #itemSkins

                        table.move(itemSkins, 1, v50, v49 + 1, t14)

                        local v51 = v49 + v50

                        table.move(v27, 1, #v27, v51 + 1, t14)
                        v5.itemSkins = t14
                    end
                else
                    local t15 = {}
                    local v52 = #t15
                    local lobbyGadgets = v5.lobbyGadgets
                    local v53 = #lobbyGadgets

                    table.move(lobbyGadgets, 1, v53, v52 + 1, t15)

                    local v54 = v52 + v53

                    table.move(v27, 1, #v27, v54 + 1, t15)
                    v5.lobbyGadgets = t15
                end
            end

            for v55, v56 in v24 do
                v25(v56, v55 - 1, v24)
            end
        elseif type == "LockerSetKillEffect" then
            t2.selectedKillEffect = p2.killEffect
        elseif type == "LockerSetWinEffect" then
            t2.selectedWinEffect = p2.winEffect
        elseif type == "LockerSetEmote" then
            if p2.emote == EmoteType.NONE then
                t2.selectedEmotes[p2.slot] = nil
            else
                t2.selectedEmotes[p2.slot] = p2.emote
            end
        elseif type == "LockerSetEmoteWheel" then
            t2.selectedEmotes = p2.emoteWheel
        elseif type == "LockerSetTitle" then
            t2.selectedTitle = p2.title
        elseif type == "LockerSetBreakBedEffect" then
            t2.selectedBreakBedEffect = p2.breakBedEffect
        elseif type == "LockerSetLobbyGadget" then
            t2.selectedLobbyGadget = p2.lobbyGadget
        elseif type == "LockerSetPet" then
            t2.selectedPet = p2.pet
        elseif type == "LockerSetFeaturedBadge" then
            t2.featuredBadges = { p2.badge }
        elseif type == "LockerSetBedSkin" then
            t2.bedSkin = p2.bedSkin
        elseif type == "LockerSetItemSkin" then
            if p2.itemSkin then
                t2.selectedItemSkins[p2.itemType] = p2.itemSkin
            else
                t2.selectedItemSkins[p2.itemType] = nil
            end
        elseif type == "LockerSetSelectedItemSkins" then
            t2.selectedItemSkins = p2.selectedItemSkins
        elseif type == "LockerSetRandomSelections" then
            t2.randomSelections = p2.randomSelections
        else
            if type ~= "LockerSetRandomSelection" then
                v6 = v5

                return v6
            end

            local selection = p2.selection
            local t16 = {}

            for v57, v58 in t2.randomSelections do
                t16[v57] = v58
            end

            local t17 = {}
            local t18 = {}
            local v59 = #t18

            for v60 in t2.randomSelections.itemSkins do
                v59 += 1
                t18[v59] = v60
            end

            for _, v61 in t18 do
                t17[v61] = true
            end

            t16.itemSkins = t17

            local category = selection.category

            if category == LockerItemCategory.ITEM_SKIN then
                if selection.randomized then
                    t16.itemSkins[selection.itemType] = true
                else
                    t16.itemSkins[selection.itemType] = nil
                end
            elseif category == LockerItemCategory.BED_SKIN then
                t16.bedSkin = selection.randomized
            elseif category == LockerItemCategory.KILL_EFFECT then
                t16.killEffect = selection.randomized
            elseif category == LockerItemCategory.WIN_EFFECT then
                t16.winEffect = selection.randomized
            elseif category == LockerItemCategory.BED_BREAK_EFFECT then
                t16.bedBreakEffect = selection.randomized
            end

            t2.randomSelections = t16
        end

        v6 = v5

        return v6
    end
}
