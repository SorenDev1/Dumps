-- https://lua.expert

local t1 = {
    ROUND_INTERVAL_SECONDS = 30,
    ROUND_PRE_BREAK_SECONDS = 5,
    ROUND_POST_BREAK_SECONDS = 5,
    MAX_NUM_WINNERS = 2
}

t1.AMOUNT_OF_PLAYERS_TO_BE_TAGGED_PER_ROUND = function(p1) -- line: 13
    local v2 = math.round(p1 / 4)

    if v2 < 1 then
        return 1
    end

    return v2
end

t1.TRIGGER__EXPLOSION_WARNING_THRESOLD_SECONDS = 30
t1.MAX_FLASHING_RATE_SECONDS = 0.1

return {
    HotPotatoConfig = t1
}
