-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, GameTheme = out.ColorUtil, out.DeviceUtil, out.GameTheme
local t1 = {
    invTileTransparency = 0,
    nametagBackgroundTransparency = 0.6,
    topBarTopOffset = 4,
    topBarHorizontalOffset = 60,
    topBarGuiSpacing = 12,
    topBarGuiSize = 32,
    topBarGuiInset = 40,
    topBarBGTransparency = 0.35,
    promptHoldDuration = 0.3,
    backgroundPrimary = Color3.fromRGB(100, 103, 167),
    backgroundSecondary = Color3.fromRGB(78, 80, 130),
    backgroundTertiary = Color3.fromRGB(63, 65, 105),
    backgroundSuccess = ColorUtil.hexColor(2600544),
    backgroundError = ColorUtil.hexColor(15423319),
    interactionPrimary = ColorUtil.hexColor(3487320),
    textPrimary = ColorUtil.hexColor(12172543),
    textPrimaryRichText = ColorUtil.richTextColor(Color3.fromRGB(185, 188, 255)),
    textSecondary = ColorUtil.hexColor(13224408),
    textSecondaryRichText = ColorUtil.richTextColor(ColorUtil.hexColor(13224408)),
    invBackgroundPrimary = ColorUtil.hexColor(1909806),
    mcGreen = ColorUtil.hexColor(5635925),
    mcAqua = ColorUtil.hexColor(5636095),
    mcRed = ColorUtil.hexColor(16733525),
    mcYellow = ColorUtil.hexColor(16777045),
    mcPink = ColorUtil.hexColor(16733695),
    centerTopAnnouncementCardSize = UDim2.fromScale(0.6, 0.06),
    actionBarProgressBarSize = UDim2.fromScale(1, 0.03),
    actionBarButtonSize = UDim2.fromScale(1, 0.05),
    promptKeyboardKey = Enum.KeyCode.F,
    cooldownBarSize = UDim2.fromScale(0.75, 0.02)
}
local t2 = {}

for v1, v2 in GameTheme do
    t2[v1] = v2
end

for v3, v4 in t1 do
    t2[v3] = v4
end

t2.mcGray = ColorUtil.hexColor(11184810)
t2.mcDarkGray = ColorUtil.hexColor(5592405)
t2.mcGold = ColorUtil.hexColor(16689920)
t2.mcDarkBlue = ColorUtil.hexColor(170)
t2.mcBlue = ColorUtil.hexColor(5593086)
t2.mcDarkAqua = ColorUtil.hexColor(43690)
t2.mcDarkRed = ColorUtil.hexColor(11141120)
t2.buttonPrimary = ColorUtil.hexColor(6185658)
t2.backgroundTertiaryCard = Color3.fromRGB(47, 49, 80)
t2.widgetSize = UDim2.fromOffset(865, 500)
t2.widgetScaleComponentMaxSize = if DeviceUtil.isSmallScreen() then Vector2.new(605.5, 600) else Vector2.new(1211, 700)
t2.widgetScaleComponentScreenPadding = if DeviceUtil.isSmallScreen() then Vector2.new(72, 72) else Vector2.new(36, 36)

return {
    GameThemeOverrides = t1,
    Theme = t2
}
