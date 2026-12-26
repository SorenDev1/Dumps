-- https://lua.expert

local t1 = {
    inventory = true,
    hotbar = true,
    armor = true,
    backpack = true,
    chest = true
}

local function sameSlot(p1, p2) -- line: 12
    if p1.container == p2.container then
        return p1.index == p2.index
    end

    return false
end

local function slotKey(p3) -- line: 15
    return p3.container .. ":" .. tostring(p3.index)
end

local function isRef(p4) -- line: 18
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

local function isStack(p5) -- line: 36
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

local function referencedSlots(p6) -- line: 52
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

local function getExpectedStack(p7) -- line: 77
    return {
        container = p7.container,
        index = p7.index,
        itemType = p7.itemType,
        amount = if p7.amount == 1e999 then -1 else p7.amount
    }
end

local function slotsByKey(p8) -- line: 85
    local t4 = {}

    for _, v11 in p8 or {} do
        t4[v11.container .. ":" .. tostring(v11.index)] = v11
    end

    return t4
end

local function getInventorySlotPreconditions(p9, p10) -- line: 93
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
    local t5 = {}
    local t6 = {}

    for _, v14 in referencedSlots(p9) or {} do
        local v15 = v14.container .. ":" .. tostring(v14.index)

        if t6[v15] == nil then
            t6[v15] = true

            local v16 = (if v14.container == "chest" then v13 else v12)[v15]

            if v16 then
                table.insert(t5, {
                    container = v16.container,
                    index = v16.index,
                    itemType = v16.itemType,
                    amount = if v16.amount == 1e999 then -1 else v16.amount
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
            amount = if cursor.amount == 1e999 then -1 else cursor.amount
        },
        cursorOrigin = p10.player.cursorOrigin,
        slots = t5
    }
end

local function getTolerance(p11, p12) -- line: 124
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

local function matchesStack(p13, p14, p15) -- line: 149
    if not p13 or not p14 then
        return p13 == p14
    end

    if p13.itemType ~= p14.itemType then
        return false
    end

    if p15 == "same_type" then
        return true
    end

    local v19 = if p13.amount == -1 then 1e999 else p13.amount

    if p15 == "grow" then
        return v19 <= p14.amount
    end

    return p14.amount == v19
end

return {
    getInventorySlotPreconditions = getInventorySlotPreconditions,
    canRebaseInventoryTransaction = function(p16, p17, p18) -- canRebaseInventoryTransaction | line: 165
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
            local v20 = false

            if type(cursor) == "table" then
                local v21 = type(cursor.container) == "string"

                if v21 then
                    local v22 = t1[cursor.container] ~= nil

                    v20 = v22 and type(cursor.index) == "number"
                else
                    v20 = v21
                end
            end

            local v23 = false

            if v20 then
                local v24 = type(cursor.itemType) == "string"

                v23 = v24 and type(cursor.amount) == "number" and cursor.amount == cursor.amount
            end

            if not v23 then
                return false
            end
        end

        if cursorOrigin ~= nil and cursorOrigin ~= "player" and cursorOrigin ~= "chest" then
            return false
        end

        local t10 = {}

        for _, v25 in pairs(slots) do
            local v26

            if type(v25) == "table" then
                v26 = type(v25.container) == "string"

                if v26 then
                    v26 = t1[v25.container] ~= nil
                    v26 = v26 and type(v25.index) == "number"
                end
            else
                v26 = false
            end

            local v27

            if v26 then
                v27 = type(v25.itemType) == "string"
                v27 = v27 and type(v25.amount) == "number" and v25.amount == v25.amount
            else
                v27 = false
            end

            local v28 = not v27

            if not v28 then
                local n1 = 0

                for _ in t10 do
                    n1 += 1
                end

                v28 = n1 >= 128
            end

            if v28 then
                return false
            end

            t10[v25.container .. ":" .. tostring(v25.index)] = v25
        end

        local v29 = referencedSlots(p16)

        if not v29 then
            return false
        end

        if cursorOrigin == p17.player.cursorOrigin then
            local cursor2 = p17.player.cursor
            local v30 = if p16.operation == "drop" then "exact" else "grow"
            local v31 = false

            if not cursor or not cursor2 then
                v31 = cursor == cursor2
            elseif cursor.itemType == cursor2.itemType then
                if v30 == "same_type" then
                    v31 = true
                else
                    local v32 = if cursor.amount == -1 then 1e999 else cursor.amount

                    v31 = if v30 == "grow" then v32 <= cursor2.amount else cursor2.amount == v32
                end
            end

            if v31 then
                local chest

                if p18 == "chest" then
                    chest = p17.chest

                    if chest ~= nil then
                        chest = chest.slots
                    end
                else
                    chest = p17.player.slots
                end

                local v33 = slotsByKey(chest)
                local t11 = {}
                local n2 = 0

                for v34, v35 in v29 do
                    local _ = v34 - 1

                    if v35.container == "chest" == (p18 == "chest") == true then
                        n2 += 1
                        t11[n2] = v35
                    end
                end

                for v36, v37 in t11 do
                    local _ = v36 - 1
                    local v38 = t10[v37.container .. ":" .. tostring(v37.index)]
                    local v39 = v33[v37.container .. ":" .. tostring(v37.index)]
                    local v40 = getTolerance(p16, v37)
                    local v41

                    if v38 and v39 then
                        if v38.itemType == v39.itemType then
                            if v40 == "same_type" then
                                v41 = true
                            else
                                local v42 = if v38.amount == -1 then 1e999 else v38.amount

                                v41 = if v40 == "grow" then v42 <= v39.amount else v39.amount == v42
                            end
                        else
                            v41 = false
                        end
                    else
                        v41 = v38 == v39
                    end

                    if not v41 then
                        return false
                    end
                end

                return true
            end
        end

        return false
    end
}
