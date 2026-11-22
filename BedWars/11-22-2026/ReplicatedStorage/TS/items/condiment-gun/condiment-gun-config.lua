-- https://lua.expert

local CondimentGunModes = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "condiment-gun", "condiment-gun-modes").CondimentGunModes

return {
    CondimentGunConfigs = {
        tickRate = 0.2,
        coneDistance = 38,
        ammo = {
            depleteAmount = 5,
            fillAmount = 2.5,
            max = 100
        },
        condiments = {
            [CondimentGunModes.KETCHUP] = {
                damage = {
                    amount = 8,
                    knockback = {
                        disabled = true
                    }
                },
                color = {
                    light = Color3.fromRGB(255, 100, 100),
                    dark = Color3.fromRGB(200, 0, 0)
                }
            },
            [CondimentGunModes.MUSTARD] = {
                damage = {
                    amount = 0,
                    knockback = {
                        horizontal = 1,
                        vertical = 0.3
                    }
                },
                color = {
                    light = Color3.fromRGB(255, 255, 100),
                    dark = Color3.fromRGB(200, 200, 0)
                }
            }
        }
    }
}
