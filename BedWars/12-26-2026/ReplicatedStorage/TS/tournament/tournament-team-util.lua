-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local TournamentDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-types").TournamentDivision
local t1 = {
    LOWER_DIVISION_CUTOFF = 1550,
    UPPER_DIVISION_CUTOFF = 2020,
    EXPIRATION_TIME = 1296000,
    MAX_TEAM_NAME_LENGTH = 20,
    MAX_TEAM_MEMBERS = 8,
    MAX_TEAM_INVITES = 12,
    TEAM_NAME_EDIT_COOLDOWN = 30,
    TEAM_ICON_EDIT_COOLDOWN = 30
}

t1.convertNameToTag = function(p1) -- line: 25
    -- upvalues: v1 (copy)
    local v2 = string.split(p1, " ")

    local function v3(_, p3) -- line: 27
        return p3 < 3
    end

    local t2 = {}
    local n1 = 0

    for v4, v5 in v2 do
        if v4 - 1 < 3 == true then
            n1 += 1
            t2[n1] = v5
        end
    end

    local function v6(p4) -- line: 41
        -- upvalues: v1 (copy)
        return v1.slice(p4, 0, 1)
    end

    local v8 = table.create(#t2)

    for v9, v10 in t2 do
        local _ = v9 - 1

        v8[v9] = v1.slice(v10, 0, 1)
    end

    return (string.upper(table.concat(v8, "")))
end

t1.convertDivisionToText = function(p5) -- line: 54
    -- upvalues: TournamentDivision (copy)
    if p5 == TournamentDivision.Division_I then
        return "Division I"
    end

    if p5 == TournamentDivision.Division_II then
        return "Division II"
    end

    if p5 == TournamentDivision.Division_III then
    end

    return "Division III"
end

return {
    TournamentTeamUtil = t1
}
