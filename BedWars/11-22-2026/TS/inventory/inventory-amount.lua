-- https://lua.expert

return {
    subtractInventoryAmount = function(p1, p2) -- subtractInventoryAmount | line: 2
        if p1 == p2 then
            return 0
        end

        return p1 - p2
    end,
    getRemainderAfterInfiniteRemoval = function(p3) -- getRemainderAfterInfiniteRemoval | line: 5
        local v1 = false
        local n1 = 0

        for _, v2 in p3 do
            if v1 then
                n1 += v2
            elseif v2 == 1e999 then
                v1 = true
            else
                n1 += v2
            end
        end

        return n1
    end
}
