-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SHOULDER_ACCESSORY = "shoulder_accessory"
t1.shoulder_accessory = "SHOULDER_ACCESSORY"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.GRIM_REAPER_KIT_SHOULDER_BUDDY = "grim_reaper_kit_shoulder_buddy"
t4.grim_reaper_kit_shoulder_buddy = "GRIM_REAPER_KIT_SHOULDER_BUDDY"
self2.AERY_KIT_SHOULDER_BUDDY = "aery_kit_shoulder_buddy"
t4.aery_kit_shoulder_buddy = "AERY_KIT_SHOULDER_BUDDY"
self2.MILO_KIT_SHOULDER_BUDDY = "milo_kit_shoulder_buddy"
t4.milo_kit_shoulder_buddy = "MILO_KIT_SHOULDER_BUDDY"
self2.NYX_KIT_SHOULDER_BUDDY = "nyx_kit_shoulder_buddy"
t4.nyx_kit_shoulder_buddy = "NYX_KIT_SHOULDER_BUDDY"
self2.RAVEN_KIT_SHOULDER_BUDDY = "raven_kit_shoulder_buddy"
t4.raven_kit_shoulder_buddy = "RAVEN_KIT_SHOULDER_BUDDY"
self2.SKOLL_KIT_SHOULDER_BUDDY = "skoll_kit_shoulder_buddy"
t4.skoll_kit_shoulder_buddy = "SKOLL_KIT_SHOULDER_BUDDY"
self2.VOID_KNIGHT_KIT_SHOULDER_BUDDY = "void_knight_kit_shoulder_buddy"
t4.void_knight_kit_shoulder_buddy = "VOID_KNIGHT_KIT_SHOULDER_BUDDY"
self2.YUZI_KIT_SHOULDER_BUDDY = "yuzi_kit_shoulder_buddy"
t4.yuzi_kit_shoulder_buddy = "YUZI_KIT_SHOULDER_BUDDY"
self2.DODO_BIRD_SHOULDER_BUDDY = "dodo_bird_shoulder_buddy"
t4.dodo_bird_shoulder_buddy = "DODO_BIRD_SHOULDER_BUDDY"

return {
    UgcCategory = self,
    UgcType = self2
}
