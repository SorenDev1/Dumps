-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local UIGlitchEffect = RuntimeLib.import(script, script.Parent, "ui-glitch-effect").UIGlitchEffect
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return function(p1) -- line: 6
    -- upvalues: src (copy), UIGlitchEffect (copy), images (copy)
    local v1 = src.mount(src.createElement("ScreenGui", {}, {
        src.createElement(UIGlitchEffect, {}, {
            DomWAsHere = src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center"
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.3, 0.3),
                Image = images.weapons.glitch.glitch_grenade_launcher_image
            }),
            src.createElement("TextLabel", {
                Text = "BYE",
                TextScaled = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.3, 0.3)
            })
        })
    }), p1)

    return function() -- line: 27
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
