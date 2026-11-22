-- https://lua.expert

local t1 = {
    costMultipliers = {},
    buffCounts = {},
    activeBuffCounts = {}
}

return {
    SnakeShrineReducer = function(p1, p2) -- SnakeShrineReducer | line: 7
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1
        local t2 = {}

        for v2, v3 in v1 do
            t2[v2] = v3
        end

        if p2.type == "UpdateSnakeShrinePurchaseState" then
            t2.costMultipliers = p2.costMultipliers
            t2.buffCounts = p2.buffCounts
            t2.activeBuffCounts = p2.activeBuffCounts
        end

        return t2
    end
}
