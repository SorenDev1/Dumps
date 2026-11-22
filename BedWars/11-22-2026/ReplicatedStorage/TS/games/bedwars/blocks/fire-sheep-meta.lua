-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ONE = 0
t1[0] = "ONE"
self.TWO = 1
t1[1] = "TWO"
self.THREE = 2
t1[2] = "THREE"
self.FOUR = 3
t1[3] = "FOUR"
self.FIVE = 4
t1[4] = "FIVE"
self.SIX = 5
t1[5] = "SIX"
self.SEVEN = 6
t1[6] = "SEVEN"
self.EIGHT = 7
t1[7] = "EIGHT"
self.NINE = 8
t1[8] = "NINE"
self.MAX = 9
t1[9] = "MAX"

local v2 = Color3.fromRGB(255, 98, 33)
local t4 = {
    HornsColor = Color3.fromRGB(99, 72, 255),
    LegsColor = Color3.fromRGB(157, 86, 232),
    LevelIndicatorColor = Color3.fromRGB(102, 74, 164),
    ParticleColor = ColorSequence.new(Color3.fromRGB(117, 48, 255), Color3.fromRGB(193, 92, 255))
}
local t5 = {
    blockHealth = 60,
    damagePerSecond = 3,
    attackDuration = 2,
    enterSearchRadius = 15,
    blastResistance = false
}
local t6 = {
    [self.ONE] = t5,
    [self.TWO] = {
        blockHealth = 10,
        damagePerSecond = 0,
        attackDuration = 0,
        enterSearchRadius = 0,
        blastResistance = false
    },
    [self.THREE] = {
        blockHealth = 10,
        damagePerSecond = 1,
        attackDuration = 0,
        enterSearchRadius = 0,
        blastResistance = false
    },
    [self.FOUR] = {
        blockHealth = 10,
        damagePerSecond = 1,
        attackDuration = 1,
        enterSearchRadius = 1.5,
        blastResistance = false
    },
    [self.FIVE] = {
        blockHealth = 10,
        damagePerSecond = 1,
        attackDuration = 0,
        enterSearchRadius = 0,
        blastResistance = false
    },
    [self.SIX] = {
        blockHealth = 10,
        damagePerSecond = 1,
        attackDuration = 1,
        enterSearchRadius = 1.5,
        blastResistance = false
    },
    [self.SEVEN] = {
        blockHealth = 15,
        damagePerSecond = 1,
        attackDuration = 0,
        enterSearchRadius = 0,
        blastResistance = false
    },
    [self.EIGHT] = {
        blockHealth = 15,
        damagePerSecond = 2,
        attackDuration = 1,
        enterSearchRadius = 1.5,
        blastResistance = false
    },
    [self.NINE] = {
        blockHealth = 20,
        damagePerSecond = 3,
        attackDuration = 1,
        enterSearchRadius = 0,
        blastResistance = false
    },
    [self.MAX] = {
        blockHealth = 50,
        damagePerSecond = 5,
        attackDuration = 3,
        enterSearchRadius = 3,
        blastResistance = true
    }
}

return {
    FireSheepLevel = self,
    FireSheepLevelColor = v2,
    MaxedFireSheep = t4,
    FIRE_SHEEP_BASE_STATS = t5,
    FireSheepLevelMeta = t6,
    getSheepLevelMeta = function(p1) -- line: 121
        -- upvalues: t6 (copy)
        return t6[p1]
    end
}
