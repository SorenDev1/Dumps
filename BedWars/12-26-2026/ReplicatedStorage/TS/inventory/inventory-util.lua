-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local t1 = {}

function t1.getInventory(p1) -- line: 9
    -- upvalues: v1 (copy), EntityUtil (copy), ArmorSlot (copy)
    local t2 = {
        hand = nil,
        items = {}
    }
    local v2 = v1.values(ArmorSlot)

    local function v3() -- line: 16
        return "empty"
    end

    local v5 = table.create(#v2)

    for v6, _ in v2 do
        local _ = v6 - 1

        v5[v6] = "empty"
    end

    t2.armor = v5
    t2.backpack = nil

    local v7 = if p1.UserId == nil then p1 else EntityUtil:getEntity(p1)

    if v7 then
        local v8 = v7:getInventoryFolder()

        if v8 then
            for _, child in v8:GetChildren() do
                table.insert(t2.items, {
                    tool = child,
                    itemType = child.Name,
                    amount = child:GetAttribute("Amount"),
                    addedToBackpackTime = child:GetAttribute("AddedToBackpackTime"),
                    itemSkin = child:GetAttribute("ItemSkin")
                })
            end
        end

        local n1 = 0
        local v9 = false

        while true do
            if v9 then
                n1 += 1
            else
                v9 = true
            end

            if not (n1 < #v1.keys(ArmorSlot)) then
                break
            end

            local v10 = v7:getEquippedValue("ArmorInvItem_" .. tostring(n1))

            if v10 and v10.Value then
                local Value = v10.Value

                table.insert(t2.armor, {
                    tool = Value,
                    itemType = Value.Name,
                    amount = Value:GetAttribute("Amount"),
                    addedToBackpackTime = Value:GetAttribute("AddedToBackpackTime"),
                    itemSkin = Value:GetAttribute("ItemSkin")
                })
            end
        end

        local BedWarsBackpackSlot = v7:getEquippedValue("BedWarsBackpackSlot")

        if BedWarsBackpackSlot and (if BedWarsBackpackSlot == nil then BedWarsBackpackSlot else BedWarsBackpackSlot.Value) then
            local Value = BedWarsBackpackSlot.Value

            t2.backpack = {
                tool = Value,
                itemType = Value.Name,
                amount = Value:GetAttribute("Amount"),
                addedToBackpackTime = Value:GetAttribute("AddedToBackpackTime"),
                itemSkin = Value:GetAttribute("ItemSkin")
            }
        end

        local v11 = v7:getItemInHand()

        if v11 then
            t2.hand = {
                tool = v11,
                itemType = v11.Name,
                amount = v11:GetAttribute("Amount"),
                addedToBackpackTime = v11:GetAttribute("AddedToBackpackTime"),
                itemSkin = v11:GetAttribute("ItemSkin")
            }
        end
    end

    return t2
end

local getInventoryEntity, toInventoryItem

function t1.getHandItem(p2) -- line: 109
    -- upvalues: getInventoryEntity (ref), toInventoryItem (ref)
    local v12 = getInventoryEntity(p2)

    if v12 ~= nil then
        v12 = v12:getItemInHand()
    end

    if v12 then
        return toInventoryItem(v12)
    end

    return nil
end

function t1.getBackpackItem(p3) -- line: 122
    -- upvalues: getInventoryEntity (ref), toInventoryItem (ref)
    local v13 = getInventoryEntity(p3)

    if v13 ~= nil then
        v13 = v13:getEquippedValue("BedWarsBackpackSlot")

        if v13 ~= nil then
            v13 = v13.Value
        end
    end

    if v13 then
        return toInventoryItem(v13)
    end

    return nil
end

function getInventoryEntity(p4) -- line: 137
    -- upvalues: EntityUtil (copy)
    if p4.UserId == nil then
        return p4
    end

    return EntityUtil:getEntity(p4)
end

function toInventoryItem(p5) -- line: 144
    return {
        tool = p5,
        itemType = p5.Name,
        amount = p5:GetAttribute("Amount"),
        addedToBackpackTime = p5:GetAttribute("AddedToBackpackTime"),
        itemSkin = p5:GetAttribute("ItemSkin")
    }
end

function t1.getToolFromInventory(p6, p7) -- line: 154
    -- upvalues: getInventoryEntity (ref), toInventoryItem (ref)
    local v14 = getInventoryEntity(p6)

    if v14 ~= nil then
        v14 = v14:getInventoryFolder()

        if v14 ~= nil then
            v14 = v14:FindFirstChild(p7)
        end
    end

    if v14 then
        return toInventoryItem(v14)
    end

    return nil
end

local getAmount

function t1.hasEnough(p8, p9, p10) -- line: 170
    -- upvalues: getAmount (ref)
    if not (p10 < 0) and p10 == p10 and type(p10) == "number" then
        return p10 <= getAmount(p8, p9)
    end

    return false
end

function getAmount(p11, p12) -- line: 185
    -- upvalues: getInventoryEntity (ref)
    local v15 = getInventoryEntity(p11)

    if v15 ~= nil then
        v15 = v15:getInventoryFolder()
    end

    if not v15 then
        return 0
    end

    local n2 = 0

    for _, child in v15:GetChildren() do
        if child.Name == p12 then
            n2 += child:GetAttribute("Amount")
        end
    end

    return n2
end

t1.getAmount = getAmount

return {
    InventoryUtil = t1
}
