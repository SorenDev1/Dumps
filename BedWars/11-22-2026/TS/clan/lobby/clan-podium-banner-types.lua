-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DEFAULT = 0
t1[0] = "DEFAULT"
self.ARCANE = 1
t1[1] = "ARCANE"
self.BLOODFANG = 2
t1[2] = "BLOODFANG"
self.VERDANTGUARD = 3
t1[3] = "VERDANTGUARD"
self.ROYALCROWN = 4
t1[4] = "ROYALCROWN"

return {
    CLAN_PODIUM_BANNER_ICON_TAG = "clan-podium-banner-icon",
    CLAN_PODIUM_BANNER_ICON_IMAGE_ATTRIBUTE = "clan-podium-banner-icon-image",
    CLAN_PODIUM_NAMEPLATE_TAG = "clan-podium-nameplate",
    CLAN_PODIUM_DISPLAY_NAME_ATTRIBUTE = "clan-podium-name",
    CLAN_PODIUM_DISPLAY_TAG_ATTRIBUTE = "clan-podium-tag",
    CLAN_PODIUM_TAG_CHAT_COLOR_ATTRIBUTE = "clan-podium-tag-chat-color",
    ClanPodiumBannerType = self
}
