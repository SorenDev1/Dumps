-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.CHICKEN = "chicken"
t1.chicken = "CHICKEN"
self.TURKEY = "turkey"
t1.turkey = "TURKEY"
self.CRAB = "crab"
t1.crab = "CRAB"
self.TURTLE = "turtle"
t1.turtle = "TURTLE"
self.DEFAULT_SPIDER = "default_spider"
t1.default_spider = "DEFAULT_SPIDER"
self.GOLDEN_SNAKE = "golden_snake"
t1.golden_snake = "GOLDEN_SNAKE"
self.EGYPTIAN_CAT = "egyptian_cat"
t1.egyptian_cat = "EGYPTIAN_CAT"
self.JELLYFISH = "jellyfish"
t1.jellyfish = "JELLYFISH"
self.OWL = "owl"
t1.owl = "OWL"
self.DRAGON = "dragon"
t1.dragon = "DRAGON"
self.BABY_PENGUIN = "baby_penguin"
t1.baby_penguin = "BABY_PENGUIN"
self.PIRATE_CAPTAIN_PENGUIN = "pirate_captain_penguin"
t1.pirate_captain_penguin = "PIRATE_CAPTAIN_PENGUIN"
self.KING_PENGUIN = "king_penguin"
t1.king_penguin = "KING_PENGUIN"

return {
    PetType = self
}
