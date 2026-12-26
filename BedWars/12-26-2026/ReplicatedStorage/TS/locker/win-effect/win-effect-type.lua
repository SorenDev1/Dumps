-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NONE = "none"
t1.none = "NONE"
self.JUGGERNAUT_BARBARIAN = "juggernaut_barbarian"
t1.juggernaut_barbarian = "JUGGERNAUT_BARBARIAN"
self.TRAIN = "train"
t1.train = "TRAIN"
self.SPIRIT_ASSASSIN = "spirit_assassin"
t1.spirit_assassin = "SPIRIT_ASSASSIN"
self.GRIM_REAPER = "grim_reaper"
t1.grim_reaper = "GRIM_REAPER"
self.STATUE_OF_TRIUMPH = "statue_of_triumph"
t1.statue_of_triumph = "STATUE_OF_TRIUMPH"
self.SPIRIT_BLOSSOM = "spirit_blossom"
t1.spirit_blossom = "SPIRIT_BLOSSOM"
self.DRAGON_RIDER = "dragon_rider"
t1.dragon_rider = "DRAGON_RIDER"
self.DUST_DEVIL = "dust_devil"
t1.dust_devil = "DUST_DEVIL"
self.ANGEL_WINGS = "angel_wings"
t1.angel_wings = "ANGEL_WINGS"
self.OWL = "owl"
t1.owl = "OWL"
self.MEGA_BLOCK = "big_block"
t1.big_block = "MEGA_BLOCK"
self.SNOWBOARDER = "snowboarder"
t1.snowboarder = "SNOWBOARDER"
self.SNOW_BALL_RIDER = "snow_ball_rider"
t1.snow_ball_rider = "SNOW_BALL_RIDER"

return {
    WinEffectType = self
}
