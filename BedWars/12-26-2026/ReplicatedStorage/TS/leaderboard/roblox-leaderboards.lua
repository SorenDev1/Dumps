-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ClanWarBeta = "ClanWarBeta"
t1.ClanWarBeta = "ClanWarBeta"
self.ClanWarAllTime = "ClanWarAllTime"
t1.ClanWarAllTime = "ClanWarAllTime"
self.GIFT_LEADERBOARD = "gift_leaderboard"
t1.gift_leaderboard = "GIFT_LEADERBOARD"
self.WeeklySkulls = "weekly_skulls"
t1.weekly_skulls = "WeeklySkulls"
self.MARROWS_MADNESS = "crypt_trial"
t1.crypt_trial = "MARROWS_MADNESS"
self.PENGUIN_ENDLESS = "penguin_endless"
t1.penguin_endless = "PENGUIN_ENDLESS"
self.THANKSGIVING_2026_FOOD = "thanksgiving_2026_food"
t1.thanksgiving_2026_food = "THANKSGIVING_2026_FOOD"

local t4 = {}

for v2, v3 in self do
    t4[v2] = v3
end

return {
    RobloxLeaderboardEnum = self,
    RobloxLeaderboard = t4
}
