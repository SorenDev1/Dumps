-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ALIVE_PLAYERS = "players_alive"
t1.players_alive = "ALIVE_PLAYERS"
self.BEDS = "beds"
t1.beds = "BEDS"
self.SCORE = "score"
t1.score = "SCORE"
self.BRIDGE_DUEL_SCORE = "bridge_duel_score"
t1.bridge_duel_score = "BRIDGE_DUEL_SCORE"
self.LASSO_WARS_SCORE = "lasso_wars_score"
t1.lasso_wars_score = "LASSO_WARS_SCORE"
self.PVP_ARENA = "pvp_arena"
t1.pvp_arena = "PVP_ARENA"

return {
    GameHudWidget = self
}
