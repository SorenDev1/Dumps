-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AutoCanvasScrollingFrame = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AutoCanvasScrollingFrame
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local RobuxProductType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "store-consts").RobuxProductType
local GameUpdateButtons = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "update", "game-update-meta").GameUpdateButtons
local getKitPriceRobuxAsync = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getKitPriceRobuxAsync
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil
local GameUpdatePromoCard = RuntimeLib.import(script, script.Parent, "promo-card", "game-update-promo-card").GameUpdatePromoCard

local function v1(p1, p2) -- line: 18
    -- upvalues: src (copy), MarketplaceService (copy), Players (copy), KitViewport (copy), getBedwarsKitMeta (copy), GameUpdateButtons (copy), getKitPriceRobuxAsync (copy), GameUpdatePromoCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4 = getBedwarsKitMeta(p1.Kit)
    local ownedKits = p1.store.Bedwars.ownedKits
    local Kit = p1.Kit
    local v5 = table.find(ownedKits, Kit) ~= nil

    useEffect(function() -- line: 26
        -- upvalues: p1 (copy), v3 (copy), getKitPriceRobuxAsync (copy)
        getKitPriceRobuxAsync(p1.Kit):andThen(function(p3) -- line: 28
            -- upvalues: v3 (copy)
            if p3 == nil then
                return nil
            end

            v3(p3)
        end):catch(function() -- line: 34
        end)
    end, { p1.Kit })

    if not v4 then
        return src.createFragment()
    end

    local function v6() -- line: 39
        -- upvalues: v4 (copy), v5 (copy), MarketplaceService (copy), Players (copy)
        if v5 then
            return nil
        end

        if v4.gamepassId ~= nil then
            MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, v4.gamepassId)
        elseif v4.devProductId ~= nil then
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, v4.devProductId)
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
            Name = v4.name,
            Price = v2,
            Description = v4.description,
            OnClick = v6,
            isOwned = v5
        },
        LayoutOrder = p1.LayoutOrder
    })
end

local v7 = src2.new(src)(v1)

local function v8(p4, p5) -- line: 70
    -- upvalues: AutoCanvasScrollingFrame (copy), src (copy), BattlePassUtils (copy), getBattlePassMetadata (copy), RobuxProductType (copy), GameUpdateButtons (copy), MarketplaceUtil (copy), v7 (copy)
    local useState, useEffect = p5.useState, p5.useEffect
    local _, v9 = useState(0)

    useEffect(function() -- line: 74
        -- upvalues: v9 (copy), BattlePassUtils (copy), getBattlePassMetadata (copy), RobuxProductType (copy), MarketplaceUtil (copy)
        local v10 = getBattlePassMetadata(BattlePassUtils.BATTLE_PASS_SEASON)
        local paidTrackProduct = v10.paidTrackProduct

        if paidTrackProduct ~= nil then
            paidTrackProduct = paidTrackProduct.productType
        end

        if paidTrackProduct == RobuxProductType.GamePass then
            MarketplaceUtil.getGamePassProductInfoAsync(v10.paidTrackProduct.productId):andThen(function(p6) -- line: 82
                -- upvalues: v9 (copy)
                if (if p6 == nil then p6 else p6.PriceInRobux) == nil then
                    return nil
                end

                v9(p6.PriceInRobux)
            end):catch(function() -- line: 92
            end)
        end
    end, {})

    local t1 = {
        ScrollingFrameProps = {
            Size = p4.Size,
            LayoutOrder = p4.LayoutOrder
        }
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        })
    }
    local v11 = #t2
    local v12 = p4.store.GameUpdates.newestKit ~= nil and src.createElement(v7, {
        LayoutOrder = 2,
        store = p4.store,
        Kit = p4.store.GameUpdates.newestKit
    })

    if v12 then
        t2[v11 + 1] = v12
    end

    local v13 = #t2
    local v14 = p4.store.GameUpdates.newestKit ~= nil and GameUpdateButtons.additionalLatestRelease ~= p4.store.GameUpdates.newestKit and src.createElement(v7, {
        LayoutOrder = 3,
        store = p4.store,
        Kit = GameUpdateButtons.additionalLatestRelease
    })

    if v14 then
        t2[v13 + 1] = v14
    end

    return src.createFragment({
        UpdateActionButtons = src.createElement(AutoCanvasScrollingFrame, t1, t2)
    })
end

return {
    GameUpdatePromoCardsList = src2.new(src)(v8)
}
