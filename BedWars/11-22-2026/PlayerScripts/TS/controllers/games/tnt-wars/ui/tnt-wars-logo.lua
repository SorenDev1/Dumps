-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TNT_WARS_IMAGE_ID = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "tnt-wars", "tnt-wars-constants").TNT_WARS_IMAGE_ID
local TNTWarsLogo = src.Component:extend("TNTWarsLogo")

function TNTWarsLogo.init(_) -- line: 8
end

function TNTWarsLogo.render(_) -- line: 10
    -- upvalues: src (copy), TNT_WARS_IMAGE_ID (copy)
    return src.createFragment({
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = TNT_WARS_IMAGE_ID.LOGO,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, -0.27),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            Size = UDim2.fromScale(0.1, 0.1)
        }),
        src.createElement("TextLabel", {
            Text = "WARS!",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            Rotation = -21,
            TextStrokeTransparency = 0,
            ZIndex = 4,
            Position = UDim2.fromScale(0.535, -0.205),
            Size = UDim2.fromScale(0.1, 0.1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Font = Enum.Font.Arcade,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        })
    })
end

return {
    TNTWarsLogo = TNTWarsLogo
}
