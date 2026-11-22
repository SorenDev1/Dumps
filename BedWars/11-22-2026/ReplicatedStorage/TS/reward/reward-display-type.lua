-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.KIT = "kit"
t1.kit = "KIT"
self.KIT_SKIN = "kitSkin"
t1.kitSkin = "KIT_SKIN"
self.BED_BREAK_EFFECT = "bedBreakEffect"
t1.bedBreakEffect = "BED_BREAK_EFFECT"
self.KILL_EFFECT = "killEffect"
t1.killEffect = "KILL_EFFECT"
self.LOBBY_GADGET = "lobbyGadget"
t1.lobbyGadget = "LOBBY_GADGET"
self.EMOTE = "emote"
t1.emote = "EMOTE"
self.CRATE = "crate"
t1.crate = "CRATE"
self.WIN_EFFECT = "winEffect"
t1.winEffect = "WIN_EFFECT"
self.BED_COINS = "bedCoins"
t1.bedCoins = "BED_COINS"
self.BED_SKIN = "bedSkin"
t1.bedSkin = "BED_SKIN"
self.ITEM_SKIN = "itemSkin"
t1.itemSkin = "ITEM_SKIN"

return {
    RewardDisplayType = self
}
