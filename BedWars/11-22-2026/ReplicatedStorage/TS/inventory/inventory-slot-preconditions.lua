-- https://lua.expert

local t1 = {
    inventory = true,
    hotbar = true,
    armor = true,
    backpack = true,
    chest = true
}

local function sameSlot(p1, p2) -- line: 10
    if p1.container == p2.container then
        return p1.index == p2.index
    end

    return false
end

local function slotKey(p3) -- line: 13
    return p3.container .. ":" .. tostring(p3.index)
end

local function isRef(p4) -- line: 16
    -- upvalues: t1 (copy)
    if type(p4) ~= "table" then
        return false
    end

    local v1 = type(p4.container) == "string"

    if not v1 then
        return v1
    end

    local v2 = t1[p4.container] ~= nil

    if not v2 then
        return v2
    end

    return type(p4.index) == "number"
end

local function isStack(p5) -- line: 34
    -- upvalues: t1 (copy)
    local v3 = false

    if type(p5) == "table" then
        local v4 = type(p5.container) == "string"

        if v4 then
            local v5 = t1[p5.container] ~= nil

            v3 = v5 and type(p5.index) == "number"
        else
            v3 = v4
        end
    end

    if not v3 then
        return false
    end

    local v6 = type(p5.itemType) == "string"

    if not v6 then
        return v6
    end

    return type(p5.amount) == "number" and p5.amount == p5.amount
end

local function referencedSlots(p6) -- line: 50
    -- upvalues: t1 (copy)
    local t2 = {}
    local slots = p6.slots

    if slots ~= nil then
        if type(slots) ~= "table" then
            return nil
        end

        for _, v7 in pairs(slots) do
            local v8

            if type(v7) == "table" then
                v8 = type(v7.container) == "string"

                if v8 then
                    v8 = t1[v7.container] ~= nil
                    v8 = v8 and type(v7.index) == "number"
                end
            else
                v8 = false
            end

            if not v8 or #t2 >= 128 then
                return nil
            end

            table.insert(t2, v7)
        end
    end

    for _, v9 in {
            p6.slot,
            p6.target
        } do
        if v9 ~= nil then
            local v10

            if type(v9) == "table" then
                v10 = type(v9.container) == "string"

                if v10 then
                    v10 = t1[v9.container] ~= nil
                    v10 = v10 and type(v9.index) == "number"
                end
            else
                v10 = false
            end

            if not v10 then
                return nil
            end

            table.insert(t2, v9)
        end
    end

    return t2
end

local function withoutTool(p7) -- line: 75
    return {
        container = p7.container,
        index = p7.index,
        itemType = p7.itemType,
        amount = p7.amount
    }
end

local function slotsByKey(p8) -- line: 83
    local t3 = {}

    for _, v11 in p8 or {} do
        t3[v11.container .. ":" .. tostring(v11.index)] = v11
    end

    return t3
end

local function getInventorySlotPreconditions(p9, p10) -- line: 91
    -- upvalues: referencedSlots (copy), slotsByKey (copy)
    if p9.operation == "return_cursor" or p9.operation == "select_hotbar" then
        return nil
    end

    local v12 = slotsByKey(p10.player.slots)
    local chest = p10.chest

    if chest ~= nil then
        chest = chest.slots
    end

    local v13 = slotsByKey(chest)
    local t4 = {}
    local t5 = {}

    for _, v14 in referencedSlots(p9) or {} do
        local v15 = v14.container .. ":" .. tostring(v14.index)

        if t5[v15] == nil then
            t5[v15] = true

            local v16 = (if v14.container == "chest" then v13 else v12)[v15]

            if v16 then
                table.insert(t4, {
                    container = v16.container,
                    index = v16.index,
                    itemType = v16.itemType,
                    amount = v16.amount
                })
            end
        end
    end

    local cursor = p10.player.cursor

    return {
        cursor = cursor and {
            container = cursor.container,
            index = cursor.index,
            itemType = cursor.itemType,
            amount = cursor.amount
        },
        cursorOrigin = p10.player.cursorOrigin,
        slots = t4
    }
end

