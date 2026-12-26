-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.POISON_ARROW = "poison_arrow"
t1.poison_arrow = "POISON_ARROW"
self.POISON_SWORD = "poison_sword"
t1.poison_sword = "POISON_SWORD"
self.BLESSED_BED = "blessed_bed"
t1.blessed_bed = "BLESSED_BED"
self.BLESSED_GENERATOR = "blessed_generator"
t1.blessed_generator = "BLESSED_GENERATOR"
self.BED_DEFENSE_LAYER = "bed_defense_layer"
t1.bed_defense_layer = "BED_DEFENSE_LAYER"
self.CLINGY = "clingy"
t1.clingy = "CLINGY"
self.SHOP_REBATE = "shop_rebate"
t1.shop_rebate = "SHOP_REBATE"
self.RECYCLE = "recycle"
t1.recycle = "RECYCLE"
self.SNAKE_AGILITY = "snake_agility"
t1.snake_agility = "SNAKE_AGILITY"
self.ENCHANT_DISCOUNT = "enchant_discount"
t1.enchant_discount = "ENCHANT_DISCOUNT"
self.VENGEFUL_VENOM = "vengeful_venom"
t1.vengeful_venom = "VENGEFUL_VENOM"

return {
    TeamBuffType = self,
    TEAM_BUFF_TYPES_ORDERED_BY_CATEGORY = {
        self.POISON_ARROW,
        self.POISON_SWORD,
        self.VENGEFUL_VENOM,
        self.SNAKE_AGILITY,
        self.BLESSED_BED,
        self.BED_DEFENSE_LAYER,
        self.CLINGY,
        self.SHOP_REBATE,
        self.BLESSED_GENERATOR,
        self.RECYCLE,
        self.ENCHANT_DISCOUNT
    }
}
