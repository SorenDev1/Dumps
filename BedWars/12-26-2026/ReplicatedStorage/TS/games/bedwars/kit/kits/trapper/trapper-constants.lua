-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    TrapperTraps = {
        ItemType.SNAP_TRAP,
        ItemType.VENOM_TRAP,
        ItemType.EXPLOSIVE_TRAP
    },
    TrapperBalance = {
        StarterSnaps = 3,
        ThrowRange = 15 * BLOCK_SIZE,
        PreviewRange = 20 * BLOCK_SIZE,
        ThrowCooldown = 0.35,
        SwitchCooldown = 0.1,
        DetonateCooldown = 0.3,
        ConcealTraps = true,
        FriendlyTransparency = 0.5,
        NearbyEnemyTransparency = 0.9,
        SettleTime = 0.55,
        LandingSlide = 1.35,
        LandingBounceHeight = 0.35,
        LandingBounceFraction = 0.55,
        PollInterval = 0.1,
        TriggerRadius = 3.25,
        VenomTriggerRadius = 6,
        TriggerHeight = 5,
        VenomTriggerHeight = 7,
        SnapDuration = 1.5,
        SnapImmunity = 3,
        SnapDisarmDuration = 0.5,
        SnapMarkDuration = 5,
        SnapMarkDamageMultiplier = 1.6,
        SnapMarkKnockbackMultiplier = 1.5,
        VenomRadius = 10,
        VenomDuration = 5,
        VenomTickDamage = 5,
        VenomTickInterval = 1,
        ExplosionRadius = 12,
        ExplosionDelay = 1,
        ExplosionDamage = 30,
        ExplosionHorizontalKnockback = 1.5,
        ExplosionVerticalKnockback = 1.5,
        ExplosionBlockPower = 2.75
    },
    TrapperTrapMeta = {
        [ItemType.SNAP_TRAP] = {
            name = "Snap",
            price = 12,
            maxPlaced = 10,
            setupTime = 0.65,
            image = images.kits.trapper.snap_trap_image,
            color = Color3.fromRGB(240, 194, 81),
            setupAnimation = AnimationType.SNAP_TRAP_SETUP,
            model = ReplicatedStorage.Assets.Blocks.snap_trap,
            burstEffect = ReplicatedStorage.Assets.Effects.TrapperSnapBurst
        },
        [ItemType.VENOM_TRAP] = {
            name = "Venom",
            price = 16,
            maxPlaced = 10,
            setupTime = 0.65,
            image = images.kits.trapper.venom_trap_image,
            color = Color3.fromRGB(126, 220, 77),
            setupAnimation = AnimationType.VENOM_TRAP_SETUP,
            model = ReplicatedStorage.Assets.Blocks.venom_trap,
            burstEffect = ReplicatedStorage.Assets.Effects.TrapperVenomBurst
        },
        [ItemType.EXPLOSIVE_TRAP] = {
            name = "Explosive",
            price = 24,
            maxPlaced = 10,
            setupTime = 0.65,
            image = images.kits.trapper.explosive_trap_image,
            color = Color3.fromRGB(255, 139, 55),
            setupAnimation = AnimationType.EXPLOSIVE_TRAP_SETUP,
            model = ReplicatedStorage.Assets.Blocks.explosive_trap,
            burstEffect = ReplicatedStorage.Assets.Effects.TrapperExplosiveBurst
        }
    }
}
