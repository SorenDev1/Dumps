-- https://lua.expert

local t1 = {}

function t1.getTimeString(p1) -- line: 5
    local v2 = math.floor(p1 / 60)
    local v3 = p1 - v2 * 60

    return string.format("%02i", v2) .. ":" .. string.format("%02i", v3)
end

return {
    TimerUtil = t1
}
