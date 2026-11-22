-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    TaxTheme = {
        Background = Color3.fromRGB(60, 0, 0),
        Outline = Color3.fromRGB(255, 159, 154),
        Text = Color3.fromRGB(255, 128, 110),
        WarningImage = images.ui.common.warning_image
    }
}
