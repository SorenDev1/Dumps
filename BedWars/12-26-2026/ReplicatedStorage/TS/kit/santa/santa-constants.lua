-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    SantaConstants = {
        ChimneySectorCount = 10,
        SantaAdditionalBaseHealth = -15,
        PresentTypes = {
            ItemType.GREEN_PRESENT,
            ItemType.RED_PRESENT,
            ItemType.SILVER_PRESENT
        },
        ExplosivePresentMinDefenseTier = 7,
        ChimneyHealthModifierId = "chimney_health_id",
        HealthPerHealChimneyTier = 5,
        ResourceActivationFrequencySeconds = 30,
        MaxChimneyCount = 15,
        ChimneySpawnInterval = 8,
        DestroyUnclaimChimneyAfter = 45,
        MaxPlayerChimneyCount = 3,
        ChimneyActivationRadius = 20,
        ChimneyEffectLeadTime = 0.5,
        ChimneyTeleportChannelTime = 3,
        ChimneyDefenseUpdateInterval = 2,
        ChimneyHealthPerDefenseTier = 30,
        ChimneyEffectByPresent = {
            [ItemType.GREEN_PRESENT] = {
                effect = "Heal",
                activationFrequency = -1,
                health = 100
            },
            [ItemType.SILVER_PRESENT] = {
                effect = "Resources",
                activationFrequency = 30,
                health = 50
            },
            [ItemType.RED_PRESENT] = {
                effect = "Defend",
                activationFrequency = -1,
                health = 200
            }
        }
    }
}
