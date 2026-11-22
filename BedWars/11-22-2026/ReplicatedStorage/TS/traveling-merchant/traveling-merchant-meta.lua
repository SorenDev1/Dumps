-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WeightedSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WeightedSelect
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    540, 540
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.RARE = 0
t2[0] = "RARE"
self.EPIC = 1
t2[1] = "EPIC"
self.UNIQUE = 2
t2[2] = "UNIQUE"

local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.ITEM = 0
t5[0] = "ITEM"
self2.BUFF = 1
t5[1] = "BUFF"
self2.DISCOUNT = 2
t5[2] = "DISCOUNT"

return {
    TRAVELING_MERCHANT_SPAWN_CHANCE = 100,
    TRAVELING_MERCHANT_STUDIO_SPAWN_TIME = 5,
    TRAVELING_MERCHANT_SETUP_TIME = 45,
    TRAVELING_MERCHANT_VISIT_TIME = 180,
    TRAVELING_MERCHANT_SHOP_QUANTITY = 3,
    TRAVELING_MERCHANT_WAGON_TAG = "MERCHANT_WAGON",
    TRAVELING_MERCHANT_OPEN_ATTRIBUTE = "MERCHANT_OPEN_ATTR",
    TRAVELING_MERCHANT_ITEM_TAG = "MERCHANT_ITEM",
    TRAVELING_MERCHANT_ITEM_ATTRIBUTE = "MERCHANT_ITEM_ATTR",
    TRAVELING_MERCHANT_SPAWN_RANGE = t1,
    MerchantItemRarity = self,
    MerchantItemCategory = self2,
    RARITY_TO_STAR_COUNT = {
        [self.RARE] = 1,
        [self.EPIC] = 2,
        [self.UNIQUE] = 3
    },
    RARITY_TO_COLOR = {
        [self.RARE] = Color3.fromRGB(0, 112, 221),
        [self.EPIC] = Color3.fromRGB(163, 53, 238),
        [self.UNIQUE] = Color3.fromRGB(255, 234, 0)
    },
    RARITY_TO_PURCHASE_SOUND = {
        [self.RARE] = GameSound.TRAVELING_MERCHANT_PURCHASE_RARE,
        [self.EPIC] = GameSound.TRAVELING_MERCHANT_PURCHASE_EPIC,
        [self.UNIQUE] = GameSound.TRAVELING_MERCHANT_PURCHASE_UNIQUE
    },
    VALID_MERCHANT_QUEUE_TYPES = {
        QueueType.BEDWARS_TO1,
        QueueType.BEDWARS_TO2,
        QueueType.BEDWARS_TO4,
        QueueType.BEDWARS_20v20,
        QueueType.BEDWARS_16v16,
        QueueType.BEDWARS_20v20_LB,
        QueueType.BEDWARS_LUCKY_BLOCK,
        QueueType.BEDWARS_LUCKY_BLOCK_TO2,
        QueueType.BEDWARS_5v5
    },
    TRAVELING_MERCHANT_ITEM_POOL = WeightedSelect.new({
        {
            quantity = 3,
            cost = 1,
            weight = 35,
            item = ItemType.TELEPEARL,
            purchaseCurrency = ItemType.EMERALD,
            rarity = self.RARE,
            category = self2.DISCOUNT
        },
        {
            quantity = 1,
            cost = 8,
            weight = 15,
            item = ItemType.EMERALD_SWORD,
            purchaseCurrency = ItemType.EMERALD,
            rarity = self.UNIQUE,
            category = self2.DISCOUNT
        },
        {
            quantity = 5,
            cost = 50,
            weight = 35,
            item = ItemType.FIREBALL,
            purchaseCurrency = ItemType.IRON,
            rarity = self.RARE,
            category = self2.DISCOUNT
        },
        {
            quantity = 0,
            cost = 8,
            weight = 50,
            buffDescription = "Increases your team's damage by [g]+20%[/g].",
            item = ItemType.MERCHANT_DAMAGE_BUFF,
            purchaseCurrency = ItemType.DIAMOND,
            rarity = self.EPIC,
            category = self2.BUFF
        },
        {
            quantity = 0,
            cost = 8,
            weight = 50,
            buffDescription = "Your team heals [g]+2[/g] HP [n]every second[/n].",
            item = ItemType.MERCHANT_HEAL_BUFF,
            purchaseCurrency = ItemType.DIAMOND,
            rarity = self.EPIC,
            category = self2.BUFF
        },
        {
            quantity = 1,
            cost = 4,
            weight = 10,
            item = ItemType.TURTLE_BACKPACK,
            purchaseCurrency = ItemType.EMERALD,
            rarity = self.UNIQUE,
            category = self2.ITEM
        },
        {
            quantity = 1,
            cost = 4,
            weight = 10,
            item = ItemType.ROCKET_BELT,
            purchaseCurrency = ItemType.EMERALD,
            rarity = self.UNIQUE,
            category = self2.ITEM
        },
        {
            quantity = 5,
            cost = 50,
            weight = 30,
            item = ItemType.INVISIBLE_LANDMINE,
            purchaseCurrency = ItemType.IRON,
            rarity = self.RARE,
            category = self2.ITEM
        },
        {
            quantity = 3,
            cost = 100,
            weight = 30,
            item = ItemType.HANG_GLIDER,
            purchaseCurrency = ItemType.IRON,
            rarity = self.RARE,
            category = self2.ITEM
        },
        {
            quantity = 10,
            cost = 1,
            weight = 20,
            item = ItemType.DETONATED_BOMB,
            purchaseCurrency = ItemType.EMERALD,
            rarity = self.EPIC,
            category = self2.ITEM
        }
    })
}
