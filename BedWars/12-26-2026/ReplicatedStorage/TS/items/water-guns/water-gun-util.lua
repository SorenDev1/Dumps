-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType

return {
    WATER_HOSE_DAMAGE = 14,
    WATER_HOSE_COST = 1,
    WATER_GUN_BULLET_DAMAGE = 8,
    WATER_GUN_COST = 2,
    WATER_SPRAY_GUN_COST = 4,
    WATER_CAPACITY = 100,
    WATER_ATTRIBUTE = "WaterVolume",
    SOAKED_STATUS_EFFECT_STACKS = 2,
    SOAKED_STATUS_EFFECT_MAX_STACKS = 10,
    WATER_REFILL_PER_TICK = 10,
    HAIR_DRYER_HEAL = 3,
    applySoakedStatusEffect = function(p1, p2) -- applySoakedStatusEffect | line: 16
        -- upvalues: KnitServer (copy), StatusEffectType (copy)
        KnitServer.Services.StatusEffectService:giveStatusEffect(p1:getInstance(), StatusEffectType.SOAKED, {
            maxStacks = 10,
            incrementStacks = p2 and 4 or 2
        })
    end
}
