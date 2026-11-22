-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsArmor = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedWarsArmor
local BedwarsBows = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-bows").BedwarsBows
local BedwarsPickaxes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-pickaxes").BedwarsPickaxes
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local subtractInventoryAmount = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-amount").subtractInventoryAmount
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-types")
local ARMOR_SLOT_COUNT, BASE_INVENTORY_SLOT_COUNT, CHEST_SLOT_COUNT, HOTBAR_SLOT_COUNT = v1.ARMOR_SLOT_COUNT, v1.BASE_INVENTORY_SLOT_COUNT, v1.CHEST_SLOT_COUNT, v1.HOTBAR_SLOT_COUNT

local function slotKey(p1) -- line: 14
    return p1.container .. ":" .. tostring(p1.index)
end

local function sameSlot(p2, p3) -- line: 17
    if p2.container == p3.container then
        return p2.index == p3.index
    end

    return false
end

local function canPlaceInventoryStack(p4, p5) -- line: 20
    -- upvalues: getItemMeta (copy)
    local v2 = getItemMeta(p4.itemType)

    if p5.container == "armor" then
        local armor = v2.armor

        if armor ~= nil then
            armor = armor.slot
        end

        return armor == p5.index and p4.amount == 1
    end

    if p5.container ~= "backpack" then
        return true
    end

    return v2.backpack ~= nil and p4.amount == 1
end

local function isArmorUpgrade(p6, p7) -- line: 38
    -- upvalues: BedWarsArmor (copy)
    if not p7 then
        return true
    end

    local n1 = -1

    for v3, v4 in BedWarsArmor do
        local _ = v3 - 1

        if table.find(v4, p6) ~= nil == true then
            n1 = v3 - 1
            break
        end
    end

    local n2 = -1

    for v5, v6 in BedWarsArmor do
        local _ = v5 - 1
        local itemType = p7.itemType

        if table.find(v6, itemType) ~= nil == true then
            n2 = v5 - 1
            break
        end
    end

    return n2 < n1
end

local function isDropDenied(p8) -- line: 72
    -- upvalues: BedwarsBows (copy), BedwarsShop (copy), getItemMeta (copy)
    local v7 = getItemMeta(p8)
    local armor = v7.armor
    local v8 = armor or not not (v7.sword and v7.sharingDisabled ~= false) or v7.sharingDisabled
    local v10

    if v8 then
        v10 = v8
    else
        local v11 = table.find(BedwarsBows, p8) ~= nil

        if v11 then
            v10 = v11
        else
            local Axes = BedwarsShop.Axes
            local v12 = table.find(Axes, p8) ~= nil

            if v12 then
                v10 = v12
            else
                local Pickaxes = BedwarsShop.Pickaxes

                v10 = table.find(Pickaxes, p8) ~= nil
            end
        end
    end

    if v10 then
        return true
    end

    return if not v7.disableDroppingInQueues then false else nil
end

local function totalOf(p9, p10) -- line: 94
    local n3 = 0

    for _, v13 in p9 do
        if v13.itemType == p10 then
            n3 += v13.amount
        end
    end

    return n3
end

local function containerSize(p11, p12) -- line: 103
    -- upvalues: ARMOR_SLOT_COUNT (copy), BASE_INVENTORY_SLOT_COUNT (copy), HOTBAR_SLOT_COUNT (copy)
    if p11 == "inventory" then
        return BASE_INVENTORY_SLOT_COUNT
    end

    if p11 == "hotbar" then
        return HOTBAR_SLOT_COUNT
    end

    if p11 == "armor" then
        return ARMOR_SLOT_COUNT
    end

    if p11 == "chest" then
        return p12
    end

    return 1
end

