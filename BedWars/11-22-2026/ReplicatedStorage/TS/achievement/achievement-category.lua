-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.CHALLENGE = "challenge"
t1.challenge = "CHALLENGE"
self.MATCH_LIFETIME = "match_lifetime"
t1.match_lifetime = "MATCH_LIFETIME"
self.EVENT = "event"
t1.event = "EVENT"
self.SYSTEM_LIFETIME = "system_lifetime"
t1.system_lifetime = "SYSTEM_LIFETIME"

return {
    AchievementCategory = self,
    AchievementCategoryMeta = {
        [self.CHALLENGE] = {
            text = "Challenge",
            color = Color3.fromRGB(0, 204, 255)
        },
        [self.MATCH_LIFETIME] = {
            text = "Match Lifetime",
            color = Color3.fromRGB(128, 255, 69)
        },
        [self.EVENT] = {
            text = "Event",
            color = Color3.fromRGB(255, 102, 64)
        },
        [self.SYSTEM_LIFETIME] = {
            text = "System Lifetime",
            color = Color3.fromRGB(255, 117, 224)
        }
    }
}
