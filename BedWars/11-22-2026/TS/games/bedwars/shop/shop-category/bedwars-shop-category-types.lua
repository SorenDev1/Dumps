-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Recommended = "Recommended"
t1.Recommended = "Recommended"
self.Blocks = "Blocks"
t1.Blocks = "Blocks"
self.Combat = "Combat"
t1.Combat = "Combat"
self.Tools = "Tools"
t1.Tools = "Tools"
self.Armory = "Armory"
t1.Armory = "Armory"
self.Void = "Void"
t1.Void = "Void"
self.Pirate = "Pirate"
t1.Pirate = "Pirate"
self.Halloween = "Halloween"
t1.Halloween = "Halloween"
self.Seeds = "Seeds"
t1.Seeds = "Seeds"
self.Potions = "Potions"
t1.Potions = "Potions"
self.Resources = "Resources"
t1.Resources = "Resources"
self.BlackMarket = "BlackMarket"
t1.BlackMarket = "BlackMarket"
self.Random = "Random"
t1.Random = "Random"

return {
    BedwarsShopCategory = self
}
