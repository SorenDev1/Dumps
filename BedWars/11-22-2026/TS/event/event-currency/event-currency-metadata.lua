-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EventCurrencyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventCurrencyType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    EventCurrencyMeta = {
        [EventCurrencyType.CANDY] = {
            name = "Candy",
            icon = images.events.halloween.candy_2023_icon
        },
        [EventCurrencyType.DOUBLOONS] = {
            name = "Doubloons",
            icon = images.ui.common.doubloons_icon
        },
        [EventCurrencyType.XMAS_TOKEN] = {
            name = "Winter Coins",
            icon = images.events.christmas_2023.xmas_token_2023_icon
        },
        [EventCurrencyType.TWO_YEAR_COIN] = {
            name = "2 Year Anniversary Cakes",
            icon = images.events.anniversary.two_year_coin_icon
        },
        [EventCurrencyType.CANDY_2023] = {
            name = "Candy",
            icon = images.events.halloween.candy_2023_icon
        },
        [EventCurrencyType.CANDY_2024] = {
            name = "Candy",
            icon = images.events.halloween.candy_2023_icon
        },
        [EventCurrencyType.XMAS_TOKEN_2023] = {
            name = "Holiday Coin",
            icon = images.events.christmas_2023.xmas_token_2023_icon
        },
        [EventCurrencyType.XMAS_RED_TOKEN_2023] = {
            name = "Holiday Red Coin",
            icon = images.events.christmas_2023.xmas_red_token_2023_icon
        },
        [EventCurrencyType.RED_ENVELOPE_2024] = {
            name = "Red Envelope",
            icon = images.locker.emotes.Event.lny_2024.lny_24_animated_emote_1_image
        },
        [EventCurrencyType.THREE_YEAR_COIN] = {
            name = "3 Year Anniversary Cakes",
            icon = images.events.anniversary.three_year_coin_icon
        },
        [EventCurrencyType.SUMMER_2024_CURRENCY] = {
            name = "Sand Dollar",
            icon = BedwarsImageId.SAND_DOLLAR
        },
        [EventCurrencyType.LNY_2025_CURRENCY] = {
            name = "Snake Coin",
            icon = images.events.lny_2025.snake_coin_icon
        },
        [EventCurrencyType.SUMMER_2025_CURRENCY] = {
            name = "Doubloon",
            icon = images.ui.common.doubloons_icon
        },
        [EventCurrencyType.SKULLS] = {
            name = "Souls",
            icon = BedwarsImageId.GRIM_REAPER_KIT_SHOULDER_BUDDY_UGC_RENDER
        },
        [EventCurrencyType.CANDY_2025] = {
            name = "Candy",
            icon = images.events.halloween.candy_2023_icon
        },
        [EventCurrencyType.RARE_CANDY_2025] = {
            name = "Rare Candy",
            icon = images.events.halloween.rare_candy_2025_icon
        },
        [EventCurrencyType.METEOR_SHARD] = {
            name = "Meteor Shard",
            icon = BedwarsImageId.METEOR_SHARD
        },
        [EventCurrencyType.PENGUIN_COIN] = {
            name = "Penguin Coin",
            icon = BedwarsImageId.COIN
        },
        [EventCurrencyType.LNY_2026_CURRENCY] = {
            name = "Fire Horse Coin",
            icon = BedwarsImageId.LNY2026_FIRE_HORSE_COIN
        },
        [EventCurrencyType.THANKSGIVING_2026_FOOD] = {
            name = "Food",
            icon = images.events.thanksgiving_2026.veggies
        }
    }
}
