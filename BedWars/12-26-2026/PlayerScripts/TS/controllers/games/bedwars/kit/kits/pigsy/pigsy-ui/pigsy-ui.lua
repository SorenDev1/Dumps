-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    PigsyUi = function(p1) -- PigsyUi | line: 5
        -- upvalues: src (copy), images (copy)
        local coin = p1.store.Kit.pigsyResources.coin

        return src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.7, 0.1)
        }, {
            src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0, 0),
                Image = images.kits.pinata.candy_image,
                BorderColor3 = Color3.fromRGB(255, 255, 255)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextStrokeTransparency = 0,
                RichText = true,
                TextScaled = true,
                Position = UDim2.fromScale(0.6, 0.35),
                Size = UDim2.fromScale(0.15, 0.75),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Font = Enum.Font.ArialBold,
                Text = tostring(coin)
            })
        })
    end
}
