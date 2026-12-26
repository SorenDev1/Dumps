-- https://lua.expert

return {
    isTimeFrameWithinTabFreezeAnticheatReport = function(p1, p2, p3) -- isTimeFrameWithinTabFreezeAnticheatReport | line: 3
        local v1 = p3.endServerTime - p3.frozenSeconds
        local endServerTime = p3.endServerTime

        return v1 <= p2 and p1 <= endServerTime
    end
}
