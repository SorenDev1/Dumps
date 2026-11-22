-- https://lua.expert

local t1 = {}

function t1.makeKitStatsStarter() -- line: 5
    return {
        plays = 0,
        wins = 0,
        kills = 0
    }
end

return {
    KitStatsUtil = t1
}
