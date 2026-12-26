-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type")
local ArmorEnchantType, WeaponEnchantType = v1.ArmorEnchantType, v1.WeaponEnchantType
local t1 = {
    [ItemType.ROCKET_LAUNCHER] = {
        name = "Rockets",
        initial = 4,
        bundle = 1,
        price = 40,
        item = ItemType.ROCKET_LAUNCHER_MISSILE
    },
    [ItemType.ORIONS_BELT_BOW] = {
        name = "Stars",
        initial = 20,
        bundle = 10,
        price = 40,
        item = ItemType.STAR
    },
    [ItemType.CARROT_CANNON] = {
        name = "Carrot Rockets",
        initial = 12,
        bundle = 3,
        price = 30,
        item = ItemType.CARROT_ROCKET
    }
}

local function ammoUnlock(p1) -- line: 31
    return "AnvilAmmo_" .. p1
end

local t2 = {
    "damage",
    "sword",
    "projectile",
    "crit",
    "defense",
    "speed",
    "lifesteal",
    "healing",
    "regen"
}

return {
    ANVIL_OFFER = "SurvivalAnvilOffer",
    ammoUnlock = ammoUnlock,
    anvilBoostAttribute = function(p2) -- anvilBoostAttribute | line: 35
        return "SurvivalBoost_" .. p2
    end,
    anvilAmmo = t1,
    displayedAnvilStats = t2,
    anvilWeapons = {
        ItemType.ROCKET_LAUNCHER,
        ItemType.ORIONS_BELT_BOW,
        ItemType.WEB_LAUNCHER,
        ItemType.CARROT_CANNON,
        ItemType.MYTHIC_DAGGER,
        ItemType.MYTHIC_SCYTHE,
        ItemType.MYTHIC_GREAT_HAMMER,
        ItemType.MYTHIC_GAUNTLETS
    },
    epicEnchants = {
        WeaponEnchantType.FIRE,
        WeaponEnchantType.STATIC,
        ArmorEnchantType.ABSORPTION,
        ArmorEnchantType.SAFEGUARD
    },
    legendaryEnchants = {
        WeaponEnchantType.CLEAVE,
        WeaponEnchantType.BERSERKER,
        WeaponEnchantType.EXECUTE
    },
    anvilStats = {
        {
            stat = "damage",
            title = "Overall Damage",
            unit = "%",
            values = { 1, 2, 3 }
        },
        {
            stat = "sword",
            title = "Sword Damage",
            unit = "%",
            values = { 3, 6, 9 }
        },
        {
            stat = "projectile",
            title = "Projectile Damage",
            unit = "%",
            values = { 5, 10, 15 }
        },
        {
            stat = "health",
            title = "Maximum Health",
            unit = " HP",
            values = { 5, 10, 15 }
        },
        {
            stat = "defense",
            title = "Damage Reduction",
            unit = "%",
            cap = 50,
            values = { 0, 2, 5 }
        },
        {
            stat = "lifesteal",
            title = "Lifesteal",
            unit = "%",
            cap = 25,
            values = { 1, 2, 3 }
        },
        {
            stat = "crit",
            title = "Critical Strike Chance",
            unit = "%",
            cap = 100,
            values = { 2, 4, 6 }
        },
        {
            stat = "critDamage",
            title = "Critical Strike Damage",
            unit = "%",
            values = { 5, 10, 15 }
        },
        {
            stat = "healing",
            title = "Healing Effectiveness",
            unit = "%",
            values = { 5, 10, 15 }
        },
        {
            stat = "speed",
            title = "Movement Speed",
            unit = "%",
            cap = 50,
            values = { 0, 3, 5 }
        },
        {
            stat = "regen",
            title = "Health Regeneration",
            unit = " HP/s",
            values = { 0, 1, 2 }
        },
        {
            stat = "income",
            title = "Iron Income",
            unit = " Iron / 2s",
            values = { 1, 0, 0 }
        },
        {
            stat = "lifeOnKill",
            title = "Life on Kill",
            unit = " HP",
            cap = 15,
            values = { 1, 0, 0 }
        },
        {
            stat = "shield",
            title = "Shield on Respawn",
            unit = " Shield",
            cap = 100,
            values = { 5, 0, 0 }
        },
        {
            stat = "elite",
            title = "Elite Slayer",
            unit = "% vs bosses",
            values = { 5, 0, 0 }
        },
        {
            stat = "thorns",
            title = "Thorns",
            unit = "% reflected",
            cap = 50,
            values = { 1, 0, 0 }
        }
    }
}
