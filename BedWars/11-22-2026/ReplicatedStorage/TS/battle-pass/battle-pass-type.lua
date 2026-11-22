-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.season1 = "season1"
t1.season1 = "season1"
self.season2 = "season2"
t1.season2 = "season2"
self.season3 = "season3"
t1.season3 = "season3"
self.season4 = "season4"
t1.season4 = "season4"
self.season5 = "season5"
t1.season5 = "season5"
self.season6 = "season6"
t1.season6 = "season6"
self.season7 = "season7"
t1.season7 = "season7"
self.season8 = "season8"
t1.season8 = "season8"
self.season9 = "season9"
t1.season9 = "season9"
self.season10 = "season10"
t1.season10 = "season10"
self.season11 = "season11"
t1.season11 = "season11"
self.season12 = "season12"
t1.season12 = "season12"
self.season13 = "season13"
t1.season13 = "season13"
self.XMAS_2025 = "xmas_2025"
t1.xmas_2025 = "XMAS_2025"
self.LNY_2026 = "lny_2026"
t1.lny_2026 = "LNY_2026"
self.EASTER_2026 = "easter_2026"
t1.easter_2026 = "EASTER_2026"
self.SUMMER_2026 = "summer_2026"
t1.summer_2026 = "SUMMER_2026"
self.HALLOWEEN_2026 = "halloween_2026"
t1.halloween_2026 = "HALLOWEEN_2026"

return {
    BattlePass = self
}
