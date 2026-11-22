-- https://lua.expert

local t1 = {
    inventory = {},
    record = {}
}

return {
    ConsumableReducer = function(p1, p2) -- ConsumableReducer | line: 6
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1

        if p2.type == "ConsumableSetSome" then
            local t2 = {}

            for v2, v3 in v1 do
                t2[v2] = v3
            end

            for v4, v5 in p2.data do
                t2[v4] = v5
            end

            return t2
        end

        if p2.type == "ConsumableSetInventory" then
            local t3 = {}

            for v6, v7 in v1 do
                t3[v6] = v7
            end

            t3.inventory = p2.inventory

            return t3
        end

        if p2.type ~= "ConsumableSetRecord" then
            return v1
        end

        local t4 = {}

        for v8, v9 in v1 do
            t4[v8] = v9
        end

        t4.record = p2.record

        return t4
    end
}
