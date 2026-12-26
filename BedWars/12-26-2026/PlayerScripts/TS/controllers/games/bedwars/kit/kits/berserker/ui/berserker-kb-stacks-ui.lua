-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 6
    -- upvalues: src (copy), BedwarsImageId (copy)
    local _ = p2.useState

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.2, 1)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.667
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 2)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.SHIELD,
            ImageColor3 = Color3.fromRGB(184, 33, 33)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        src.createElement("TextLabel", {
            Font = "LuckiestGuy",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.8, 0.8),
            Text = tostring(p1.stacks),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1.3
            })
        })
    })
end

return {
    BerserkerKBStacksUI = src2.new(src)(v1)
}
