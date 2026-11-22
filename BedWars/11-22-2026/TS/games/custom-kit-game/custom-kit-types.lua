-- https://lua.expert

local t1 = {}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.ID = "id"
t2.id = "ID"
self.NAME = "name"
t2.name = "NAME"
self.DESCRIPTION = "description"
t2.description = "DESCRIPTION"
self.ABILITY_TRIGGER_TYPE = "ability_trigger_type"
t2.ability_trigger_type = "ABILITY_TRIGGER_TYPE"
self.TARGET_TYPE = "target_type"
t2.target_type = "TARGET_TYPE"
self.TARGET_TEAM = "target_team"
t2.target_team = "TARGET_TEAM"
self.COOLDOWN = "cooldown"
t2.cooldown = "COOLDOWN"
self.DAMAGE_POTENCY = "potency"
t2.potency = "DAMAGE_POTENCY"
self.HEAL_POTENCY = "heal_potency"
t2.heal_potency = "HEAL_POTENCY"
self.PROJECTILE_SPEED = "projectile_speed"
t2.projectile_speed = "PROJECTILE_SPEED"
self.PROJECTILE_EXPLOSION_RADIUS = "projectile_explosion_radius"
t2.projectile_explosion_radius = "PROJECTILE_EXPLOSION_RADIUS"
self.AOE_RADIUS = "aoe_radius"
t2.aoe_radius = "AOE_RADIUS"
self.AURA_RADIUS = "aura_radius"
t2.aura_radius = "AURA_RADIUS"
self.AURA_DURATION = "aura_duration"
t2.aura_duration = "AURA_DURATION"
self.STATUS_EFFECT = "status_effect"
t2.status_effect = "STATUS_EFFECT"
self.STATUS_EFFECT_DURATION = "status_effect_duration"
t2.status_effect_duration = "STATUS_EFFECT_DURATION"
t1.AbilityPropertyKey = self

local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.LEVEL = "level"
t5.level = "LEVEL"
self2.DROPDOWN = "dropdown"
t5.dropdown = "DROPDOWN"
self2.STRING = "string"
t5.string = "STRING"
t1.AbilityPropertyGUIDisplayType = self2

local t8 = {}
local self3 = setmetatable({}, {
    __index = t8
})

self3.HEALTH = "health"
t8.health = "HEALTH"
self3.MELEE_DAMAGE = "melee_damage"
t8.melee_damage = "MELEE_DAMAGE"
self3.RANGED_DAMAGE = "ranged_damage"
t8.ranged_damage = "RANGED_DAMAGE"
self3.DEFENSE = "defense"
t8.defense = "DEFENSE"
self3.SPEED = "speed"
t8.speed = "SPEED"
self3.KNOCKBACK_RESISTANCE = "knockback_resistance"
t8.knockback_resistance = "KNOCKBACK_RESISTANCE"
t1.Stat = self3

local t11 = {}
local self4 = setmetatable({}, {
    __index = t11
})

self4.SELF = "self"
t11.self = "SELF"
self4.PROJECTILE = "projectile"
t11.projectile = "PROJECTILE"
self4.AOE = "aoe"
t11.aoe = "AOE"
self4.AURA = "aura"
t11.aura = "AURA"
self4.MELEE = "melee"
t11.melee = "MELEE"
t1.TargetType = self4

local t14 = {}
local self5 = setmetatable({}, {
    __index = t14
})

self5.NONE = "none"
t14.none = "NONE"
self5.ENEMY = "enemy"
t14.enemy = "ENEMY"
self5.ALLY = "ally"
t14.ally = "ALLY"
t1.TargetTeam = self5

local t17 = {}
local self6 = setmetatable({}, {
    __index = t17
})

self6.NONE = "none"
t17.none = "NONE"
self6.REGEN = "regen"
t17.regen = "REGEN"
self6.SHIELD = "shield"
t17.shield = "SHIELD"
self6.INVISIBILITY = "invisibility"
t17.invisibility = "INVISIBILITY"
self6.POISON = "poison"
t17.poison = "POISON"
self6.ZAPPED = "zapped"
t17.zapped = "ZAPPED"
self6.SILENCE = "silence"
t17.silence = "SILENCE"
self6.DECAY = "decay"
t17.decay = "DECAY"
self6.DIZZY = "dizzy"
t17.dizzy = "DIZZY"
self6.GROUNDED = "grounded"
t17.grounded = "GROUNDED"
t1.StatusEffectType = self6
t1.AllyStatusEffects = {
    self6.NONE,
    self6.REGEN,
    self6.SHIELD,
    self6.INVISIBILITY
}
t1.EnemyStatusEffects = {
    self6.NONE,
    self6.POISON,
    self6.ZAPPED,
    self6.SILENCE,
    self6.DECAY,
    self6.DIZZY,
    self6.GROUNDED
}

return {
    CustomKitTypes = t1
}
