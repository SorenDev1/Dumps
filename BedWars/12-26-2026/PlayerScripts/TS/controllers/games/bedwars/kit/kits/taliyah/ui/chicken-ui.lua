-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), getItemMeta (copy), images (copy)
    local _ = p2.useState
    local image = getItemMeta(p1.currency).image

    if image == nil then
        image = images.items.resources.iron_image
    end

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
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 1)
        }),
        ChickenIcon = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            Image = images.kits.taliyah.items.chicken_deploy_image
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        DividerText = src.createElement("TextLabel", {
            AutomaticSize = "X",
            Text = "=",
            Font = "LuckiestGuy",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0, 0.8),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }),
        RewardIcon = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 1),
            Image = image
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        PriceText = src.createElement("TextLabel", {
            AutomaticSize = "X",
            Font = "LuckiestGuy",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 4,
            Size = UDim2.fromScale(0, 0.8),
            Text = tostring(p1.chickenPrice),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })
end

return {
    ChickenUi = src2.new(src)(v1)
}
