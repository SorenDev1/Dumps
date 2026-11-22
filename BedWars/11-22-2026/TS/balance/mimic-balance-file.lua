-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    MimicBalance = {
        MIMIC_BLOCK_TINT_STRENGTH = 0.06,
        MIMIC_REGEN_RATE = 3,
        MIMIC_MOVEMENT_DECAY_RATE = 4.5,
        MIMIC_BUFFS_APPLY_DELAY = 4.25,
        MIMIC_BUFFS_COOLDOWN = 10,
        MIMIC_BUFFS_READY_AT_ATTRIBUTE = "MimicBuffsReadyAt",
        MIMIC_BUFFS_DURATION = 3,
        MIMIC_BUFFS_SPEED_MULTIPLIER = 1.25,
        MIMIC_BUFFS_SHIELD_AMOUNT = 25,
        MIMIC_PICKPOCKET_RADIUS = 25,
        MIMIC_PICKPOCKET_RESOURCES = {
            ItemType.IRON,
            ItemType.DIAMOND,
            ItemType.EMERALD,
            ItemType.VOID_CRYSTAL,
            ItemType.TNT,
            ItemType.TELEPEARL,
            ItemType.OBSIDIAN,
            ItemType.FIREBALL,
            ItemType.DUCK_SPAWN_EGG,
            ItemType.TESLA_TRAP
        },
        MIMIC_PICKPOCKET_VALUABLE_RESOURCES = {
            ItemType.DIAMOND,
            ItemType.EMERALD,
            ItemType.VOID_CRYSTAL
        },
        MIMIC_PICKPOCKET_RESOURCE_PERCENTAGE_RANGE = NumberRange.new(0.15, 0.25)
    }
}
