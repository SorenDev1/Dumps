-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 6
    -- upvalues: src (copy), BedwarsImageId (copy)
    local _ = p2.useState
    local v2 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = BedwarsImageId.PIRATE_SKULL_ICON,
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    local v3 = Color3.fromRGB(255, 255, 255)

    if p1.amount > 9 then
        v3 = Color3.fromRGB(255, 0, 0)
    elseif p1.amount > 4 then
        v3 = Color3.fromRGB(252, 135, 0)
    end

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            CellSize = UDim2.fromScale(0.45, 0.9),
            CellPadding = UDim2.fromScale(0.02)
        }),
        v2,
        src.createElement("TextLabel", {
            Font = "LuckiestGuy",
            TextScaled = true,
            BackgroundTransparency = 1,
            Text = tostring(p1.amount),
            TextColor3 = v3,
            Size = UDim2.fromScale(0.95, 0.3),
            Position = UDim2.fromScale(0.5, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UIStroke", {
                Thickness = 2
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })
end

return {
    SkullBillBoard = src2.new(src)(v1)
}
