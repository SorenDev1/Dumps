-- https://lua.expert

local function slotKey(p1) -- line: 2
    return p1.container .. ":" .. tostring(p1.index)
end

local function sameStack(p2, p3) -- line: 5
    if p2 ~= nil and p2.itemType == p3.itemType and p2.amount == p3.amount then
        return p2.tool == p3.tool
    end

    return false
end

local function createInventorySlotTracker() -- line: 8
    return {
        slots = {},
        touched = {}
    }
end

local function trackInventorySlots(p4, p5) -- line: 14
    local t1 = {}
    local t2 = {}

    for _, v1 in p5.slots do
        local v2 = v1.container .. ":" .. tostring(v1.index)

        t1[v2] = v1

        local v3 = p4.slots[v2]

        if v3 == nil or v3.itemType ~= v1.itemType or v3.amount ~= v1.amount or v3.tool ~= v1.tool then
            table.insert(t2, v1)
        end
    end

    for v4, v5 in p4.slots do
        if t1[v4] == nil then
            table.insert(t2, v5)
        end
    end

    for _, v6 in t2 do
        p4.touched[v6.container .. ":" .. tostring(v6.index)] = v6
    end

    if #t2 ~= 0 and p4.revision == p5.revision then
        p4.unsettledRevision = p5.revision
    end

    p4.revision = p5.revision
    p4.slots = t1
end

local function takeInventorySlotDelta(p6, p7) -- line: 40
    -- upvalues: trackInventorySlots (copy)
    trackInventorySlots(p6, p7)

    local baseRevision, touched = p6.baseRevision, p6.touched

    if p6.unsettledRevision == p7.revision then
        p6.baseRevision = nil
    else
        p6.baseRevision = p7.revision
    end

    p6.touched = {}

    local v7 = baseRevision == nil

    if not v7 then
        local n1 = 0

        for _ in touched do
            n1 += 1
        end

        v7 = #p7.slots <= n1
    end

    if v7 then
        return p7
    end

    local t3 = {}
    local t4 = {}

    for v8, v9 in touched do
        local v10 = p6.slots[v8]

        if v10 then
            table.insert(t3, v10)
        else
            table.insert(t4, {
                container = v9.container,
                index = v9.index
            })
        end
    end

    return {
        baseRevision = baseRevision,
        revision = p7.revision,
        changed = t3,
        removed = t4,
        cursor = p7.cursor,
        cursorOrigin = p7.cursorOrigin,
        ackSeq = p7.ackSeq
    }
end

local function applyInventorySlotDelta(p8, p9) -- line: 84
    if not p8 or p8.revision < p9.baseRevision then
        return nil
    end

    if p8.revision >= p9.revision then
        local t6 = {}

        for v11, v12 in p8 do
            t6[v11] = v12
        end

        t6.ackSeq = p9.ackSeq

        return t6
    end

    local t7 = {}

    for _, v13 in p9.changed do
        t7[v13.container .. ":" .. tostring(v13.index)] = true
    end

    for _, v14 in p9.removed do
        t7[v14.container .. ":" .. tostring(v14.index)] = true
    end

    local t8 = {
        revision = p9.revision
    }
    local t9 = {}
    local v15 = #t9
    local slots = p8.slots
    local t10 = {}
    local n2 = 0

    for v16, v17 in slots do
        local _ = v16 - 1

        if t7[v17.container .. ":" .. tostring(v17.index)] == nil == true then
            n2 += 1
            t10[n2] = v17
        end
    end

    local v18 = #t10

    table.move(t10, 1, v18, v15 + 1, t9)

    local v19 = v15 + v18
    local changed = p9.changed

    table.move(changed, 1, #changed, v19 + 1, t9)
    t8.slots = t9
    t8.cursor = p9.cursor
    t8.cursorOrigin = p9.cursorOrigin
    t8.ackSeq = p9.ackSeq

    return t8
end

return {
    createInventorySlotTracker = createInventorySlotTracker,
    trackInventorySlots = trackInventorySlots,
    takeInventorySlotDelta = takeInventorySlotDelta,
    applyInventorySlotDelta = applyInventorySlotDelta
}
