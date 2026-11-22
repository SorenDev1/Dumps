-- https://lua.expert

local t1 = {
    MAX_OIL = 60,
    OIL_REGEN = 1,
    MAX_CHARGE_TIME = 3,
    BASE_COST = 10,
    EXTRA_COST_PER_SEC = 10,
    HEAL_PERCENT = 0.3,
    LARGE_MATCH_HEAL_PERCENT = 0.2
}

return {
    getOilAmount = function(p1) -- getOilAmount | line: 21
        local OilAmount = p1:GetAttribute("OilAmount")

        if OilAmount == nil then
            OilAmount = 0
        end

        return OilAmount
    end,
    JackBalance = t1
}
