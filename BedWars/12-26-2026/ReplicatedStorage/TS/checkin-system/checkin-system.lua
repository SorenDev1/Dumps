-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.XMAS_2024 = "xmas_2024"
t1.xmas_2024 = "XMAS_2024"
self.LNY_2025 = "lny_2025"
t1.lny_2025 = "LNY_2025"
self.FOUR_YEAR_ANNIVERSARY = "four_year_anniversary"
t1.four_year_anniversary = "FOUR_YEAR_ANNIVERSARY"
self.SUMMER_2025 = "summer_2025"
t1.summer_2025 = "SUMMER_2025"
self.HW_2025 = "hw_2025"
t1.hw_2025 = "HW_2025"
self.XMAS_2025 = "xmas_2025"
t1.xmas_2025 = "XMAS_2025"
self.XMAS_2026 = "xmas_2026"
t1.xmas_2026 = "XMAS_2026"

return {
    CheckInSystem = self
}
