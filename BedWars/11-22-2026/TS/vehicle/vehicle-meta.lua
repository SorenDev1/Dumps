-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local t1 = {
    [VehicleType.MINICOPTER] = {
        name = "Minicopter",
        checkOwner = true,
        helicopter = {
            attack = false
        }
    },
    [VehicleType.ATTACK_HELI] = {
        name = "Attack Helicopter",
        helicopter = {
            attack = true
        }
    },
    [VehicleType.UFO] = {
        name = "UFO"
    },
    [VehicleType.FLYING_CLOUD] = {
        name = "Flying Cloud"
    },
    [VehicleType.HOT_AIR_BALLOON] = {
        name = "Hot Air Balloon"
    },
    [VehicleType.FLYING_BROOM] = {
        name = "Flying Broom"
    },
    [VehicleType.JELLYFISH_MOUNT] = {
        name = "Jellyfish Mount"
    },
    [VehicleType.SLEIGH] = {
        name = "Sleigh"
    },
    [VehicleType.FLYING_CARPET] = {
        name = "Flying Carpet",
        sitAnimation = AnimationType.SIT_FLAT
    }
}

return {
    getVehicleMeta = function(p1) -- getVehicleMeta | line: 42
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    VehicleMeta = t1
}
