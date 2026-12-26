-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DOUBLOONS = "doubloons"
t1.doubloons = "DOUBLOONS"
self.CANDY = "candy"
t1.candy = "CANDY"
self.XMAS_TOKEN = "xmas_token"
t1.xmas_token = "XMAS_TOKEN"
self.TWO_YEAR_COIN = "two_year_coin"
t1.two_year_coin = "TWO_YEAR_COIN"
self.CANDY_2023 = "candy_2023"
t1.candy_2023 = "CANDY_2023"
self.CANDY_2024 = "candy_2024"
t1.candy_2024 = "CANDY_2024"
self.XMAS_TOKEN_2023 = "xmas_token_2023"
t1.xmas_token_2023 = "XMAS_TOKEN_2023"
self.XMAS_RED_TOKEN_2023 = "xmas_red_ticket_2023"
t1.xmas_red_ticket_2023 = "XMAS_RED_TOKEN_2023"
self.RED_ENVELOPE_2024 = "red_envelope_2024"
t1.red_envelope_2024 = "RED_ENVELOPE_2024"
self.THREE_YEAR_COIN = "three_year_coin"
t1.three_year_coin = "THREE_YEAR_COIN"
self.SUMMER_2024_CURRENCY = "summer_2024_currency"
t1.summer_2024_currency = "SUMMER_2024_CURRENCY"
self.LNY_2025_CURRENCY = "lny_2025_currency"
t1.lny_2025_currency = "LNY_2025_CURRENCY"
self.SUMMER_2025_CURRENCY = "summer_2025_currency"
t1.summer_2025_currency = "SUMMER_2025_CURRENCY"
self.SKULLS = "skulls"
t1.skulls = "SKULLS"
self.CANDY_2025 = "candy_2025"
t1.candy_2025 = "CANDY_2025"
self.RARE_CANDY_2025 = "rare_candy_2025"
t1.rare_candy_2025 = "RARE_CANDY_2025"
self.METEOR_SHARD = "meteor_shard"
t1.meteor_shard = "METEOR_SHARD"
self.PENGUIN_COIN = "penguin_coin"
t1.penguin_coin = "PENGUIN_COIN"
self.LNY_2026_CURRENCY = "lny_2026_currency"
t1.lny_2026_currency = "LNY_2026_CURRENCY"
self.THANKSGIVING_2026_FOOD = "thanksgiving_2026_food"
t1.thanksgiving_2026_food = "THANKSGIVING_2026_FOOD"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.XMAS_EVENT_2022 = "xmas_event_2022"
t4.xmas_event_2022 = "XMAS_EVENT_2022"
self2.PIRATE_EVENT_2022 = "pirate_event_2022"
t4.pirate_event_2022 = "PIRATE_EVENT_2022"
self2.HALLOWEEN_EVENT_2022 = "halloween_event_2022"
t4.halloween_event_2022 = "HALLOWEEN_EVENT_2022"
self2.EASTER_2023 = "easter_2023"
t4.easter_2023 = "EASTER_2023"
self2.EGG_HUNT_2024 = "easter_2024"
t4.easter_2024 = "EGG_HUNT_2024"
self2.TWO_YEAR_ANNIVERSARY = "two_year_anniversary"
t4.two_year_anniversary = "TWO_YEAR_ANNIVERSARY"
self2.HALLOWEEN_2023 = "halloween_2023"
t4.halloween_2023 = "HALLOWEEN_2023"
self2.HALLOWEEN_2024 = "halloween_2024"
t4.halloween_2024 = "HALLOWEEN_2024"
self2.XMAS_2023 = "xmas_2023"
t4.xmas_2023 = "XMAS_2023"
self2.LNY_2024 = "lny_2024"
t4.lny_2024 = "LNY_2024"
self2.THREE_YEAR_ANNIVERSARY = "three_year_anniversary"
t4.three_year_anniversary = "THREE_YEAR_ANNIVERSARY"
self2.ROBLOX_CLASSIC_2024 = "roblox_classic_2024"
t4.roblox_classic_2024 = "ROBLOX_CLASSIC_2024"
self2.SUMMER_2024 = "summer_2024"
t4.summer_2024 = "SUMMER_2024"
self2.XMAS_2024 = "xmas_2024"
t4.xmas_2024 = "XMAS_2024"
self2.LNY_2025 = "lny_2025"
t4.lny_2025 = "LNY_2025"
self2.EGG_HUNT_2025 = "egg_hunt_2025"
t4.egg_hunt_2025 = "EGG_HUNT_2025"
self2.FOUR_YEAR_ANNIVERSARY = "four_year_anniversary"
t4.four_year_anniversary = "FOUR_YEAR_ANNIVERSARY"
self2.SUMMER_2025 = "summer_2025"
t4.summer_2025 = "SUMMER_2025"
self2.SKULL_DROP_1 = "skull_drop_1"
t4.skull_drop_1 = "SKULL_DROP_1"
self2.HALLOWEEN_2025 = "halloween_2025"
t4.halloween_2025 = "HALLOWEEN_2025"
self2.METEOR_LOBBY_EVENT = "meteor_lobby_event"
t4.meteor_lobby_event = "METEOR_LOBBY_EVENT"
self2.PENGUIN_CATCHING_LOBBY_EVENT = "penguin_catching_lobby_event"
t4.penguin_catching_lobby_event = "PENGUIN_CATCHING_LOBBY_EVENT"
self2.XMAS_2025 = "xmas_2025"
t4.xmas_2025 = "XMAS_2025"
self2.LNY_2026 = "lny_2026"
t4.lny_2026 = "LNY_2026"
self2.EGG_HUNT_2026 = "easter_2026"
t4.easter_2026 = "EGG_HUNT_2026"
self2.HALLOWEEN_2026 = "halloween_2026"
t4.halloween_2026 = "HALLOWEEN_2026"
self2.THANKSGIVING_2026 = "thanksgiving_2026"
t4.thanksgiving_2026 = "THANKSGIVING_2026"
self2.XMAS_2026 = "xmas_2026"
t4.xmas_2026 = "XMAS_2026"

local t7 = {}
local self3 = setmetatable({}, {
    __index = t7
})

self3.LEGENDARY = "legendary"
t7.legendary = "LEGENDARY"

return {
    EventCurrencyType = self,
    EventType = self2,
    EventShopItemTier = self3
}
