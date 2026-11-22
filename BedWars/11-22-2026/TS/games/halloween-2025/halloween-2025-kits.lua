-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NONE = "none"
t1.none = "NONE"
self.WHISPER = "whisper"
t1.whisper = "WHISPER"
self.MELODY = "melody"
t1.melody = "MELODY"
self.SUMMONER = "summoner"
t1.summoner = "SUMMONER"
self.NAZAR = "nazar"
t1.nazar = "NAZAR"
self.REBELLION_LEADER = "rebellion_leader"
t1.rebellion_leader = "REBELLION_LEADER"
self.SORCERER = "sorcerer"
t1.sorcerer = "SORCERER"

return {
    HalloweenKit = self
}
