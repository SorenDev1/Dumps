-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, ColorUtil, DeviceUtil = out.AutoSizedText, out.Button, out.ColorUtil, out.DeviceUtil
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 15
    -- upvalues: Flamework (copy), AutoSizedText (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), TooltipContainer (copy), src (copy), BedwarsAppIds (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy)
    local _ = p2.useState

    return src.createFragment({
        ArmorTrimButton = src.createElement(Button, {
            BackgroundTransparency = 1,
            Selectable = true,
            Size = p1.Size,
            OnClick = function() -- OnClick | line: 22
                -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.ARMOR_TRIM_APP, {
                    SelectedKit = p1.SelectedKit
                })
            end,
            LayoutOrder = p1.LayoutOrder
        }, {
            src.createElement("UIStroke", {
                Color = ColorUtil.hexColor(12077930),
                Thickness = DeviceUtil.isSmallScreen() and 1 or 2
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1000, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                Image = BedwarsImageId.SHIELD,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.65, 0.65),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }),
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Armor Trim",
                    TextSize = 16,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 14,
                    Text = getBedwarsKitMeta(p1.SelectedKit).name,
                    Font = Enum.Font.SourceSansSemibold,
                    Limits = Vector2.new(300, 500)
                })
            })
        })
    })
end

return {
    KitShopArmorTrimButton = src2.new(src)(v1)
}
