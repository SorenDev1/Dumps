-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SKULL_DROP = "skull_drop"
t1.skull_drop = "SKULL_DROP"
self.ARMOR_TRIM_BOOST = "armor_trim_boost"
t1.armor_trim_boost = "ARMOR_TRIM_BOOST"
self.AFK_WEEKEND = "afk_weekend"
t1.afk_weekend = "AFK_WEEKEND"
self.RANDOM_LOBBY_EVENT_WEEKEND = "random_lobby_event_weekend"
t1.random_lobby_event_weekend = "RANDOM_LOBBY_EVENT_WEEKEND"
self.LOGIN_REWARD_WEEKEND = "login_reward_weekend"
t1.login_reward_weekend = "LOGIN_REWARD_WEEKEND"

return {
    WeeklyTimedEvent = self
}
