-- https://lua.expert

local BlockEngine = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local t1 = {
    DistanceFromGround = Vector3.new(0, 4, 0),
    DistancePlayerCanPlaceJellyfish = 21,
    JellyfishAnimationDistance = 30,
    JellyfishMobileAnimationDistance = 20,
    JellyfishMinDistance = 18,
    MaxReplicationRadius = 36,
    AdditionalRangeForPlayer = 9,
    MaxJellyfishPlaced = 4,
    MaxJellyfishOwned = 4,
    GetJellyfishTime = 35,
    MaxTargetsPerJellyfish = 3,
    ShockArmorMultiplier = 0.6,
    BaseDamagePerShock = 14,
    JellyfishShockScaling = 0.1,
    BaseRangeForShock = 30,
    JellyfishRangeScaling = 5,
    JellyfishHealth = 70
}
local t2 = {}

function t2.jellyfishHasBlockOverlap(p1) -- line: 76
    -- upvalues: BlockEngine (copy)
    local v1 = BlockEngine:getBlockPosition(p1)
    local v2 = BlockEngine:getStore()
    local v3 = v1 - Vector3.new(0, 1, 0)

    return next(v2:getBlocksInRegion3(Region3.new(v3, v1 + Vector3.new(0, 1, 0)))) ~= nil
end

local t3 = {}
local self = setmetatable({}, {
    __index = t3
})

self.Bell_Inner = "Bell_Inner"
t3.Bell_Inner = "Bell_Inner"
self.Bell_Outer = "Bell_Outer"
t3.Bell_Outer = "Bell_Outer"
self.Bell_Under = "Bell_Under"
t3.Bell_Under = "Bell_Under"
self.Detail_Ring = "Detail_Ring"
t3.Detail_Ring = "Detail_Ring"
self.Tentacles_1 = "Tentacles_1"
t3.Tentacles_1 = "Tentacles_1"
self.Tentacles_2 = "Tentacles_2"
t3.Tentacles_2 = "Tentacles_2"
self.Tentacles_3 = "Tentacles_3"
t3.Tentacles_3 = "Tentacles_3"

return {
    JellyfishBalance = t1,
    JellyfishPlacement = t2,
    JellyfishParts = self,
    SelfJellyfishColors = {
        [self.Bell_Inner] = Color3.fromRGB(71, 109, 165),
        [self.Bell_Outer] = Color3.fromRGB(87, 109, 255),
        [self.Bell_Under] = Color3.fromRGB(109, 122, 165),
        [self.Detail_Ring] = Color3.fromRGB(110, 152, 165),
        [self.Tentacles_1] = Color3.fromRGB(87, 121, 171),
        [self.Tentacles_2] = Color3.fromRGB(93, 136, 170),
        [self.Tentacles_3] = Color3.fromRGB(122, 146, 165)
    },
    EnemyJellyfishColors = {
        [self.Bell_Inner] = Color3.fromRGB(165, 71, 71),
        [self.Bell_Outer] = Color3.fromRGB(255, 87, 87),
        [self.Bell_Under] = Color3.fromRGB(255, 89, 89),
        [self.Detail_Ring] = Color3.fromRGB(175, 161, 155),
        [self.Tentacles_1] = Color3.fromRGB(158, 79, 79),
        [self.Tentacles_2] = Color3.fromRGB(255, 80, 80),
        [self.Tentacles_3] = Color3.fromRGB(185, 115, 115)
    },
    TeamJellyfishColors = {
        [self.Bell_Inner] = Color3.fromRGB(135, 135, 135),
        [self.Bell_Outer] = Color3.fromRGB(145, 145, 145),
        [self.Bell_Under] = Color3.fromRGB(151, 154, 165),
        [self.Detail_Ring] = Color3.fromRGB(169, 170, 175),
        [self.Tentacles_1] = Color3.fromRGB(137, 145, 154),
        [self.Tentacles_2] = Color3.fromRGB(154, 159, 170),
        [self.Tentacles_3] = Color3.fromRGB(165, 165, 165)
    },
    PrismaticMarinaColors = {
        Color3.fromRGB(206, 15, 0),
        Color3.fromRGB(206, 79, 0),
        Color3.fromRGB(48, 160, 0),
        Color3.fromRGB(0, 142, 169),
        Color3.fromRGB(0, 16, 242),
        Color3.fromRGB(181, 37, 112)
    },
    PrismaticJellyfishColors = {
        Color3.fromRGB(206, 15, 0),
        Color3.fromRGB(206, 79, 0),
        Color3.fromRGB(48, 160, 0),
        Color3.fromRGB(0, 142, 169),
        Color3.fromRGB(0, 16, 242),
        Color3.fromRGB(181, 37, 112)
    }
}
