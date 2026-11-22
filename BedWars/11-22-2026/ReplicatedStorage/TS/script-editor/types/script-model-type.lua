-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BEACHBALL = "beachball"
t1.beachball = "BEACHBALL"
self.SHEEP = "sheep"
t1.sheep = "SHEEP"
self.GRAVESTONE = "gravestone"
t1.gravestone = "GRAVESTONE"
self.BEE = "bee"
t1.bee = "BEE"
self.ROSE = "rose"
t1.rose = "ROSE"
self.DAISY = "daisy"
t1.daisy = "DAISY"
self.TREASURE_CHEST = "treasure_chest"
t1.treasure_chest = "TREASURE_CHEST"
self.FORCEFIELD = "forcefield"
t1.forcefield = "FORCEFIELD"
self.SPELLBOOK = "spellbook"
t1.spellbook = "SPELLBOOK"
self.PIANO = "piano"
t1.piano = "PIANO"
self.COFFIN = "coffin"
t1.coffin = "COFFIN"
self.LIFE_RING = "life_ring"
t1.life_ring = "LIFE_RING"
self.PIRATE_SHIP = "pirate_ship"
t1.pirate_ship = "PIRATE_SHIP"
self.DRAGON = "dragon"
t1.dragon = "DRAGON"
self.SATELLITE = "satellite"
t1.satellite = "SATELLITE"
self.ROCK = "rock"
t1.rock = "ROCK"
self.RECORD_PLAYER = "record_player"
t1.record_player = "RECORD_PLAYER"
self.GIFT_BOX = "gift_box"
t1.gift_box = "GIFT_BOX"
self.SNOWMAN = "snowman"
t1.snowman = "SNOWMAN"
self.SNOW_CONE_MACHINE = "snow_cone_machine"
t1.snow_cone_machine = "SNOW_CONE_MACHINE"
self.DODO_STATUE = "dodo_bird_statue"
t1.dodo_bird_statue = "DODO_STATUE"
self.ELDERTREE_ORB = "eldertree_orb"
t1.eldertree_orb = "ELDERTREE_ORB"
self.EVELYNN_ORB = "evelynn_orb"
t1.evelynn_orb = "EVELYNN_ORB"

return {
    ScriptModelType = self
}
