-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedCoinProductList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bed-coin", "bed-coin-product-list").BedCoinProductList
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BasePurchaseButton = RuntimeLib.import(script, script.Parent.Parent, "base-purchase-button").BasePurchaseButton

local function v1(p1, p2) -- line: 9
    -- upvalues: KnitClient (copy), src (copy), BedCoinProductList (copy), BedwarsImageId (copy), BasePurchaseButton (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = BedCoinProductList.getProductInfo(p1.BedcoinProductId)

    if v2 ~= nil then
        v2 = v2.cost
    end

    if v2 == nil then
        v2 = 0
    end

    local t1 = {}

    t1.Price = v2
    t1.Icon = BedwarsImageId.BED_COIN_ICON

    t1.OnClick = function() -- line: 24
        -- upvalues: p1 (copy), KnitClient (copy)
        KnitClient.Controllers.BedCoinProductPurchaseController:purchase({
            productId = p1.BedcoinProductId
        })
    end

    t1.ButtonGradient = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 199, 56)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(196, 150, 24))
    })

    local PurchaseButtonProps = p1.PurchaseButtonProps

    if PurchaseButtonProps then
        for v3, v4 in PurchaseButtonProps do
            t1[v3] = v4
        end
    end

    t1.GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect

    return src.createElement(BasePurchaseButton, t1)
end

return {
    BedcoinPurchaseButton = src2.new(src)(v1)
}
