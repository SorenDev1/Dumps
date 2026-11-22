-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GamePass = "GamePass"
t1.GamePass = "GamePass"
self.DevProduct = "DevProduct"
t1.DevProduct = "DevProduct"
self.BedwarsUGC = "BedwarsUGC"
t1.BedwarsUGC = "BedwarsUGC"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.Robux = "Robux"
t4.Robux = "Robux"
self2.BedCoin = "BedCoin"
t4.BedCoin = "BedCoin"

return {
    RobuxProductType = self,
    StoreCurrency = self2
}
