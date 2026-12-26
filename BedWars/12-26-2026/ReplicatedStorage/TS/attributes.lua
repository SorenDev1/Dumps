-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local Attribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").Attribute

return {
    NpcNameAttr = Attribute.new("NpcName", t.optional(t.string)),
    NpcAutoPlaceAttr = Attribute.new("AutomaticPlace", t.optional(t.boolean)),
    NpcAnimationAttr = Attribute.new("NpcAnimation", t.optional(t.string)),
    NpcSecondaryAnimationAttr = Attribute.new("NpcSecondaryAnimation", t.optional(t.string)),
    NpcLookAtPlayerAttr = Attribute.new("NpcLookAtPlayer", t.optional(t.boolean)),
    NpcDisableCollisionsAttr = Attribute.new("NpcDisableCollisions", t.optional(t.boolean)),
    NpcBoxCollisionAttr = Attribute.new("NpcBoxCollision", t.optional(t.boolean)),
    NpcLookMinDistanceAttr = Attribute.new("NpcLookMinimumDistance", t.optional(t.number)),
    NpcScale = Attribute.new("NpcScale", t.optional(t.number)),
    NpcCollectionServiceTag = Attribute.new("NpcCollectionServiceTag", t.optional(t.string)),
    NpcVerticalOffset = Attribute.new("NpcVerticalOffset", t.optional(t.number)),
    TeamIdAttr = Attribute.new("TeamId", t.optional(t.string)),
    FriendlyFireAttr = Attribute.new("FriendlyFire", t.optional(t.boolean)),
    ItemUpgradeTierAttr = Attribute.new("ItemUpgradeTier", t.optional(t.number)),
    MergedItemsCountAttr = Attribute.new("MergedItemsCount", t.optional(t.number)),
    InfectedTankPointsAttr = Attribute.new("InfectedTankPoints", t.optional(t.number)),
    InfectedDisruptorPointsAttr = Attribute.new("InfectedDisruptorPoints", t.optional(t.number)),
    InfectedRushPointsAttr = Attribute.new("InfectedRushPoints", t.optional(t.number)),
    InfectedProwlerPointsAttr = Attribute.new("InfectedProwlerPoints", t.optional(t.number)),
    LifeForceAttr = Attribute.new("LifeForce", t.optional(t.number)),
    SpiritGardenerEnergyAttr = Attribute.new("SpiritGardenerEnergy", t.optional(t.number)),
    SkatingSpeedAttr = Attribute.new("SkatingSpeedAnimation", t.optional(t.string)),
    SkatingJumpReadyAttr = Attribute.new("SkatingJumpReady", t.optional(t.boolean)),
    ManaAttr = Attribute.new("Mana", t.optional(t.number)),
    CatStaminaAttr = Attribute.new("CatStamina", t.optional(t.number)),
    FallDamageStartYOverrideAttr = Attribute.new("FallDamageStartYOverride", t.optional(t.number)),
    FallDamagePeakYOverrideAttr = Attribute.new("FallDamagePeakYOverride", t.optional(t.number)),
    SummerWarsWaterAttr = Attribute.new("SummerWarsWater", t.optional(t.boolean)),
    EctoplasmAmount = Attribute.new("Ectoplasm", t.optional(t.numberConstrained(0, 100)))
}
