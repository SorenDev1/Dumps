-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.KillHider = 0
t1[0] = "KillHider"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.TauntSound = 0
t4[0] = "TauntSound"
self2.TauntFirework = 1
t4[1] = "TauntFirework"
self2.KillHunter = 2
t4[2] = "KillHunter"
self2.Win = 3
t4[3] = "Win"
self2.Alive = 4
t4[4] = "Alive"

local t7 = {
    [self.KillHider] = 40
}
local t8 = {
    [self2.TauntSound] = 5,
    [self2.Alive] = 10,
    [self2.TauntFirework] = 10,
    [self2.KillHunter] = 80,
    [self2.Win] = 100
}

return {
    HunterScoreType = self,
    HiderScoreType = self2,
    getHiderCurrency = function(p1) -- line: 38
        -- upvalues: t8 (copy)
        return t8[p1]
    end,
    getHunterCurrency = function(p2) -- line: 41
        -- upvalues: t7 (copy)
        return t7[p2]
    end
}
