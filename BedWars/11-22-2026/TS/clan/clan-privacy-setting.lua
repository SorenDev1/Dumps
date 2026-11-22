-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.INVITE_ONLY = "invite_only"
t1.invite_only = "INVITE_ONLY"
self.ANYONE_CAN_JOIN = "anyone_can_join"
t1.anyone_can_join = "ANYONE_CAN_JOIN"

return {
    ClanPrivacySetting = self
}
