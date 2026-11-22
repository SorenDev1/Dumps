-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local BedWarsArmor = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedWarsArmor
local BedwarsBows = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-bows").BedwarsBows
local BedwarsMelees = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-melees").BedwarsMelees
local BedwarsPickaxes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-pickaxes").BedwarsPickaxes
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local inventorySlotToItem = RuntimeLib.import(script, script.Parent.Parent, "inventory-slot-to-item").inventorySlotToItem

local function v1() -- line: 20
    return {
        item = nil
    }
end

local v2 = if Players.LocalPlayer then InventoryUtil.getInventory(Players.LocalPlayer) else {
    hand = nil,
    backpack = nil,
    items = {},
    armor = { "empty", "empty", "empty" }
}
local t1 = {
    taxState = 0,
    observedPlayer = Players.LocalPlayer,
    observedInventory = {
        hotbarSlot = 0,
        hotbar = {
            {
                item = nil
            },
            {
                item = nil
            },
            {
                item = nil
            },
            {
                item = nil
            },
            {
                item = nil
            },
            {
                item = nil
            },
            {
                item = nil
            },
            {
                item = nil
            },
            {
                item = nil
            }
        },
        inventory = v2,
        observedChest = {
            items = {}
        }
    }
}

local function makeEmptyChest() -- line: 55
    local t2 = {}
    local n1 = 0
    local v3 = false

    while true do
        if v3 then
            n1 += 1
        else
            v3 = true
        end

        if n1 < 20 then
            table.insert(t2, "empty")
            continue
        end

        break
    end

    return t2
end

local ServerTimeNow = Workspace:GetServerTimeNow()

local function playArmorEquipSound() -- line: 75
    -- upvalues: RandomUtil (copy), AudioManager (copy), Workspace (copy), GameSound (copy), ServerTimeNow (copy)
    if Workspace:GetServerTimeNow() - ServerTimeNow > 0.3 then
        task.spawn(function() -- line: 77
            -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP))
        end)
    end
end

local function sameInventoryItem(p1, p2) -- line: 82
    local v4 = p1 == p2

    if v4 then
        return v4
    end

    local v5 = (if p1 == nil then p1 else p1.tool) == (if p2 == nil then p2 else p2.tool)

    if not v5 then
        return v5
    end

    local v6 = (if p1 == nil then p1 else p1.itemType) == (if p2 == nil then p2 else p2.itemType)

    if not v6 then
        return v6
    end

    local v7 = (if p1 == nil then p1 else p1.amount) == (if p2 == nil then p2 else p2.amount)

    if not v7 then
        return v7
    end

    local v8 = (if p1 == nil then p1 else p1.itemSkin) == (if p2 == nil then p2 else p2.itemSkin)

    if not v8 then
        return v8
    end

    return (if p1 == nil then p1 else p1.addedToBackpackTime) == (if p2 == nil then p2 else p2.addedToBackpackTime)
end

