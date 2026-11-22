-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, AudioManager, UILayers = out.Empty, out.AudioManager, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "purchase-button").PurchaseButton
local SquareImageButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "square-image-button").SquareImageButton
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local GiftUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-utils").GiftUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil

local function v1(p1, p2) -- line: 19
    -- upvalues: Flamework (copy), Empty (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), PurchaseButton (copy), SquareImageButton (copy), BedwarsAppIds (copy), BundleMeta (copy), GiftUtils (copy), BedwarsImageId (copy), GameSound (copy), MarketplaceUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = BundleMeta[p1.SelectedKitBundle]
    local v3, v4 = useState(nil)
    local v5 = GiftUtils.isBundleGift(p1.SelectedKitBundle)

    useEffect(function() -- line: 26
        -- upvalues: v2 (copy), v4 (copy), MarketplaceUtil (copy)
        v4(nil)

        if v2.gamepassId ~= nil then
            MarketplaceUtil.getGamePassProductInfoAsync(v2.gamepassId):andThen(function(p4) -- line: 30
                -- upvalues: v4 (copy)
                if (if p4 == nil then p4 else p4.PriceInRobux) == nil then
                    return nil
                end

                v4(p4.PriceInRobux)
            end):catch(function() -- line: 40
            end)
        elseif v2.devProductId ~= nil then
            MarketplaceUtil.getDevProductInfoAsync(v2.devProductId):andThen(function(p3) -- line: 43
                -- upvalues: v4 (copy)
                if (if p3 == nil then p3 else p3.PriceInRobux) == nil then
                    return nil
                end

                v4(p3.PriceInRobux)
            end):catch(function() -- line: 53
            end)
        end
    end, { p1.SelectedKitBundle })

    local rewards = v2.rewards

    local function v6(p5) -- line: 58
        return if p5.kit then p5.kit else nil
    end

    local t1 = {}
    local n1 = 0

    for v7, v8 in rewards do
        local _ = v7 - 1
        local kit = if v8.kit then v8.kit else nil

        if kit ~= nil then
            n1 += 1
            t1[n1] = kit
        end
    end

    local v9 = true

    for v10, v11 in t1 do
        local _ = v10 - 1
        local ownedKits = p1.store.Bedwars.ownedKits

        if table.find(ownedKits, v11) == nil then
            v9 = false
            break
        end
    end

    local v12 = not v9
    local t2 = {}

    for v13, v14 in p1 do
        t2[v13] = v14
    end

    t2.SelectedKitBundle = nil
    t2.store = nil

    local t3 = {}

    for v15, v16 in t2 do
        t3[v15] = v16
    end

    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v17 = #t4

    if v12 then
        local t5 = {
            Title = "PURCHASE BUNDLE",
            Size = UDim2.new(0.8, -10, 1, 0)
        }

        t5.Cost = {
            {
                robux = if v3 == nil then v2.price else v3
            }
        }
        t5.Selectable = true

        t5.OnClick = function() -- line: 126
            -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            KnitClient.Controllers.LobbyBundleController:purchaseBundle(p1.SelectedKitBundle)
        end

        t5.LayoutOrder = 0
        v12 = src.createElement(PurchaseButton, t5)
    end

    local t7 = {
        Size = UDim2.fromScale(1, 0.333)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v18 = #t8

    if v12 then
        t8[v18 + 1] = v12
    end

    local v19 = #t8

    v5 = v5 and src.createElement(SquareImageButton, {
        Selectable = true,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.2, 1),
        BackgroundColor3 = Color3.fromRGB(84, 214, 235),
        Image = BedwarsImageId.GIFT_SOLID,
        OnClick = function() -- OnClick | line: 155
            -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), BedwarsAppIds (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = p1.SelectedKitBundle
            }, UILayers.OVERLAY)
        end
    })

    if v5 then
        t8[v19 + 1] = v5
    end

    t4[v17 + 1] = src.createElement(Empty, t7, t8)

    return src.createElement(Empty, t3, t4)
end

return {
    KitDetailsBundleActionButtons = src2.new(src)(v1)
}
