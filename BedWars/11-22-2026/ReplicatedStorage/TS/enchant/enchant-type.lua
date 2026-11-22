-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.FIRE = "fire"
t1.fire = "FIRE"
self.STATIC = "static"
t1.static = "STATIC"
self.EXECUTE = "execute"
t1.execute = "EXECUTE"
self.CRITICAL_STRIKE = "critical_strike"
t1.critical_strike = "CRITICAL_STRIKE"
self.FOREST = "forest"
t1.forest = "FOREST"
self.SOUL_REAVER = "soul_reaver"
t1.soul_reaver = "SOUL_REAVER"
self.BERSERKER = "berserker"
t1.berserker = "BERSERKER"
self.CLEAVE = "cleave"
t1.cleave = "CLEAVE"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.FIRE = 0
t4[0] = "FIRE"
self2.STATIC = 1
t4[1] = "STATIC"
self2.EXECUTE = 2
t4[2] = "EXECUTE"
self2.CRITICAL = 3
t4[3] = "CRITICAL"
self2.FOREST = 4
t4[4] = "FOREST"
self2.BERSERKER = 5
t4[5] = "BERSERKER"

local t7 = {}
local self3 = setmetatable({}, {
    __index = t7
})

self3.BLOCKING = "blocking"
t7.blocking = "BLOCKING"
self3.ABSORPTION = "absorption"
t7.absorption = "ABSORPTION"
self3.FROST = "frost"
t7.frost = "FROST"
self3.SAFEGUARD = "safeguard"
t7.safeguard = "SAFEGUARD"
self3.CLOUD = "cloud"
t7.cloud = "CLOUD"
self3.SWIFT = "swift"
t7.swift = "SWIFT"
self3.ENDURANCE = "endurance"
t7.endurance = "ENDURANCE"

local t10 = {}
local self4 = setmetatable({}, {
    __index = t10
})

self4.HEAVY_HITTER = "heavy_hitter"
t10.heavy_hitter = "HEAVY_HITTER"
self4.EXPLOSIVE = "explosive"
t10.explosive = "EXPLOSIVE"
self4.CRITICAL_STRIKE = "critical_strike"
t10.critical_strike = "CRITICAL_STRIKE"
self4.EFFICIENCY = "efficiency"
t10.efficiency = "EFFICIENCY"

return {
    WeaponEnchantType = self,
    EnchantElement = self2,
    ArmorEnchantType = self3,
    ToolEnchantType = self4
}