local function projectSlotSnapshot(p3, p4) -- line: 142
    -- upvalues: Players (copy), ClientSyncEvents (copy), inventorySlotToItem (copy), sameInventoryItem (copy)
    if p3.slotSnapshot and p4.player.revision < p3.slotSnapshot.player.revision then
        return p3
    end

    if p3.observedPlayer == Players.LocalPlayer then
        local inventory = p3.observedInventory.inventory

        local function v9(p5, p6) -- line: 159
            -- upvalues: p4 (copy)
            for v10, v11 in p4.player.slots do
                local _ = v10 - 1

                if (v11.container == p5 and v11.index == p6) == true then
                    return v11
                end
            end

            return nil
        end

        local hotbar = p3.observedInventory.hotbar
        local v12 = table.create(#hotbar)

        for v13, v14 in hotbar do
            local v15 = v9("hotbar", v13 - 1)
            local item = v14.item
            local v16 = inventorySlotToItem(v15, inventory.items, item)

            if not sameInventoryItem(v16, item) then
                item = v16
            end

            if item == v14.item then
                v12[v13] = v14
            else
                v12[v13] = {
                    item = item
                }
            end
        end

        local v17 = true

        for v18, v19 in v12 do
            local v20 = v18 - 1

            if v19 ~= p3.observedInventory.hotbar[v20 + 1] then
                v17 = false
                break
            end
        end

        if v17 then
            v12 = p3.observedInventory.hotbar
        end

        local armor = inventory.armor
        local v21 = table.create(#armor)

        for v22, v23 in armor do
            local v24 = v9("armor", v22 - 1)
            local v25 = if v23 == "empty" then nil else v23
            local v26 = inventorySlotToItem(v24, inventory.items, v25)

            if not sameInventoryItem(v26, v25) then
                v25 = v26
            end

            v21[v22] = v25 or "empty"
        end

        local v27 = true

        for v28, v29 in v21 do
            local v30 = v28 - 1

            if v29 ~= inventory.armor[v30 + 1] then
                v27 = false
                break
            end
        end

        if v27 then
            v21 = inventory.armor
        end

        local v31 = v9("backpack", 0)
        local backpack = inventory.backpack
        local v32 = inventorySlotToItem(v31, inventory.items, backpack)

        if not sameInventoryItem(v32, backpack) then
            backpack = v32
        end

        local v33 = v12[p3.observedInventory.hotbarSlot + 1]

        if v33 ~= nil then
            v33 = v33.item
        end

        local handSuppressed = p3.handSuppressed

        if handSuppressed ~= nil then
            handSuppressed = handSuppressed.character
        end

        local handSuppressed2 = if handSuppressed == Players.LocalPlayer.Character then p3.handSuppressed else nil

        if handSuppressed2 then
            v33 = nil
        end

        local v34 = false
        local v35 = false
        local v36 = false
        local v37 = false
        local v38 = false

        if sameInventoryItem(v33, inventory.hand) then
            v38 = true
        else
            v34 = true
        end

        local v39

        if v34 then
            if v33 then
                v35 = true
            else
                v39 = v33
                v38 = false
            end
        end

        v34 = false

        local tool, hand, v40

        if v35 then
            tool = v33.tool
            hand = inventory.hand

            if hand ~= nil then
                v34 = true
            else
                v40 = hand
                v36 = true
            end
        end

        v35 = false

        if v34 then
            v40 = hand.tool
            v36 = true
        end

        v34 = false

        if v36 then
            if tool == v40 then
                v35 = true
            else
                v34 = true
            end
        end

        v36 = false

        local v41

        if v34 then
            v41 = true
            v36 = true
        end

        v34 = false

        if v35 then
            v41 = false
            v36 = true
        end

        v35 = false

        local v42

        if v36 then
            if v41 then
                v42 = v41
                v34 = true
            else
                v35 = true
            end
        end

        v36 = false

        local itemType, hand2, v43

        if v35 then
            itemType = v33.itemType
            hand2 = inventory.hand

            if hand2 ~= nil then
                v36 = true
            else
                v43 = hand2
                v37 = true
            end
        end

        v35 = false

        if v36 then
            v43 = hand2.itemType
            v37 = true
        end

        v36 = false

        if v37 then
            if itemType == v43 then
                v35 = true
            else
                v36 = true
            end
        end

        v37 = false

        local v44

        if v36 then
            v44 = true
            v37 = true
        end

        v36 = false

        if v35 then
            v44 = false
            v37 = true
        end

        v35 = false

        if v37 then
            if v44 then
                v42 = v44
                v34 = true
            else
                v35 = true
            end
        end

        v37 = false

        local itemSkin, hand3, v45

        if v35 then
            itemSkin = v33.itemSkin
            hand3 = inventory.hand

            if hand3 ~= nil then
                v37 = true
            else
                v45 = hand3
                v36 = true
            end
        end

        v35 = false

        if v37 then
            v45 = hand3.itemSkin
            v36 = true
        end

        v37 = false

        if v36 then
            if itemSkin == v45 then
                v35 = true
            else
                v37 = true
            end
        end

        if v37 then
            v42 = true
            v34 = true
        end

        if v35 then
            v42 = false
            v34 = true
        end

        v35 = false

        if v34 then
            if v42 then
                v35 = true
            else
                v39 = v42
                v38 = false
            end
        end

        if v35 then
            v39 = ClientSyncEvents.NewHandItem:fire():isCancelled()
            v38 = false
        end

        if v38 then
            v33 = inventory.hand
        elseif v39 then
            v33 = nil
        end

        local v46

        if v21 == inventory.armor and backpack == inventory.backpack and v33 == inventory.hand then
            v46 = inventory
        else
            v46 = {}

            for v47, v48 in inventory do
                v46[v47] = v48
            end

            v46.armor = v21
            v46.backpack = backpack
            v46.hand = v33
        end

        local v49

        if v12 ~= p3.observedInventory.hotbar or v46 ~= inventory then
            v49 = {}

            for v50, v51 in p3.observedInventory do
                v49[v50] = v51
            end

            v49.hotbar = v12
            v49.inventory = v46
        else
            v49 = p3.observedInventory
        end

        local t3 = {}

        for v52, v53 in p3 do
            t3[v52] = v53
        end

        t3.slotSnapshot = p4
        t3.handSuppressed = handSuppressed2
        t3.observedInventory = v49

        return t3
    end

    local t4 = {}

    for v54, v55 in p3 do
        t4[v54] = v55
    end

    t4.slotSnapshot = p4

    return t4
end

return {
    InventoryReducer = function(p7, p8) -- InventoryReducer | line: 313
        -- upvalues: RandomUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), BedWarsArmor (copy), BedwarsBows (copy), BedwarsMelees (copy), BedwarsPickaxes (copy), BedwarsShop (copy), getItemMeta (copy), ItemType (copy), GameSound (copy), t1 (copy), makeEmptyChest (copy), ServerTimeNow (copy), projectSlotSnapshot (copy)
        local v56 = p7
        local v57 = p7

        if p7 == nil then
            v57 = t1
            v56 = t1
        end

        local v58 = v57.observedPlayer == Players.LocalPlayer and v57.slotSnapshot ~= nil

        if p8.type == "InventorySlotSnapshot" then
            return (projectSlotSnapshot(v57, p8.snapshot))
        end

        local items, v59, items2

        if p8.type == "InventoryFullUpdate" then
            local items2 = {}

            for v60, v61 in v57 do
                items2[v60] = v61
            end

            items = {}

            for v62, v63 in v57.observedInventory do
                items[v62] = v63
            end

            items.inventory = p8.inventory
            items2.observedInventory = items

            if v58 then
                v59 = v57.slotSnapshot
            end

            if v58 and v59 then
                items2 = projectSlotSnapshot(items2, v57.slotSnapshot)
            end

            return items2
        end

        local items3, v64, v65, v66

        if p8.type == "InventorySetItemAmount" then
            local t5

            items = v57.observedInventory.inventory.items
            v59 = table.create(#items)

            for v67, v68 in items do
                v64 = v67 - 1

                if v68.itemType == p8.tool.Name then
                    local t6 = {}

                    for v69, v70 in v68 do
                        t6[v69] = v70
                    end

                    t6.amount = p8.amount
                    t5 = t6
                    v59[v67] = t5
                    continue
                end

                v59[v67] = v68
            end

            local t7 = {}

            for v71, v72 in v57 do
                t7[v71] = v72
            end

            local t8 = {}

            for v73, v74 in v57.observedInventory do
                t8[v73] = v74
            end

            items3 = {}

            for v75, v76 in v57.observedInventory.inventory do
                items3[v75] = v76
            end

            items3.items = v59
            t8.inventory = items3
            items3 = v57.observedInventory.hotbar

            local v77 = v58

            v59 = function(p9, p10) -- line: 376
                -- upvalues: v56 (ref), p8 (copy), t5 (ref), v77 (copy)
                local item = p9.item

                if item ~= nil then
                    item = item.tool
                end

                if item ~= p8.tool or not t5 then
                    return p9
                end

                local slotSnapshot

                if v77 then
                    slotSnapshot = v56.slotSnapshot

                    if slotSnapshot ~= nil then
                        local slots = slotSnapshot.player.slots

                        slotSnapshot = nil

                        for v78, v79 in slots do
                            local _ = v78 - 1

                            if (v79.container == "hotbar" and v79.index == p10) == true then
                                slotSnapshot = v79
                                break
                            end

                            slotSnapshot = nil
                        end
                    end
                end

                local t9 = {}

                for v80, v81 in p9 do
                    t9[v80] = v81
                end

                local t10 = {}

                for v82, v83 in t5 do
                    t10[v82] = v83
                end

                if slotSnapshot ~= nil then
                    slotSnapshot = slotSnapshot.amount
                end

                t10.amount = if slotSnapshot == nil then t5.amount else slotSnapshot
                t9.item = t10

                return t9
            end

            v66 = table.create(#items3)

            for v84, v85 in items3 do
                v66[v84] = v59(v85, v84 - 1, items3)
            end

            t8.hotbar = v66
            t7.observedInventory = t8

            return t7
        end

        local armor, v86, v87, hotbar, v88, v89, v90, v91, v92

        if p8.type == "InventoryAddItem" then
            local v93 = getItemMeta(p8.tool.Name)

            v59 = nil

            for v94, v95 in v57.observedInventory.inventory.items do
                v64 = v94 - 1

                if v95.tool == p8.tool == true then
                    v59 = v95
                    break
                end

                v59 = nil
            end

            if v59 then
                return v57
            end

            local t11 = {
                tool = p8.tool,
                itemType = p8.tool.Name,
                itemSkin = p8.tool:GetAttribute("ItemSkin"),
                amount = p8.tool:GetAttribute("Amount"),
                addedToBackpackTime = Workspace:GetServerTimeNow()
            }

            items3 = v57.slotSnapshot

            if not items3 or v57.observedPlayer ~= Players.LocalPlayer then
                items3 = v57.observedInventory.inventory.items
                armor = v57.observedInventory.inventory.armor

                local backpack = v57.observedInventory.inventory.backpack
                local v96, v97, v98

                if v93.armor then
                    local v99 = v57.observedInventory.inventory.armor[v93.armor.slot + 1]

                    if v99 == "empty" then
                        v64 = {}
                        v97 = #v64
                        table.move(armor, 1, #armor, v97 + 1, v64)
                        v64[v93.armor.slot + 1] = t11

                        if Workspace:GetServerTimeNow() - ServerTimeNow > 0.3 then
                            task.spawn(function() -- line: 77
                                -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy)
                                AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP))
                            end)
                        end

                        v91 = true
                    else
                        v97 = -1

                        for v100, v101 in BedWarsArmor do
                            v96 = v100 - 1
                            v96 = v99.itemType

                            if table.find(v101, v96) ~= nil == true then
                                v97 = v100 - 1
                                break
                            end

                            v97 = -1
                        end

                        v87 = -1

                        for v102, v103 in BedWarsArmor do
                            v98 = v102 - 1
                            v98 = p8.tool.Name

                            if table.find(v103, v98) ~= nil == true then
                                v87 = v102 - 1
                                break
                            end

                            v87 = -1
                        end

                        if v97 < v87 then
                            v64 = {}

                            local v104 = #v64

                            table.move(armor, 1, #armor, v104 + 1, v64)
                            v64[v93.armor.slot + 1] = t11
                            items3 = {}
                            v104 = #items3
                            v86 = v57.observedInventory.inventory.items
                            v90 = #v86
                            table.move(v86, 1, v90, v104 + 1, items3)
                            items3[v104 + v90 + 1] = v99

                            if Workspace:GetServerTimeNow() - ServerTimeNow > 0.3 then
                                task.spawn(function() -- line: 77
                                    -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy)
                                    AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP))
                                end)
                            end

                            v91 = true
                        else
                            v64 = armor
                            v58 = true
                            v91 = false
                        end
                    end
                else
                    v64 = armor
                    v91 = false
                end

                local hand

                if v93.backpack then
                    v92 = t11
                    hotbar = v57.observedInventory.inventory.backpack

                    if hotbar then
                        hand = {}
                        v97 = #hand
                        v87 = v57.observedInventory.inventory.items
                        v86 = #v87
                        table.move(v87, 1, v86, v97 + 1, hand)
                        hand[v97 + v86 + 1] = hotbar
                    else
                        hand = items3
                    end

                    if Workspace:GetServerTimeNow() - ServerTimeNow > 0.3 then
                        task.spawn(function() -- line: 77
                            -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy)
                            AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP))
                        end)
                    end

                    v89 = hand
                    v88 = true
                else
                    v92 = backpack
                    v89 = items3
                    v88 = v91
                end

                hotbar = v57.observedInventory.hotbar
                hand = v57.observedInventory.inventory.hand

                if not v88 then
                    v89 = {}
                    v87 = #v89
                    v86 = v57.observedInventory.inventory.items
                    v90 = #v86
                    table.move(v86, 1, v90, v87 + 1, v89)
                    v89[v87 + v90 + 1] = t11

                    local n2 = -1

                    if v93.hotbarFillRight then
                        v86 = false
                        v90 = #hotbar - 1

                        while true do
                            if v86 then
                                v90 -= 1
                            else
                                v86 = true
                            end

                            if v90 >= 0 then
                                if hotbar[v90 + 1].item == nil then
                                    n2 = v90
                                    break
                                end

                                continue
                            end

                            v90 = -1
                            break
                        end
                    else
                        v87 = v57.observedInventory.hotbar

                        v97 = function(p11) -- line: 619
                            return p11.item == nil
                        end

                        v90 = -1

                        for v105, v106 in v87 do
                            local _ = v105 - 1

                            if v106.item == nil == true then
                                v90 = v105 - 1
                                break
                            end

                            v90 = -1
                        end

                        n2 = v90
                    end

                    local v107 = v90
                    local v108, v109

                    if v93.sword then
                        v98 = function(p12) -- line: 639
                            -- upvalues: getItemMeta (copy)
                            if p12.item then
                                return getItemMeta(p12.item.itemType).sword ~= nil
                            end

                            return false
                        end

                        local n3 = -1

                        for v110, v111 in hotbar do
                            local _ = v110 - 1

                            if not not (v111.item and getItemMeta(v111.item.itemType).sword ~= nil) == true then
                                n3 = v110 - 1
                                break
                            end
                        end

                        local v112 = hotbar[n3 + 1]

                        if v112 ~= nil then
                            v112 = v112.item

                            if v112 ~= nil then
                                v112 = v112.itemType
                            end
                        end

                        v108 = hotbar
                        v66 = v58

                        if v112 then
                            local v113 = (table.find(BedwarsMelees, v112) or 0) - 1
                            local Name = p8.tool.Name
                            local v114 = (table.find(BedwarsMelees, Name) or 0) - 1

                            if v113 < v114 then
                                v107 = n3
                                v108 = table.create(#hotbar)

                                for v115, v116 in hotbar do
                                    if v115 - 1 == n3 then
                                        v108[v115] = {
                                            item = t11
                                        }
                                    else
                                        v108[v115] = v116
                                    end
                                end

                                v66 = v58
                                v109 = true
                            else
                                if v114 >= 0 and v113 >= 0 then
                                    v66 = true
                                end

                                v109 = false
                            end
                        else
                            v109 = false
                        end
                    else
                        v96 = p8.tool.Name

                        if table.find(BedwarsBows, v96) ~= nil then
                            local function v131(p14) -- line: 693
                                -- upvalues: BedwarsBows (copy)
                                local item = p14.item

                                if item then
                                    local itemType = p14.item.itemType

                                    item = table.find(BedwarsBows, itemType) ~= nil
                                end

                                return item
                            end

                            local n6 = -1

                            for v132, v133 in hotbar do
                                local v134 = v132 - 1
                                local v135 = v133.item

                                if v135 then
                                    v134 = v133.item.itemType
                                    v135 = table.find(BedwarsBows, v134) ~= nil
                                end

                                if v135 == true then
                                    n6 = v132 - 1
                                    break
                                end
                            end

                            local v136 = hotbar[n6 + 1]

                            if v136 ~= nil then
                                v136 = v136.item

                                if v136 ~= nil then
                                    v136 = v136.itemType
                                end
                            end

                            v108 = hotbar
                            v66 = v58

                            if v136 then
                                v136 = (table.find(BedwarsBows, v136) or 0) - 1

                                local Name = p8.tool.Name

                                if v136 < (table.find(BedwarsBows, Name) or 0) - 1 then
                                    v107 = n6
                                    v108 = table.create(#hotbar)

                                    for v137, v138 in hotbar do
                                        if v137 - 1 == n6 then
                                            v108[v137] = {
                                                item = t11
                                            }
                                        else
                                            v108[v137] = v138
                                        end
                                    end

                                    v66 = v58
                                    v109 = true
                                else
                                    v66 = true
                                    v109 = false
                                end
                            else
                                v109 = false
                            end
                        else
                            v98 = p8.tool.Name

                            if table.find(BedwarsPickaxes, v98) ~= nil then
                                local function v123(p13) -- line: 752
                                    -- upvalues: BedwarsPickaxes (copy)
                                    local item = p13.item

                                    if item then
                                        local itemType = p13.item.itemType

                                        item = table.find(BedwarsPickaxes, itemType) ~= nil
                                    end

                                    return item
                                end

                                local n5 = -1

                                for v124, v125 in hotbar do
                                    local v126 = v124 - 1
                                    local v127 = v125.item

                                    if v127 then
                                        v126 = v125.item.itemType
                                        v127 = table.find(BedwarsPickaxes, v126) ~= nil
                                    end

                                    if v127 == true then
                                        n5 = v124 - 1
                                        break
                                    end
                                end

                                local v128 = hotbar[n5 + 1]

                                if v128 ~= nil then
                                    v128 = v128.item

                                    if v128 ~= nil then
                                        v128 = v128.itemType
                                    end
                                end

                                v108 = hotbar

                                if v128 then
                                    v128 = (table.find(BedwarsPickaxes, v128) or 0) - 1

                                    local Name = p8.tool.Name

                                    if v128 < (table.find(BedwarsPickaxes, Name) or 0) - 1 then
                                        v107 = n5
                                        v108 = table.create(#hotbar)

                                        for v129, v130 in hotbar do
                                            if v129 - 1 == n5 then
                                                v108[v129] = {
                                                    item = t11
                                                }
                                            else
                                                v108[v129] = v130
                                            end
                                        end

                                        v109 = true
                                    else
                                        v109 = false
                                    end
                                else
                                    v109 = false
                                end
                            elseif v93.replaces then
                                local n4 = -1

                                for v117, v118 in hotbar do
                                    local _ = v117 - 1
                                    local v119 = v118.item

                                    if v119 then
                                        v119 = v93.replaces

                                        if v119 ~= nil then
                                            local itemType = v118.item.itemType

                                            v119 = table.find(v119, itemType) ~= nil
                                        end
                                    end

                                    if v119 == true then
                                        n4 = v117 - 1
                                        break
                                    end
                                end

                                local v120 = hotbar[n4 + 1]

                                if v120 ~= nil then
                                    v120 = v120.item

                                    if v120 ~= nil then
                                        v120 = v120.itemType
                                    end
                                end

                                if v120 then
                                    v107 = n4
                                    v108 = table.create(#hotbar)

                                    for v121, v122 in hotbar do
                                        if v121 - 1 == n4 then
                                            v108[v121] = {
                                                item = t11
                                            }
                                        else
                                            v108[v121] = v122
                                        end
                                    end

                                    v109 = true
                                else
                                    v108 = hotbar
                                    v109 = false
                                end
                            else
                                v108 = hotbar
                                v109 = false
                            end

                            v66 = v58
                        end
                    end

                    if not (v90 > -1) or v109 or v66 then
                        hotbar = v108
                    else
                        hotbar = table.create(#v108)

                        for v139, v140 in v108 do
                            if v139 - 1 == n2 then
                                hotbar[v139] = {
                                    item = t11
                                }
                            else
                                hotbar[v139] = v140
                            end
                        end
                    end

                    if v107 == v57.observedInventory.hotbarSlot then
                        hand = hotbar[v107 + 1].item
                    end
                end

                if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                    hand = nil
                end

                ClientSyncEvents.ItemAdded:fire(t11.tool)

                local t12 = {}

                for v141, v142 in v57 do
                    t12[v141] = v142
                end

                v66 = {}

                for v143, v144 in v57.observedInventory do
                    v66[v143] = v144
                end

                v97 = {}

                for v145, v146 in v57.observedInventory.inventory do
                    v97[v145] = v146
                end

                v97.items = v89
                v97.hand = hand
                v97.armor = v64
                v97.backpack = v92
                v66.inventory = v97
                v66.hotbar = hotbar
                t12.observedInventory = v66

                return t12
            end

            ClientSyncEvents.ItemAdded:fire(t11.tool)

            local t13 = {}

            for v147, v148 in v57 do
                t13[v147] = v148
            end

            local t14 = {}

            for v149, v150 in v57.observedInventory do
                t14[v149] = v150
            end

            items3 = {}

            for v151, v152 in v57.observedInventory.inventory do
                items3[v151] = v152
            end

            v66 = {}
            v88 = #v66
            armor = v57.observedInventory.inventory.items
            v92 = #armor
            table.move(armor, 1, v92, v88 + 1, v66)
            v66[v88 + v92 + 1] = t11
            items3.items = v66
            t14.inventory = items3
            t13.observedInventory = t14

            return (projectSlotSnapshot(t13, v57.slotSnapshot))
        end

        if p8.type == "RestoreHotBar" then
            if v58 then
                return v57
            end

            local savedHotbar = p8.savedHotbar
            local t15 = {
                {
                    item = nil
                },
                {
                    item = nil
                },
                {
                    item = nil
                },
                {
                    item = nil
                },
                {
                    item = nil
                },
                {
                    item = nil
                },
                {
                    item = nil
                },
                {
                    item = nil
                },
                {
                    item = nil
                }
            }

            v65 = function(p15) -- line: 917
                -- upvalues: BedwarsMelees (copy)
                local n7 = 0
                local item

                local function v153(p16, p17) -- line: 921
                    -- upvalues: n7 (ref), item (ref), BedwarsMelees (copy)
                    if not p16.item then
                        return nil
                    end

                    local itemType = p16.item.itemType

                    if table.find(BedwarsMelees, itemType) ~= nil then
                        if item then
                            local itemType = item.itemType
                            local v154 = (table.find(BedwarsMelees, itemType) or 0) - 1
                            local itemType2 = p16.item.itemType

                            if v154 < (table.find(BedwarsMelees, itemType2) or 0) - 1 then
                                item = p16.item
                                n7 = p17
                            end

                            return
                        end

                        item = p16.item
                        n7 = p17
                    end

                    return nil
                end

                for v155, v156 in p15 do
                    v153(v156, v155 - 1, p15)
                end

                if n7 ~= nil and item then
                    return {
                        slotIndex = n7,
                        inventoryItem = item
                    }
                end
            end

            v59 = v65(savedHotbar)
            items3 = v65(v57.observedInventory.hotbar)

            if v59 and items3 then
                savedHotbar[v59.slotIndex + 1] = {
                    item = items3.inventoryItem
                }
            end

            items3 = v57.observedInventory.hotbar

            v59 = function(p18, p19) -- line: 967
                -- upvalues: savedHotbar (copy)
                if not p19.item then
                    return p18
                end

                local n8 = -1

                for v157, v158 in savedHotbar do
                    local _ = v157 - 1
                    local item = v158.item

                    if item ~= nil then
                        item = item.itemType
                    end

                    local item2 = p19.item

                    if item2 ~= nil then
                        item2 = item2.itemType
                    end

                    if item == item2 == true then
                        n8 = v157 - 1
                        break
                    end
                end

                if n8 >= 0 then
                    table.insert(p18.savedItems, {
                        index = n8,
                        item = p19.item
                    })
                else
                    table.insert(p18.extraItems, p19.item)
                end

                return p18
            end

            v65 = {
                savedItems = {},
                extraItems = {}
            }
            v66 = #items3

            for i = 1, v66 do
                v65 = v59(v65, items3[i], i - 1, items3)
            end

            for v159, v160 in v65.savedItems do
                v64 = v159 - 1
                t15[v160.index + 1] = {
                    item = v160.item
                }
            end

            v59 = v65.extraItems

            items3 = function(p20) -- line: 1031
                -- upvalues: t15 (copy)
                local function v161(p21) -- line: 1032
                    return p21.item == nil
                end

                local n9 = -1

                for v162, v163 in t15 do
                    local _ = v162 - 1

                    if v163.item == nil == true then
                        n9 = v162 - 1
                        break
                    end
                end

                t15[n9 + 1] = {
                    item = p20
                }
            end

            for v164, v165 in v59 do
                items3(v165, v164 - 1, v59)
            end

            items3 = {}

            for v166, v167 in v57 do
                items3[v166] = v167
            end

            v59 = {}

            for v168, v169 in v57.observedInventory do
                v59[v168] = v169
            end

            local t17 = {}

            for v170, v171 in v57.observedInventory.inventory do
                t17[v170] = v171
            end

            v59.inventory = t17
            v59.hotbar = t15
            items3.observedInventory = v59

            return items3
        end

        if p8.type == "InventoryRemoveItem" then
            items2 = v57.observedInventory.hotbar
            v65 = table.create(#items2)

            for v172, v173 in items2 do
                hotbar = v172 - 1
                hotbar = v173.item

                if hotbar ~= nil then
                    hotbar = hotbar.tool
                end

                if hotbar == p8.tool then
                    v65[v172] = {
                        item = nil
                    }
                else
                    v65[v172] = v173
                end
            end

            items = v57.observedInventory.inventory.items

            local t18 = {}

            items3 = 0

            for v174, v175 in items do
                v89 = v174 - 1

                if v175.tool ~= p8.tool == true then
                    items3 += 1
                    t18[items3] = v175
                end
            end

            items3 = v57.observedInventory.inventory.armor
            v66 = -1

            for v176, v177 in items3 do
                v87 = v176 - 1
                v89 = v177 ~= "empty" and v177.tool == p8.tool

                if v89 == true then
                    v66 = v176 - 1
                    break
                end

                v66 = -1
            end

            if v66 > -1 then
                v88 = table.create(#items3)

                for v178, v179 in items3 do
                    if v178 - 1 == v66 then
                        v88[v178] = "empty"
                    else
                        v88[v178] = v179
                    end
                end
            else
                v88 = items3
            end

            v91 = v57.observedInventory.inventory.backpack
            armor = if v91 ~= nil then v91.tool else v91

            if armor == p8.tool then
                v91 = nil
            end

            armor = v57.observedInventory.inventory.hand
            v92 = if armor ~= nil then armor.tool else armor

            if v92 == p8.tool then
                armor = nil
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                armor = nil
            end

            local t19 = {}

            for v180, v181 in v57 do
                t19[v180] = v181
            end

            hotbar = {}

            for v182, v183 in v57.observedInventory do
                hotbar[v182] = v183
            end

            hotbar.hotbar = v65
            v65 = {}

            for v184, v185 in v57.observedInventory.inventory do
                v65[v184] = v185
            end

            v65.items = t18
            v65.hand = armor
            v65.armor = v88
            v65.backpack = v91
            hotbar.inventory = v65
            t19.observedInventory = hotbar

            return t19
        end

        if p8.type == "InventoryAddToHotbar" then
            if v58 then
                return v57
            end

            items2 = v57.observedInventory.hotbar[p8.slot + 1]
            items = v57.observedInventory.hotbar
            v65 = v57.observedInventory.inventory.hand

            local v186 = v57.observedInventory.inventory.items

            items3 = items2.item

            local v187 = Workspace:GetServerTimeNow()
            local v188 = items

            if items3 then
                v88 = function(p22, p23) -- line: 1191
                    -- upvalues: p8 (copy), v186 (ref), v187 (ref)
                    if p23 ~= p8.slot then
                        return p22
                    end

                    v187 = p8.item.addedToBackpackTime

                    local v189 = v186
                    local v190 = table.create(#v189)

                    for v191, v192 in v189 do
                        local _ = v191 - 1
                        local tool = v192.tool
                        local item = p22.item

                        if item ~= nil then
                            item = item.tool
                        end

                        local v193 = v192

                        if tool == item then
                            v193 = {}

                            for v194, v195 in v192 do
                                v193[v194] = v195
                            end

                            v193.addedToBackpackTime = p8.item.addedToBackpackTime
                        end

                        v190[v191] = v193
                    end

                    v186 = v190

                    return {
                        item = nil
                    }
                end

                v188 = table.create(#items)

                for v196, v197 in items do
                    v188[v196] = v88(v197, v196 - 1, items)
                end

                if p8.slot == v57.observedInventory.hotbarSlot then
                    v65 = nil
                end
            end

            armor = table.create(#v188)

            for v198, v199 in v188 do
                if v198 - 1 == p8.slot then
                    armor[v198] = {
                        item = p8.item
                    }
                else
                    armor[v198] = v199
                end
            end

            if p8.slot == v57.observedInventory.hotbarSlot then
                v65 = armor[p8.slot + 1].item
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                v65 = nil
            end

            local t20 = {}

            for v200, v201 in v57 do
                t20[v200] = v201
            end

            v88 = {}

            for v202, v203 in v57.observedInventory do
                v88[v202] = v203
            end

            v88.hotbar = armor
            items3 = {}

            for v204, v205 in v57.observedInventory.inventory do
                items3[v204] = v205
            end

            items3.items = v186
            items3.hand = v65
            v88.inventory = items3
            t20.observedInventory = v88

            return t20
        end

        if p8.type == "InventorySwapHotbarSlots" then
            if v58 then
                return v57
            end

            items2 = v57.observedInventory.hotbar

            local v206 = items2[p8.slotIndex1 + 1]
            local v207 = items2[p8.slotIndex2 + 1]

            items3 = function(p24, p25) -- line: 1287
                -- upvalues: p8 (copy), v206 (copy), v207 (copy)
                if p25 == p8.slotIndex1 then
                    return {
                        item = v207.item
                    }
                end

                if p25 == p8.slotIndex2 then
                    return {
                        item = v206.item
                    }
                end

                return p24
            end

            v66 = table.create(#items2)

            for v208, v209 in items2 do
                v66[v208] = items3(v209, v208 - 1, items2)
            end

            local hand = v57.observedInventory.inventory.hand

            if p8.slotIndex1 == v57.observedInventory.hotbarSlot then
                hand = v207.item
            elseif p8.slotIndex2 == v57.observedInventory.hotbarSlot then
                hand = v206.item
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                hand = nil
            end

            items3 = {}

            for v210, v211 in v57 do
                items3[v210] = v211
            end

            v59 = {}

            for v212, v213 in v57.observedInventory do
                v59[v212] = v213
            end

            v59.hotbar = v66
            items2 = {}

            for v214, v215 in v57.observedInventory.inventory do
                items2[v214] = v215
            end

            items2.hand = hand
            v59.inventory = items2
            items3.observedInventory = v59

            return items3
        end

        if p8.type == "InventoryRemoveFromHotbar" then
            if v58 then
                return v57
            end

            local item = v57.observedInventory.hotbar[p8.slot + 1].item

            items = v57.observedInventory.hotbar
            v59 = table.create(#items)

            for v216, v217 in items do
                if v216 - 1 == p8.slot then
                    v59[v216] = {
                        item = nil
                    }
                else
                    v59[v216] = v217
                end
            end

            v65 = v57.observedInventory.inventory.hand

            if p8.slot == v57.observedInventory.hotbarSlot then
                v65 = nil
            end

            local t21 = {}

            items3 = #t21
            v66 = v57.observedInventory.inventory.items
            table.move(v66, 1, #v66, items3 + 1, t21)
            v88 = table.create(#t21)

            for v218, v219 in t21 do
                v87 = v218 - 1
                v86 = v219.itemType
                v90 = if item ~= nil then item.itemType else item

                local v220 = v219

                if v86 == v90 then
                    v220 = {}

                    for v221, v222 in v219 do
                        v220[v221] = v222
                    end

                    v220.addedToBackpackTime = Workspace:GetServerTimeNow()
                end

                v88[v218] = v220
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                v65 = nil
            end

            v66 = {}

            for v223, v224 in v57 do
                v66[v223] = v224
            end

            t21 = {}

            for v225, v226 in v57.observedInventory do
                t21[v225] = v226
            end

            t21.hotbar = v59
            v59 = {}

            for v227, v228 in v57.observedInventory.inventory do
                v59[v227] = v228
            end

            v59.items = v88
            v59.hand = v65
            t21.inventory = v59
            v66.observedInventory = t21

            return v66
        end

        if p8.type == "UnequipItemInHand" then
            items2 = if p8.equip then v57.observedInventory.hotbar[v57.observedInventory.hotbarSlot + 1].item else nil

            if items2 and ClientSyncEvents.NewHandItem:fire():isCancelled() then
                items2 = nil
            end

            local t22 = {}

            for v229, v230 in v57 do
                t22[v229] = v230
            end

            if p8.equip then
                v59 = nil
            else
                v59 = {}
                items3 = v57.observedPlayer

                if items3 ~= nil then
                    items3 = items3.Character
                end

                v59.character = items3
            end

            t22.handSuppressed = v59

            local t23 = {}

            for v231, v232 in v57.observedInventory do
                t23[v231] = v232
            end

            v59 = {}

            for v233, v234 in v57.observedInventory.inventory do
                v59[v233] = v234
            end

            v59.hand = items2
            t23.inventory = v59
            t22.observedInventory = t23

            return t22
        end

        if p8.type == "InventorySetArmorItem" then
            items2 = v57.observedInventory.inventory.items
            items = v57.observedInventory.inventory.armor[p8.armorSlot + 1]

            if items ~= "empty" then
                local t24 = {}

                v59 = #t24
                items3 = #items2
                table.move(items2, 1, items3, v59 + 1, t24)
                items2 = t24
                v59 += items3
                items3 = {}

                for v235, v236 in items do
                    items3[v235] = v236
                end

                items3.addedToBackpackTime = Workspace:GetServerTimeNow()
                t24[v59 + 1] = items3
            end

            items = v57.observedInventory.hotbar
            v65 = v57.observedInventory.inventory.hand

            if p8.item ~= nil then
                local t25 = {}

                v88 = 0

                for v237, v238 in items2 do
                    v86 = v237 - 1

                    if v238 ~= p8.item == true then
                        v88 += 1
                        t25[v88] = v238
                    end
                end

                items2 = t25
                armor = table.create(#items)

                for v239, v240 in items do
                    v86 = v239 - 1

                    if v240.item == p8.item then
                        armor[v239] = {
                            item = nil
                        }
                    else
                        armor[v239] = v240
                    end
                end

                v88 = v57.observedInventory.inventory.hand

                if v88 ~= nil then
                    v88 = v88.tool
                end

                if v88 == p8.item.tool then
                    v65 = nil
                end

                items = armor
            end

            local t26 = {}

            items3 = #t26
            v66 = v57.observedInventory.inventory.armor
            table.move(v66, 1, #v66, items3 + 1, t26)
            t26[p8.armorSlot + 1] = p8.item or "empty"
            v66 = {}

            for v241, v242 in v57 do
                v66[v241] = v242
            end

            items3 = {}

            for v243, v244 in v57.observedInventory do
                items3[v243] = v244
            end

            items3.hotbar = items
            items = {}

            for v245, v246 in v57.observedInventory.inventory do
                items[v245] = v246
            end

            items.items = items2
            items.armor = t26
            items.hand = v65
            items3.inventory = items
            v66.observedInventory = items3

            return v66
        end

        if p8.type == "InventorySetBackpack" then
            items2 = v57.observedInventory.inventory.items
            items = v57.observedInventory.inventory.backpack

            local v247 = items2

            if items then
                v247 = {}
                v59 = #v247
                items3 = #items2
                table.move(items2, 1, items3, v59 + 1, v247)
                v59 += items3
                items3 = {}

                for v248, v249 in items do
                    items3[v248] = v249
                end

                items3.addedToBackpackTime = Workspace:GetServerTimeNow()
                v247[v59 + 1] = items3
            end

            items = v57.observedInventory.hotbar
            v65 = v57.observedInventory.inventory.hand

            if p8.item ~= nil then
                local t27 = {}

                v88 = 0

                for v250, v251 in v247 do
                    v86 = v250 - 1

                    if v251 ~= p8.item == true then
                        v88 += 1
                        t27[v88] = v251
                    end
                end

                v247 = t27
                armor = table.create(#items)

                for v252, v253 in items do
                    v86 = v252 - 1

                    if v253.item == p8.item then
                        armor[v252] = {
                            item = nil
                        }
                    else
                        armor[v252] = v253
                    end
                end

                v88 = v57.observedInventory.inventory.hand

                if v88 ~= nil then
                    v88 = v88.tool
                end

                if v88 == p8.item.tool then
                    v65 = nil
                end

                items = armor
            end

            v59 = p8.item
            items3 = {}

            for v254, v255 in v57 do
                items3[v254] = v255
            end

            v66 = {}

            for v256, v257 in v57.observedInventory do
                v66[v256] = v257
            end

            v66.hotbar = items
            items = {}

            for v258, v259 in v57.observedInventory.inventory do
                items[v258] = v259
            end

            items.items = v247
            items.backpack = v59
            items.hand = v65
            v66.inventory = items
            items3.observedInventory = v66

            return items3
        end

        if p8.type == "ChestAddItem" then
            items2 = v57.observedInventory.observedChest or {
                items = {}
            }

            local v260

            if p8.itemInstance == "empty" then
                v260 = "empty"
                items = "empty"
            else
                items = {
                    tool = p8.itemInstance,
                    itemType = p8.itemInstance.Name,
                    amount = p8.itemInstance:GetAttribute("Amount"),
                    addedToBackpackTime = Workspace:GetServerTimeNow(),
                    itemSkin = p8.itemInstance:GetAttribute("ItemSkin")
                }
                v260 = items
            end

            local v261 = {}

            v59 = #v261
            items3 = items2.items
            table.move(items3, 1, #items3, v59 + 1, v261)

            if p8.itemInstance == "empty" then
                v59 = false
            else
                v66 = p8.itemInstance:GetAttribute("ChestSlot")

                if v66 ~= nil then
                    if v261[v66 + 1] == "empty" then
                        v59 = true
                        v261[v66 + 1] = items
                    else
                        v59 = false
                    end
                else
                    v59 = false
                end
            end

            if not v59 then
                local v262 = false

                armor = table.create(#v261)

                for v263, v264 in v261 do
                    v90 = v263 - 1

                    if v262 then
                        armor[v263] = v264
                    elseif v264 == "empty" then
                        v262 = true
                        armor[v263] = v260
                    else
                        armor[v263] = v264
                    end
                end

                v261 = armor

                if not v262 then
                    table.insert(armor, v260)
                end
            end

            local t29 = {}

            for v265, v266 in v57 do
                t29[v265] = v266
            end

            v66 = {}

            for v267, v268 in v57.observedInventory do
                v66[v267] = v268
            end

            v88 = {}

            for v269, v270 in v57.observedInventory.observedChest do
                v88[v269] = v270
            end

            v88.items = v261
            v66.observedChest = v88
            t29.observedInventory = v66

            return t29
        end

        if p8.type == "ChestRemoveItem" then
            items2 = v57.observedInventory.observedChest or {
                items = {}
            }

            local t30 = {}

            for v271, v272 in v57 do
                t30[v271] = v272
            end

            local t31 = {}

            for v273, v274 in v57.observedInventory do
                t31[v273] = v274
            end

            local t32 = {}

            for v275, v276 in v57.observedInventory.observedChest do
                t32[v275] = v276
            end

            items3 = {}
            v66 = #items3
            v88 = items2.items
            armor = table.create(#v88)

            for v277, v278 in v88 do
                v90 = v277 - 1

                if v278 == "empty" then
                    armor[v277] = v278
                elseif v278.tool == p8.itemInstance then
                    armor[v277] = "empty"
                else
                    armor[v277] = v278
                end
            end

            table.move(armor, 1, #armor, v66 + 1, items3)
            t32.items = items3
            t31.observedChest = t32
            t30.observedInventory = t31

            return t30
        end

        if p8.type == "ChestItemSetAmount" then
            items2 = v57.observedInventory.observedChest or {
                items = {}
            }

            local t33 = {}

            for v279, v280 in v57 do
                t33[v279] = v280
            end

            local t34 = {}

            for v281, v282 in v57.observedInventory do
                t34[v281] = v282
            end

            local t35 = {}

            for v283, v284 in v57.observedInventory.observedChest do
                t35[v283] = v284
            end

            items3 = items2.items
            v66 = table.create(#items3)

            for v285, v286 in items3 do
                v87 = v285 - 1
                v87 = v286

                if v286 == "empty" then
                elseif v286.tool == p8.itemInstance then
                    v87 = {}

                    for v287, v288 in v286 do
                        v87[v287] = v288
                    end

                    v87.amount = p8.amount
                end

                v66[v285] = v87
            end

            t35.items = v66
            t34.observedChest = t35
            t33.observedInventory = t34

            return t33
        end

        if p8.type == "ChestClear" then
            local t36 = {}

            for v289, v290 in v57 do
                t36[v289] = v290
            end

            local t37 = {}

            for v291, v292 in v57.observedInventory do
                t37[v291] = v292
            end

            v65 = {}

            for v293, v294 in v57.observedInventory.observedChest do
                v65[v293] = v294
            end

            v65.items = makeEmptyChest()
            t37.observedChest = v65
            t36.observedInventory = t37

            return t36
        end

        if p8.type == "InventorySelectHotbarItemGroup" then
            items2 = -1
            items = 1e999
            v65 = 0
            v59 = false

            while true do
                if v59 then
                    v65 += 1
                else
                    v59 = true
                end

                if v65 < #v57.observedInventory.hotbar then
                    items3 = v57.observedInventory.hotbar[v65 + 1]

                    if items3.item then
                        v66 = getItemMeta(items3.item.itemType)

                        if p8.itemGroup ~= "sword" or not v66.sword and not v66.actsAsSwordGroup then
                            v91 = items

                            local v295 = items2

                            if p8.itemGroup == "block" and v66.block and v66.block.greedyMesh then
                                v88 = if v66.block.wool then ItemType.WOOL_WHITE else items3.item.itemType
                                armor = BedwarsShop.getShopItem(v88, nil)
                                v91 = if armor ~= nil then armor.currency else armor

                                if v91 == ItemType.IRON then
                                    v91 = armor.price / armor.amount

                                    if items < v91 then
                                        v91 = items
                                    else
                                        v295 = v65
                                    end
                                else
                                    v91 = items
                                end
                            end

                            items2 = v295
                            items = v91
                            continue
                        end

                        items2 = v65
                        break
                    end

                    continue
                end

                break
            end

            items = v57.observedInventory.hotbar[items2 + 1]

            if items ~= nil then
                items = items.item
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                items = nil
            end

            if items2 == -1 then
                return v57
            end

            local t38 = {}

            for v296, v297 in v57 do
                t38[v296] = v297
            end

            t38.handSuppressed = nil
            v59 = {}

            for v298, v299 in v57.observedInventory do
                v59[v298] = v299
            end

            v59.hotbarSlot = items2
            items3 = {}

            for v300, v301 in v57.observedInventory.inventory do
                items3[v300] = v301
            end

            items3.hand = items
            v59.inventory = items3
            t38.observedInventory = v59

            return t38
        end

        items2 = p8.type

        if items2 == "SetObservedPlayer" then
            items = {}

            for v302, v303 in v57 do
                items[v302] = v303
            end

            items.observedPlayer = p8.observedPlayer

            if v57.observedPlayer == p8.observedPlayer then
                items.handSuppressed = v57.handSuppressed
            else
                items.handSuppressed = nil
            end

            if p8.observedPlayer == Players.LocalPlayer and v57.slotSnapshot then
                items = projectSlotSnapshot(items, v57.slotSnapshot)
            end

            return items
        end

        if items2 == "InventorySelectHotbarSlot" then
            items = v57.observedInventory.hotbar[p8.slot + 1].item

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                items = nil
            end

            v65 = {}

            for v304, v305 in v57 do
                v65[v304] = v305
            end

            v65.handSuppressed = nil
            v59 = {}

            for v306, v307 in v57.observedInventory do
                v59[v306] = v307
            end

            v59.hotbarSlot = p8.slot
            items3 = {}

            for v308, v309 in v57.observedInventory.inventory do
                items3[v308] = v309
            end

            items3.hand = items
            v59.inventory = items3
            v65.observedInventory = v59

            return v65
        end

        if items2 ~= "IncrementTaxState" then
            return v57
        end

        items = {}

        for v310, v311 in v57 do
            items[v310] = v311
        end

        items.taxState = v57.taxState + 1

        return items
    end,
    InitialInventoryState = t1
}
