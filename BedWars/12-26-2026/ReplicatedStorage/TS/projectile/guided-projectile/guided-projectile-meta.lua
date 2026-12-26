-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function createGuidedProjectileMeta(p1) -- line: 5
    return p1
end

return {
    GuidedProjectileMeta = {
        guided_missile = {
            lifetime = 8,
            guidedProjectileModel = "guided_missile",
            speed = 60,
            flightRotation = Vector3.new(0, 0, 0),
            cameraOffset = Vector3.new(0, 2, 8),
            explosionType = ExplosionType.GUIDED_MISSILE,
            yAngleLimit = {
                lower = -0.8,
                upper = 0.8
            }
        },
        heat_seeking_rock = {
            lifetime = 10,
            guidedProjectileModel = "heat_seeking_rock",
            speed = 60,
            flightRotation = Vector3.new(0, 0, 0),
            cameraOffset = Vector3.new(0, 8, 30),
            fov = 120,
            explosionType = ExplosionType.GUIDED_MISSILE,
            yAngleLimit = {
                lower = -0.8,
                upper = 0.8
            }
        },
        drone = {
            lifetime = 500,
            guidedProjectileModel = "drone",
            speed = 0,
            cameraOffset = Vector3.new(0, 0, 0),
            doNotSetVelocity = true,
            persistent = true,
            modelSpringSettings = "Instant",
            dontShowCooldown = true,
            dontDetonateOnEntityNearby = true,
            observeExplosionTime = 0.6,
            explosionType = ExplosionType.GUIDED_MISSILE,
            yAngleLimit = {
                lower = -0.8,
                upper = 0.8
            },
            tags = { "Drone" },
            deploySound = GameSound.DRONE_DEPLOY,
            loopSound = GameSound.DRONE_PROPELLER_LOOP
        },
        tnt_wars_drone = {
            lifetime = 500,
            guidedProjectileModel = "tnt_wars_drone",
            speed = 0,
            cameraOffset = Vector3.new(0, 0, 0),
            doNotSetVelocity = true,
            persistent = true,
            modelSpringSettings = "Instant",
            dontShowCooldown = true,
            dontDetonateOnEntityNearby = true,
            observeExplosionTime = 0.6,
            explosionType = ExplosionType.GUIDED_MISSILE,
            yAngleLimit = {
                lower = -0.8,
                upper = 0.8
            },
            tags = { "TNTWarsDrone" },
            deploySound = GameSound.DRONE_DEPLOY,
            loopSound = GameSound.DRONE_PROPELLER_LOOP
        }
    }
}
