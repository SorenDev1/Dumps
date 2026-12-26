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
        local v13 = table.create(#hotbar)

        for v14, v15 in hotbar do
            local v16 = v9("hotbar", v14 - 1)
            local item = v15.item
            local v17 = inventorySlotToItem(v16, inventory.items, item)

            if not sameInventoryItem(v17, item) then
                item = v17
            end

            if item == v15.item then
                v13[v14] = v15
            else
                v13[v14] = {
                    item = item
                }
            end
        end

        local v18 = true

        for v19, v20 in v13 do
            local v21 = v19 - 1

            if v20 ~= p3.observedInventory.hotbar[v21 + 1] then
                v18 = false
                break
            end
        end

        if v18 then
            v13 = p3.observedInventory.hotbar
        end

        local armor = inventory.armor
        local v23 = table.create(#armor)

        for v24, v25 in armor do
            local v26 = v9("armor", v24 - 1)
            local v27 = if v25 == "empty" then nil else v25
            local v28 = inventorySlotToItem(v26, inventory.items, v27)

            if not sameInventoryItem(v28, v27) then
                v27 = v28
            end

            v23[v24] = v27 or "empty"
        end

        local v29 = true

        for v30, v31 in v23 do
            local v32 = v30 - 1

            if v31 ~= inventory.armor[v32 + 1] then
                v29 = false
                break
            end
        end

        if v29 then
            v23 = inventory.armor
        end

        local v33 = v9("backpack", 0)
        local backpack = inventory.backpack
        local v34 = inventorySlotToItem(v33, inventory.items, backpack)

        if not sameInventoryItem(v34, backpack) then
            backpack = v34
        end

        local v35 = v13[p3.observedInventory.hotbarSlot + 1]

        if v35 ~= nil then
            v35 = v35.item
        end

        local handSuppressed = p3.handSuppressed

        if handSuppressed ~= nil then
            handSuppressed = handSuppressed.character
        end

        local handSuppressed2 = if handSuppressed == Players.LocalPlayer.Character then p3.handSuppressed else nil

        if handSuppressed2 then
            v35 = nil
        end

        local v36 = false
        local v37 = false
        local v38 = false
        local v39 = false
        local v40 = false

        if sameInventoryItem(v35, inventory.hand) then
            v40 = true
        else
            v36 = true
        end

        local v41

        if v36 then
            if v35 then
                v37 = true
            else
                v41 = v35
                v40 = false
            end
        end

        v36 = false

        local tool, hand, v42

        if v37 then
            tool = v35.tool
            hand = inventory.hand

            if hand ~= nil then
                v36 = true
            else
                v42 = hand
                v38 = true
            end
        end

        v37 = false

        if v36 then
            v42 = hand.tool
            v38 = true
        end

        v36 = false

        if v38 then
            if tool == v42 then
                v37 = true
            else
                v36 = true
            end
        end

        v38 = false

        local v43

        if v36 then
            v43 = true
            v38 = true
        end

        v36 = false

        if v37 then
            v43 = false
            v38 = true
        end

        v37 = false

        local v44

        if v38 then
            if v43 then
                v44 = v43
                v36 = true
            else
                v37 = true
            end
        end

        v38 = false

        local itemType, hand2, v45

        if v37 then
            itemType = v35.itemType
            hand2 = inventory.hand

            if hand2 ~= nil then
                v38 = true
            else
                v45 = hand2
                v39 = true
            end
        end

        v37 = false

        if v38 then
            v45 = hand2.itemType
            v39 = true
        end

        v38 = false

        if v39 then
            if itemType == v45 then
                v37 = true
            else
                v38 = true
            end
        end

        v39 = false

        local v46

        if v38 then
            v46 = true
            v39 = true
        end

        v38 = false

        if v37 then
            v46 = false
            v39 = true
        end

        v37 = false

        if v39 then
            if v46 then
                v44 = v46
                v36 = true
            else
                v37 = true
            end
        end

        v39 = false

        local itemSkin, hand3, v47

        if v37 then
            itemSkin = v35.itemSkin
            hand3 = inventory.hand

            if hand3 ~= nil then
                v39 = true
            else
                v47 = hand3
                v38 = true
            end
        end

        v37 = false

        if v39 then
            v47 = hand3.itemSkin
            v38 = true
        end

        v39 = false

        if v38 then
            if itemSkin == v47 then
                v37 = true
            else
                v39 = true
            end
        end

        if v39 then
            v44 = true
            v36 = true
        end

        if v37 then
            v44 = false
            v36 = true
        end

        v37 = false

        if v36 then
            if v44 then
                v37 = true
            else
                v41 = v44
                v40 = false
            end
        end

        if v37 then
            v41 = ClientSyncEvents.NewHandItem:fire():isCancelled()
            v40 = false
        end

        if v40 then
            v35 = inventory.hand
        elseif v41 then
            v35 = nil
        end

        local v48

        if v23 == inventory.armor and backpack == inventory.backpack and v35 == inventory.hand then
            v48 = inventory
        else
            v48 = {}

            for v49, v50 in inventory do
                v48[v49] = v50
            end

            v48.armor = v23
            v48.backpack = backpack
            v48.hand = v35
        end

        local v51

        if v13 ~= p3.observedInventory.hotbar or v48 ~= inventory then
            v51 = {}

            for v52, v53 in p3.observedInventory do
                v51[v52] = v53
            end

            v51.hotbar = v13
            v51.inventory = v48
        else
            v51 = p3.observedInventory
        end

        local t3 = {}

        for v54, v55 in p3 do
            t3[v54] = v55
        end

        t3.slotSnapshot = p4
        t3.handSuppressed = handSuppressed2
        t3.observedInventory = v51

        return t3
    end

    local t4 = {}

    for v56, v57 in p3 do
        t4[v56] = v57
    end

    t4.slotSnapshot = p4

    return t4
end

return {
    InventoryReducer = function(p7, p8) -- InventoryReducer | line: 313
        -- upvalues: RandomUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), BedWarsArmor (copy), BedwarsBows (copy), BedwarsMelees (copy), BedwarsPickaxes (copy), BedwarsShop (copy), getItemMeta (copy), ItemType (copy), GameSound (copy), t1 (copy), makeEmptyChest (copy), ServerTimeNow (copy), projectSlotSnapshot (copy)
        local v58 = p7
        local v59 = p7

        if p7 == nil then
            v59 = t1
            v58 = t1
        end

        local v60 = v59.observedPlayer == Players.LocalPlayer and v59.slotSnapshot ~= nil

        if p8.type == "InventorySlotSnapshot" then
            return (projectSlotSnapshot(v59, p8.snapshot))
        end

        local items, v61, items2

        if p8.type == "InventoryFullUpdate" then
            local items2 = {}

            for v62, v63 in v59 do
                items2[v62] = v63
            end

            items = {}

            for v64, v65 in v59.observedInventory do
                items[v64] = v65
            end

            items.inventory = p8.inventory
            items2.observedInventory = items

            if v60 then
                v61 = v59.slotSnapshot
            end

            if v60 and v61 then
                items2 = projectSlotSnapshot(items2, v59.slotSnapshot)
            end

            return items2
        end

        local items3, v66, v67, v68, v69

        if p8.type == "InventorySetItemAmount" then
            local t5

            items = v59.observedInventory.inventory.items
            items3 = #items
            v61 = table.create(items3)

            for v70, v71 in items do
                v66 = v70 - 1

                if v71.itemType == p8.tool.Name then
                    local t6 = {}

                    for v72, v73 in v71 do
                        t6[v72] = v73
                    end

                    t6.amount = p8.amount
                    t5 = t6
                    v61[v70] = t5
                    continue
                end

                v61[v70] = v71
            end

            local t7 = {}

            for v74, v75 in v59 do
                t7[v74] = v75
            end

            local t8 = {}

            for v76, v77 in v59.observedInventory do
                t8[v76] = v77
            end

            items3 = {}

            for v78, v79 in v59.observedInventory.inventory do
                items3[v78] = v79
            end

            items3.items = v61
            t8.inventory = items3
            items3 = v59.observedInventory.hotbar

            local v80 = v60

            v61 = function(p9, p10) -- line: 376
                -- upvalues: v58 (ref), p8 (copy), t5 (ref), v80 (copy)
                local item = p9.item

                if item ~= nil then
                    item = item.tool
                end

                if item ~= p8.tool or not t5 then
                    return p9
                end

                local slotSnapshot

                if v80 then
                    slotSnapshot = v58.slotSnapshot

                    if slotSnapshot ~= nil then
                        local slots = slotSnapshot.player.slots

                        slotSnapshot = nil

                        for v81, v82 in slots do
                            local _ = v81 - 1

                            if (v82.container == "hotbar" and v82.index == p10) == true then
                                slotSnapshot = v82
                                break
                            end

                            slotSnapshot = nil
                        end
                    end
                end

                local t9 = {}

                for v83, v84 in p9 do
                    t9[v83] = v84
                end

                local t10 = {}

                for v85, v86 in t5 do
                    t10[v85] = v86
                end

                if slotSnapshot ~= nil then
                    slotSnapshot = slotSnapshot.amount
                end

                t10.amount = if slotSnapshot == nil then t5.amount else slotSnapshot
                t9.item = t10

                return t9
            end

            v67 = #items3
            v69 = table.create(v67)

            for v87, v88 in items3 do
                v69[v87] = v61(v88, v87 - 1, items3)
            end

            t8.hotbar = v69
            t7.observedInventory = t8

            return t7
        end

        local armor, v89, v90, hotbar, v91, v92, v93, v94

        if p8.type == "InventoryAddItem" then
            local v95 = getItemMeta(p8.tool.Name)

            v61 = nil

            for v96, v97 in v59.observedInventory.inventory.items do
                v66 = v96 - 1

                if v97.tool == p8.tool == true then
                    v61 = v97
                    break
                end

                v61 = nil
            end

            if v61 then
                return v59
            end

            local t11 = {
                tool = p8.tool,
                itemType = p8.tool.Name,
                itemSkin = p8.tool:GetAttribute("ItemSkin"),
                amount = p8.tool:GetAttribute("Amount"),
                addedToBackpackTime = Workspace:GetServerTimeNow()
            }

            items3 = v59.slotSnapshot

            if not items3 or v59.observedPlayer ~= Players.LocalPlayer then
                items3 = v59.observedInventory.inventory.items
                armor = v59.observedInventory.inventory.armor

                local backpack = v59.observedInventory.inventory.backpack
                local v98, v99, v100

                if v95.armor then
                    local v101 = v59.observedInventory.inventory.armor[v95.armor.slot + 1]

                    if v101 == "empty" then
                        v66 = {}
                        v99 = #v66
                        table.move(armor, 1, #armor, v99 + 1, v66)
                        v66[v95.armor.slot + 1] = t11

                        if Workspace:GetServerTimeNow() - ServerTimeNow > 0.3 then
                            task.spawn(function() -- line: 77
                                -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy)
                                AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP))
                            end)
                        end

                        v93 = true
                    else
                        v99 = -1

                        for v102, v103 in BedWarsArmor do
                            v98 = v102 - 1
                            v98 = v101.itemType

                            if table.find(v103, v98) ~= nil == true then
                                v99 = v102 - 1
                                break
                            end

                            v99 = -1
                        end

                        v90 = -1

                        for v104, v105 in BedWarsArmor do
                            v100 = v104 - 1
                            v100 = p8.tool.Name

                            if table.find(v105, v100) ~= nil == true then
                                v90 = v104 - 1
                                break
                            end

                            v90 = -1
                        end

                        if v99 < v90 then
                            v66 = {}

                            local v106 = #v66

                            table.move(armor, 1, #armor, v106 + 1, v66)
                            v66[v95.armor.slot + 1] = t11
                            items3 = {}
                            v106 = #items3
                            v89 = v59.observedInventory.inventory.items
                            v92 = #v89
                            table.move(v89, 1, v92, v106 + 1, items3)
                            items3[v106 + v92 + 1] = v101

                            if Workspace:GetServerTimeNow() - ServerTimeNow > 0.3 then
                                task.spawn(function() -- line: 77
                                    -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy)
                                    AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP))
                                end)
                            end

                            v93 = true
                        else
                            v66 = armor
                            v60 = true
                            v93 = false
                        end
                    end
                else
                    v66 = armor
                    v93 = false
                end

                local hand

                if v95.backpack then
                    v94 = t11
                    hotbar = v59.observedInventory.inventory.backpack

                    if hotbar then
                        hand = {}
                        v99 = #hand
                        v90 = v59.observedInventory.inventory.items
                        v89 = #v90
                        table.move(v90, 1, v89, v99 + 1, hand)
                        hand[v99 + v89 + 1] = hotbar
                    else
                        hand = items3
                    end

                    if Workspace:GetServerTimeNow() - ServerTimeNow > 0.3 then
                        task.spawn(function() -- line: 77
                            -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy)
                            AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP))
                        end)
                    end

                    v91 = hand
                    v67 = true
                else
                    v94 = backpack
                    v91 = items3
                    v67 = v93
                end

                hotbar = v59.observedInventory.hotbar
                hand = v59.observedInventory.inventory.hand

                if not v67 then
                    v91 = {}
                    v90 = #v91
                    v89 = v59.observedInventory.inventory.items
                    v92 = #v89
                    table.move(v89, 1, v92, v90 + 1, v91)
                    v91[v90 + v92 + 1] = t11

                    local n2 = -1

                    if v95.hotbarFillRight then
                        v89 = false
                        v92 = #hotbar - 1

                        while true do
                            if v89 then
                                v92 -= 1
                            else
                                v89 = true
                            end

                            if v92 >= 0 then
                                if hotbar[v92 + 1].item == nil then
                                    n2 = v92
                                    break
                                end

                                continue
                            end

                            v92 = -1
                            break
                        end
                    else
                        v90 = v59.observedInventory.hotbar

                        v99 = function(p11) -- line: 619
                            return p11.item == nil
                        end

                        v92 = -1

                        for v107, v108 in v90 do
                            local _ = v107 - 1

                            if v108.item == nil == true then
                                v92 = v107 - 1
                                break
                            end

                            v92 = -1
                        end

                        n2 = v92
                    end

                    local v109 = v92
                    local v110, v111, v112

                    if v95.sword then
                        v100 = function(p12) -- line: 639
                            -- upvalues: getItemMeta (copy)
                            if p12.item then
                                return getItemMeta(p12.item.itemType).sword ~= nil
                            end

                            return false
                        end

                        local n3 = -1
                        local v113

                        for v114, v115 in hotbar do
                            local _ = v114 - 1

                            v113 = if v115.item then getItemMeta(v115.item.itemType).sword ~= nil else false

                            if v113 == true then
                                n3 = v114 - 1
                                break
                            end

                            n3 = -1
                        end

                        local v116 = hotbar[n3 + 1]

                        if v116 ~= nil then
                            v116 = v116.item

                            if v116 ~= nil then
                                v116 = v116.itemType
                            end
                        end

                        v111 = hotbar
                        v69 = v60

                        if v116 then
                            local v117 = (table.find(BedwarsMelees, v116) or 0) - 1

                            v110 = p8.tool.Name

                            local v118 = (table.find(BedwarsMelees, v110) or 0) - 1

                            if v117 < v118 then
                                v109 = n3
                                v113 = #hotbar
                                v111 = table.create(v113)

                                for v119, v120 in hotbar do
                                    if v119 - 1 == n3 then
                                        v111[v119] = {
                                            item = t11
                                        }
                                    else
                                        v111[v119] = v120
                                    end
                                end

                                v69 = v60
                                v112 = true
                            else
                                if v118 >= 0 and v117 >= 0 then
                                    v69 = true
                                end

                                v112 = false
                            end
                        else
                            v112 = false
                        end
                    else
                        v98 = p8.tool.Name

                        if table.find(BedwarsBows, v98) ~= nil then
                            local function v135(p14) -- line: 693
                                -- upvalues: BedwarsBows (copy)
                                local item = p14.item

                                if item then
                                    local itemType = p14.item.itemType

                                    item = table.find(BedwarsBows, itemType) ~= nil
                                end

                                return item
                            end

                            v110 = -1

                            for v136, v137 in hotbar do
                                local v138 = v136 - 1
                                local v139 = v137.item

                                if v139 then
                                    v138 = v137.item.itemType
                                    v139 = table.find(BedwarsBows, v138) ~= nil
                                end

                                if v139 == true then
                                    v110 = v136 - 1
                                    break
                                end

                                v110 = -1
                            end

                            local v140 = hotbar[v110 + 1]

                            if v140 ~= nil then
                                v140 = v140.item

                                if v140 ~= nil then
                                    v140 = v140.itemType
                                end
                            end

                            v111 = hotbar
                            v69 = v60

                            if v140 then
                                v140 = (table.find(BedwarsBows, v140) or 0) - 1

                                local Name = p8.tool.Name

                                if v140 < (table.find(BedwarsBows, Name) or 0) - 1 then
                                    v109 = v110
                                    v111 = #hotbar
                                    v111 = table.create(v111)

                                    for v141, v142 in hotbar do
                                        if v141 - 1 == v110 then
                                            v111[v141] = {
                                                item = t11
                                            }
                                        else
                                            v111[v141] = v142
                                        end
                                    end

                                    v69 = v60
                                    v112 = true
                                else
                                    v69 = true
                                    v112 = false
                                end
                            else
                                v112 = false
                            end
                        else
                            v100 = p8.tool.Name

                            if table.find(BedwarsPickaxes, v100) ~= nil then
                                v110 = function(p13) -- line: 752
                                    -- upvalues: BedwarsPickaxes (copy)
                                    local item = p13.item

                                    if item then
                                        local itemType = p13.item.itemType

                                        item = table.find(BedwarsPickaxes, itemType) ~= nil
                                    end

                                    return item
                                end

                                local n5 = -1

                                for v127, v128 in hotbar do
                                    local v129 = v127 - 1
                                    local v130 = v128.item

                                    if v130 then
                                        v129 = v128.item.itemType
                                        v130 = table.find(BedwarsPickaxes, v129) ~= nil
                                    end

                                    if v130 == true then
                                        n5 = v127 - 1
                                        break
                                    end
                                end

                                local v131 = hotbar[n5 + 1]

                                if v131 ~= nil then
                                    v131 = v131.item

                                    if v131 ~= nil then
                                        v131 = v131.itemType
                                    end
                                end

                                v111 = hotbar

                                if v131 then
                                    v131 = (table.find(BedwarsPickaxes, v131) or 0) - 1

                                    local Name = p8.tool.Name

                                    if v131 < (table.find(BedwarsPickaxes, Name) or 0) - 1 then
                                        v109 = n5
                                        v111 = table.create(#hotbar)

                                        for v133, v134 in hotbar do
                                            if v133 - 1 == n5 then
                                                v111[v133] = {
                                                    item = t11
                                                }
                                            else
                                                v111[v133] = v134
                                            end
                                        end

                                        v112 = true
                                    else
                                        v112 = false
                                    end
                                else
                                    v112 = false
                                end
                            elseif v95.replaces then
                                local n4 = -1

                                for v121, v122 in hotbar do
                                    local _ = v121 - 1
                                    local v123 = v122.item

                                    if v123 then
                                        v123 = v95.replaces

                                        if v123 ~= nil then
                                            local itemType = v122.item.itemType

                                            v123 = table.find(v123, itemType) ~= nil
                                        end
                                    end

                                    if v123 == true then
                                        n4 = v121 - 1
                                        break
                                    end
                                end

                                local v124 = hotbar[n4 + 1]

                                if v124 ~= nil then
                                    v124 = v124.item

                                    if v124 ~= nil then
                                        v124 = v124.itemType
                                    end
                                end

                                if v124 then
                                    v109 = n4
                                    v111 = #hotbar
                                    v111 = table.create(v111)

                                    for v125, v126 in hotbar do
                                        if v125 - 1 == n4 then
                                            v111[v125] = {
                                                item = t11
                                            }
                                        else
                                            v111[v125] = v126
                                        end
                                    end

                                    v112 = true
                                else
                                    v111 = hotbar
                                    v112 = false
                                end
                            else
                                v111 = hotbar
                                v112 = false
                            end

                            v69 = v60
                        end
                    end

                    if not (v92 > -1) or v112 or v69 then
                        hotbar = v111
                    else
                        v110 = #v111
                        hotbar = table.create(v110)

                        for v143, v144 in v111 do
                            if v143 - 1 == n2 then
                                hotbar[v143] = {
                                    item = t11
                                }
                            else
                                hotbar[v143] = v144
                            end
                        end
                    end

                    if v109 == v59.observedInventory.hotbarSlot then
                        hand = hotbar[v109 + 1].item
                    end
                end

                if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                    hand = nil
                end

                ClientSyncEvents.ItemAdded:fire(t11.tool)

                local t12 = {}

                for v145, v146 in v59 do
                    t12[v145] = v146
                end

                v69 = {}

                for v147, v148 in v59.observedInventory do
                    v69[v147] = v148
                end

                v99 = {}

                for v149, v150 in v59.observedInventory.inventory do
                    v99[v149] = v150
                end

                v99.items = v91
                v99.hand = hand
                v99.armor = v66
                v99.backpack = v94
                v69.inventory = v99
                v69.hotbar = hotbar
                t12.observedInventory = v69

                return t12
            end

            ClientSyncEvents.ItemAdded:fire(t11.tool)

            local t13 = {}

            for v151, v152 in v59 do
                t13[v151] = v152
            end

            local t14 = {}

            for v153, v154 in v59.observedInventory do
                t14[v153] = v154
            end

            items3 = {}

            for v155, v156 in v59.observedInventory.inventory do
                items3[v155] = v156
            end

            v69 = {}
            v67 = #v69
            armor = v59.observedInventory.inventory.items
            v94 = #armor
            table.move(armor, 1, v94, v67 + 1, v69)
            v69[v67 + v94 + 1] = t11
            items3.items = v69
            t14.inventory = items3
            t13.observedInventory = t14

            return (projectSlotSnapshot(t13, v59.slotSnapshot))
        end

        if p8.type == "RestoreHotBar" then
            if v60 then
                return v59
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

            v68 = function(p15) -- line: 917
                -- upvalues: BedwarsMelees (copy)
                local n6 = 0
                local item

                local function v157(p16, p17) -- line: 921
                    -- upvalues: n6 (ref), item (ref), BedwarsMelees (copy)
                    if not p16.item then
                        return nil
                    end

                    local itemType = p16.item.itemType

                    if table.find(BedwarsMelees, itemType) ~= nil then
                        if item then
                            local itemType = item.itemType
                            local v158 = (table.find(BedwarsMelees, itemType) or 0) - 1
                            local itemType2 = p16.item.itemType

                            if v158 < (table.find(BedwarsMelees, itemType2) or 0) - 1 then
                                item = p16.item
                                n6 = p17
                            end

                            return
                        end

                        item = p16.item
                        n6 = p17
                    end

                    return nil
                end

                for v159, v160 in p15 do
                    v157(v160, v159 - 1, p15)
                end

                if n6 ~= nil and item then
                    return {
                        slotIndex = n6,
                        inventoryItem = item
                    }
                end
            end

            v61 = v68(savedHotbar)
            items3 = v68(v59.observedInventory.hotbar)

            if v61 and items3 then
                savedHotbar[v61.slotIndex + 1] = {
                    item = items3.inventoryItem
                }
            end

            items3 = v59.observedInventory.hotbar

            v61 = function(p18, p19) -- line: 967
                -- upvalues: savedHotbar (copy)
                if not p19.item then
                    return p18
                end

                local n7 = -1

                for v161, v162 in savedHotbar do
                    local _ = v161 - 1
                    local item = v162.item

                    if item ~= nil then
                        item = item.itemType
                    end

                    local item2 = p19.item

                    if item2 ~= nil then
                        item2 = item2.itemType
                    end

                    if item == item2 == true then
                        n7 = v161 - 1
                        break
                    end
                end

                if n7 >= 0 then
                    table.insert(p18.savedItems, {
                        index = n7,
                        item = p19.item
                    })
                else
                    table.insert(p18.extraItems, p19.item)
                end

                return p18
            end

            v68 = {
                savedItems = {},
                extraItems = {}
            }
            v69 = #items3

            for i = 1, v69 do
                v68 = v61(v68, items3[i], i - 1, items3)
            end

            for v163, v164 in v68.savedItems do
                v66 = v163 - 1
                t15[v164.index + 1] = {
                    item = v164.item
                }
            end

            v61 = v68.extraItems

            items3 = function(p20) -- line: 1031
                -- upvalues: t15 (copy)
                local function v165(p21) -- line: 1032
                    return p21.item == nil
                end

                local n8 = -1

                for v166, v167 in t15 do
                    local _ = v166 - 1

                    if v167.item == nil == true then
                        n8 = v166 - 1
                        break
                    end
                end

                t15[n8 + 1] = {
                    item = p20
                }
            end

            for v168, v169 in v61 do
                items3(v169, v168 - 1, v61)
            end

            items3 = {}

            for v170, v171 in v59 do
                items3[v170] = v171
            end

            v61 = {}

            for v172, v173 in v59.observedInventory do
                v61[v172] = v173
            end

            local t17 = {}

            for v174, v175 in v59.observedInventory.inventory do
                t17[v174] = v175
            end

            v61.inventory = t17
            v61.hotbar = t15
            items3.observedInventory = v61

            return items3
        end

        if p8.type == "InventoryRemoveItem" then
            items2 = v59.observedInventory.hotbar
            v61 = #items2
            v68 = table.create(v61)

            for v176, v177 in items2 do
                hotbar = v176 - 1
                hotbar = v177.item

                if hotbar ~= nil then
                    hotbar = hotbar.tool
                end

                if hotbar == p8.tool then
                    v68[v176] = {
                        item = nil
                    }
                else
                    v68[v176] = v177
                end
            end

            items = v59.observedInventory.inventory.items

            local t18 = {}

            items3 = 0

            for v178, v179 in items do
                v91 = v178 - 1

                if v179.tool ~= p8.tool == true then
                    items3 += 1
                    t18[items3] = v179
                end
            end

            items3 = v59.observedInventory.inventory.armor
            v69 = -1

            for v180, v181 in items3 do
                v90 = v180 - 1
                v91 = v181 ~= "empty" and v181.tool == p8.tool

                if v91 == true then
                    v69 = v180 - 1
                    break
                end

                v69 = -1
            end

            if v69 > -1 then
                armor = #items3
                v67 = table.create(armor)

                for v182, v183 in items3 do
                    if v182 - 1 == v69 then
                        v67[v182] = "empty"
                    else
                        v67[v182] = v183
                    end
                end
            else
                v67 = items3
            end

            v93 = v59.observedInventory.inventory.backpack
            armor = if v93 ~= nil then v93.tool else v93

            if armor == p8.tool then
                v93 = nil
            end

            armor = v59.observedInventory.inventory.hand
            v94 = if armor ~= nil then armor.tool else armor

            if v94 == p8.tool then
                armor = nil
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                armor = nil
            end

            local t19 = {}

            for v184, v185 in v59 do
                t19[v184] = v185
            end

            hotbar = {}

            for v186, v187 in v59.observedInventory do
                hotbar[v186] = v187
            end

            hotbar.hotbar = v68
            v68 = {}

            for v188, v189 in v59.observedInventory.inventory do
                v68[v188] = v189
            end

            v68.items = t18
            v68.hand = armor
            v68.armor = v67
            v68.backpack = v93
            hotbar.inventory = v68
            t19.observedInventory = hotbar

            return t19
        end

        if p8.type == "InventoryAddToHotbar" then
            if v60 then
                return v59
            end

            items2 = v59.observedInventory.hotbar[p8.slot + 1]
            items = v59.observedInventory.hotbar
            v68 = v59.observedInventory.inventory.hand

            local v190 = v59.observedInventory.inventory.items

            items3 = items2.item

            local v191 = Workspace:GetServerTimeNow()
            local v192 = items

            if items3 then
                v67 = function(p22, p23) -- line: 1191
                    -- upvalues: p8 (copy), v190 (ref), v191 (ref)
                    if p23 ~= p8.slot then
                        return p22
                    end

                    v191 = p8.item.addedToBackpackTime

                    local v193 = v190
                    local v195 = table.create(#v193)

                    for v196, v197 in v193 do
                        local _ = v196 - 1
                        local tool = v197.tool
                        local item = p22.item

                        if item ~= nil then
                            item = item.tool
                        end

                        local v198 = v197

                        if tool == item then
                            v198 = {}

                            for v199, v200 in v197 do
                                v198[v199] = v200
                            end

                            v198.addedToBackpackTime = p8.item.addedToBackpackTime
                        end

                        v195[v196] = v198
                    end

                    v190 = v195

                    return {
                        item = nil
                    }
                end

                v94 = #items
                v192 = table.create(v94)

                for v201, v202 in items do
                    v192[v201] = v67(v202, v201 - 1, items)
                end

                if p8.slot == v59.observedInventory.hotbarSlot then
                    v68 = nil
                end
            end

            v94 = #v192
            armor = table.create(v94)

            for v203, v204 in v192 do
                if v203 - 1 == p8.slot then
                    armor[v203] = {
                        item = p8.item
                    }
                else
                    armor[v203] = v204
                end
            end

            if p8.slot == v59.observedInventory.hotbarSlot then
                v68 = armor[p8.slot + 1].item
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                v68 = nil
            end

            local t20 = {}

            for v205, v206 in v59 do
                t20[v205] = v206
            end

            v67 = {}

            for v207, v208 in v59.observedInventory do
                v67[v207] = v208
            end

            v67.hotbar = armor
            items3 = {}

            for v209, v210 in v59.observedInventory.inventory do
                items3[v209] = v210
            end

            items3.items = v190
            items3.hand = v68
            v67.inventory = items3
            t20.observedInventory = v67

            return t20
        end

        if p8.type == "InventorySwapHotbarSlots" then
            if v60 then
                return v59
            end

            items2 = v59.observedInventory.hotbar

            local v211 = items2[p8.slotIndex1 + 1]
            local v212 = items2[p8.slotIndex2 + 1]

            items3 = function(p24, p25) -- line: 1287
                -- upvalues: p8 (copy), v211 (copy), v212 (copy)
                if p25 == p8.slotIndex1 then
                    return {
                        item = v212.item
                    }
                end

                if p25 == p8.slotIndex2 then
                    return {
                        item = v211.item
                    }
                end

                return p24
            end

            v67 = #items2
            v69 = table.create(v67)

            for v213, v214 in items2 do
                v69[v213] = items3(v214, v213 - 1, items2)
            end

            local hand = v59.observedInventory.inventory.hand

            if p8.slotIndex1 == v59.observedInventory.hotbarSlot then
                hand = v212.item
            elseif p8.slotIndex2 == v59.observedInventory.hotbarSlot then
                hand = v211.item
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                hand = nil
            end

            items3 = {}

            for v215, v216 in v59 do
                items3[v215] = v216
            end

            v61 = {}

            for v217, v218 in v59.observedInventory do
                v61[v217] = v218
            end

            v61.hotbar = v69
            items2 = {}

            for v219, v220 in v59.observedInventory.inventory do
                items2[v219] = v220
            end

            items2.hand = hand
            v61.inventory = items2
            items3.observedInventory = v61

            return items3
        end

        if p8.type == "InventoryRemoveFromHotbar" then
            if v60 then
                return v59
            end

            local item = v59.observedInventory.hotbar[p8.slot + 1].item

            items = v59.observedInventory.hotbar
            items3 = #items
            v61 = table.create(items3)

            for v221, v222 in items do
                if v221 - 1 == p8.slot then
                    v61[v221] = {
                        item = nil
                    }
                else
                    v61[v221] = v222
                end
            end

            v68 = v59.observedInventory.inventory.hand

            if p8.slot == v59.observedInventory.hotbarSlot then
                v68 = nil
            end

            local t21 = {}

            items3 = #t21
            v69 = v59.observedInventory.inventory.items
            table.move(v69, 1, #v69, items3 + 1, t21)
            armor = #t21
            v67 = table.create(armor)

            for v223, v224 in t21 do
                v90 = v223 - 1
                v89 = v224.itemType
                v92 = if item ~= nil then item.itemType else item

                local v225 = v224

                if v89 == v92 then
                    v225 = {}

                    for v226, v227 in v224 do
                        v225[v226] = v227
                    end

                    v225.addedToBackpackTime = Workspace:GetServerTimeNow()
                end

                v67[v223] = v225
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                v68 = nil
            end

            v69 = {}

            for v228, v229 in v59 do
                v69[v228] = v229
            end

            t21 = {}

            for v230, v231 in v59.observedInventory do
                t21[v230] = v231
            end

            t21.hotbar = v61
            v61 = {}

            for v232, v233 in v59.observedInventory.inventory do
                v61[v232] = v233
            end

            v61.items = v67
            v61.hand = v68
            t21.inventory = v61
            v69.observedInventory = t21

            return v69
        end

        if p8.type == "UnequipItemInHand" then
            items2 = if p8.equip then v59.observedInventory.hotbar[v59.observedInventory.hotbarSlot + 1].item else nil

            if items2 and ClientSyncEvents.NewHandItem:fire():isCancelled() then
                items2 = nil
            end

            local t22 = {}

            for v234, v235 in v59 do
                t22[v234] = v235
            end

            if p8.equip then
                v61 = nil
            else
                v61 = {}
                items3 = v59.observedPlayer

                if items3 ~= nil then
                    items3 = items3.Character
                end

                v61.character = items3
            end

            t22.handSuppressed = v61

            local t23 = {}

            for v236, v237 in v59.observedInventory do
                t23[v236] = v237
            end

            v61 = {}

            for v238, v239 in v59.observedInventory.inventory do
                v61[v238] = v239
            end

            v61.hand = items2
            t23.inventory = v61
            t22.observedInventory = t23

            return t22
        end

        if p8.type == "InventorySetArmorItem" then
            items2 = v59.observedInventory.inventory.items
            items = v59.observedInventory.inventory.armor[p8.armorSlot + 1]

            if items ~= "empty" then
                local t24 = {}

                v61 = #t24
                items3 = #items2
                table.move(items2, 1, items3, v61 + 1, t24)
                items2 = t24
                v61 += items3
                items3 = {}

                for v240, v241 in items do
                    items3[v240] = v241
                end

                items3.addedToBackpackTime = Workspace:GetServerTimeNow()
                t24[v61 + 1] = items3
            end

            items = v59.observedInventory.hotbar
            v68 = v59.observedInventory.inventory.hand

            if p8.item ~= nil then
                local t25 = {}

                v67 = 0

                for v242, v243 in items2 do
                    v89 = v242 - 1

                    if v243 ~= p8.item == true then
                        v67 += 1
                        t25[v67] = v243
                    end
                end

                items2 = t25
                v94 = #items
                armor = table.create(v94)

                for v244, v245 in items do
                    v89 = v244 - 1

                    if v245.item == p8.item then
                        armor[v244] = {
                            item = nil
                        }
                    else
                        armor[v244] = v245
                    end
                end

                v67 = v59.observedInventory.inventory.hand

                if v67 ~= nil then
                    v67 = v67.tool
                end

                if v67 == p8.item.tool then
                    v68 = nil
                end

                items = armor
            end

            local t26 = {}

            items3 = #t26
            v69 = v59.observedInventory.inventory.armor
            table.move(v69, 1, #v69, items3 + 1, t26)
            t26[p8.armorSlot + 1] = p8.item or "empty"
            v69 = {}

            for v246, v247 in v59 do
                v69[v246] = v247
            end

            items3 = {}

            for v248, v249 in v59.observedInventory do
                items3[v248] = v249
            end

            items3.hotbar = items
            items = {}

            for v250, v251 in v59.observedInventory.inventory do
                items[v250] = v251
            end

            items.items = items2
            items.armor = t26
            items.hand = v68
            items3.inventory = items
            v69.observedInventory = items3

            return v69
        end

        if p8.type == "InventorySetBackpack" then
            items2 = v59.observedInventory.inventory.items
            items = v59.observedInventory.inventory.backpack

            local v252 = items2

            if items then
                v252 = {}
                v61 = #v252
                items3 = #items2
                table.move(items2, 1, items3, v61 + 1, v252)
                v61 += items3
                items3 = {}

                for v253, v254 in items do
                    items3[v253] = v254
                end

                items3.addedToBackpackTime = Workspace:GetServerTimeNow()
                v252[v61 + 1] = items3
            end

            items = v59.observedInventory.hotbar
            v68 = v59.observedInventory.inventory.hand

            if p8.item ~= nil then
                local t27 = {}

                v67 = 0

                for v255, v256 in v252 do
                    v89 = v255 - 1

                    if v256 ~= p8.item == true then
                        v67 += 1
                        t27[v67] = v256
                    end
                end

                v252 = t27
                v94 = #items
                armor = table.create(v94)

                for v257, v258 in items do
                    v89 = v257 - 1

                    if v258.item == p8.item then
                        armor[v257] = {
                            item = nil
                        }
                    else
                        armor[v257] = v258
                    end
                end

                v67 = v59.observedInventory.inventory.hand

                if v67 ~= nil then
                    v67 = v67.tool
                end

                if v67 == p8.item.tool then
                    v68 = nil
                end

                items = armor
            end

            v61 = p8.item
            items3 = {}

            for v259, v260 in v59 do
                items3[v259] = v260
            end

            v69 = {}

            for v261, v262 in v59.observedInventory do
                v69[v261] = v262
            end

            v69.hotbar = items
            items = {}

            for v263, v264 in v59.observedInventory.inventory do
                items[v263] = v264
            end

            items.items = v252
            items.backpack = v61
            items.hand = v68
            v69.inventory = items
            items3.observedInventory = v69

            return items3
        end

        if p8.type == "ChestAddItem" then
            items2 = v59.observedInventory.observedChest or {
                items = {}
            }

            local v265

            if p8.itemInstance == "empty" then
                v265 = "empty"
                items = "empty"
            else
                items = {
                    tool = p8.itemInstance,
                    itemType = p8.itemInstance.Name,
                    amount = p8.itemInstance:GetAttribute("Amount"),
                    addedToBackpackTime = Workspace:GetServerTimeNow(),
                    itemSkin = p8.itemInstance:GetAttribute("ItemSkin")
                }
                v265 = items
            end

            local v266 = {}

            v61 = #v266
            items3 = items2.items
            table.move(items3, 1, #items3, v61 + 1, v266)

            if p8.itemInstance == "empty" then
                v61 = false
            else
                v69 = p8.itemInstance:GetAttribute("ChestSlot")

                if v69 ~= nil then
                    if v266[v69 + 1] == "empty" then
                        v61 = true
                        v266[v69 + 1] = items
                    else
                        v61 = false
                    end
                else
                    v61 = false
                end
            end

            if not v61 then
                local v267 = false

                v94 = #v266
                armor = table.create(v94)

                for v268, v269 in v266 do
                    v92 = v268 - 1

                    if v267 then
                        armor[v268] = v269
                    elseif v269 == "empty" then
                        v267 = true
                        armor[v268] = v265
                    else
                        armor[v268] = v269
                    end
                end

                v266 = armor

                if not v267 then
                    table.insert(armor, v265)
                end
            end

            local t29 = {}

            for v270, v271 in v59 do
                t29[v270] = v271
            end

            v69 = {}

            for v272, v273 in v59.observedInventory do
                v69[v272] = v273
            end

            v67 = {}

            for v274, v275 in v59.observedInventory.observedChest do
                v67[v274] = v275
            end

            v67.items = v266
            v69.observedChest = v67
            t29.observedInventory = v69

            return t29
        end

        if p8.type == "ChestRemoveItem" then
            items2 = v59.observedInventory.observedChest or {
                items = {}
            }

            local t30 = {}

            for v276, v277 in v59 do
                t30[v276] = v277
            end

            local t31 = {}

            for v278, v279 in v59.observedInventory do
                t31[v278] = v279
            end

            local t32 = {}

            for v280, v281 in v59.observedInventory.observedChest do
                t32[v280] = v281
            end

            items3 = {}
            v69 = #items3
            v67 = items2.items
            v94 = #v67
            armor = table.create(v94)

            for v282, v283 in v67 do
                v92 = v282 - 1

                if v283 == "empty" then
                    armor[v282] = v283
                elseif v283.tool == p8.itemInstance then
                    armor[v282] = "empty"
                else
                    armor[v282] = v283
                end
            end

            table.move(armor, 1, #armor, v69 + 1, items3)
            t32.items = items3
            t31.observedChest = t32
            t30.observedInventory = t31

            return t30
        end

        if p8.type == "ChestItemSetAmount" then
            items2 = v59.observedInventory.observedChest or {
                items = {}
            }

            local t33 = {}

            for v284, v285 in v59 do
                t33[v284] = v285
            end

            local t34 = {}

            for v286, v287 in v59.observedInventory do
                t34[v286] = v287
            end

            local t35 = {}

            for v288, v289 in v59.observedInventory.observedChest do
                t35[v288] = v289
            end

            items3 = items2.items
            v67 = #items3
            v69 = table.create(v67)

            for v290, v291 in items3 do
                v90 = v290 - 1
                v90 = v291

                if v291 == "empty" then
                elseif v291.tool == p8.itemInstance then
                    v90 = {}

                    for v292, v293 in v291 do
                        v90[v292] = v293
                    end

                    v90.amount = p8.amount
                end

                v69[v290] = v90
            end

            t35.items = v69
            t34.observedChest = t35
            t33.observedInventory = t34

            return t33
        end

        if p8.type == "ChestClear" then
            local t36 = {}

            for v294, v295 in v59 do
                t36[v294] = v295
            end

            local t37 = {}

            for v296, v297 in v59.observedInventory do
                t37[v296] = v297
            end

            v68 = {}

            for v298, v299 in v59.observedInventory.observedChest do
                v68[v298] = v299
            end

            v68.items = makeEmptyChest()
            t37.observedChest = v68
            t36.observedInventory = t37

            return t36
        end

        if p8.type == "InventorySelectHotbarItemGroup" then
            items2 = -1
            items = 1e999
            v68 = 0
            v61 = false

            while true do
                if v61 then
                    v68 += 1
                else
                    v61 = true
                end

                if v68 < #v59.observedInventory.hotbar then
                    items3 = v59.observedInventory.hotbar[v68 + 1]

                    if items3.item then
                        v69 = getItemMeta(items3.item.itemType)

                        if p8.itemGroup ~= "sword" or not v69.sword and not v69.actsAsSwordGroup then
                            v93 = items

                            local v300 = items2

                            if p8.itemGroup == "block" and v69.block and v69.block.greedyMesh then
                                v67 = if v69.block.wool then ItemType.WOOL_WHITE else items3.item.itemType
                                armor = BedwarsShop.getShopItem(v67, nil)
                                v93 = if armor ~= nil then armor.currency else armor

                                if v93 == ItemType.IRON then
                                    v93 = armor.price / armor.amount

                                    if items < v93 then
                                        v93 = items
                                    else
                                        v300 = v68
                                    end
                                else
                                    v93 = items
                                end
                            end

                            items2 = v300
                            items = v93
                            continue
                        end

                        items2 = v68
                        break
                    end

                    continue
                end

                break
            end

            items = v59.observedInventory.hotbar[items2 + 1]

            if items ~= nil then
                items = items.item
            end

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                items = nil
            end

            if items2 == -1 then
                return v59
            end

            local t38 = {}

            for v301, v302 in v59 do
                t38[v301] = v302
            end

            t38.handSuppressed = nil
            v61 = {}

            for v303, v304 in v59.observedInventory do
                v61[v303] = v304
            end

            v61.hotbarSlot = items2
            items3 = {}

            for v305, v306 in v59.observedInventory.inventory do
                items3[v305] = v306
            end

            items3.hand = items
            v61.inventory = items3
            t38.observedInventory = v61

            return t38
        end

        items2 = p8.type

        if items2 == "SetObservedPlayer" then
            items = {}

            for v307, v308 in v59 do
                items[v307] = v308
            end

            items.observedPlayer = p8.observedPlayer

            if v59.observedPlayer == p8.observedPlayer then
                items.handSuppressed = v59.handSuppressed
            else
                items.handSuppressed = nil
            end

            if p8.observedPlayer == Players.LocalPlayer and v59.slotSnapshot then
                items = projectSlotSnapshot(items, v59.slotSnapshot)
            end

            return items
        end

        if items2 == "InventorySelectHotbarSlot" then
            items = v59.observedInventory.hotbar[p8.slot + 1].item

            if ClientSyncEvents.NewHandItem:fire():isCancelled() then
                items = nil
            end

            v68 = {}

            for v309, v310 in v59 do
                v68[v309] = v310
            end

            v68.handSuppressed = nil
            v61 = {}

            for v311, v312 in v59.observedInventory do
                v61[v311] = v312
            end

            v61.hotbarSlot = p8.slot
            items3 = {}

            for v313, v314 in v59.observedInventory.inventory do
                items3[v313] = v314
            end

            items3.hand = items
            v61.inventory = items3
            v68.observedInventory = v61

            return v68
        end

        if items2 ~= "IncrementTaxState" then
            return v59
        end

        items = {}

        for v315, v316 in v59 do
            items[v315] = v316
        end

        items.taxState = v59.taxState + 1

        return items
    end,
    InitialInventoryState = t1
}
