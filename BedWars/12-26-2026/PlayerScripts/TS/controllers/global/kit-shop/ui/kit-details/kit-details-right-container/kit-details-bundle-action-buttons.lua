-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, AudioManager, UILayers = out.Empty, out.AudioManager, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ownsKitBundleRewards = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-bundle-util").ownsKitBundleRewards
local PurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "purchase-button").PurchaseButton
local SquareImageButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "square-image-button").SquareImageButton
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local GiftUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-utils").GiftUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil

local function v1(p1, p2) -- line: 20
    -- upvalues: Flamework (copy), Empty (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), ownsKitBundleRewards (copy), PurchaseButton (copy), SquareImageButton (copy), BedwarsAppIds (copy), BundleMeta (copy), GiftUtils (copy), BedwarsImageId (copy), GameSound (copy), MarketplaceUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = BundleMeta[p1.SelectedKitBundle]
    local v3 = not ownsKitBundleRewards(v2, p1.store)
    local v4, v5 = useState(nil)
    local v6 = GiftUtils.isBundleGift(p1.SelectedKitBundle)

    useEffect(function() -- line: 27
        -- upvalues: v2 (copy), v5 (copy), MarketplaceUtil (copy)
        v5(nil)

        if v2.gamepassId ~= nil then
            MarketplaceUtil.getGamePassProductInfoAsync(v2.gamepassId):andThen(function(p4) -- line: 31
                -- upvalues: v5 (copy)
                if (if p4 == nil then p4 else p4.PriceInRobux) == nil then
                    return nil
                end

                v5(p4.PriceInRobux)
            end):catch(function() -- line: 41
            end)
        elseif v2.devProductId ~= nil then
            MarketplaceUtil.getDevProductInfoAsync(v2.devProductId):andThen(function(p3) -- line: 44
                -- upvalues: v5 (copy)
                if (if p3 == nil then p3 else p3.PriceInRobux) == nil then
                    return nil
                end

                v5(p3.PriceInRobux)
            end):catch(function() -- line: 54
            end)
        end
    end, { p1.SelectedKitBundle })

    local t1 = {}

    for v7, v8 in p1 do
        t1[v7] = v8
    end

    t1.SelectedKitBundle = nil
    t1.store = nil

    local t2 = {}

    for v9, v10 in t1 do
        t2[v9] = v10
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v11 = #t3

    if v3 then
        local t4 = {
            Title = "PURCHASE BUNDLE",
            Size = UDim2.new(0.8, -10, 1, 0)
        }

        t4.Cost = {
            {
                robux = if v4 == nil then v2.price else v4
            }
        }
        t4.Selectable = true

        t4.OnClick = function() -- line: 93
            -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            KnitClient.Controllers.LobbyBundleController:purchaseBundle(p1.SelectedKitBundle)
        end

        t4.LayoutOrder = 0
        v3 = src.createElement(PurchaseButton, t4)
    end

    local t6 = {
        Size = UDim2.fromScale(1, 0.333)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v12 = #t7

    if v3 then
        t7[v12 + 1] = v3
    end

    local v13 = #t7

    v6 = v6 and src.createElement(SquareImageButton, {
        Selectable = true,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.2, 1),
        BackgroundColor3 = Color3.fromRGB(84, 214, 235),
        Image = BedwarsImageId.GIFT_SOLID,
        OnClick = function() -- OnClick | line: 122
            -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), BedwarsAppIds (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = p1.SelectedKitBundle
            }, UILayers.OVERLAY)
        end
    })

    if v6 then
        t7[v13 + 1] = v6
    end

    t3[v11 + 1] = src.createElement(Empty, t6, t7)

    return src.createElement(Empty, t2, t3)
end

return {
    KitDetailsBundleActionButtons = src2.new(src)(v1)
}
