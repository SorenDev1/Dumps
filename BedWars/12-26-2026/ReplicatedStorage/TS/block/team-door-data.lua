-- https://lua.expert

return {
    encodeTeamDoorTeamId = function(p1) -- encodeTeamDoorTeamId | line: 7
        local v1 = tonumber(p1)

        return if v1 ~= nil and not (v1 < 1) and not (v1 > 2147483647) and v1 == math.floor(v1) and tostring(v1) == p1 then v1 else nil
    end,
    decodeTeamDoorTeamId = function(p2) -- decodeTeamDoorTeamId | line: 14
        return if type(p2) == "number" and p2 == math.floor(p2) and not (p2 < 1) and not (p2 > 2147483647) then tostring(p2) else nil
    end
}
