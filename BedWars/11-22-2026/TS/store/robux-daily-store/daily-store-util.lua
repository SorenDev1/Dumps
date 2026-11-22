-- https://lua.expert

local t1 = {
    REFRESH_PRODUCT_ID = 64,
    BASE_REFRESH_COST = 200,
    REFRESH_PRICE_ATTRIBUTE = "DailyStoreRefreshCost",
    getRefreshCost = function(p1) -- getRefreshCost | line: 11
        return 200 * 2 ^ p1
    end
}

function t1.getRandomSeed(p2, p3, p4) -- line: 15
    local v1 = tostring(p2) .. ":" .. p3 .. ":" .. tostring(p4)
    local t2 = { string.byte(v1, 1, #v1) }

    local function v3(p5, p6) -- line: 18
        return (p5 * 31 + p6) % 2147483647
    end

    local n1 = 0

    for i = 1, #t2 do
        local v5 = t2[i]
        local _ = i - 1

        n1 = (n1 * 31 + v5) % 2147483647
    end

    return n1
end

return {
    DailyStoreUtil = t1
}
