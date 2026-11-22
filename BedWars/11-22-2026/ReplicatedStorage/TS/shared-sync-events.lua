-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameCoreSharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameCoreSharedSyncEvents
local SyncEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEvent
local HandItemRenderedEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "event", "hand-item-rendered-event").HandItemRenderedEvent
local SwordAttackEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "event", "sword-attack-event").SwordAttackEvent
local EntityEquipArmorVisualsEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "event", "entity-equip-armor-visuals-event").EntityEquipArmorVisualsEvent
local HookFunctionSwapEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "event", "grappling-hook", "hook-funciton-swap-event").HookFunctionSwapEvent
local ProjectileExpiredEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "event", "projectile-expire-event").ProjectileExpiredEvent
local ProjectileHitEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "event", "projectile-hit-event").ProjectileHitEvent
local ProjectileRenderEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "event", "projectile-render-event").ProjectileRenderEvent
local ProjectileReturnedEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "event", "projectile-returned-event").ProjectileReturnedEvent
local SharedEntityDamageEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "event", "shared-entity-damage-event").SharedEntityDamageEvent
local SharedEntityDeathEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "event", "shared-entity-death-event").SharedEntityDeathEvent
local BedPlateDestroyedEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plate-destroyed-event").BedPlateDestroyedEvent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "overpowered", "overpowered-game-events")
local AbilityCooldownModifierCheckEvent, AbilityTickDelayModifierCheckEvent, BuffDurationModifierCheckEvent, CastTimeModifierCheckEvent = v1.AbilityCooldownModifierCheckEvent, v1.AbilityTickDelayModifierCheckEvent, v1.BuffDurationModifierCheckEvent, v1.CastTimeModifierCheckEvent
local ConsumableConsumeTimeModifierCheckEvent, CropGrowthTimeModifierCheckEvent, DebuffDurationModifierCheckEvent, ItemCooldownModifierCheckEvent = v1.ConsumableConsumeTimeModifierCheckEvent, v1.CropGrowthTimeModifierCheckEvent, v1.DebuffDurationModifierCheckEvent, v1.ItemCooldownModifierCheckEvent
local ResourceBuildingModifierCheckEvent, ProjectileCooldownModifierCheckEvent, ProjectileMaxChargeTimeModifierCheckEvent, RepeatingGiveItemModifierCheckEvent = v1.ResourceBuildingModifierCheckEvent, v1.ProjectileCooldownModifierCheckEvent, v1.ProjectileMaxChargeTimeModifierCheckEvent, v1.RepeatingGiveItemModifierCheckEvent
local ResourceSpawnDelayModifierCheckEvent, SwordChargeTimeModifierCheckEvent = v1.ResourceSpawnDelayModifierCheckEvent, v1.SwordChargeTimeModifierCheckEvent
local t1 = {}

for v2, v3 in GameCoreSharedSyncEvents do
    t1[v2] = v3
end

t1.ProjectileRender = SyncEvent.new(ProjectileRenderEvent)
t1.SwordChargedSwing = SyncEvent.new(SwordAttackEvent)
t1.HookFunctionSwapEvent = SyncEvent.new(HookFunctionSwapEvent)
t1.ProjectileHit = SyncEvent.new(ProjectileHitEvent)
t1.HandItemRendered = SyncEvent.new(HandItemRenderedEvent)
t1.SharedStatefulEntityDamage = SyncEvent.new(SharedEntityDamageEvent)
t1.SharedStatefulEntityDeath = SyncEvent.new(SharedEntityDeathEvent)
t1.BedPlatingDestroyed = SyncEvent.new(BedPlateDestroyedEvent)
t1.ProjectileReturned = SyncEvent.new(ProjectileReturnedEvent)
t1.ProjectileExpired = SyncEvent.new(ProjectileExpiredEvent)
t1.EntityEquipArmorVisuals = SyncEvent.new(EntityEquipArmorVisualsEvent)
t1.ProjectileCooldownModifierCheck = SyncEvent.new(ProjectileCooldownModifierCheckEvent)
t1.ProjectileMaxChargeTimeModifierCheck = SyncEvent.new(ProjectileMaxChargeTimeModifierCheckEvent)
t1.CropGrowthTimeModifierCheck = SyncEvent.new(CropGrowthTimeModifierCheckEvent)
t1.KitProgressModifierCheck = SyncEvent.new(ResourceBuildingModifierCheckEvent)
t1.ItemCooldownModifierCheck = SyncEvent.new(ItemCooldownModifierCheckEvent)
t1.ResourceSpawnDelayModifierCheck = SyncEvent.new(ResourceSpawnDelayModifierCheckEvent)
t1.RepeatingGiveItemModifierCheck = SyncEvent.new(RepeatingGiveItemModifierCheckEvent)
t1.AbilityCooldownModifierCheck = SyncEvent.new(AbilityCooldownModifierCheckEvent)
t1.BuffDurationModifierCheck = SyncEvent.new(BuffDurationModifierCheckEvent)
t1.DebuffDurationModifierCheck = SyncEvent.new(DebuffDurationModifierCheckEvent)
t1.CastTimeModifierCheck = SyncEvent.new(CastTimeModifierCheckEvent)
t1.AbilityTickDelayModifierCheck = SyncEvent.new(AbilityTickDelayModifierCheckEvent)
t1.ConsumableConsumeTimeModifierCheck = SyncEvent.new(ConsumableConsumeTimeModifierCheckEvent)
t1.SwordChargeTimeModifierCheck = SyncEvent.new(SwordChargeTimeModifierCheckEvent)

return {
    SharedSyncEvents = t1
}
