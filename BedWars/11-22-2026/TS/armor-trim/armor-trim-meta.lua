-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ArmorTrimEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-type").ArmorTrimEffectType
local ArmorTrimEffectRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRank
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type")
local ArmorTrimPackType, ArmorTrimType = v1.ArmorTrimPackType, v1.ArmorTrimType

return {
    ArmorTrimMeta = {
        [ArmorTrimType.TRIM_1] = {
            name = "Test",
            packType = ArmorTrimPackType.BEGINNER
        },
        [ArmorTrimType.TRIM_2] = {
            name = "Retro",
            packType = ArmorTrimPackType.BEGINNER,
            effects = {
                definition = {
                    condition = "Select",
                    effectType = {
                        ArmorTrimEffectType.DEFAULT,
                        ArmorTrimEffectType.ANNIVERSARY
                    },
                    default = ArmorTrimEffectType.DEFAULT
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_3] = {
            name = "Overgrown",
            packType = ArmorTrimPackType.BEGINNER,
            effects = {
                definition = {
                    condition = "Select",
                    effectType = {
                        ArmorTrimEffectType.DEFAULT,
                        ArmorTrimEffectType.ANNIVERSARY
                    },
                    default = ArmorTrimEffectType.DEFAULT
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_4] = {
            name = "Butterfly",
            packType = ArmorTrimPackType.BEGINNER,
            effects = {
                definition = {
                    condition = "Select",
                    effectType = {
                        ArmorTrimEffectType.DEFAULT,
                        ArmorTrimEffectType.ANNIVERSARY
                    },
                    default = ArmorTrimEffectType.DEFAULT
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_5] = {
            name = "Fire",
            packType = ArmorTrimPackType.ELEMENTAL,
            effects = {
                definition = {
                    condition = "Select",
                    effectType = {
                        ArmorTrimEffectType.FIRE_WARM,
                        ArmorTrimEffectType.FIRE_COOL,
                        ArmorTrimEffectType.FIRE_BLACK,
                        ArmorTrimEffectType.FIRE_PURPLE,
                        ArmorTrimEffectType.FIRE_RED
                    },
                    default = ArmorTrimEffectType.FIRE_WARM
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_6] = {
            name = "Frosty",
            packType = ArmorTrimPackType.ELEMENTAL,
            effects = {
                definition = {
                    condition = "None",
                    effectType = ArmorTrimEffectType.FROSTY
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_7] = {
            name = "Void",
            packType = ArmorTrimPackType.SPIRIT_VS_VOID,
            effects = {
                definition = {
                    condition = "Select",
                    effectType = {
                        ArmorTrimEffectType.VOID,
                        ArmorTrimEffectType.ANNIVERSARY
                    },
                    default = ArmorTrimEffectType.VOID
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_8] = {
            name = "Spirit",
            packType = ArmorTrimPackType.SPIRIT_VS_VOID,
            effects = {
                definition = {
                    condition = "Select",
                    effectType = {
                        ArmorTrimEffectType.SPIRIT,
                        ArmorTrimEffectType.ANNIVERSARY
                    },
                    default = ArmorTrimEffectType.SPIRIT
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_9] = {
            name = "Bat",
            packType = ArmorTrimPackType.HALLOWEEN,
            effects = {
                definition = {
                    condition = "None",
                    effectType = ArmorTrimEffectType.BAT
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_10] = {
            name = "Claws",
            packType = ArmorTrimPackType.HALLOWEEN,
            effects = {
                definition = {
                    condition = "None",
                    effectType = ArmorTrimEffectType.BAT
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_11] = {
            name = "Crystal",
            packType = ArmorTrimPackType.HALLOWEEN,
            effects = {
                definition = {
                    condition = "None",
                    effectType = ArmorTrimEffectType.BAT
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        },
        [ArmorTrimType.TRIM_12] = {
            name = "Phoenix",
            packType = ArmorTrimPackType.ELEMENTAL,
            effects = {
                definition = {
                    condition = "None",
                    effectType = ArmorTrimEffectType.PHOENIX
                },
                tierOverrides = {
                    ArmorTrimEffectRank.T5,
                    ArmorTrimEffectRank.T6,
                    ArmorTrimEffectRank.T7
                }
            }
        }
    },
    ArmorTrimPackTypeMeta = {
        [ArmorTrimPackType.ALL_RANDOM] = {
            displayName = "Random",
            productId = 38
        },
        [ArmorTrimPackType.BEGINNER] = {
            displayName = "Beginner",
            productId = 67
        },
        [ArmorTrimPackType.ELEMENTAL] = {
            displayName = "Elemental",
            productId = 68
        },
        [ArmorTrimPackType.SPIRIT_VS_VOID] = {
            displayName = "Spirit Vs. Void",
            productId = 69
        },
        [ArmorTrimPackType.HALLOWEEN] = {
            displayName = "Halloween",
            productId = 70
        }
    }
}
