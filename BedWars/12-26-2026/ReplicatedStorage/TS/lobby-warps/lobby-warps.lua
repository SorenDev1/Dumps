-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.AFK_AREA = "afk_area"
t1.afk_area = "AFK_AREA"
self.CRATE_ALTAR = "crate_altar"
t1.crate_altar = "CRATE_ALTAR"
self.SPAWN = "spawn"
t1.spawn = "SPAWN"
self.QUEUES = "queues"
t1.queues = "QUEUES"

return {
    LobbyWarp = self,
    LobbyWarpMeta = {
        [self.AFK_AREA] = {
            name = "Afk Area",
            tag = "afk-area-warp"
        },
        [self.CRATE_ALTAR] = {
            name = "Open Crates",
            tag = "crate-altar-warp"
        },
        [self.SPAWN] = {
            name = "Spawn",
            tag = "spawn-warp"
        },
        [self.QUEUES] = {
            name = "Queue NPCs",
            tag = "queues-warp"
        }
    }
}
