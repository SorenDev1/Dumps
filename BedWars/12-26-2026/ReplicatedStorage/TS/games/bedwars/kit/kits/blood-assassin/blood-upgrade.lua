-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DAMAGE = 1
t1[1] = "DAMAGE"
self.ARMOR_PEN = 2
t1[2] = "ARMOR_PEN"
self.DURATION = 3
t1[3] = "DURATION"
self.TARGET_DAMAGE = 4
t1[4] = "TARGET_DAMAGE"
self.ASSASSIN_INSTINCT = 5
t1[5] = "ASSASSIN_INSTINCT"
self.SERRATED_BLADE = 6
t1[6] = "SERRATED_BLADE"
self.THRILL_OF_THE_HUNT = 7
t1[7] = "THRILL_OF_THE_HUNT"
self.DARK_INSIGHT = 8
t1[8] = "DARK_INSIGHT"
self.SILENCE = 9
t1[9] = "SILENCE"
self.BOUNTY = 10
t1[10] = "BOUNTY"
self.VULNERABLE = 11
t1[11] = "VULNERABLE"
self.ABSOLUTION = 12
t1[12] = "ABSOLUTION"

return {
    BloodUpgrade = self
}
