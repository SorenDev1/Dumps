-- https://lua.expert

local t1 = {}

function t1.getBlockDamage(p1, p2) -- line: 17
    local _math = math
    local v1 = 1 + (if p2 == nil then 0 else p2) * 0.1

    return p1 * _math.min(1.25, v1)
end

return {
    JailorConstants = t1
}
