-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SUCCESS = 0
t1[0] = "SUCCESS"
self.FAILURE = 1
t1[1] = "FAILURE"

return {
    TNTLoadResult = self,
    CANNON_COLLECTION_TAGS = {
        billboard = "BILLBOARD_TAG",
        proximity = "PROXIMITY_TAG"
    },
    MANUAL_CANNON_CONFIG = {
        ammoCapacity = 10,
        ammoPerShot = 1,
        durabilityPerShot = 2,
        isAimable = true,
        axesInverted = false,
        cannonType = ItemType.MANUAL_CANNON,
        ammoType = ItemType.TNT
    },
    AUTO_CANNON_CONFIG = {
        ammoCapacity = 25,
        ammoPerShot = 1,
        durabilityPerShot = 1,
        isAimable = true,
        axesInverted = false,
        cannonType = ItemType.AUTO_CANNON,
        ammoType = ItemType.TNT,
        autoFire = {
            ammoUsed = 1,
            fireInterval = 1.5
        }
    },
    SPREAD_CANNON_CONFIG = {
        ammoCapacity = 30,
        ammoPerShot = 3,
        durabilityPerShot = 3,
        isAimable = true,
        axesInverted = false,
        cannonType = ItemType.SPREAD_CANNON,
        ammoType = ItemType.TNT
    },
    PARTY_CANNON_CONFIG = {
        ammoCapacity = 30,
        ammoPerShot = 1,
        durabilityPerShot = 10,
        isAimable = true,
        axesInverted = true,
        cannonType = ItemType.PARTY_CANNON,
        ammoType = ItemType.TNT
    }
}