local function getTolerance(p11, p12) -- line: 122
    local operation = p11.operation
    local v17 = operation == "pickup"

    if not v17 and operation ~= "quick_move" then
        local v18 = operation == "place" or v17

        if v18 or operation == "collect" then
            v18 = true
        end

        if v18 or operation == "swap_hotbar" then
            v18 = true
        end

        if v18 or operation == "distribute" then
            return "same_type"
        end

        return "exact"
    end

    if p11.slot ~= nil then
        local slot = p11.slot

        if slot.container == p12.container and slot.index == p12.index then
            return "grow"
        end
    end

    return "exact"
end

local function matchesStack(p13, p14, p15) -- line: 147
    if not p13 or not p14 then
        return p13 == p14
    end

    if p13.itemType ~= p14.itemType then
        return false
    end

    if p15 == "same_type" then
        return true
    end

    if p15 == "grow" then
        return p14.amount >= p13.amount
    end

    return p14.amount == p13.amount
end

return {
    getInventorySlotPreconditions = getInventorySlotPreconditions,
    canRebaseInventoryTransaction = function(p16, p17, p18) -- canRebaseInventoryTransaction | line: 162
        -- upvalues: t1 (copy), referencedSlots (copy), slotsByKey (copy), getTolerance (copy)
        local expectedState = p16.expectedState

        if type(expectedState) ~= "table" then
            return false
        end

        local cursor, cursorOrigin, slots = expectedState.cursor, expectedState.cursorOrigin, expectedState.slots

        if type(slots) ~= "table" then
            return false
        end

        if cursor ~= nil then
            local v19 = false

            if type(cursor) == "table" then
                local v20 = type(cursor.container) == "string"

                if v20 then
                    local v21 = t1[cursor.container] ~= nil

                    v19 = v21 and type(cursor.index) == "number"
                else
                    v19 = v20
                end
            end

            local v22 = false

            if v19 then
                local v23 = type(cursor.itemType) == "string"

                v22 = v23 and type(cursor.amount) == "number" and cursor.amount == cursor.amount
            end

            if not v22 then
                return false
            end
        end

        if cursorOrigin ~= nil and cursorOrigin ~= "player" and cursorOrigin ~= "chest" then
            return false
        end

        local t8 = {}

        for _, v24 in pairs(slots) do
            local v25

            if type(v24) == "table" then
                v25 = type(v24.container) == "string"

                if v25 then
                    v25 = t1[v24.container] ~= nil
                    v25 = v25 and type(v24.index) == "number"
                end
            else
                v25 = false
            end

            local v26

            if v25 then
                v26 = type(v24.itemType) == "string"
                v26 = v26 and type(v24.amount) == "number" and v24.amount == v24.amount
            else
                v26 = false
            end

            local v27 = not v26

            if not v27 then
                local n1 = 0

                for _ in t8 do
                    n1 += 1
                end

                v27 = n1 >= 128
            end

            if v27 then
                return false
            end

            t8[v24.container .. ":" .. tostring(v24.index)] = v24
        end

        local v28 = referencedSlots(p16)

        if not v28 then
            return false
        end

        if cursorOrigin == p17.player.cursorOrigin then
            local cursor2 = p17.player.cursor
            local v29 = if p16.operation == "drop" then "exact" else "grow"

            if if not cursor or not cursor2 then cursor == cursor2 else cursor.itemType == cursor2.itemType and (v29 == "same_type" or (if v29 == "grow" then cursor2.amount >= cursor.amount else cursor2.amount == cursor.amount)) then
                local chest

                if p18 == "chest" then
                    chest = p17.chest

                    if chest ~= nil then
                        chest = chest.slots
                    end
                else
                    chest = p17.player.slots
                end

                local v30 = slotsByKey(chest)
                local t9 = {}
                local n2 = 0

                for v31, v32 in v28 do
                    local _ = v31 - 1

                    if v32.container == "chest" == (p18 == "chest") == true then
                        n2 += 1
                        t9[n2] = v32
                    end
                end

                for v33, v34 in t9 do
                    local _ = v33 - 1
                    local v35 = t8[v34.container .. ":" .. tostring(v34.index)]
                    local v36 = v30[v34.container .. ":" .. tostring(v34.index)]
                    local v37 = getTolerance(p16, v34)

                    if not (if v35 and v36 then v35.itemType == v36.itemType and (v37 == "same_type" or (if v37 == "grow" then v36.amount >= v35.amount else v36.amount == v35.amount)) else v35 == v36) then
                        return false
                    end
                end

                return true
            end
        end

        return false
    end
}
