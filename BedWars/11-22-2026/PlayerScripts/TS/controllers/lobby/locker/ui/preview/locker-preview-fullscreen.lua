-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ArmorTrimEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-meta").ArmorTrimEffectMeta
local ArmorTrimEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-type").ArmorTrimEffectType
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local ArmorTrimEffectRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRank
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local ItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").ItemSkinMeta
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedBreakEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-meta").BedBreakEffectMeta
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local KillEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-meta").KillEffectMeta
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta
local LockerPreviewUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-preview-util").LockerPreviewUtil
local LockerPreviewFullscreenArmorTrimEffectMenu = RuntimeLib.import(script, script.Parent, "locker-preview-fullscreen-armor-trim-effect-menu").LockerPreviewFullscreenArmorTrimEffectMenu
local LockerPreviewFullscreenFooter = RuntimeLib.import(script, script.Parent, "locker-preview-fullscreen-footer").LockerPreviewFullscreenFooter
local v2 = v1.values(ArmorTrimEffectRank)

local function v3(p1, p2) -- line: 25
    return p1 < p2
end

table.sort(v2, v3)

local function getNextPreviewEffectRank(p3) -- line: 30
    -- upvalues: v2 (copy)
    local v4 = (table.find(v2, p3) or 0) - 1

    return v2[(if v4 >= 0 then v4 + 1 else 0) % #v2 + 1]
end

local function v6(p4, p5) -- line: 36
    -- upvalues: KnitClient (copy), src (copy), ArmorTrimEffectMeta (copy), ArmorTrimEffectType (copy), ArmorTrimMeta (copy), ArmorTrimEffectRank (copy), ArmorTrimUtil (copy), ItemSkinMeta (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), BedwarsKitMeta (copy), BedBreakEffectMeta (copy), EmoteMeta (copy), KillEffectMeta (copy), LobbyGadgetMeta (copy), LockerPreviewUtil (copy), LockerPreviewFullscreenArmorTrimEffectMenu (copy), LockerPreviewFullscreenFooter (copy), v2 (copy)
    local useEffect, useState = p5.useEffect, p5.useState
    local armorTrim, kit = p4.PreviewItem.armorTrim, p4.PreviewItem.kit
    local v7

    if kit ~= nil and armorTrim ~= nil then
        v7 = p4.AllKitProgress[kit]

        if v7 ~= nil then
            local v8

            for v9, v10 in v7 do
                local _ = v9 - 1

                if v10.trim == armorTrim.type == true then
                    v8 = v10
                    break
                end

                v8 = nil
            end

            v7 = v8
        end
    end

    local v11 = if kit == nil then nil else p4.SelectedArmorTrimConfigs[kit]
    local v12 = armorTrim ~= nil

    v12 = v12 and (if v11 == nil then v11 else v11.type) == armorTrim.type

    local effectType = if v12 then v11.effectType else nil
    local v13, v14 = useState(function() -- line: 74
        -- upvalues: armorTrim (copy), effectType (copy), ArmorTrimEffectType (copy)
        if effectType ~= nil then
            return effectType
        end

        local v15 = armorTrim

        if armorTrim ~= nil then
            v15 = armorTrim.effectType
        end

        if v15 == nil then
            return ArmorTrimEffectType.DEFAULT
        end

        return v15
    end)
    local v16 = if armorTrim == nil then armorTrim else armorTrim.armorSet

    if v16 == nil then
        v16 = "LEATHER"
    end

    local v17, v18 = useState(v16)
    local v19, v20 = useState(function() -- line: 97
        -- upvalues: armorTrim (copy), ArmorTrimEffectRank (copy)
        local v21 = armorTrim

        if armorTrim ~= nil then
            v21 = armorTrim.effectRank
        end

        if v21 == nil then
            v21 = ArmorTrimEffectRank.T1
        end

        return v21
    end)

    useEffect(function() -- line: 108
        -- upvalues: armorTrim (copy), v18 (copy), v20 (copy), ArmorTrimEffectRank (copy)
        if armorTrim then
            v18(armorTrim.armorSet or "LEATHER")

            local effectRank = armorTrim.effectRank

            if effectRank == nil then
                effectRank = ArmorTrimEffectRank.T1
            end

            v20(effectRank)
        end
    end, {
        if armorTrim == nil then armorTrim else armorTrim.type,
        if armorTrim == nil then armorTrim else armorTrim.color,
        if armorTrim == nil then armorTrim else armorTrim.effectRank
    })
    useEffect(function() -- line: 131
        -- upvalues: armorTrim (copy), kit (copy), effectType (copy), v14 (copy), v17 (copy), v19 (copy), KnitClient (copy)
        if not armorTrim then
            return
        end

        local v22 = effectType or armorTrim.effectType

        v14(v22)

        local LockerPreviewController = KnitClient.Controllers.LockerPreviewController
        local t1 = {
            kit = kit
        }
        local t2 = {}

        for v23, v24 in armorTrim do
            t2[v23] = v24
        end

        t2.armorSet = v17
        t2.effectRank = v19
        t2.effectType = v22
        t1.armorTrim = t2
        LockerPreviewController:preview(t1)
    end, {
        if armorTrim == nil then armorTrim else armorTrim.type,
        if armorTrim == nil then armorTrim else armorTrim.color,
        if armorTrim == nil then armorTrim else armorTrim.effectRank,
        effectType,
        v17,
        v19
    })

    local v25 = LockerPreviewUtil.canReplay(p4.PreviewItem)
    local v26, v27

    if p4.PreviewItem.killEffect then
        v26 = "Kill Effect"
        v27 = KillEffectMeta[p4.PreviewItem.killEffect].name
    elseif p4.PreviewItem.bedBreakEffect then
        v26 = "Bed Break Effect"
        v27 = BedBreakEffectMeta[p4.PreviewItem.bedBreakEffect].name
    elseif p4.PreviewItem.bedSkin then
        local name = ItemSkinMeta[p4.PreviewItem.bedSkin].name

        if name == nil then
            name = ""
        end

        v27 = name
        v26 = "Bed Skin"
    elseif p4.PreviewItem.lobbyGadget then
        local name = LobbyGadgetMeta[p4.PreviewItem.lobbyGadget].name

        if name == nil then
            name = ""
        end

        v27 = name
        v26 = "Lobby Gadget"
    elseif p4.PreviewItem.itemSkin then
        local name = ItemSkinMeta[p4.PreviewItem.itemSkin].name

        if name == nil then
            name = ""
        end

        v27 = name
        v26 = "Item Skin"
    elseif p4.PreviewItem.emote then
        local name = EmoteMeta[p4.PreviewItem.emote].name

        if name == nil then
            name = ""
        end

        v27 = name
        v26 = "Emote"
    elseif not p4.PreviewItem.kit or p4.PreviewItem.kitSkin then
        if p4.PreviewItem.kitSkin then
            local name = BedwarsKitSkinMeta[p4.PreviewItem.kitSkin].name

            if name == nil then
                name = ""
            end

            if p4.PreviewItem.kitSkin == BedwarsKitSkin.DEFAULT and p4.PreviewItem.kit then
                local name = BedwarsKitMeta[p4.PreviewItem.kit].name

                if name == nil then
                    name = ""
                end

                v27 = if name == "" then "Default" else "Default (" .. name .. ")"
            else
                v27 = name
            end

            v26 = "Kit Skin"
        else
            v26 = ""
            v27 = ""
        end
    else
        local name = BedwarsKitMeta[p4.PreviewItem.kit].name

        if name == nil then
            name = ""
        end

        v27 = name
        v26 = "Kit"
    end

    if p4.PreviewItem.armorTrim then
        v27 = ArmorTrimEffectMeta[v13].name
        v26 = ArmorTrimMeta[p4.PreviewItem.armorTrim.type].name
    end

    useEffect(function() -- line: 230
        -- upvalues: p4 (copy), KnitClient (copy)
        return if not p4.FromLocker then function() -- line: 234
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.LockerPreviewController:closePreview()
        end else nil
    end, {})

    local v29 = if armorTrim == nil then {} else ArmorTrimUtil.getSelectableArmorTrimEffectTypes(armorTrim.type)

    local function v30(p6) -- line: 240
        -- upvalues: p4 (copy), armorTrim (copy), v7 (ref), ArmorTrimEffectMeta (copy), ArmorTrimEffectType (copy), ArmorTrimUtil (copy)
        if armorTrim == nil or p6 == ArmorTrimEffectType.DEFAULT then
            return false
        end

        local v31 = ArmorTrimUtil.getSelectableArmorTrimEffectTypes(armorTrim.type)

        if table.find(v31, p6) == nil then
            return true
        end

        if ArmorTrimEffectMeta[p6].unlockable == true then
            return not ArmorTrimUtil.canPlayerUseArmorTrimEffectOnTrim(v7, p6, p4.EffectUnlocks)
        end

        return false
    end

    local v32 = not v30(v13)
    local v33 = if effectType ~= nil then effectType elseif armorTrim == nil then armorTrim else armorTrim.effectType
    local v34 = v33 ~= nil and v33 == v13
    local t3 = {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ClipToDeviceSafeArea = false,
        DisplayOrder = 101
    }
    local t4 = {}
    local v35 = #t4
    local v36 = if armorTrim ~= nil and #v29 > 0 then src.createElement(LockerPreviewFullscreenArmorTrimEffectMenu, {
        selectableTypes = v29,
        selectedEffectType = v13,
        armorTrimType = armorTrim.type,
        previewEffectRank = v19,
        currentArmorSet = v17,
        equippedEffectType = v33,
        isLockedEffectType = v30,
        canEquipSelectedEffect = v32,
        isSelectedEffectEquipped = v34,
        onSelectEffectType = function(p7) -- onSelectEffectType | line: 289
            -- upvalues: armorTrim (copy), kit (copy), v14 (copy), v17 (copy), v19 (copy), KnitClient (copy)
            v14(p7)

            local LockerPreviewController = KnitClient.Controllers.LockerPreviewController
            local t6 = {
                kit = kit
            }
            local t7 = {}

            for v37, v38 in armorTrim do
                t7[v37] = v38
            end

            t7.armorSet = v17
            t7.effectRank = v19
            t7.effectType = p7
            t6.armorTrim = t7
            LockerPreviewController:preview(t6)
        end,
        onEquipSelectedEffect = function() -- onEquipSelectedEffect | line: 306
            -- upvalues: armorTrim (copy), kit (copy), v13 (copy), v32 (copy), KnitClient (copy)
            if not v32 or kit == nil then
                return nil
            end

            KnitClient.Controllers.ArmorTrimController:equipArmorTrimConfig(kit, armorTrim.type, armorTrim.color, v13)
        end,
        onSwitchArmorSet = function(p8) -- onSwitchArmorSet | line: 315
            -- upvalues: armorTrim (copy), kit (copy), v13 (copy), v18 (copy), v19 (copy), KnitClient (copy)
            v18(p8)

            local LockerPreviewController = KnitClient.Controllers.LockerPreviewController
            local t8 = {
                kit = kit
            }
            local t9 = {}

            for v39, v40 in armorTrim do
                t9[v39] = v40
            end

            t9.armorSet = p8
            t9.effectRank = v19
            t9.effectType = v13
            t8.armorTrim = t9
            LockerPreviewController:preview(t8)
        end,
        onCyclePreviewEffectRank = function() -- onCyclePreviewEffectRank | line: 332
            -- upvalues: v19 (copy), v20 (copy), v2 (copy)
            local v41 = (table.find(v2, v19) or 0) - 1

            v20(v2[(if v41 >= 0 then v41 + 1 else 0) % #v2 + 1])
        end
    }) else nil

    if v36 then
        t4[v35 + 1] = v36
    end

    t4[#t4 + 1] = src.createElement(LockerPreviewFullscreenFooter, {
        name = v27,
        previewName = v26,
        canReplay = v25,
        previewItem = p4.PreviewItem,
        onClose = p4.OnClose
    })

    return src.createElement("ScreenGui", t3, t4)
end

local v43 = src2.new(src)(v6)

return {
    LockerPreviewFullscreen = src3.connect(function(p9, p10) -- line: 350
        local t10 = {}

        for v44, v45 in p10 do
            t10[v44] = v45
        end

        t10.AllKitProgress = p9.ArmorTrim.allKitProgress
        t10.EffectUnlocks = p9.ArmorTrim.effectUnlocks
        t10.SelectedArmorTrimConfigs = p9.ArmorTrim.selectedArmorTrimConfigs

        return t10
    end)(v43)
}
