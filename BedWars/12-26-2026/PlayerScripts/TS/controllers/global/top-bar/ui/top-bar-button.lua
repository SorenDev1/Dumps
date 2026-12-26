-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local TopBarButton = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").TopBarButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TopBarTheme = RuntimeLib.import(script, script.Parent, "top-bar-theme").TopBarTheme
local height = TopBarTheme.height

return {
    TopBarButton = function(p1) -- TopBarButton | line: 7
        -- upvalues: TopBarButton (copy), src (copy), TopBarTheme (copy), height (copy)
        local t1 = {
            TextSize = 16,
            ButtonSize = height,
            CornerRadius = TopBarTheme.cornerRadius,
            Padding = TopBarTheme.padding,
            BackgroundColor = TopBarTheme.backgroundColor,
            BackgroundTransparency = TopBarTheme.backgroundTransparency,
            FontFace = TopBarTheme.fontFace
        }

        for v1, v2 in p1 do
            t1[v1] = v2
        end

        return src.createElement(TopBarButton, t1)
    end,
    TOP_BAR_BUTTON_SIZE = height
}
