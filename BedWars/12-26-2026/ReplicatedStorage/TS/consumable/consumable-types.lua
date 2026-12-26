-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BATTLE_PASS_1_5X = "battle_pass_1_5x"
t1.battle_pass_1_5x = "BATTLE_PASS_1_5X"
self.BATTLE_PASS_2X = "battle_pass_2x"
t1.battle_pass_2x = "BATTLE_PASS_2X"
self.BATTLE_PASS_3X = "battle_pass_3x"
t1.battle_pass_3x = "BATTLE_PASS_3X"
self.ARMOR_TRIM_1_5X = "armor_trim_1_5x"
t1.armor_trim_1_5x = "ARMOR_TRIM_1_5X"
self.ARMOR_TRIM_2X = "armor_trim_2x"
t1.armor_trim_2x = "ARMOR_TRIM_2X"
self.ARMOR_TRIM_3X = "armor_trim_3x"
t1.armor_trim_3x = "ARMOR_TRIM_3X"
self.KIT_RENTAL_FIGHTER_7 = "kit_rental_fighter_7"
t1.kit_rental_fighter_7 = "KIT_RENTAL_FIGHTER_7"
self.KIT_RENTAL_TANK_7 = "kit_rental_tank_7"
t1.kit_rental_tank_7 = "KIT_RENTAL_TANK_7"
self.KIT_RENTAL_DEFENDER_7 = "kit_rental_defender_7"
t1.kit_rental_defender_7 = "KIT_RENTAL_DEFENDER_7"
self.KIT_RENTAL_MOVEMENT_7 = "kit_rental_movement_7"
t1.kit_rental_movement_7 = "KIT_RENTAL_MOVEMENT_7"
self.KIT_RENTAL_ECONOMY_7 = "kit_rental_economy_7"
t1.kit_rental_economy_7 = "KIT_RENTAL_ECONOMY_7"
self.KIT_RENTAL_SUPPORT_7 = "kit_rental_support_7"
t1.kit_rental_support_7 = "KIT_RENTAL_SUPPORT_7"
self.KIT_RENTAL_DESTROYER_7 = "kit_rental_destroyer_7"
t1.kit_rental_destroyer_7 = "KIT_RENTAL_DESTROYER_7"
self.KIT_RENTAL_RANGED_7 = "kit_rental_ranged_7"
t1.kit_rental_ranged_7 = "KIT_RENTAL_RANGED_7"
self.KIT_RENTAL_GRIM_REAPER = "kit_rental_grim_reaper"
t1.kit_rental_grim_reaper = "KIT_RENTAL_GRIM_REAPER"
self.KIT_RENTAL_INFERNAL_SHIELDER = "kit_rental_infernal_shielder"
t1.kit_rental_infernal_shielder = "KIT_RENTAL_INFERNAL_SHIELDER"
self.KIT_RENTAL_AGNI = "kit_rental_agni"
t1.kit_rental_agni = "KIT_RENTAL_AGNI"
self.KIT_RENTAL_PYRO = "kit_rental_pyro"
t1.kit_rental_pyro = "KIT_RENTAL_PYRO"
self.KIT_RENTAL_FREIYA = "kit_rental_freiya"
t1.kit_rental_freiya = "KIT_RENTAL_FREIYA"
self.KIT_RENTAL_YETI = "kit_rental_yeti"
t1.kit_rental_yeti = "KIT_RENTAL_YETI"
self.KIT_RENTAL_FROSTY = "kit_rental_frosty"
t1.kit_rental_frosty = "KIT_RENTAL_FROSTY"
self.KIT_RENTAL_NORMAL = "kit_rental_normal"
t1.kit_rental_normal = "KIT_RENTAL_NORMAL"
self.KIT_RENTAL_BATTLEPASS_7 = "kit_rental_limited_7"
t1.kit_rental_limited_7 = "KIT_RENTAL_BATTLEPASS_7"
self.KIT_RENTAL_ALL_7 = "kit_rental_all_7"
t1.kit_rental_all_7 = "KIT_RENTAL_ALL_7"
self.AUTO_COMPLETE_DAILY_MISSION_TICKET = "auto_complete_daily_mission_ticket"
t1.auto_complete_daily_mission_ticket = "AUTO_COMPLETE_DAILY_MISSION_TICKET"
self.AUTO_COMPLETE_WEEKLY_MISSION_TICKET = "auto_complete_weekly_mission_ticket"
t1.auto_complete_weekly_mission_ticket = "AUTO_COMPLETE_WEEKLY_MISSION_TICKET"
self.LEVEL_UP_CRATE = "level_up_crate"
t1.level_up_crate = "LEVEL_UP_CRATE"
self.DIAMOND_LUCKY_CRATE = "diamond_lucky_crate"
t1.diamond_lucky_crate = "DIAMOND_LUCKY_CRATE"
self.AFK_CRATE = "afk_crate"
t1.afk_crate = "AFK_CRATE"
self.KIT_RENTAL_BEGINNER = "kit_rental_beginner"
t1.kit_rental_beginner = "KIT_RENTAL_BEGINNER"
self.RED_ENVELOPE = "red_envelope"
t1.red_envelope = "RED_ENVELOPE"
self.RED_GOLD_ENVELOPE = "red_gold_envelope"
t1.red_gold_envelope = "RED_GOLD_ENVELOPE"
self.GOLDEN_ENVELOPE = "golden_envelope"
t1.golden_envelope = "GOLDEN_ENVELOPE"
self.LNY_2026_ENVELOPE = "lny_2026_envelope"
t1.lny_2026_envelope = "LNY_2026_ENVELOPE"
self.LNY_2026_ENVELOPE_2 = "lny_2026_envelope_2"
t1.lny_2026_envelope_2 = "LNY_2026_ENVELOPE_2"
self.LNY_2026_ENVELOPE_3 = "lny_2026_envelope_3"
t1.lny_2026_envelope_3 = "LNY_2026_ENVELOPE_3"
self.MINI_POTION = "mini_potion"
t1.mini_potion = "MINI_POTION"
self.BIG_POTION = "big_potion"
t1.big_potion = "BIG_POTION"
self.HELICOPTER_DEPLOY = "helicopter_deploy"
t1.helicopter_deploy = "HELICOPTER_DEPLOY"
self.UFO_DEPLOY = "ufo_deploy"
t1.ufo_deploy = "UFO_DEPLOY"
self.KITSKIN_CRATE_FRAGMENT = "kitskin_crate_fragment"
t1.kitskin_crate_fragment = "KITSKIN_CRATE_FRAGMENT"
self.KITSKIN_CRATE = "kitskin_crate"
t1.kitskin_crate = "KITSKIN_CRATE"