return {
    canPlaceInventoryStack = canPlaceInventoryStack,
    predictInventorySlotAction = function(p13, p14) -- predictInventorySlotAction | line: 120
        -- upvalues: BedwarsBows (copy), BedwarsPickaxes (copy), getItemMeta (copy), subtractInventoryAmount (copy), ARMOR_SLOT_COUNT (copy), BASE_INVENTORY_SLOT_COUNT (copy), CHEST_SLOT_COUNT (copy), HOTBAR_SLOT_COUNT (copy), isArmorUpgrade (copy), isDropDenied (copy)
        local t1 = {}

        for _, v14 in p13.player.slots do
            local v15 = v14.container

            v15 ..= ":" .. tostring(v14.index)

            local t2 = {}

            for v16, v17 in v14 do
                t2[v16] = v17
            end

            t1[v15] = t2
        end

        local t3 = {}
        local chest = p13.chest

        if chest ~= nil then
            chest = chest.slots
        end

        if chest == nil then
            chest = {}
        end

        local v18, v19

        for _, v20 in chest do
            v18 = v20.container
            v19 = v20.index
            v18 ..= ":" .. tostring(v19)

            local t4 = {}

            for v21, v22 in v20 do
                t4[v21] = v22
            end

            t3[v18] = t4
        end

        local v23 = p13.chest ~= nil
        local chest2 = p13.chest

        if chest2 ~= nil then
            chest2 = chest2.slotCount
        end

        if chest2 == nil then
            chest2 = CHEST_SLOT_COUNT
        end

        local cursor = p13.player.cursor

        if cursor then
            cursor = {}

            for v24, v25 in p13.player.cursor do
                cursor[v24] = v25
            end
        end

        local cursor2 = cursor
        local cursorOrigin = p13.player.cursorOrigin
        local v26 = cursorOrigin

        v18 = function(p15, p16) -- line: 175
            -- upvalues: t1 (copy), t3 (copy)
            if p16 and p16.amount > 0 then
                local v27 = if p15.container == "chest" then t3 else t1
                local v28 = p15.container .. ":" .. tostring(p15.index)
                local t5 = {}

                for v29, v30 in p16 do
                    t5[v29] = v30
                end

                t5.container = p15.container
                t5.index = p15.index
                v27[v28] = t5
            else
                (if p15.container == "chest" then t3 else t1)[p15.container .. ":" .. tostring(p15.index)] = nil
            end
        end

        local chest3 = chest2

        local function v32(p17) -- line: 195
            -- upvalues: t1 (copy), t3 (copy), chest3 (copy), ARMOR_SLOT_COUNT (copy), BASE_INVENTORY_SLOT_COUNT (copy), HOTBAR_SLOT_COUNT (copy)
            local v33 = if p17 == "chest" then t3 else t1
            local n4 = 0
            local v34 = false

            repeat
                if v34 then
                    n4 += 1
                else
                    v34 = true
                end

                local v35 = chest3

                if p17 == "inventory" then
                    v35 = BASE_INVENTORY_SLOT_COUNT
                elseif p17 == "hotbar" then
                    v35 = HOTBAR_SLOT_COUNT
                elseif p17 == "armor" then
                    v35 = ARMOR_SLOT_COUNT
                elseif p17 ~= "chest" then
                    v35 = 1
                end

                if not (n4 < v35) then
                    return nil
                end
            until v33[p17 .. ":" .. tostring(n4)] == nil

            return {
                container = p17,
                index = n4
            }
        end

        v19 = function(p18, p19) -- line: 229
            -- upvalues: t1 (copy), t3 (copy), chest3 (copy), ARMOR_SLOT_COUNT (copy), BASE_INVENTORY_SLOT_COUNT (copy), HOTBAR_SLOT_COUNT (copy)
            for _, v36 in p18 do
                local n5 = 0
                local v37 = false

                while true do
                    if v37 then
                        n5 += 1
                    else
                        v37 = true
                    end

                    local v38 = chest3

                    if v36 == "inventory" then
                        v38 = BASE_INVENTORY_SLOT_COUNT
                    elseif v36 == "hotbar" then
                        v38 = HOTBAR_SLOT_COUNT
                    elseif v36 == "armor" then
                        v38 = ARMOR_SLOT_COUNT
                    elseif v36 ~= "chest" then
                        v38 = 1
                    end

                    if n5 < v38 then
                        local t6 = {
                            container = v36,
                            index = n5
                        }
                        local v39 = (if t6.container == "chest" then t3 else t1)[t6.container .. ":" .. tostring(t6.index)]

                        if (if v39 == nil then v39 else v39.itemType) == p19 then
                            return v39
                        end

                        continue
                    end

                    break
                end
            end

            return nil
        end

        local function v40(p20) -- line: 259
            -- upvalues: t1 (copy), v32 (copy), BedwarsBows (copy), BedwarsPickaxes (copy), getItemMeta (copy), HOTBAR_SLOT_COUNT (copy)
            local v41 = getItemMeta(p20)

            if not (v41.armor
                or v41.backpack
                or v41.sword
                or v41.replaces
                or table.find(BedwarsBows, p20) ~= nil
                or table.find(BedwarsPickaxes, p20) ~= nil) then
                if v41.hotbarFillRight then
                    local v42 = HOTBAR_SLOT_COUNT - 1
                    local v43 = false

                    while true do
                        if v43 then
                            v42 -= 1
                        else
                            v43 = true
                        end

                        if v42 >= 0 then
                            if t1["hotbar:" .. tostring(v42)] == nil then
                                return {
                                    container = "hotbar",
                                    index = v42
                                }
                            end

                            continue
                        end

                        break
                    end

                    for _, v45 in { "inventory", "hotbar" } do
                        local v46 = v32(v45)

                        if v46 then
                            return v46
                        end
                    end
                else
                    for _, v47 in { "hotbar", "inventory" } do
                        local v48 = v32(v47)

                        if v48 then
                            return v48
                        end
                    end
                end
            end

            return nil
        end

        local operation = p14.operation

        if operation == "select_hotbar" then
            return p13
        end

        local slot, index, index2, v49, v50, v51

        if operation == "pickup" then
            slot = p14.slot

            if slot ~= nil then
                if slot.index >= 0 then
                    index2 = slot.index
                    index = slot.index

                    if index2 == math.floor(index) then
                        index2 = slot.index
                        index = slot.container
                        v49 = if index == "inventory" then BASE_INVENTORY_SLOT_COUNT
                            elseif index == "hotbar" then HOTBAR_SLOT_COUNT
                            elseif index == "armor" then ARMOR_SLOT_COUNT
                            elseif index == "chest" then chest2
                            else 1
                        v50 = index2 < v49 and (slot.container ~= "chest" or v23)
                    else
                        v50 = false
                    end
                else
                    v50 = false
                end
            else
                v50 = false
            end

            v51 = false
        else
            v51 = true
        end

        local index3, container, v52, slot2, container2, v53, _tostring, v54, v55

        if v51 then
            local v56

            if operation == "place" then
                slot = p14.target

                if slot ~= nil then
                    if slot.index >= 0 then
                        index2 = slot.index
                        index = slot.index

                        if index2 == math.floor(index) then
                            index2 = slot.index
                            index = slot.container
                            v49 = if index == "inventory" then BASE_INVENTORY_SLOT_COUNT
                                elseif index == "hotbar" then HOTBAR_SLOT_COUNT
                                elseif index == "armor" then ARMOR_SLOT_COUNT
                                elseif index == "chest" then chest2
                                else 1
                            v56 = index2 < v49 and (slot.container ~= "chest" or v23)
                        else
                            v56 = false
                        end
                    else
                        v56 = false
                    end
                else
                    v56 = false
                end

                v51 = false
            else
                v51 = true
            end

            if v51 then
                local v57, v58

                if operation == "quick_move" then
                    slot = p14.slot

                    if slot ~= nil then
                        if slot.index >= 0 then
                            index2 = slot.index
                            index = slot.index

                            if index2 == math.floor(index) then
                                index2 = slot.index
                                index = slot.container
                                v49 = if index == "inventory" then BASE_INVENTORY_SLOT_COUNT
                                    elseif index == "hotbar" then HOTBAR_SLOT_COUNT
                                    elseif index == "armor" then ARMOR_SLOT_COUNT
                                    elseif index == "chest" then chest2
                                    else 1
                                v57 = index2 < v49 and (slot.container ~= "chest" or v23)
                            else
                                v57 = false
                            end
                        else
                            v57 = false
                        end
                    else
                        v57 = false
                    end

                    v58 = false
                else
                    v58 = true
                end

                if v58 then
                    if operation == "swap_hotbar" then
                        slot = p14.slot

                        if slot ~= nil then
                            if slot.index >= 0 then
                                index2 = slot.index
                                index = slot.index

                                if index2 == math.floor(index) then
                                    index2 = slot.index
                                    index = slot.container
                                    v49 = if index == "inventory" then BASE_INVENTORY_SLOT_COUNT
                                        elseif index == "hotbar" then HOTBAR_SLOT_COUNT
                                        elseif index == "armor" then ARMOR_SLOT_COUNT
                                        elseif index == "chest" then chest2
                                        else 1
                                    slot2 = index2 < v49 and (slot.container ~= "chest" or v23)
                                else
                                    slot2 = false
                                end
                            else
                                slot2 = false
                            end
                        else
                            slot2 = false
                        end

                        v58 = false
                    else
                        v58 = true
                    end

                    if v58 then
                        if operation == "collect" then
                            local v59 = false
                            local v60 = false
                            local v61 = false
                            local v62 = false
                            local v63 = false
                            local v64 = false
                            local v65 = false
                            local v66 = false

                            if v23 then
                                v59 = true
                            end

                            local v67, v68

                            if v59 then
                                v68 = p14.slot

                                if v68 ~= nil then
                                    v60 = true
                                else
                                    v67 = false
                                    v61 = true
                                end
                            end

                            v59 = false

                            if v60 then
                                if v68.index >= 0 then
                                    v59 = true
                                else
                                    v67 = false
                                    v61 = true
                                end
                            end

                            v60 = false

                            if v59 then
                                index2 = v68.index

                                if index2 == math.floor(v68.index) then
                                    v60 = true
                                else
                                    v67 = false
                                    v61 = true
                                end
                            end

                            v59 = false

                            local index, index4

                            if v60 then
                                index = v68.index
                                index4 = v68.container

                                if index4 == "inventory" then
                                    v62 = true
                                else
                                    v59 = true
                                end
                            end

                            v60 = false

                            if v59 then
                                if index4 == "hotbar" then
                                    v63 = true
                                else
                                    v60 = true
                                end
                            end

                            v59 = false

                            if v60 then
                                if index4 == "armor" then
                                    v64 = true
                                else
                                    v59 = true
                                end
                            end

                            v60 = false

                            if v59 then
                                if index4 == "chest" then
                                    v65 = true
                                else
                                    v60 = true
                                end
                            end

                            v59 = false

                            local v69

                            if v60 then
                                v69 = 1
                                v59 = true
                            end

                            if v65 then
                                v69 = chest2
                                v59 = true
                            end

                            v65 = false

                            if v64 then
                                v69 = ARMOR_SLOT_COUNT
                                v59 = true
                            end

                            if v63 then
                                v69 = HOTBAR_SLOT_COUNT
                                v59 = true
                            end

                            if v62 then
                                v69 = BASE_INVENTORY_SLOT_COUNT
                                v59 = true
                            end

                            if v59 then
                                if index < v69 then
                                    v65 = true
                                else
                                    v67 = false
                                    v61 = true
                                end
                            end

                            v59 = false

                            if v65 then
                                if v68.container == "chest" then
                                    v59 = true
                                else
                                    v67 = true
                                    v61 = true
                                end
                            end

                            if v59 then
                                v67 = v23
                                v61 = true
                            end

                            v59 = false

                            if v61 then
                                if v67 then
                                    v59 = true
                                else
                                    v66 = false
                                end
                            end

                            v61 = false

                            if v59 then
                                if p14.slot.container == "armor" then
                                    v66 = false
                                else
                                    v61 = true
                                end
                            end

                            if v61 then
                                v66 = p14.slot.container ~= "backpack"
                            end

                            if not v66 then
                                return nil
                            end

                            slot2 = p14.itemType

                            local v70, armor, v71

                            if slot2 ~= nil then
                                v71 = slot2
                            else
                                local slot = p14.slot

                                armor = if slot.container == "chest" then t3 else t1
                                v70 = slot.container
                                v52 = slot.index
                                v68 = armor[v70 .. ":" .. tostring(v52)]

                                if v68 ~= nil then
                                    v68 = v68.itemType
                                end

                                if v68 ~= nil then
                                    v71 = v68
                                else
                                    local v72 = cursor

                                    if cursor ~= nil then
                                        v72 = cursor.itemType
                                    end

                                    v71 = v72
                                end
                            end

                            if not v71 then
                                return nil
                            end

                            local v73 = p14.slot.container ~= "chest"
                            local t7 = {}

                            armor = if v73 then t1 else t3

                            for _, v74 in armor do
                                index3 = if v73 then v74.container == "hotbar" or v74.container == "inventory" else v74.container == "chest"

                                if index3 and v74.itemType == v71 then
                                    table.insert(t7, v74)
                                end
                            end

                            if #t7 == 0 then
                                return p13
                            end

                            local t8 = if v73 then { "chest" } else { "hotbar", "inventory" }

                            armor = v19(t8, v71)

                            if not armor then
                                armor = if v73 then v32("chest") else v40(v71)
                            end

                            if not armor then
                                return nil
                            end

                            local v75 = if armor.container == "chest" then t3 else t1

                            v70 = armor.container
                            v52 = armor.index
                            v68 = v75[v70 .. ":" .. tostring(v52)]

                            if v68 ~= nil then
                                v68 = v68.amount
                            end

                            if v68 == nil then
                                v68 = 0
                            end

                            for _, v76 in t7 do
                                v68 += v76.amount
                                t8 = if v76.container == "chest" then t3 else t1
                                container2 = v76.container
                                t8[container2 .. ":" .. tostring(v76.index)] = nil
                            end

                            v70 = {}

                            for v77, v78 in t7[1] do
                                v70[v77] = v78
                            end

                            v70.amount = v68
                            v18(armor, v70)
                        elseif operation == "distribute" then
                            if not cursor or #p14.slots == 0 then
                                return nil
                            end

                            local t9 = {}
                            local target = {}
                            local v79

                            for _, v80 in p14.slots do
                                if v80 ~= nil then
                                    if v80.index >= 0 then
                                        v52 = v80.index
                                        container2 = v80.index

                                        if v52 == math.floor(container2) then
                                            v52 = v80.index
                                            container2 = v80.container
                                            container = if container2 == "inventory" then BASE_INVENTORY_SLOT_COUNT
                                                elseif container2 == "hotbar" then HOTBAR_SLOT_COUNT
                                                elseif container2 == "armor" then ARMOR_SLOT_COUNT
                                                elseif container2 == "chest" then chest2
                                                else 1
                                            index3 = v52 < container and (v80.container ~= "chest" or v23)
                                        else
                                            index3 = false
                                        end
                                    else
                                        index3 = false
                                    end
                                else
                                    index3 = false
                                end

                                v79 = not index3

                                if not v79 then
                                    v52 = v80.container
                                    v53 = v80.index
                                    v79 = target[v52 .. ":" .. tostring(v53)] ~= nil
                                end

                                if not v79 then
                                    index3 = v80.container
                                    _tostring = v80.index
                                    target[index3 .. ":" .. tostring(_tostring)] = true
                                    index3 = if v80.container == "chest" then t3 else t1
                                    container = v80.container
                                    v79 = index3[container .. ":" .. tostring(v80.index)]

                                    if not v79 or v79.itemType == cursor.itemType then
                                        index3 = {}

                                        for v83, v84 in cursor do
                                            index3[v83] = v84
                                        end

                                        if v79 ~= nil then
                                            v79 = v79.amount
                                        end

                                        if v79 == nil then
                                            v79 = 0
                                        end

                                        index3.amount = v79 + 1
                                        container2 = getItemMeta(index3.itemType)

                                        if v80.container == "armor" then
                                            v79 = container2.armor

                                            if v79 ~= nil then
                                                v79 = v79.slot
                                            end

                                            container2 = v79 == v80.index and index3.amount == 1
                                        else
                                            container2 = v80.container ~= "backpack" or container2.backpack ~= nil and index3.amount == 1
                                        end

                                        if container2 then
                                            table.insert(t9, v80)
                                        end
                                    end
                                end
                            end

                            if #t9 == 0 then
                                return nil
                            end

                            target = cursor.amount

                            local n6 = 0
                            local armor = false

                            while true do
                                if armor then
                                    n6 += 1
                                else
                                    armor = true
                                end

                                if not (n6 < #t9) then
                                    break
                                end

                                local v85

                                if p14.mode == "one_each" then
                                    v85 = 1
                                else
                                    v79 = target / (#t9 - n6)
                                    v85 = math.ceil(v79)
                                end

                                v79 = if t9[n6 + 1].container == "armor" or t9[n6 + 1].container == "backpack" then 1 else 1e999

                                local v86 = math.min(target, v85, v79)

                                if not (v86 <= 0) then
                                    v54 = t9[n6 + 1]
                                    v55 = if v54.container == "chest" then t3 else t1
                                    v52 = v54.container
                                    v53 = v54.index

                                    local v87 = v55[v52 .. ":" .. tostring(v53)]
                                    local v88 = t9[n6 + 1]

                                    v79 = {}

                                    for v89, v90 in cursor do
                                        v79[v89] = v90
                                    end

                                    if v87 ~= nil then
                                        v87 = v87.amount
                                    end

                                    if v87 == nil then
                                        v87 = 0
                                    end

                                    v79.amount = v87 + v86
                                    v18(v88, v79)
                                    target = subtractInventoryAmount(target, v86)
                                end
                            end

                            n6 = subtractInventoryAmount(cursor.amount, target)

                            if cursor then
                                cursor.amount = subtractInventoryAmount(cursor.amount, n6)

                                if cursor.amount <= 0 then
                                    cursor2 = nil
                                    v26 = nil
                                end
                            end
                        elseif operation == "drop" then
                            if p14.slot then
                                local target = p14.slot
                                local v91, v92

                                if target ~= nil then
                                    if target.index >= 0 then
                                        local index = target.index

                                        v92 = target.index

                                        if index == math.floor(v92) then
                                            index = target.index
                                            v92 = target.container

                                            if v92 == "inventory" then
                                                chest2 = BASE_INVENTORY_SLOT_COUNT
                                            elseif v92 == "hotbar" then
                                                chest2 = HOTBAR_SLOT_COUNT
                                            elseif v92 == "armor" then
                                                chest2 = ARMOR_SLOT_COUNT
                                            elseif v92 ~= "chest" then
                                                chest2 = 1
                                            end

                                            v91 = index < chest2 and (target.container ~= "chest" or v23)
                                        else
                                            v91 = false
                                        end
                                    else
                                        v91 = false
                                    end
                                else
                                    v91 = false
                                end

                                local t10, v93

                                if not v91 or p14.slot.container == "chest" then
                                    return nil
                                else
                                    v93 = p14.slot
                                    t10 = if v93.container == "chest" then t3 else t1
                                end

                                v92 = v93.container
                                index3 = v93.index
                                slot2 = t10[v92 .. ":" .. tostring(index3)]

                                if not slot2 then
                                    return nil
                                end

                                v93 = isDropDenied(slot2.itemType)

                                if v93 == nil then
                                    return nil
                                end

                                if v93 then
                                    return p13
                                end

                                v93 = p14.slot
                                t10 = {}

                                for v95, v96 in slot2 do
                                    t10[v95] = v96
                                end

                                t10.amount = subtractInventoryAmount(slot2.amount, if p14.mode == "one" then 1 else slot2.amount)
                                v18(v93, t10)
                            else
                                if not cursor or cursorOrigin == "chest" or isDropDenied(cursor.itemType) ~= false then
                                    return nil
                                end

                                slot2 = if p14.mode == "one" then 1 else cursor.amount

                                if cursor then
                                    cursor.amount = subtractInventoryAmount(cursor.amount, slot2)

                                    if cursor.amount <= 0 then
                                        cursor2 = nil
                                        v26 = nil
                                    end
                                end
                            end
                        elseif operation == "return_cursor" then
                            if not cursor then
                                return p13
                            end

                            local v98 = cursorOrigin == "chest"

                            if v98 and not v23 then
                                return nil
                            end

                            local v99 = {
                                container = cursor.container,
                                index = cursor.index
                            }
                            local index2, v100, v101

                            if v99 ~= nil then
                                if v99.index >= 0 then
                                    index = v99.index
                                    v54 = v99.index

                                    if index == math.floor(v54) then
                                        index2 = v99.index
                                        v54 = v99.container
                                        v100 = if v54 == "inventory" then BASE_INVENTORY_SLOT_COUNT
                                            elseif v54 == "hotbar" then HOTBAR_SLOT_COUNT
                                            elseif v54 == "armor" then ARMOR_SLOT_COUNT
                                            elseif v54 == "chest" then chest2
                                            else 1
                                        v101 = index2 < v100 and (v99.container ~= "chest" or v23)
                                    else
                                        v101 = false
                                    end
                                else
                                    v101 = false
                                end
                            else
                                v101 = false
                            end

                            if v101 then
                                local v102 = if v99.container == "chest" then t3 else t1

                                v100 = v99.container
                                v52 = v99.index
                                v100 = v102[v100 .. ":" .. tostring(v52)]
                            else
                                v100 = nil
                            end

                            local index3, v103, v104

                            if v99 ~= nil then
                                if v99.index >= 0 then
                                    index2 = v99.index
                                    v54 = v99.index

                                    if index2 == math.floor(v54) then
                                        index3 = v99.index
                                        v54 = v99.container
                                        v103 = if v54 == "inventory" then BASE_INVENTORY_SLOT_COUNT
                                            elseif v54 == "hotbar" then HOTBAR_SLOT_COUNT
                                            elseif v54 == "armor" then ARMOR_SLOT_COUNT
                                            elseif v54 == "chest" then chest2
                                            else 1
                                        v104 = index3 < v103 and (v99.container ~= "chest" or v23)
                                    else
                                        v104 = false
                                    end
                                else
                                    v104 = false
                                end
                            else
                                v104 = false
                            end

                            local armor = v104 and v99.container == "chest" == v98 and (not v100 or v100.itemType == cursor.itemType)

                            if armor then
                                local t11 = {}

                                for v105, v106 in cursor do
                                    t11[v105] = v106
                                end

                                if v100 ~= nil then
                                    v100 = v100.amount
                                end

                                if v100 == nil then
                                    v100 = 0
                                end

                                t11.amount = v100 + cursor.amount
                                v54 = getItemMeta(t11.itemType)

                                if v99.container == "armor" then
                                    local armor2 = v54.armor

                                    if armor2 ~= nil then
                                        armor2 = armor2.slot
                                    end

                                    armor = armor2 == v99.index and t11.amount == 1
                                else
                                    armor = v99.container ~= "backpack" or v54.backpack ~= nil and t11.amount == 1
                                end
                            end

                            local v107, v108

                            if armor then
                                v108 = v99
                            else
                                if v98 then
                                    v107 = { "chest" }
                                else
                                    v107 = { "hotbar", "inventory" }
                                end

                                index3 = v19(v107, cursor.itemType)

                                if index3 then
                                    v108 = index3
                                else
                                    local t12 = if v98 then { "chest" } else { "inventory", "hotbar" }
                                    local v109 = false

                                    for _, v110 in t12 do
                                        container = v32(v110)

                                        if container then
                                            v108 = container
                                            v109 = true
                                            break
                                        end
                                    end

                                    if not v109 then
                                        v108 = nil
                                    end
                                end
                            end

                            if not v108 then
                                return nil
                            end

                            local t13 = {}

                            for v111, v112 in cursor do
                                t13[v111] = v112
                            end

                            slot2 = if v108.container == "chest" then t3 else t1
                            v107 = v108.container
                            v52 = v108.index
                            v99 = slot2[v107 .. ":" .. tostring(v52)]

                            if v99 ~= nil then
                                v99 = v99.amount
                            end

                            if v99 == nil then
                                v99 = 0
                            end

                            t13.amount = v99 + cursor.amount
                            v18(v108, t13)
                            v107 = cursor.amount
                            cursor.amount = subtractInventoryAmount(cursor.amount, v107)

                            if cursor.amount <= 0 then
                                cursor2 = nil
                                v26 = nil
                            end
                        end
                    else
                        local v113 = false
                        local v114 = false
                        local v115 = false
                        local v116 = false
                        local v117 = false
                        local v118 = false
                        local v119 = false
                        local v120 = false

                        if slot2 then
                            v113 = true
                        end

                        if v113 then
                            if p14.target.container == "hotbar" then
                                v114 = true
                            else
                                v120 = false
                            end
                        end

                        v113 = false

                        local target, v121

                        if v114 then
                            target = p14.target

                            if target ~= nil then
                                v113 = true
                            else
                                v121 = false
                                v115 = true
                            end
                        end

                        v114 = false

                        if v113 then
                            if target.index >= 0 then
                                v114 = true
                            else
                                v121 = false
                                v115 = true
                            end
                        end

                        v113 = false

                        if v114 then
                            index2 = target.index

                            if index2 == math.floor(target.index) then
                                v113 = true
                            else
                                v121 = false
                                v115 = true
                            end
                        end

                        v114 = false

                        local v122, v123

                        if v113 then
                            v122 = target.index
                            v123 = target.container

                            if v123 == "inventory" then
                                v116 = true
                            else
                                v114 = true
                            end
                        end

                        v113 = false

                        if v114 then
                            if v123 == "hotbar" then
                                v117 = true
                            else
                                v113 = true
                            end
                        end

                        v114 = false

                        if v113 then
                            if v123 == "armor" then
                                v118 = true
                            else
                                v114 = true
                            end
                        end

                        v113 = false

                        if v114 then
                            if v123 == "chest" then
                                v119 = true
                            else
                                v113 = true
                            end
                        end

                        v114 = false

                        local armor

                        if v113 then
                            armor = 1
                            v114 = true
                        end

                        if v119 then
                            armor = chest2
                            v114 = true
                        end

                        v119 = false

                        if v118 then
                            armor = ARMOR_SLOT_COUNT
                            v114 = true
                        end

                        if v117 then
                            armor = HOTBAR_SLOT_COUNT
                            v114 = true
                        end

                        if v116 then
                            armor = BASE_INVENTORY_SLOT_COUNT
                            v114 = true
                        end

                        if v114 then
                            if v122 < armor then
                                v119 = true
                            else
                                v121 = false
                                v115 = true
                            end
                        end

                        v114 = false

                        if v119 then
                            if target.container == "chest" then
                                v114 = true
                            else
                                v121 = true
                                v115 = true
                            end
                        end

                        if v114 then
                            v121 = v23
                            v115 = true
                        end

                        if v115 then
                            v120 = not not v121
                        end

                        if not v120 then
                            return nil
                        end

                        target = p14.slot
                        v122 = p14.target

                        if target.container == v122.container and target.index == v122.index then
                            return p13
                        end

                        local v124 = p14.slot
                        local v125 = if v124.container == "chest" then t3 else t1

                        v123 = v124.container
                        index3 = v124.index
                        slot2 = v125[v123 .. ":" .. tostring(index3)]
                        v125 = p14.target
                        armor = if v125.container == "chest" then t3 else t1

                        local v126 = v125.container

                        v52 = v125.index
                        v124 = armor[v126 .. ":" .. tostring(v52)]

                        if slot2 then
                            armor = p14.target
                            v123 = getItemMeta(slot2.itemType)

                            local v127

                            if armor.container == "armor" then
                                v126 = v123.armor

                                if v126 ~= nil then
                                    v126 = v126.slot
                                end

                                v127 = v126 == armor.index and slot2.amount == 1
                            else
                                v127 = armor.container ~= "backpack" or v123.backpack ~= nil and slot2.amount == 1
                            end

                            if not v127 then
                                return nil
                            end
                        end

                        if v124 then
                            armor = p14.slot
                            v123 = getItemMeta(v124.itemType)

                            if armor.container == "armor" then
                                v126 = v123.armor

                                if v126 ~= nil then
                                    v126 = v126.slot
                                end

                                v54 = v126 == armor.index and v124.amount == 1
                            else
                                v54 = armor.container ~= "backpack" or v123.backpack ~= nil and v124.amount == 1
                            end

                            if not v54 then
                                return nil
                            end
                        end

                        v18(p14.slot, v124)
                        v18(p14.target, slot2)
                    end
                else
                    if not v57 then
                        return nil
                    end

                    slot2 = p14.slot

                    local v128 = if slot2.container == "chest" then t3 else t1
                    local index = slot2.container

                    index3 = slot2.index

                    local v129 = v128[index .. ":" .. tostring(index3)]

                    if not v129 then
                        return nil
                    end

                    local v130 = v23 and slot2.container ~= "chest" and slot2.container ~= "armor" and slot2.container ~= "backpack"
                    local v131 = getItemMeta(v129.itemType)
                    local t14, v132, v133

                    if v130 or slot2.container == "armor" or slot2.container == "backpack" then
                        v133 = false
                    else
                        if v131.armor then
                            t14 = {
                                container = "armor",
                                index = v131.armor.slot
                            }

                            local itemType = v129.itemType

                            v52 = if t14.container == "chest" then t3 else t1
                            container2 = t14.container

                            if not isArmorUpgrade(itemType, v52[container2 .. ":" .. tostring(t14.index)]) then
                                t14 = nil
                            end
                        elseif v131.backpack then
                            v132 = {
                                container = "backpack",
                                index = 0
                            }

                            local v134 = if v132.container == "chest" then t3 else t1

                            v52 = v132.container
                            v53 = v132.index

                            if not v134[v52 .. ":" .. tostring(v53)] then
                                t14 = {
                                    container = "backpack",
                                    index = 0
                                }
                            end
                        end

                        v133 = not not t14
                    end

                    if v133 then
                        if slot2.container == "chest" then
                            return nil
                        end

                        v55 = if t14.container == "chest" then t3 else t1
                        v52 = t14.container
                        v53 = t14.index

                        local armor = v55[v52 .. ":" .. tostring(v53)]

                        if armor then
                            local v135 = false

                            for _, v136 in { "inventory", "hotbar" } do
                                v53 = v32(v136)

                                if v53 then
                                    v54 = v53
                                    v135 = true
                                    break
                                end
                            end

                            if not v135 then
                                v54 = nil
                            end

                            if not v54 then
                                return nil
                            end

                            v18(v54, armor)
                        end

                        v54 = {}

                        for v137, v138 in v129 do
                            v54[v137] = v138
                        end

                        v54.amount = 1
                        v18(t14, v54)
                        v54 = {}

                        for v139, v140 in v129 do
                            v54[v139] = v140
                        end

                        v54.amount = subtractInventoryAmount(v129.amount, 1)
                        v18(slot2, v54)
                    else
                        v131 = if v130 then "chest"
                            elseif slot2.container == "chest" then "hotbar"
                            elseif slot2.container == "hotbar" or slot2.container == "armor" or slot2.container == "backpack" then "inventory"
                            else "hotbar"

                        if slot2.container ~= "chest" or v131 ~= "hotbar" then
                            t14 = { v131 }
                        else
                            t14 = { "hotbar", "inventory" }
                        end

                        index = v19(t14, v129.itemType)

                        local v141, v142

                        if index then
                            v141 = index
                        elseif v131 == "chest" then
                            v141 = v32("chest")
                        elseif slot2.container == "chest" then
                            v141 = v40(v129.itemType)
                        elseif v131 == "hotbar" then
                            local v143 = false

                            for _, v144 in { "hotbar", "inventory" } do
                                container = v32(v144)

                                if container then
                                    v141 = container
                                    v143 = true
                                    break
                                end
                            end

                            if not v143 then
                                v141 = nil
                            end
                        else
                            if slot2.container == "hotbar" then
                                v142 = { "inventory" }
                            else
                                v142 = { "inventory", "hotbar" }
                            end

                            local v145 = false

                            for _, v146 in v142 do
                                container = v32(v146)

                                if container then
                                    v141 = container
                                    v145 = true
                                    break
                                end
                            end

                            if not v145 then
                                v141 = nil
                            end
                        end

                        local v147 = false

                        if v141 then
                            v142 = v141.container == slot2.container and v141.index == slot2.index
                            v147 = not v142
                        end

                        if not v147 then
                            return nil
                        end

                        t14 = if v141.container == "chest" then t3 else t1
                        v55 = v141.container
                        container2 = v141.index
                        v131 = t14[v55 .. ":" .. tostring(container2)]

                        local t15 = {}

                        for v148, v149 in v129 do
                            t15[v148] = v149
                        end

                        if v131 ~= nil then
                            v131 = v131.amount
                        end

                        if v131 == nil then
                            v131 = 0
                        end

                        t15.amount = v131 + v129.amount
                        index3 = getItemMeta(t15.itemType)

                        if v141.container == "armor" then
                            local armor = index3.armor

                            if armor ~= nil then
                                armor = armor.slot
                            end

                            v132 = armor == v141.index and t15.amount == 1
                        else
                            v132 = v141.container ~= "backpack" or index3.backpack ~= nil and t15.amount == 1
                        end

                        if not v132 then
                            return nil
                        end

                        v54 = if slot2.container == "chest" then t3 else t1
                        index3 = slot2.container
                        _tostring = slot2.index
                        v54[index3 .. ":" .. tostring(_tostring)] = nil
                        v18(v141, t15)
                    end
                end
            else
                if not (v56 and cursor) then
                    return nil
                end

                local v150 = p14.target
                local v151 = if v150.container == "chest" then t3 else t1
                local container2, index = v150.container, v150.index

                slot2 = v151[container2 .. ":" .. tostring(index)]
                v150 = p14.target.container == "armor" or p14.target.container == "backpack"

                if v150 and cursorOrigin == "chest" then
                    return nil
                end

                local armor = cursor

                if v150 then
                    armor = {}

                    for v152, v153 in cursor do
                        armor[v152] = v153
                    end

                    armor.amount = 1
                end

                if not slot2 or slot2.itemType == cursor.itemType then
                    local index2 = if p14.mode == "one" then 1 else armor.amount
                    local t17 = {}

                    for v181, v182 in cursor do
                        t17[v181] = v182
                    end

                    if slot2 ~= nil then
                        slot2 = slot2.amount
                    end

                    if slot2 == nil then
                        slot2 = 0
                    end

                    t17.amount = slot2 + index2
                    v52 = p14.target
                    container = getItemMeta(t17.itemType)

                    if v52.container == "armor" then
                        v54 = container.armor

                        if v54 ~= nil then
                            v54 = v54.slot
                        end

                        index3 = v54 == v52.index and t17.amount == 1
                    else
                        index3 = v52.container ~= "backpack" or container.backpack ~= nil and t17.amount == 1
                    end

                    if not index3 then
                        return nil
                    end

                    v18(p14.target, t17)

                    if cursor then
                        cursor.amount = subtractInventoryAmount(cursor.amount, index2)

                        if cursor.amount <= 0 then
                            cursor2 = nil
                            v26 = nil
                        end
                    end
                else
                    local v155 = false
                    local v156 = false
                    local v157 = false
                    local v158 = false
                    local v159 = false
                    local v160 = false

                    if p14.mode == "one" then
                    else
                        v155 = true
                    end

                    local v161, armor2

                    if v155 then
                        armor2 = p14.target
                        v161 = getItemMeta(armor.itemType)

                        if armor2.container == "armor" then
                            v157 = true
                        else
                            v156 = true
                        end
                    end

                    v155 = false

                    if v156 then
                        if armor2.container == "backpack" then
                            v158 = true
                        else
                            v155 = true
                        end
                    end

                    v156 = false

                    local v162

                    if v155 then
                        v162 = true
                        v156 = true
                    end

                    v155 = false

                    if v158 then
                        if v161.backpack ~= nil then
                            v155 = true
                        else
                            v162 = false
                            v156 = true
                        end
                    end

                    v158 = false

                    if v155 then
                        if armor.amount == 1 then
                            v159 = true
                        else
                            v158 = true
                        end
                    end

                    v155 = false

                    if v158 then
                        v162 = false
                        v156 = true
                    end

                    v158 = false

                    if v159 then
                        v162 = true
                        v156 = true
                    end

                    v159 = false

                    local armor3, v163

                    if v157 then
                        armor3 = v161.armor

                        if armor3 ~= nil then
                            v159 = true
                        else
                            v163 = armor3
                            v158 = true
                        end
                    end

                    v157 = false

                    if v159 then
                        v163 = armor3.slot
                        v158 = true
                    end

                    v159 = false

                    if v158 then
                        if v163 == armor2.index then
                            v157 = true
                        else
                            v159 = true
                        end
                    end

                    v158 = false

                    if v159 then
                        v55 = false
                        v158 = true
                    end

                    v159 = false

                    if v157 then
                        v55 = true
                        v158 = true
                    end

                    v157 = false

                    local v164

                    if v158 then
                        if v55 then
                            v157 = true
                        else
                            v164 = v55
                            v159 = true
                        end
                    end

                    v158 = false

                    if v157 then
                        if armor.amount == 1 then
                            v155 = true
                        else
                            v158 = true
                        end
                    end

                    if v158 then
                        v164 = false
                        v159 = true
                    end

                    if v155 then
                        v164 = true
                        v159 = true
                    end

                    if v159 then
                        v162 = v164
                        v156 = true
                    end

                    if v156 then
                        v160 = not not v162
                    end

                    if not v160 then
                        return nil
                    end

                    v162 = cursorOrigin == "chest" and not v150

                    local v165 = false
                    local v166 = false
                    local v167 = false
                    local v168 = false
                    local v169 = false
                    local v170 = false
                    local v171 = false
                    local v172 = false

                    if cursor.container == "chest" == v162 then
                        v165 = true
                    end

                    local cursor3

                    if v165 then
                        cursor3 = cursor

                        if cursor ~= nil then
                            v166 = true
                        else
                            v54 = false
                            v167 = true
                        end
                    end

                    v165 = false

                    if v166 then
                        if cursor3.index >= 0 then
                            v165 = true
                        else
                            v54 = false
                            v167 = true
                        end
                    end

                    v166 = false

                    if v165 then
                        index = cursor3.index

                        if index == math.floor(cursor3.index) then
                            v166 = true
                        else
                            v54 = false
                            v167 = true
                        end
                    end

                    v165 = false

                    if v166 then
                        index3 = cursor3.index
                        container = cursor3.container

                        if container == "inventory" then
                            v168 = true
                        else
                            v165 = true
                        end
                    end

                    v166 = false

                    if v165 then
                        if container == "hotbar" then
                            v169 = true
                        else
                            v166 = true
                        end
                    end

                    v165 = false

                    if v166 then
                        if container == "armor" then
                            v170 = true
                        else
                            v165 = true
                        end
                    end

                    v166 = false

                    if v165 then
                        if container == "chest" then
                            v171 = true
                        else
                            v166 = true
                        end
                    end

                    v165 = false

                    if v166 then
                        v52 = 1
                        v165 = true
                    end

                    v166 = false

                    if v171 then
                        v52 = chest2
                        v165 = true
                    end

                    v171 = false

                    if v170 then
                        v52 = ARMOR_SLOT_COUNT
                        v165 = true
                    end

                    v170 = false

                    if v169 then
                        v52 = HOTBAR_SLOT_COUNT
                        v165 = true
                    end

                    if v168 then
                        v52 = BASE_INVENTORY_SLOT_COUNT
                        v165 = true
                    end

                    if v165 then
                        if index3 < v52 then
                            v171 = true
                        else
                            v54 = false
                            v167 = true
                        end
                    end

                    v165 = false

                    if v171 then
                        if cursor3.container == "chest" then
                            v165 = true
                        else
                            v54 = true
                            v167 = true
                        end
                    end

                    v171 = false

                    if v165 then
                        v54 = v23
                        v167 = true
                    end

                    v165 = false

                    if v167 then
                        if v54 then
                            v165 = true
                        else
                            v172 = false
                        end
                    end

                    v167 = false

                    local cursor4

                    if v165 then
                        cursor4 = cursor

                        if cursor.container == "chest" then
                            v171 = true
                        else
                            v167 = true
                        end
                    end

                    v165 = false

                    local t16

                    if v167 then
                        t16 = t1
                        v165 = true
                    end

                    v167 = false

                    if v171 then
                        t16 = t3
                        v165 = true
                    end

                    v171 = false

                    if v165 then
                        container = cursor4.container

                        if t16[container .. ":" .. tostring(cursor4.index)] then
                            v172 = false
                        else
                            v171 = true
                        end
                    end

                    v165 = false

                    local cursor5, v173

                    if v171 then
                        cursor5 = cursor
                        v173 = getItemMeta(slot2.itemType)

                        if cursor.container == "armor" then
                            v167 = true
                        else
                            v165 = true
                        end
                    end

                    v171 = false

                    if v165 then
                        if cursor5.container == "backpack" then
                            v166 = true
                        else
                            v171 = true
                        end
                    end

                    v165 = false

                    local v174

                    if v171 then
                        v174 = true
                        v165 = true
                    end

                    v171 = false

                    if v166 then
                        if v173.backpack ~= nil then
                            v171 = true
                        else
                            v174 = false
                            v165 = true
                        end
                    end

                    v166 = false

                    if v171 then
                        if slot2.amount == 1 then
                            v170 = true
                        else
                            v166 = true
                        end
                    end

                    v171 = false

                    if v166 then
                        v174 = false
                        v165 = true
                    end

                    v166 = false

                    if v170 then
                        v174 = true
                        v165 = true
                    end

                    v170 = false

                    local armor4, v175

                    if v167 then
                        armor4 = v173.armor

                        if armor4 ~= nil then
                            v170 = true
                        else
                            v175 = armor4
                            v166 = true
                        end
                    end

                    v167 = false

                    if v170 then
                        v175 = armor4.slot
                        v166 = true
                    end

                    v170 = false

                    if v166 then
                        if v175 == cursor5.index then
                            v167 = true
                        else
                            v170 = true
                        end
                    end

                    v166 = false

                    local v176

                    if v170 then
                        v176 = false
                        v166 = true
                    end

                    v170 = false

                    if v167 then
                        v176 = true
                        v166 = true
                    end

                    v167 = false

                    local v177

                    if v166 then
                        if v176 then
                            v167 = true
                        else
                            v177 = v176
                            v170 = true
                        end
                    end

                    v166 = false

                    if v167 then
                        if slot2.amount == 1 then
                            v171 = true
                        else
                            v166 = true
                        end
                    end

                    if v166 then
                        v177 = false
                        v170 = true
                    end

                    if v171 then
                        v177 = true
                        v170 = true
                    end

                    if v170 then
                        v174 = v177
                        v165 = true
                    end

                    if v165 then
                        v172 = not not v174
                    end

                    local v178

                    if v172 then
                        v178 = {
                            container = cursor.container,
                            index = cursor.index
                        }
                    else
                        if v162 then
                            v54 = { "chest" }
                        else
                            v54 = { "inventory", "hotbar" }
                        end

                        local v179 = false

                        for _, v180 in v54 do
                            _tostring = v32(v180)

                            if _tostring then
                                v178 = _tostring
                                v179 = true
                                break
                            end
                        end

                        if not v179 then
                            v178 = nil
                        end
                    end

                    if not v178 then
                        return nil
                    end

                    v18(v178, slot2)
                    v18(p14.target, armor)
                    v54 = armor.amount

                    if cursor then
                        cursor.amount = subtractInventoryAmount(cursor.amount, v54)

                        if cursor.amount <= 0 then
                            cursor2 = nil
                            v26 = nil
                        end
                    end
                end
            end
        else
            local v183, target

            if not v50 or cursor then
                return nil
            else
                target = p14.slot
                v183 = if target.container == "chest" then t3 else t1
            end

            local container = target.container

            index3 = target.index
            slot2 = v183[container .. ":" .. tostring(index3)]

            if not slot2 then
                return nil
            end

            local v185

            if p14.mode == "half" then
                v183 = slot2.amount / 2
                v185 = math.ceil(v183)
            else
                v185 = slot2.amount
            end

            cursor = {}

            for v186, v187 in slot2 do
                cursor[v186] = v187
            end

            cursor.amount = v185
            cursor2 = cursor
            v26 = if p14.slot.container == "chest" then "chest" else "player"
            v183 = p14.slot

            local t18 = {}

            for v188, v189 in slot2 do
                t18[v188] = v189
            end

            t18.amount = subtractInventoryAmount(slot2.amount, v185)
            v18(v183, t18)
        end

        local t19 = {}

        for v190, v191 in p13.player do
            t19[v190] = v191
        end

        local t20 = {}

        v40 = #t20

        for v192, v193 in t1 do
            v40 += 1
            t20[v40] = { v192, v193 }
        end

        v40 = function(p21) -- line: 759
            return p21[2]
        end

        slot2 = table.create(#t20)

        for v194, v195 in t20 do
            v54 = v194 - 1
            slot2[v194] = v195[2]
        end

        t19.slots = slot2
        t19.cursor = cursor2
        t19.cursorOrigin = v26

        if not p13.chest then
            return {
                player = t19
            }
        end

        local t21 = {}

        for v196, v197 in p13.chest do
            t21[v196] = v197
        end

        local t22 = {}

        v19 = #t22

        for v198, v199 in t3 do
            v19 += 1
            t22[v19] = { v198, v199 }
        end

        v19 = function(p22) -- line: 789
            return p22[2]
        end

        slot2 = table.create(#t22)

        for v200, v201 in t22 do
            v54 = v200 - 1
            slot2[v200] = v201[2]
        end

        t21.slots = slot2

        local slots = p13.chest.slots

        slot2 = nil

        for v202, v203 in t21.slots do
            v55 = v202 - 1
            v54 = getItemMeta(v203.itemType).sharingDisabled

            if v54 then
                index3 = t21.slots
                v52 = v203.itemType
                v55 = 0

                for _, v204 in index3 do
                    if v204.itemType == v52 then
                        v55 += v204.amount
                    end
                end

                v52 = v203.itemType
                index3 = 0

                for _, v205 in slots do
                    if v205.itemType == v52 then
                        index3 += v205.amount
                    end
                end

                v54 = index3 < v55
            end

            if v54 == true then
                slot2 = v203
                break
            end

            slot2 = nil
        end

        if slot2 then
            return if not getItemMeta(slot2.itemType).enablePersonalChest and t21.chestFolder:GetAttribute("Smelter") == nil then p13 else nil
        end

        slot2 = function(p23, p24) -- line: 825
            local n7 = 0

            for _, v206 in p23.slots do
                if v206.itemType == p24 then
                    n7 += v206.amount
                end
            end

            local v207 = p23.cursorOrigin == "player"

            if v207 then
                local cursor = p23.cursor

                if cursor ~= nil then
                    cursor = cursor.itemType
                end

                v207 = cursor == p24
            end

            return n7 + (if v207 then p23.cursor.amount else 0)
        end

        v18 = false

        for v208, v209 in t19.slots do
            v55 = v208 - 1

            if getItemMeta(v209.itemType).maxStackSize ~= nil then
                index3 = v209.itemType
                v52 = 0

                for _, v210 in t19.slots do
                    if v210.itemType == index3 then
                        v52 += v210.amount
                    end
                end

                container = t19.cursorOrigin == "player"

                if container then
                    container2 = t19.cursor

                    if container2 ~= nil then
                        container2 = container2.itemType
                    end

                    container = container2 == index3
                end

                container2 = if container then t19.cursor.amount else 0
                v55 = v52 + container2
                v52 = p13.player
                container = v209.itemType
                container2 = 0

                for _, v211 in v52.slots do
                    if v211.itemType == container then
                        container2 += v211.amount
                    end
                end

                _tostring = v52.cursorOrigin == "player"

                if _tostring then
                    v53 = v52.cursor

                    if v53 ~= nil then
                        v53 = v53.itemType
                    end

                    _tostring = v53 == container
                end

                v53 = if _tostring then v52.cursor.amount else 0
                v54 = container2 + v53 < v55
            else
                v54 = false
            end

            if v54 then
                v18 = true
                break
            end

            v18 = false
        end

        return if not v18 then {
            player = t19,
            chest = t21
        } else nil
    end
}
