-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.VisualTopAttachment = "VisualTopAttachment"
t1.VisualTopAttachment = "VisualTopAttachment"
self.VisualMiddleAttachment = "VisualMiddleAttachment"
t1.VisualMiddleAttachment = "VisualMiddleAttachment"
self.VisualBottomAttachment = "VisualBottomAttachment"
t1.VisualBottomAttachment = "VisualBottomAttachment"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.Fire = "Fire"
t4.Fire = "Fire"
self2.LifeSteal = "LifeSteal"
t4.LifeSteal = "LifeSteal"
self2.Static = "Static"
t4.Static = "Static"
self2.ComboMaster = "ComboMaster"
t4.ComboMaster = "ComboMaster"
self2.Fortune = "Fortune"
t4.Fortune = "Fortune"
self2.DamageStatUpgrade = "DamageStatUpgrade"
t4.DamageStatUpgrade = "DamageStatUpgrade"
self2.ToolEnchantEfficiency = "ToolEnchantEfficiency"
t4.ToolEnchantEfficiency = "ToolEnchantEfficiency"
self2.Cleave = "Cleave"
t4.Cleave = "Cleave"
self2.Berserker = "Berserker"
t4.Berserker = "Berserker"
self2.SoulReaver = "SoulReaver"
t4.SoulReaver = "SoulReaver"

return {
    VisualizerAttachments = self,
    VisualizerCategory = self2
}
