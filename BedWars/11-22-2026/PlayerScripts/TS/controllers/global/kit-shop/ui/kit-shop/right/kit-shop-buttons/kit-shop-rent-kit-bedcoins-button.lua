-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, DeviceUtil, TooltipContainer = out.AutoSizedText, out.Button, out.DeviceUtil, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getKitRentalBedCoinProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getKitRentalBedCoinProduct

local function v1(p1, p2) -- line: 14
    -- upvalues: AutoSizedText (copy), Button (copy), DeviceUtil (copy), TooltipContainer (copy), src (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), getKitRentalBedCoinProduct (copy)
    local _ = p2.useState
    local v2 = src.createRef()
    local v3 = getKitRentalBedCoinProduct(p1.SelectedKit)
    local v4 = if v3 == nil then v3 else v3.purchaseData
    local v5 = not v3

    if not v5 then
        v5 = (if v4 == nil then v4 else v4.productType) ~= "RentKit"
    end

    if v5 then
        return src.createFragment()
    end

    return src.createFragment({
        RentKitButton = src.createElement(Button, {
            Size = p1.Size,
            BackgroundTransparency = 1,
            Selectable = true,
            [src.Ref] = v2,
            OnClick = function() -- OnClick | line: 40
                -- upvalues: p1 (copy)
                p1.OnClick()
            end,
            LayoutOrder = p1.LayoutOrder
        }, {
            src.createElement("UIStroke", {
                Color = Color3.fromRGB(45, 147, 240),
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
                Image = BedwarsImageId.BED_COIN_ICON,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.75, 0.75),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }),
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Rent Kit",
                    TextSize = 16,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 14,
                    Text = "Cost: " .. tostring(v3.cost) .. " BED COINS",
                    Font = Enum.Font.SourceSansSemibold,
                    Limits = Vector2.new(300, 500),
                    TextColor3 = Color3.fromRGB(255, 181, 41)
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 14,
                    Text = getBedwarsKitMeta(p1.SelectedKit).name,
                    Font = Enum.Font.SourceSans,
                    Limits = Vector2.new(300, 500)
                })
            })
        })
    })
end

local v10 = src2.new(src)(v1)

return {
    KitShopRentKitBedCoinsButton = src3.connect(function(p3, p4) -- line: 88
        local t6 = {}

        for v11, v12 in p4 do
            t6[v11] = v12
        end

        t6.bedCoins = p3.Bedwars.bedCoins

        return t6
    end)(v10)
}
