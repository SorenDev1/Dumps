-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BedwarsClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class").BedwarsClass
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local t1 = {
    {
        description = "Fight up close with stone gauntlets.",
        kit = HalloweenKit.NAZAR,
        abilities = {
            AbilityId.ENABLE_LIFE_FORCE_ATTACK,
            AbilityId.CONSUME_LIFE_FORCE,
            AbilityId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE
        },
        role = BedwarsClass.TANK
    },
    {
        description = "Fight with a sword and support your team with auras.",
        kit = HalloweenKit.REBELLION_LEADER,
        abilities = {
            AbilityId.REBELLION_AURA_SWAP,
            AbilityId.REBELLION_SHIELD
        },
        role = BedwarsClass.FIGHTER
    },
    {
        description = "Heal your teammates with your guitar. Can also be used to damage enemies.",
        kit = HalloweenKit.MELODY,
        abilities = {
            AbilityId.SUPER_MELODY_HEAL,
            AbilityId.SUPER_MELODY_AURA,
            AbilityId.SUPER_MELODY_ULT
        },
        role = BedwarsClass.SUPPORT
    },
    {
        description = "Use your summoner claw to attack multiple enemies at once.",
        kit = HalloweenKit.SUMMONER,
        abilities = { AbilityId.SUMMONER_ACTIVATE_INDICATOR },
        role = BedwarsClass.FIGHTER
    },
    {
        description = "Fight with a sword and use magic to deal tons of damage.",
        kit = HalloweenKit.SORCERER,
        abilities = { AbilityId.SORCERER_PROJECTILE_FIRE },
        role = BedwarsClass.RANGED
    }
}
local t2 = {
    BACKDROP = Color3.fromHex("100b18"),
    PANEL = Color3.fromRGB(5, 5, 7),
    CARD = Color3.fromHex("201d29"),
    CARD_SELECTED = Color3.fromHex("45304f"),
    CARD_STROKE = Color3.fromRGB(255, 255, 255),
    CARD_NAME = Color3.fromRGB(255, 245, 220),
    HIGHLIGHT = Color3.fromHex("ffce65"),
    TEXT = Color3.fromRGB(235, 225, 245),
    CONFIRM = Color3.fromRGB(35, 218, 53),
    CONFIRM_LIGHT = Color3.fromRGB(54, 235, 94),
    CONFIRM_STROKE = Color3.fromRGB(114, 255, 120)
}
local t3 = {
    BACKDROP_FADE = 0.25,
    PANEL_SLIDE = 0.4,
    CARD_DELAY = 0.15,
    CARD_STAGGER = 0.06,
    CARD_POP = 0.3,
    PREVIEW_FADE = 0.15,
    PORTRAIT_FADE = 0.2,
    SECTION_ENTER = 0.3,
    SECTION_STAGGER = 0.08,
    SECTION_SLIDE_OFFSET = 24
}

return {
    CLASS_SELECTION_HIDE_TRANSITION_TIME = 0.25,
    CLASS_CARD_HEIGHT = 150,
    CLASS_CARD_HEIGHT_COMPACT = 110,
    CLASS_SELECTION_COMPACT_WIDTH = 800,
    CLASS_CARD_MAX_PLAYER_ICONS = 3,
    CLASS_CARD_PORTRAIT_TRANSPARENCY = 0.2,
    highlightNumbers = function(p1) -- highlightNumbers | line: 75
        -- upvalues: t2 (copy)
        local v1 = t2.HIGHLIGHT:ToHex()

        local function v2(p2) -- line: 78
            -- upvalues: v1 (copy)
            return "<b><font color=\"#" .. v1 .. "\">" .. p2 .. "</font></b>"
        end

        return (string.gsub(p1, "[%+%-]?%d+%.?%d*[%%xs]?", v2))
    end,
    CLASS_CHOICES = t1,
    ClassSelectionColors = t2,
    ClassSelectionAnimation = t3
}
