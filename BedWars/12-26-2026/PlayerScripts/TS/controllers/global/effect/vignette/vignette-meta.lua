-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.EXECUTE = "execute"
t1.execute = "EXECUTE"
self.ZAPPED = "zapped"
t1.zapped = "ZAPPED"
self.BURN = "burn"
t1.burn = "BURN"
self.POISON = "poison"
t1.poison = "POISON"
self.POISON_SPLASH = "poison_splash"
t1.poison_splash = "POISON_SPLASH"
self.SPEED = "speed"
t1.speed = "SPEED"
self.HEAL = "heal"
t1.heal = "HEAL"
self.INVISIBILITY = "invisibility"
t1.invisibility = "INVISIBILITY"
self.SOUL_REAVER = "soul_reaver"
t1.soul_reaver = "SOUL_REAVER"
self.DECAY = "decay"
t1.decay = "DECAY"
self.SOAKED = "soaked"
t1.soaked = "SOAKED"
self.ANTI_KNOCKBACK = "anti_knockback"
t1.anti_knockback = "ANTI_KNOCKBACK"
self.REVIVE = "revive"
t1.revive = "REVIVE"
self.FROSTED = "frosted"
t1.frosted = "FROSTED"
self.ICE = "ice"
t1.ice = "ICE"
self.GROUNDED = "grounded"
t1.grounded = "GROUNDED"
self.SILENCE = "silence"
t1.silence = "SILENCE"
self.COLD = "cold"
t1.cold = "COLD"
self.SANDSTORM = "sandstorm"
t1.sandstorm = "SANDSTORM"
self.WINTER_CROWN_FROST = "winter_crown_frost"
t1.winter_crown_frost = "WINTER_CROWN_FROST"
self.WINTER_CROWN_ICE = "winter_crown_ice"
t1.winter_crown_ice = "WINTER_CROWN_ICE"

