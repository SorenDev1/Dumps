-- https://lua.expert

local t1 = {}

function t1.prepareHashVector3(p1) -- line: 5
    local v3 = tostring(p1.X) .. "," .. tostring(p1.Y) .. "," .. tostring(p1.Z)
    local t2 = {}
    local v4 = #v3

    for v5, v6 in { string.byte(v3, 1, v4) } do
        local _ = v5 - 1

        table.insert(t2, v6)

        local _ = #t2
    end

    return t2
end

return {
    RemoteHashUtil = t1
}
