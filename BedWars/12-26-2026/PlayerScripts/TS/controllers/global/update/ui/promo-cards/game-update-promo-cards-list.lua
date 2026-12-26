-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AutoCanvasScrollingFrame = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AutoCanvasScrollingFrame
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local ownsKitBundleRewards = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "kit-bundle-util").ownsKitBundleRewards
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta")
local BundleMeta, isBundleAvailable = v1.BundleMeta, v1.isBundleAvailable
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local GameUpdateButtons = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "update", "game-update-meta").GameUpdateButtons
local getKitPriceRobuxAsync = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getKitPriceRobuxAsync
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil
local GameUpdatePromoCard = RuntimeLib.import(script, script.Parent, "promo-card", "game-update-promo-card").GameUpdatePromoCard

local function v2(p1, p2) -- line: 20
    -- upvalues: src (copy), MarketplaceService (copy), Players (copy), KitViewport (copy), getBedwarsKitMeta (copy), GameUpdateButtons (copy), getKitPriceRobuxAsync (copy), GameUpdatePromoCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(0)
    local v5 = getBedwarsKitMeta(p1.Kit)
    local ownedKits = p1.store.Bedwars.ownedKits
    local Kit = p1.Kit
    local v6 = table.find(ownedKits, Kit) ~= nil

    useEffect(function() -- line: 28
        -- upvalues: p1 (copy), v4 (copy), getKitPriceRobuxAsync (copy)
        getKitPriceRobuxAsync(p1.Kit):andThen(function(p3) -- line: 30
            -- upvalues: v4 (copy)
            if p3 == nil then
                return nil
            end

            v4(p3)
        end):catch(function() -- line: 36
        end)
    end, { p1.Kit })

    if not v5 then
        return src.createFragment()
    end

    local function v7() -- line: 41
        -- upvalues: v5 (copy), v6 (copy), MarketplaceService (copy), Players (copy)
        if v6 then
            return nil
        end

        if v5.gamepassId ~= nil then
            MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, v5.gamepassId)
        elseif v5.devProductId ~= nil then
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, v5.devProductId)
        end
    end

    return src.createElement(GameUpdatePromoCard, {
        store = p1.store,
        PromoCard = {
            ItemType = "LATEST RELEASE",
            BannerImage = GameUpdateButtons.latestReleaseBG,
            PromoItemImageElement = src.createElement(KitViewport, {
                ZIndex = 4,
                Kit = p1.Kit,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }),
            Name = v5.name,
            Price = v3,
            Description = v5.description,
            OnClick = v7,
            isOwned = v6
        },
        LayoutOrder = p1.LayoutOrder
    })
end

local v8 = src2.new(src)(v2)

local function v9(p4, p5) -- line: 72
    -- upvalues: KnitClient (copy), src (copy), Players (copy), ownsKitBundleRewards (copy), BundleMeta (copy), isBundleAvailable (copy), GameUpdateButtons (copy), MarketplaceUtil (copy), GameUpdatePromoCard (copy)
    local useState, useEffect = p5.useState, p5.useEffect
    local v10 = BundleMeta[p4.Bundle]
    local v11, v12 = useState(nil)
    local v13 = isBundleAvailable(v10)
    local v14 = Players.LocalPlayer:GetAttribute("Purchased" .. p4.Bundle) == true or ownsKitBundleRewards(v10, p4.store)

    useEffect(function() -- line: 79
        -- upvalues: v10 (copy), v12 (copy), v13 (copy), MarketplaceUtil (copy)
        if not v13 then
            return nil
        end

        local function v15(p6) -- line: 83
            -- upvalues: v12 (copy)
            return v12(if p6 == nil then p6 else p6.PriceInRobux)
        end

        if v10.gamepassId ~= nil then
            MarketplaceUtil.getGamePassProductInfoAsync(v10.gamepassId):andThen(v15):catch(function() -- line: 91
            end)
        elseif v10.devProductId ~= nil then
            MarketplaceUtil.getDevProductInfoAsync(v10.devProductId):andThen(v15):catch(function() -- line: 93
            end)
        end
    end, {
        p4.Bundle,
        v13
    })

    if not v13 then
        return src.createFragment()
    end

    local t1 = {
        store = p4.store
    }
    local t2 = {
        ItemType = "LATEST RELEASE",
        BannerImage = GameUpdateButtons.latestReleaseBG,
        PromoItemImage = v10.image,
        Name = v10.name,
        Price = v11
    }
    local kitShopBundle = v10.kitShopBundle

    t2.Description = if kitShopBundle ~= nil then kitShopBundle.description else kitShopBundle

    t2.OnClick = function() -- line: 115
        -- upvalues: p4 (copy), v11 (copy), v14 (copy), KnitClient (copy)
        if v14 or v11 == nil then
            return nil
        end

        KnitClient.Controllers.LobbyBundleController:purchaseBundle(p4.Bundle)
    end

    t2.isOwned = v14
    t1.PromoCard = t2
    t1.LayoutOrder = p4.LayoutOrder

    return src.createElement(GameUpdatePromoCard, t1)
end

local v17 = src2.new(src)(v9)

local function isBundle(p7) -- line: 127
    -- upvalues: BundleMeta (copy)
    return BundleMeta[p7] ~= nil
end

local function v18(p8) -- line: 130
    -- upvalues: AutoCanvasScrollingFrame (copy), src (copy), BundleMeta (copy), GameUpdateButtons (copy), v8 (copy), v17 (copy)
    local latestRelease = p8.store.GameUpdates.latestRelease
    local additionalLatestRelease = GameUpdateButtons.additionalLatestRelease

    local function v19(p9, p10) -- line: 133
        -- upvalues: p8 (copy), src (copy), BundleMeta (copy), v8 (copy), v17 (copy)
        if BundleMeta[p9] ~= nil then
            return (src.createFragment({
                [p9] = src.createElement(v17, {
                    store = p8.store,
                    Bundle = p9,
                    LayoutOrder = p10
                })
            }))
        end

        return (src.createFragment({
            [p9] = src.createElement(v8, {
                store = p8.store,
                Kit = p9,
                LayoutOrder = p10
            })
        }))
    end

    local t3 = {
        ScrollingFrameProps = {
            Size = p8.Size,
            LayoutOrder = p8.LayoutOrder
        }
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        })
    }
    local v20 = #t4
    local v21 = latestRelease ~= nil and v19(latestRelease, 2)

    if v21 then
        t4[v20 + 1] = v21
    end

    local v22 = #t4
    local v23 = latestRelease ~= nil and additionalLatestRelease ~= nil and additionalLatestRelease ~= latestRelease and v19(additionalLatestRelease, 3)

    if v23 then
        t4[v22 + 1] = v23
    end

    return src.createFragment({
        UpdateActionButtons = src.createElement(AutoCanvasScrollingFrame, t3, t4)
    })
end

return {
    GameUpdatePromoCardsList = src2.new(src)(v18)
}