return {
    VignetteType = self,
    VignetteMeta = {
        [self.EXECUTE] = {
            particle = {
                offset = -0.5,
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                emitters = { ReplicatedStorage.Assets.Effects.ExecuteVignette }
            },
            vignette = {
                transparency = 0.9,
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                color = Color3.fromRGB(120, 0, 143)
            }
        },
        [self.ZAPPED] = {
            statusEffectType = { StatusEffectType.ZAPPED_2 },
            particle = {
                offset = -1,
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                emitters = { ReplicatedStorage.Assets.Effects.LightningVignette }
            },
            vignette = {
                transparency = 0.85,
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                color = Color3.fromRGB(18, 66, 255)
            }
        },
        [self.BURN] = {
            statusEffectType = { StatusEffectType.BURN },
            particle = {
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                offset = -0.5,
                emitters = { ReplicatedStorage.Assets.Effects.BurnVignette }
            },
            vignette = {
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                transparencyFunction = {
                    peakValue = 0.9,
                    ["function"] = function(p1) -- line: 96
                        return (math.lerp(0.9, 1, (math.cos(p1 * 2 * 3.141592653589793))))
                    end
                },
                color = Color3.fromRGB(255, 140, 38)
            }
        },
        [self.POISON] = {
            statusEffectType = {
                StatusEffectType.POISON,
                StatusEffectType.INFECTED_POISON
            },
            particle = {
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                emitters = { ReplicatedStorage.Assets.Effects.PoisonVignette }
            },
            vignette = {
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                transparencyFunction = {
                    peakValue = 0.9,
                    ["function"] = function(p2) -- line: 115
                        return (math.lerp(0.9, 1, (math.cos(p2 * 2 * 3.141592653589793))))
                    end
                },
                color = Color3.fromRGB(64, 135, 64)
            }
        },
        [self.SPEED] = {
            statusEffectType = {
                StatusEffectType.SPEED,
                StatusEffectType.SPEED_PIE
            },
            particle = {
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                emitters = { ReplicatedStorage.Assets.Effects.SpeedVignette }
            },
            vignette = {
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                transparencyFunction = {
                    peakValue = 0.9,
                    ["function"] = function(p3) -- line: 134
                        return (math.lerp(0.9, 1, (math.cos(p3 * 3.141592653589793))))
                    end
                },
                color = Color3.fromRGB(209, 209, 209)
            }
        },
        [self.HEAL] = {
            statusEffectType = {
                StatusEffectType.HEAL_OVER_TIME,
                StatusEffectType.LIFE_STEAL_1
            },
            particle = {
                fadeInDuration = 0.25,
                fadeOutDuration = 0.25,
                emitters = { ReplicatedStorage.Assets.Effects.HealVignette }
            },
            vignette = {
                fadeInDuration = 0.25,
                fadeOutDuration = 0.25,
                transparencyFunction = {
                    peakValue = 0.85,
                    ["function"] = function(p4) -- line: 153
                        return (math.lerp(0.7, 1, (math.cos(p4 * 3.141592653589793))))
                    end
                },
                color = Color3.fromRGB(115, 255, 115)
            }
        },
        [self.INVISIBILITY] = {
            statusEffectType = { StatusEffectType.INVISIBILITY },
            vignette = {
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                transparencyFunction = {
                    peakValue = 0.9,
                    ["function"] = function(p5) -- line: 167
                        return (math.lerp(0.9, 1, (math.cos(p5 * 3.141592653589793))))
                    end
                },
                color = Color3.fromRGB(87, 87, 87)
            }
        },
        [self.SOUL_REAVER] = {
            particle = {
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                emitters = { ReplicatedStorage.Assets.Effects.SoulReaverVignette }
            },
            vignette = {
                transparency = 0.8,
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                color = Color3.fromRGB(145, 227, 176)
            }
        },
        [self.DECAY] = {
            particle = {
                emitters = { ReplicatedStorage.Assets.Effects.DecayVignette }
            }
        },
        [self.POISON_SPLASH] = {
            particle = {
                emitters = { ReplicatedStorage.Assets.Effects.Potion.PoisonSplashPotion.Attachment.Splash }
            }
        },
        [self.SOAKED] = {
            particle = {
                emitters = { ReplicatedStorage.Assets.Effects.SoakedVignette },
                shouldShow = function() -- shouldShow | line: 202
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
                end
            }
        },
        [self.ANTI_KNOCKBACK] = {
            particle = {
                emitters = { ReplicatedStorage.Assets.Effects.AntiKnockbackVignette },
                shouldShow = function() -- shouldShow | line: 211
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
                end
            }
        },
        [self.REVIVE] = {
            particle = {
                emitters = { ReplicatedStorage.Assets.Effects.ReviveVignette }
            }
        },
        [self.FROSTED] = {
            particle = {
                emitters = {
                    ReplicatedStorage.Assets.Effects.FrostedVignette,
                    ReplicatedStorage.Assets.Effects.SnowVignette
                },
                shouldShow = function() -- shouldShow | line: 224
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
                end
            }
        },
        [self.COLD] = {
            particle = {
                emitters = {
                    ReplicatedStorage.Assets.Effects.FrostedVignette,
                    ReplicatedStorage.Assets.Effects.SnowVignette
                }
            },
            vignette = {
                transparency = 0.6,
                fadeInDuration = 1.5,
                fadeOutDuration = 1.5,
                color = Color3.fromRGB(255, 255, 255)
            }
        },
        [self.SANDSTORM] = {
            particle = {
                emitters = {
                    ReplicatedStorage.Assets.Effects.SandstormSandVignette,
                    ReplicatedStorage.Assets.Effects.SandstormDustVignette
                }
            },
            vignette = {
                transparency = 0.65,
                fadeInDuration = 1.5,
                fadeOutDuration = 1.5,
                color = Color3.fromRGB(255, 186, 84)
            }
        },
        [self.ICE] = {
            particle = {
                emitters = { ReplicatedStorage.Assets.Effects.IceVignette },
                shouldShow = function() -- shouldShow | line: 255
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
                end
            }
        },
        [self.GROUNDED] = {
            statusEffectType = { StatusEffectType.GROUNDED },
            particle = {
                emitters = { ReplicatedStorage.Assets.Effects.GroundedVignette }
            },
            vignette = {
                transparency = 0.8,
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                color = Color3.fromRGB(255, 240, 171)
            }
        },
        [self.WINTER_CROWN_FROST] = {
            particle = {
                emitters = {
                    ReplicatedStorage.Assets.Effects.FrostedVignette,
                    ReplicatedStorage.Assets.Effects.SnowVignette
                }
            }
        },
        [self.WINTER_CROWN_ICE] = {
            particle = {
                emitters = { ReplicatedStorage.Assets.Effects.IceVignette },
                shouldShow = function() -- shouldShow | line: 281
                    -- upvalues: KnitClient (copy)
                    return KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
                end
            }
        },
        [self.SILENCE] = {
            statusEffectType = { StatusEffectType.SILENCE },
            vignette = {
                transparency = 0.8,
                fadeInDuration = 0.5,
                fadeOutDuration = 0.5,
                color = Color3.fromRGB(199, 82, 82)
            }
        }
    }
}
