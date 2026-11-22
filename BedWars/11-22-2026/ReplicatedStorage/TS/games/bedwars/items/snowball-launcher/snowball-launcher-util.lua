-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BASE = 0
t1[0] = "BASE"
self.POWER = 1
t1[1] = "POWER"
self.SPREAD = 2
t1[2] = "SPREAD"
self.RAPID = 3
t1[3] = "RAPID"

local t4 = {
    SPREAD_MULTIPLIER = 10,
    FROZEN_DURATION = 1,
    FROSTED_DURATION = 5,
    STATUS_COOLDOWN = 5,
    STACKS_TO_FROZEN = 5
}
local SNOWBALL = ItemType.SNOWBALL

t4.ammoType = SNOWBALL

local t5 = {
    (Vector3.new(0, -60, 0)),
    (Vector3.new(0, -30, 0)),
    (Vector3.new(0, 0, 0)),
    (Vector3.new(0, 30, 0)),
    (Vector3.new(0, 60, 0)),
    (Vector3.new(10, -50, 0)),
    (Vector3.new(10, -20, 0)),
    (Vector3.new(10, 0, 0)),
    (Vector3.new(10, 20, 0)),
    (Vector3.new(10, 50, 0))
}

t4.SnowballLauncherProjectile = {
    [self.BASE] = {
        fireDelaySec = 0.2,
        maxStrengthChargeSec = 0.3,
        minStrengthScalar = 1,
        projectileType = function() -- projectileType | line: 40
            return "frozen_snowball"
        end,
        thirdPerson = {
            fireAnimation = AnimationType.ROCKET_LAUNCHER_SHOT,
            aimAnimation = AnimationType.ROCKET_LAUNCHER_IDLE,
            idleAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
        },
        launchSound = {
            GameSound.SNOWBALL_LAUNCHER_SINGLE_SHOT_1,
            GameSound.SNOWBALL_LAUNCHER_SINGLE_SHOT_2,
            GameSound.SNOWBALL_LAUNCHER_SINGLE_SHOT_3,
            GameSound.SNOWBALL_LAUNCHER_SINGLE_SHOT_4
        },
        ammoItemTypes = { SNOWBALL }
    },
    [self.POWER] = {
        fireDelaySec = 0.1,
        multiShotChargeTime = 1,
        maxStrengthChargeSec = 0.2,
        minStrengthScalar = 1,
        projectileType = function() -- projectileType | line: 55
            return "mega_frozen_snowball"
        end,
        thirdPerson = {
            fireAnimation = AnimationType.ROCKET_LAUNCHER_SHOT,
            aimAnimation = AnimationType.ROCKET_LAUNCHER_IDLE,
            idleAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
        },
        launchSound = { GameSound.SNOWBALL_LAUNCHER_POWER_SHOT },
        ammoItemTypes = { SNOWBALL }
    },
    [self.SPREAD] = {
        fireDelaySec = 0,
        multiShotChargeTime = 1,
        maxStrengthChargeSec = 0.2,
        minStrengthScalar = 1,
        multiShot = true,
        multiShotCount = 10,
        multiShotDelay = 0,
        projectileType = function() -- projectileType | line: 71
            return "spread_frozen_snowball"
        end,
        thirdPerson = {
            fireAnimation = AnimationType.ROCKET_LAUNCHER_SHOT,
            aimAnimation = AnimationType.ROCKET_LAUNCHER_IDLE,
            idleAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
        },
        ammoItemTypes = { SNOWBALL }
    },
    [self.RAPID] = {
        fireDelaySec = 0.05,
        multiShotChargeTime = 1,
        maxStrengthChargeSec = 0.2,
        minStrengthScalar = 1,
        multiShot = true,
        multiShotCount = 8,
        multiShotDelay = 0.05,
        projectileType = function() -- projectileType | line: 89
            return "rapid_frozen_snowball"
        end,
        thirdPerson = {
            fireAnimation = AnimationType.ROCKET_LAUNCHER_SHOT,
            aimAnimation = AnimationType.ROCKET_LAUNCHER_IDLE,
            idleAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
        },
        ammoItemTypes = { SNOWBALL }
    }
}

function t4.isRelevantProjectile(p1) -- line: 108
    if p1 == "frozen_snowball" or p1 == "spread_frozen_snowball" or p1 == "mega_frozen_snowball" then
        return true
    end

    return p1 == "rapid_frozen_snowball"
end

function t4.getNextMode(p2) -- line: 112
    -- upvalues: self (copy)
    if p2 == self.RAPID then
        return self.POWER
    end

    if p2 == self.SPREAD then
        return self.RAPID
    end

    if p2 == self.POWER then
    end

    return self.SPREAD
end

function t4.getTitle(p3) -- line: 127
    -- upvalues: self (copy)
    if p3 == self.POWER then
        return "Power Shot"
    end

    if p3 == self.SPREAD then
        return "Spread Shot"
    end

    if p3 == self.RAPID then
        return "Rapid Shot"
    end

    return ""
end

function t4.getNextNum(p4) -- line: 142
    if p4 == 9 then
        return 0
    end

    return p4 + 1
end

function t4.getForce(p5, p6) -- line: 150
    -- upvalues: t5 (copy)
    local v2 = t5[p6 + 1]
    local Pivot = p5:GetPivot()
    local v5 = Pivot:ToWorldSpace((CFrame.Angles(math.rad(v2.X), math.rad(v2.Y), (math.rad(v2.Z)))))

    return (Pivot.LookVector - v5.LookVector) * 10
end

return {
    SNOWBALL_LAUNCHER_CYCLE = "SnowballLauncherCycle",
    SnowballLauncherMode = self,
    SnowballLauncherUtil = t4
}
