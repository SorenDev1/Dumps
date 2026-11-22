-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local CommandMenuKeybinds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "command-menu-keybinds").CommandMenuKeybinds
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types")
local MAX_FOV, Setting, SettingInputType, SettingSection = v1.MAX_FOV, v1.Setting, v1.SettingInputType, v1.SettingSection
local SettingServerType, SettingsTab, VisibilitySetting = v1.SettingServerType, v1.SettingsTab, v1.VisibilitySetting

local function f(p1) -- line: 13
    return p1
end

local function getTable(p2) -- line: 16
    return p2
end

local t1 = {
    [Setting.COMMAND_MENU_KEYBIND] = {
        name = "Command Menu",
        description = "Toggle the command menu.",
        section = SettingSection.PC,
        tab = SettingsTab.CONTROLS,
        inputType = SettingInputType.CUSTOM,
        defaultValue = CommandMenuKeybinds.DEFAULT_KEYCODE.Name
    },
    [Setting.MOBILE_SWORD_HOLD] = {
        name = "Hold to Auto Swing",
        description = "Hold the sword button to continuously attack",
        defaultValue = true,
        section = SettingSection.MOBILE,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.LOCK_CAMERA] = {
        name = "Lock Camera",
        description = "Locks your camera in the current perspective. Disables zooming in or out",
        defaultValue = false,
        section = SettingSection.GAME,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.MOBILE_SHIFT_LOCK] = {
        name = "Mobile Camera Shift Lock",
        defaultValue = false,
        mobileOnly = true,
        section = SettingSection.MOBILE,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.PC_SHIFT_LOCK] = {
        name = "Toggle Sprint",
        description = "Sets sprint to be toggleable with one press when enabled or hold to sprint if disabled.",
        defaultValue = false,
        section = SettingSection.PC,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.AUDIO_MASTER_VOLUME] = {
        name = "Master",
        min = 0,
        max = 1,
        stepSize = 0.01,
        defaultValue = 1,
        displayOrder = 0,
        section = SettingSection.AUDIO,
        tab = SettingsTab.AUDIO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.AUDIO_GAMEPLAY_VOLUME] = {
        name = "Core Gameplay",
        min = 0,
        max = 1,
        stepSize = 0.01,
        defaultValue = 1,
        displayOrder = 1,
        section = SettingSection.AUDIO,
        tab = SettingsTab.AUDIO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.AUDIO_EFFECTS_VOLUME] = {
        name = "Abilities & Effects",
        min = 0,
        max = 1,
        stepSize = 0.01,
        defaultValue = 1,
        displayOrder = 2,
        section = SettingSection.AUDIO,
        tab = SettingsTab.AUDIO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.AUDIO_UI_VOLUME] = {
        name = "UI",
        min = 0,
        max = 1,
        stepSize = 0.01,
        defaultValue = 1,
        displayOrder = 3,
        section = SettingSection.AUDIO,
        tab = SettingsTab.AUDIO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.AUDIO_COSMETICS_VOLUME] = {
        name = "Cosmetics",
        min = 0,
        max = 1,
        stepSize = 0.01,
        defaultValue = 1,
        displayOrder = 4,
        section = SettingSection.AUDIO,
        tab = SettingsTab.AUDIO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.AUDIO_AMBIENCE_VOLUME] = {
        name = "Ambience",
        min = 0,
        max = 1,
        stepSize = 0.01,
        defaultValue = 1,
        displayOrder = 5,
        section = SettingSection.AUDIO,
        tab = SettingsTab.AUDIO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.AUDIO_MUSIC_VOLUME] = {
        name = "Music",
        min = 0,
        max = 1,
        stepSize = 0.01,
        defaultValue = 1,
        displayOrder = 6,
        section = SettingSection.AUDIO,
        tab = SettingsTab.AUDIO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.FOV] = {
        name = "FOV",
        description = "(Field of view. Default: 80)",
        min = 70,
        stepSize = 1,
        defaultValue = 80,
        displayOrder = 0,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.SLIDER,
        max = MAX_FOV
    },
    [Setting.ENABLE_AUTO_DEPOSIT] = {
        name = "Auto Deposit",
        description = "Automatically deposit diamonds into the Team Crate when nearby",
        defaultValue = true,
        section = SettingSection.GAME,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.SHOW_RESOURCES_IN_HUD] = {
        name = "Resource Display",
        description = "Display resources next to your hotbar",
        defaultValue = true,
        section = SettingSection.GAME,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.SHOW_RECOMMENDED_SHOP] = {
        name = "Show Recommended Shop Category",
        description = "Show recommended shop items",
        defaultValue = true,
        section = SettingSection.GAME,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.SHOW_TIPS] = {
        name = "Show Tips",
        defaultValue = true,
        section = SettingSection.GAME,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.ENABLE_ON_SCREEN_EFFECTS] = {
        name = "On Screen Effects",
        description = "Enable on screen visual effects",
        defaultValue = true,
        displayOrder = 8,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.AMBIENT_LIGHTING_BRIGHTNESS] = {
        name = "Ambient Lighting Brightness",
        description = "Map lighting brightness",
        min = -2,
        max = 3,
        stepSize = 0.1,
        defaultValue = 0,
        displayOrder = 1,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.EXPOSURE_COMPENSATION] = {
        name = "Camera Exposure",
        min = -0.6,
        max = 0.9,
        stepSize = 0.1,
        defaultValue = 0,
        displayOrder = 2,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.PICTURE_MODE] = {
        name = "Picture Mode",
        defaultValue = false,
        resetOnJoin = true,
        displayOrder = 9,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.GRAPHICS_SHADOWS] = {
        name = "Shadows",
        description = "Render dynamic lighting shadows",
        defaultValue = true,
        displayOrder = 5,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.GRAPHICS_REFLECTIONS] = {
        name = "Reflections",
        description = "Render environment reflections on reflective materials",
        defaultValue = true,
        displayOrder = 6,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.GRAPHICS_AMBIENT_LIGHT] = {
        name = "Ambient Light",
        description = "Use environment lighting on map surfaces",
        defaultValue = true,
        displayOrder = 7,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.GRAPHICS_CONTRAST] = {
        name = "Contrast",
        description = "Adjust contrast relative to the current map lighting",
        min = -0.25,
        max = 0.25,
        stepSize = 0.01,
        defaultValue = 0,
        displayOrder = 3,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.GRAPHICS_SATURATION] = {
        name = "Saturation",
        description = "Adjust color intensity relative to the current map lighting",
        min = -0.5,
        max = 0.5,
        stepSize = 0.02,
        defaultValue = 0,
        displayOrder = 4,
        section = SettingSection.VIDEO,
        tab = SettingsTab.VIDEO,
        inputType = SettingInputType.SLIDER
    },
    [Setting.FRIEND_NOTIFICATIONS] = {
        name = "Friend Notifications",
        description = "Toggle whether you'll receive friend notifications (ex. Friend joins)",
        defaultValue = true,
        section = SettingSection.FRIENDS,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.RECEIVE_GIFTS] = {
        name = "Receive Gifts",
        description = "Allow other players to send you gifts",
        defaultValue = true,
        section = SettingSection.FRIENDS,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.FRIEND_SPECTATING] = {
        name = "Friend Spectating",
        description = "Enable to allow friends to spectate your game",
        defaultValue = true,
        section = SettingSection.PRIVACY,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.STREAMER_MODE] = {
        name = "Streamer Mode",
        description = "Hide your name from other players. And hide the names of others from view (Disabled in Ranked; Player Level 20 required)",
        defaultValue = false,
        rateLimit = 0.3,
        section = SettingSection.PRIVACY,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE,
        allowedServerTypes = { SettingServerType.LOBBY }
    },
    [Setting.CLAN_INVITES] = {
        name = "Clan Invites",
        description = "Toggle whether you'll receive clan invites",
        defaultValue = true,
        section = SettingSection.FRIENDS,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.MOBILE_PROJECTILE_BUTTON] = {
        name = "Mobile Projectile Button",
        description = "Displays an aiming joystick button for projectiles",
        defaultValue = true,
        mobileOnly = true,
        section = SettingSection.MOBILE,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.MOBILE_BLOCK_BREAK_BUTTON] = {
        name = "Mobile Block Button",
        description = "Displays a block break joystick button on tools",
        defaultValue = true,
        mobileOnly = true,
        section = SettingSection.MOBILE,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.MOBILE_INTERACT_BUTTON] = {
        name = "Mobile Interact Button",
        description = "Displays an interact button for prompts",
        defaultValue = true,
        mobileOnly = true,
        section = SettingSection.MOBILE,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.MOBILE_AUTO_BRIDGE_BUTTON] = {
        name = "Mobile Auto Bridge Button",
        description = "Displays a button for automatic block placement",
        defaultValue = true,
        mobileOnly = true,
        section = SettingSection.MOBILE,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.GLOBAL_CHAT_SYSTEM_MESSAGES] = {
        name = "Global Chat Messages",
        description = "Determines whether global chat messages should be displayed (ex. Global Crate Openings)",
        defaultValue = true,
        section = SettingSection.FRIENDS,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE
    },
    [Setting.PROFILE_VISIBILITY] = {
        name = "Profile Visibility",
        description = "Toggle who can view your profile.",
        section = SettingSection.PRIVACY,
        tab = SettingsTab.GENERAL,
        inputType = SettingInputType.TOGGLE,
        defaultValue = VisibilitySetting.PUBLIC,
        toggleOptionsOverride = {
            {
                text = "Public",
                value = VisibilitySetting.PUBLIC
            },
            {
                text = "Friends Only",
                value = VisibilitySetting.FRIENDS_ONLY,
                activeColor = Theme.mcBlue
            },
            {
                text = "Private",
                value = VisibilitySetting.PRIVATE,
                activeColor = Theme.backgroundError
            }
        }
    }
}

return {
    getSettingMeta = function(p3) -- getSettingMeta | line: 379
        -- upvalues: t1 (copy)
        return t1[p3]
    end,
    SettingMeta = t1
}