local t4 = {}

for v2, v3 in self do
    t4[v2] = v3
end

local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.BATTLE_PASS_XP = "battle_pass_xp"
t5.battle_pass_xp = "BATTLE_PASS_XP"
self2.ARMOR_TRIM_XP = "armor_trim_xp"
t5.armor_trim_xp = "ARMOR_TRIM_XP"
self2.KIT_RENTAL = "kit_rental"
t5.kit_rental = "KIT_RENTAL"
self2.MISSION_TICKET = "mission_ticket"
t5.mission_ticket = "MISSION_TICKET"
self2.REWARD_CRATE = "reward_crate"
t5.reward_crate = "REWARD_CRATE"
self2.KIT_TOKEN = "kit_token"
t5.kit_token = "KIT_TOKEN"
self2.RED_ENVELOPE = "red_envelope"
t5.red_envelope = "RED_ENVELOPE"
self2.LOBBY_ITEM = "lobby_item"
t5.lobby_item = "LOBBY_ITEM"
self2.CRATE_ALTAR = "crate_altar"
t5.crate_altar = "CRATE_ALTAR"
self2.CURRENCY = "currency"
t5.currency = "CURRENCY"

local t8 = {}
local self3 = setmetatable({}, {
    __index = t8
})

self3.INVENTORY = "inventory"
t8.inventory = "INVENTORY"
self3.ACTIVE = "active"
t8.active = "ACTIVE"
self3.EXPIRED = "expired"
t8.expired = "EXPIRED"
self3.DEPLETED = "depleted"
t8.depleted = "DEPLETED"

return {
    ConsumableType = self,
    Consumable = t4,
    ConsumableCategory = self2,
    ConsumableStatus = self3
}
