-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LOCK_CAMERA = "lock_camaera"
t1.lock_camaera = "LOCK_CAMERA"
self.MOBILE_SHIFT_LOCK = "mobileShiftLock"
t1.mobileShiftLock = "MOBILE_SHIFT_LOCK"
self.AUDIO_MASTER_VOLUME = "audio_master_volume"
t1.audio_master_volume = "AUDIO_MASTER_VOLUME"
self.AUDIO_GAMEPLAY_VOLUME = "audio_gameplay_volume"
t1.audio_gameplay_volume = "AUDIO_GAMEPLAY_VOLUME"
self.AUDIO_EFFECTS_VOLUME = "audio_effects_volume"
t1.audio_effects_volume = "AUDIO_EFFECTS_VOLUME"
self.AUDIO_UI_VOLUME = "audio_ui_volume"
t1.audio_ui_volume = "AUDIO_UI_VOLUME"
self.AUDIO_COSMETICS_VOLUME = "audio_cosmetics_volume"
t1.audio_cosmetics_volume = "AUDIO_COSMETICS_VOLUME"
self.AUDIO_AMBIENCE_VOLUME = "audio_ambience_volume"
t1.audio_ambience_volume = "AUDIO_AMBIENCE_VOLUME"
self.AUDIO_MUSIC_VOLUME = "audio_music_volume"
t1.audio_music_volume = "AUDIO_MUSIC_VOLUME"
self.FOV = "fov"
t1.fov = "FOV"
self.PICTURE_MODE = "pictureMode"
t1.pictureMode = "PICTURE_MODE"
self.FRIEND_NOTIFICATIONS = "friendNotifications"
t1.friendNotifications = "FRIEND_NOTIFICATIONS"
self.RECEIVE_GIFTS = "receive_gifts"
t1.receive_gifts = "RECEIVE_GIFTS"
self.FRIEND_SPECTATING = "friendSpectating"
t1.friendSpectating = "FRIEND_SPECTATING"
self.STREAMER_MODE = "streamer_mode"
t1.streamer_mode = "STREAMER_MODE"
self.CLAN_INVITES = "clan_invites"
t1.clan_invites = "CLAN_INVITES"
self.MOBILE_PROJECTILE_BUTTON = "mobile_projectile_button"
t1.mobile_projectile_button = "MOBILE_PROJECTILE_BUTTON"
self.MOBILE_BLOCK_BREAK_BUTTON = "mobile_block_break_button"
t1.mobile_block_break_button = "MOBILE_BLOCK_BREAK_BUTTON"
self.MOBILE_INTERACT_BUTTON = "mobile_interact_button"
t1.mobile_interact_button = "MOBILE_INTERACT_BUTTON"
self.MOBILE_AUTO_BRIDGE_BUTTON = "mobile_auto_bridge_button"
t1.mobile_auto_bridge_button = "MOBILE_AUTO_BRIDGE_BUTTON"
self.GLOBAL_CHAT_SYSTEM_MESSAGES = "global_chat_system_messages"
t1.global_chat_system_messages = "GLOBAL_CHAT_SYSTEM_MESSAGES"
self.PC_SHIFT_LOCK = "pc_shift_lock"
t1.pc_shift_lock = "PC_SHIFT_LOCK"
self.COMMAND_MENU_KEYBIND = "command_menu_keybind"
t1.command_menu_keybind = "COMMAND_MENU_KEYBIND"
self.ENABLE_AUTO_DEPOSIT = "enable_auto_deposit"
t1.enable_auto_deposit = "ENABLE_AUTO_DEPOSIT"
self.SHOW_RESOURCES_IN_HUD = "show_resources_in_hud"
t1.show_resources_in_hud = "SHOW_RESOURCES_IN_HUD"
self.ENABLE_ON_SCREEN_EFFECTS = "enable_on_screen_effects"
t1.enable_on_screen_effects = "ENABLE_ON_SCREEN_EFFECTS"
self.PROFILE_VISIBILITY = "profile_visibility"
t1.profile_visibility = "PROFILE_VISIBILITY"
self.SHOW_RECOMMENDED_SHOP = "show_recommended_shop"
t1.show_recommended_shop = "SHOW_RECOMMENDED_SHOP"
self.SHOW_TIPS = "show_tips"
t1.show_tips = "SHOW_TIPS"
self.MOBILE_SWORD_HOLD = "mobile_sword_hold"
t1.mobile_sword_hold = "MOBILE_SWORD_HOLD"
self.GRAPHICS_SHADOWS = "graphics_shadows"
t1.graphics_shadows = "GRAPHICS_SHADOWS"
self.GRAPHICS_REFLECTIONS = "graphics_reflections"
t1.graphics_reflections = "GRAPHICS_REFLECTIONS"
self.GRAPHICS_AMBIENT_LIGHT = "graphics_ambient_light"
t1.graphics_ambient_light = "GRAPHICS_AMBIENT_LIGHT"
self.GRAPHICS_CONTRAST = "graphics_contrast"
t1.graphics_contrast = "GRAPHICS_CONTRAST"
self.GRAPHICS_SATURATION = "graphics_saturation"
t1.graphics_saturation = "GRAPHICS_SATURATION"
self.AMBIENT_LIGHTING_BRIGHTNESS = "ambient_lighting_brightness"
t1.ambient_lighting_brightness = "AMBIENT_LIGHTING_BRIGHTNESS"
self.EXPOSURE_COMPENSATION = "exposure_compensation"
t1.exposure_compensation = "EXPOSURE_COMPENSATION"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.GENERAL = "General"
t4.General = "GENERAL"
self2.VIDEO = "Video"
t4.Video = "VIDEO"
self2.AUDIO = "Audio"
t4.Audio = "AUDIO"
self2.CONTROLS = "Controls"
t4.Controls = "CONTROLS"

local t7 = {}
local self3 = setmetatable({}, {
    __index = t7
})

self3.AUDIO = "audio"
t7.audio = "AUDIO"
self3.GAME = "game"
t7.game = "GAME"
self3.VIDEO = "video"
t7.video = "VIDEO"
self3.PC = "pc"
t7.pc = "PC"
self3.MOBILE = "mobile"
t7.mobile = "MOBILE"
self3.FRIENDS = "friends"
t7.friends = "FRIENDS"
self3.PRIVACY = "privacy"
t7.privacy = "PRIVACY"

local t10 = {}
local self4 = setmetatable({}, {
    __index = t10
})

self4.TOGGLE = "toggle"
t10.toggle = "TOGGLE"
self4.SLIDER = "slider"
t10.slider = "SLIDER"
self4.CUSTOM = "custom"
t10.custom = "CUSTOM"

local t13 = {}
local self5 = setmetatable({}, {
    __index = t13
})

self5.LOBBY = "lobby"
t13.lobby = "LOBBY"
self5.GAME = "game"
t13.game = "GAME"

local t16 = {}
local self6 = setmetatable({}, {
    __index = t16
})

self6.PUBLIC = "public"
t16.public = "PUBLIC"
self6.FRIENDS_ONLY = "friends_only"
t16.friends_only = "FRIENDS_ONLY"
self6.PRIVATE = "private"
t16.private = "PRIVATE"

return {
    MAX_FOV = 130,
    Setting = self,
    SettingsTab = self2,
    SettingSection = self3,
    SettingInputType = self4,
    SettingServerType = self5,
    VisibilitySetting = self6
}
