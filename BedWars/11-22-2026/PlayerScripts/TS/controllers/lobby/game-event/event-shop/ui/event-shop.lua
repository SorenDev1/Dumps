-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AutoCanvasScrollingFrame, ColorUtil, Empty = out.AudioCategory, out.AutoCanvasScrollingFrame, out.ColorUtil, out.Empty
local Padding, AudioManager, UILayers = out.Padding, out.AudioManager, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventShopItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item-meta").EventShopItemMeta
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EventShopItemTile = RuntimeLib.import(script, script.Parent, "event-shop-item-tile").EventShopItemTile

local function v1(p1, p2) -- line: 24
    -- upvalues: Flamework (copy), AudioCategory (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), EventCurrencyMeta (copy), EventMeta (copy), EventShopItemMeta (copy), EventUtil (copy), GameSound (copy), Theme (copy), EventShopItemTile (copy)
    local _ = p2.useState

    local function v2(p3) -- line: 26
        -- upvalues: p1 (copy), Flamework (copy), AudioCategory (copy), ColorUtil (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), ClientStore (copy), BedwarsAppIds (copy), EventCurrencyMeta (copy), EventMeta (copy), EventShopItemMeta (copy), EventUtil (copy), GameSound (copy), Theme (copy)
        local v3 = EventShopItemMeta[p3]
        local v4 = v3.currency or EventMeta[p1.EventType].currencies[1]
        local v5 = EventCurrencyMeta[v3.currency or EventMeta[p1.EventType].currencies[1]]

        AudioManager:playAudio(GameSound.UI_OPEN)

        local v6 = ClientStore:getState().Event.profileData.currencies[v4]

        if v6 ~= nil then
            v6 = v6.currAmount
        end

        if v6 == nil then
            v6 = 0
        end

        local v7 = v3.price <= v6

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Purchase " .. v3.name .. "?",
            Body = "Are you sure you want to purchase the <font transparency=\"0\" color=\"" .. ColorUtil.richTextColor(EventUtil.getItemColorRarity(v3.price)) .. "\"><b>[" .. v3.name .. "]</b></font> for <font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\"><b>" .. tostring(v3.price) .. " " .. v5.name .. "</b></font>?",
            PrimaryBtnProps = {
                Text = v7 and "Purchase" or "Can't Afford",
                BackgroundColor3 = if v7 then Theme.backgroundSuccess else Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "Cancel"
            },
            OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 50
                -- upvalues: p3 (copy), v7 (copy), p1 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                if not v7 then
                    return nil
                end

                if KnitClient.Controllers.EventShopContoller:purchaseItem(p3, p1.EventType) then
                    AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                        category = AudioCategory.UI
                    })
                else
                    AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                end
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 63
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {}
    local _ = #t4
    local items = p1.Shop.items

    local function v11(p5, p6) -- line: 74
        -- upvalues: EventShopItemMeta (copy)
        return EventShopItemMeta[p5].name > EventShopItemMeta[p6].name
    end

    table.sort(items, v11)

    local function v12(p7, p8) -- line: 78
        -- upvalues: EventShopItemMeta (copy)
        return EventShopItemMeta[p7].price > EventShopItemMeta[p8].price
    end

    table.sort(items, v12)

    local function v13(p9, p10) -- line: 82
        -- upvalues: EventShopItemMeta (copy)
        local shopDisplayOrder = EventShopItemMeta[p9].shopDisplayOrder

        if shopDisplayOrder == nil then
            shopDisplayOrder = 0
        end

        local shopDisplayOrder2 = EventShopItemMeta[p10].shopDisplayOrder

        if shopDisplayOrder2 == nil then
            shopDisplayOrder2 = 0
        end

        return shopDisplayOrder < shopDisplayOrder2
    end

    table.sort(items, v13)

    local function v14(p11, p12) -- line: 94
        -- upvalues: p1 (copy), v2 (copy), src (copy), EventShopItemMeta (copy), EventShopItemTile (copy)
        local EventShopItemsPurchased = p1.EventShopItemsPurchased
        local n1 = 0

        for i = 1, #EventShopItemsPurchased do
            local v16 = EventShopItemsPurchased[i]
            local _ = i - 1

            if v16.item == p11 then
                n1 += 1
            end
        end

        local v17 = EventShopItemMeta[p11]
        local maxPurchasesPerEvent = v17.maxPurchasesPerEvent

        if maxPurchasesPerEvent == nil then
            maxPurchasesPerEvent = 1
        end

        local v18 = maxPurchasesPerEvent <= n1

        if v17.maxPurchasesPerEvent == nil then
            local v19

            for v20, v21 in p1.AllTimeItemsPurchased do
                local _ = v20 - 1

                if v21.item == p11 == true then
                    v19 = v21
                    break
                end

                v19 = nil
            end

            if v19 then
                v18 = true
            end
        end

        return src.createElement(EventShopItemTile, {
            Item = p11,
            SoldOut = v18,
            MaxPurchases = maxPurchasesPerEvent,
            TimesPurchased = n1,
            PromptPurchase = v2,
            EventType = p1.EventType,
            LayoutOrder = p12
        })
    end

    local v22 = table.create(#items)

    for v23, v24 in items do
        v22[v23] = v14(v24, v23 - 1, items)
    end

    local t5 = {
        AdditionalSpace = 200,
        ScrollingFrameProps = {
            LayoutOrder = 2,
            Selectable = false,
            Size = UDim2.fromScale(1, 1)
        }
    }
    local t6 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 2,
                Horizontal = 2
            }
        }),
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            FillDirectionMaxCells = 4,
            SortOrder = "LayoutOrder",
            CellSize = UDim2.new(0, 136, 0, 162),
            CellPadding = UDim2.fromOffset(8, 8)
        })
    }
    local v25 = #t6

    for v26, v27 in v22 do
        t6[v25 + v26] = v27
    end

    t4.ShopList = src.createElement(AutoCanvasScrollingFrame, t5, t6)

    return src.createFragment({
        EventShop = src.createElement(Empty, t3, t4)
    })
end

return {
    EventShop = src2.new(src)(v1)
}
