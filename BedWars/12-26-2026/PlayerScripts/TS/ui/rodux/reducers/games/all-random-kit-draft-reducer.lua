-- https://lua.expert

local t1 = {
    kitSelection = {},
    kitPool = {},
    playerRerolls = {}
}

return {
    ARKDraftReducer = function(p1, p2) -- ARKDraftReducer | line: 7
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1

        if p2.type ~= "SetARKDraft" then
            return v1
        end

        local t2 = {}

        for v2, v3 in v1 do
            t2[v2] = v3
        end

        for v4, v5 in p2.data do
            t2[v4] = v5
        end

        return t2
    end
}
