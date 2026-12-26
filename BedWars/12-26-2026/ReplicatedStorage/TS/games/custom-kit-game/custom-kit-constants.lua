-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local CustomKitTypes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-types").CustomKitTypes

return {
    CustomKitConstants = {
        MaxKitPoints = 100,
        MaxAbilities = 1,
        MaxKits = 5,
        MaxKitNameLength = 20,
        MaxAbilityNameLength = 20,
        MaxAbilityDescriptionLength = 100,
        AuraPollRate = 1,
        DefaultMaxHealth = 100,
        StatCostsAndValues = {
            [CustomKitTypes.Stat.HEALTH] = {
                {
                    level = 1,
                    value = 0,
                    cost = 0
                },
                {
                    level = 2,
                    value = 5,
                    cost = 10
                },
                {
                    level = 3,
                    value = 10,
                    cost = 20
                },
                {
                    level = 4,
                    value = 20,
                    cost = 35
                },
                {
                    level = 5,
                    value = 30,
                    cost = 45
                }
            },
            [CustomKitTypes.Stat.MELEE_DAMAGE] = {
                {
                    level = 1,
                    value = 1,
                    cost = 0
                },
                {
                    level = 2,
                    value = 1.025,
                    cost = 10
                },
                {
                    level = 3,
                    value = 1.05,
                    cost = 20
                },
                {
                    level = 4,
                    value = 1.1,
                    cost = 35
                },
                {
                    level = 5,
                    value = 1.15,
                    cost = 45
                }
            },
            [CustomKitTypes.Stat.RANGED_DAMAGE] = {
                {
                    level = 1,
                    value = 1,
                    cost = 0
                },
                {
                    level = 2,
                    value = 1.025,
                    cost = 10
                },
                {
                    level = 3,
                    value = 1.05,
                    cost = 20
                },
                {
                    level = 4,
                    value = 1.1,
                    cost = 35
                },
                {
                    level = 5,
                    value = 1.15,
                    cost = 45
                }
            },
            [CustomKitTypes.Stat.DEFENSE] = {
                {
                    level = 1,
                    value = 0,
                    cost = 0
                },
                {
                    level = 2,
                    value = 0.05,
                    cost = 10
                },
                {
                    level = 3,
                    value = 0.1,
                    cost = 20
                },
                {
                    level = 4,
                    value = 0.2,
                    cost = 35
                },
                {
                    level = 5,
                    value = 0.25,
                    cost = 45
                }
            }
        },
        StatOrder = {
            CustomKitTypes.Stat.HEALTH,
            CustomKitTypes.Stat.MELEE_DAMAGE,
            CustomKitTypes.Stat.RANGED_DAMAGE,
            CustomKitTypes.Stat.DEFENSE
        },
        DefaultAbilityPropertyCostsAndValues = {
            [CustomKitTypes.AbilityPropertyKey.COOLDOWN] = {
                {
                    level = 1,
                    value = 16,
                    cost = 0
                },
                {
                    level = 2,
                    value = 14,
                    cost = 5
                },
                {
                    level = 3,
                    value = 12,
                    cost = 15
                },
                {
                    level = 4,
                    value = 10,
                    cost = 30
                },
                {
                    level = 5,
                    value = 8,
                    cost = 45
                }
            },
            [CustomKitTypes.AbilityPropertyKey.PROJECTILE_SPEED] = {
                {
                    level = 1,
                    value = 100,
                    cost = 0
                },
                {
                    level = 2,
                    value = 130,
                    cost = 5
                },
                {
                    level = 3,
                    value = 160,
                    cost = 15
                },
                {
                    level = 4,
                    value = 200,
                    cost = 30
                },
                {
                    level = 5,
                    value = 250,
                    cost = 45
                }
            },
            [CustomKitTypes.AbilityPropertyKey.PROJECTILE_EXPLOSION_RADIUS] = {
                {
                    level = 1,
                    value = 5,
                    cost = 0
                },
                {
                    level = 2,
                    value = 10,
                    cost = 5
                },
                {
                    level = 3,
                    value = 15,
                    cost = 15
                },
                {
                    level = 4,
                    value = 20,
                    cost = 30
                },
                {
                    level = 5,
                    value = 25,
                    cost = 45
                }
            },
            [CustomKitTypes.AbilityPropertyKey.AOE_RADIUS] = {
                {
                    level = 1,
                    value = 10,
                    cost = 0
                },
                {
                    level = 2,
                    value = 15,
                    cost = 5
                },
                {
                    level = 3,
                    value = 21,
                    cost = 15
                },
                {
                    level = 4,
                    value = 28,
                    cost = 30
                },
                {
                    level = 5,
                    value = 36,
                    cost = 45
                }
            },
            [CustomKitTypes.AbilityPropertyKey.AURA_RADIUS] = {
                {
                    level = 1,
                    value = 10,
                    cost = 0
                },
                {
                    level = 2,
                    value = 15,
                    cost = 5
                },
                {
                    level = 3,
                    value = 20,
                    cost = 15
                },
                {
                    level = 4,
                    value = 25,
                    cost = 30
                },
                {
                    level = 5,
                    value = 30,
                    cost = 45
                }
            },
            [CustomKitTypes.AbilityPropertyKey.AURA_DURATION] = {
                {
                    level = 1,
                    value = 5,
                    cost = 0
                },
                {
                    level = 2,
                    value = 6,
                    cost = 5
                },
                {
                    level = 3,
                    value = 8,
                    cost = 15
                },
                {
                    level = 4,
                    value = 11,
                    cost = 30
                },
                {
                    level = 5,
                    value = 15,
                    cost = 45
                }
            },
            [CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT_DURATION] = {
                {
                    level = 1,
                    value = 4,
                    cost = 0
                },
                {
                    level = 2,
                    value = 6,
                    cost = 5
                },
                {
                    level = 3,
                    value = 9,
                    cost = 15
                },
                {
                    level = 4,
                    value = 13,
                    cost = 30
                },
                {
                    level = 5,
                    value = 17,
                    cost = 45
                }
            }
        },
        StatusEffectCost = 15,
        AbilityPropertyCostsAndValuesTargetTypeOverrides = {
            [CustomKitTypes.TargetType.SELF] = {
                [CustomKitTypes.AbilityPropertyKey.HEAL_POTENCY] = {
                    {
                        level = 1,
                        value = 10,
                        cost = 0
                    },
                    {
                        level = 2,
                        value = 20,
                        cost = 5
                    },
                    {
                        level = 3,
                        value = 35,
                        cost = 15
                    },
                    {
                        level = 4,
                        value = 48,
                        cost = 30
                    },
                    {
                        level = 5,
                        value = 60,
                        cost = 45
                    }
                }
            },
            [CustomKitTypes.TargetType.PROJECTILE] = {
                [CustomKitTypes.AbilityPropertyKey.DAMAGE_POTENCY] = {
                    {
                        level = 1,
                        value = 10,
                        cost = 0
                    },
                    {
                        level = 2,
                        value = 20,
                        cost = 5
                    },
                    {
                        level = 3,
                        value = 32,
                        cost = 15
                    },
                    {
                        level = 4,
                        value = 40,
                        cost = 30
                    },
                    {
                        level = 5,
                        value = 50,
                        cost = 45
                    }
                },
                [CustomKitTypes.AbilityPropertyKey.HEAL_POTENCY] = {
                    {
                        level = 1,
                        value = 5,
                        cost = 0
                    },
                    {
                        level = 2,
                        value = 10,
                        cost = 5
                    },
                    {
                        level = 3,
                        value = 15,
                        cost = 15
                    },
                    {
                        level = 4,
                        value = 22,
                        cost = 30
                    },
                    {
                        level = 5,
                        value = 30,
                        cost = 45
                    }
                }
            },
            [CustomKitTypes.TargetType.AOE] = {
                [CustomKitTypes.AbilityPropertyKey.HEAL_POTENCY] = {
                    {
                        level = 1,
                        value = 10,
                        cost = 0
                    },
                    {
                        level = 2,
                        value = 15,
                        cost = 5
                    },
                    {
                        level = 3,
                        value = 20,
                        cost = 15
                    },
                    {
                        level = 4,
                        value = 27,
                        cost = 30
                    },
                    {
                        level = 5,
                        value = 35,
                        cost = 45
                    }
                },
                [CustomKitTypes.AbilityPropertyKey.DAMAGE_POTENCY] = {
                    {
                        level = 1,
                        value = 12,
                        cost = 0
                    },
                    {
                        level = 2,
                        value = 16,
                        cost = 5
                    },
                    {
                        level = 3,
                        value = 22,
                        cost = 15
                    },
                    {
                        level = 4,
                        value = 30,
                        cost = 30
                    },
                    {
                        level = 5,
                        value = 40,
                        cost = 45
                    }
                }
            },
            [CustomKitTypes.TargetType.AURA] = {
                [CustomKitTypes.AbilityPropertyKey.HEAL_POTENCY] = {
                    {
                        level = 1,
                        value = 2,
                        cost = 0
                    },
                    {
                        level = 2,
                        value = 3,
                        cost = 5
                    },
                    {
                        level = 3,
                        value = 5,
                        cost = 15
                    },
                    {
                        level = 4,
                        value = 8,
                        cost = 25
                    },
                    {
                        level = 5,
                        value = 12,
                        cost = 35
                    }
                },
                [CustomKitTypes.AbilityPropertyKey.DAMAGE_POTENCY] = {
                    {
                        level = 1,
                        value = 2,
                        cost = 0
                    },
                    {
                        level = 2,
                        value = 3,
                        cost = 5
                    },
                    {
                        level = 3,
                        value = 5,
                        cost = 15
                    },
                    {
                        level = 4,
                        value = 8,
                        cost = 25
                    },
                    {
                        level = 5,
                        value = 12,
                        cost = 35
                    }
                }
            }
        },
        StatusEffectDurationOverrides = {
            [CustomKitTypes.StatusEffectType.INVISIBILITY] = {
                {
                    level = 1,
                    value = 1
                },
                {
                    level = 2,
                    value = 2
                },
                {
                    level = 3,
                    value = 3
                },
                {
                    level = 4,
                    value = 4
                },
                {
                    level = 5,
                    value = 5
                }
            }
        },
        TargetTypeCosts = {
            [CustomKitTypes.TargetType.SELF] = 5,
            [CustomKitTypes.TargetType.PROJECTILE] = 10,
            [CustomKitTypes.TargetType.AOE] = 20,
            [CustomKitTypes.TargetType.AURA] = 15
        },
        StatusEffectNames = {
            [CustomKitTypes.StatusEffectType.NONE] = "None",
            [CustomKitTypes.StatusEffectType.REGEN] = "Regen",
            [CustomKitTypes.StatusEffectType.SHIELD] = "Shield",
            [CustomKitTypes.StatusEffectType.INVISIBILITY] = "Invisibility",
            [CustomKitTypes.StatusEffectType.POISON] = "Poison",
            [CustomKitTypes.StatusEffectType.ZAPPED] = "Zapped",
            [CustomKitTypes.StatusEffectType.SILENCE] = "Silence",
            [CustomKitTypes.StatusEffectType.DECAY] = "Decay",
            [CustomKitTypes.StatusEffectType.DIZZY] = "Dizzy",
            [CustomKitTypes.StatusEffectType.GROUNDED] = "Grounded"
        },
        CustomStatusEffectToActualStatusEffectMap = {
            [CustomKitTypes.StatusEffectType.REGEN] = StatusEffectType.HEAL_OVER_TIME,
            [CustomKitTypes.StatusEffectType.INVISIBILITY] = StatusEffectType.INVISIBILITY,
            [CustomKitTypes.StatusEffectType.POISON] = StatusEffectType.POISON,
            [CustomKitTypes.StatusEffectType.ZAPPED] = StatusEffectType.ZAPPED_1,
            [CustomKitTypes.StatusEffectType.SILENCE] = StatusEffectType.SILENCE,
            [CustomKitTypes.StatusEffectType.DECAY] = StatusEffectType.DECAY,
            [CustomKitTypes.StatusEffectType.DIZZY] = StatusEffectType.DIZZY,
            [CustomKitTypes.StatusEffectType.GROUNDED] = StatusEffectType.GROUNDED
        }
    }
}
