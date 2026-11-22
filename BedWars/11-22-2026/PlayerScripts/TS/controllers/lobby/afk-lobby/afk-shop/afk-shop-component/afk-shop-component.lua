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
local AfkShopItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-item-meta").AfkShopItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AfkShopItemTile = RuntimeLib.import(script, script.Parent, "afk-shop-item-tile").AfkShopItemTile
local getItemColorRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-utils").getItemColorRarity

local function v1(p1, p2) -- line: 22
    -- upvalues: Flamework (copy), AudioCategory (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), AfkShopItemMeta (copy), GameSound (copy), Theme (copy), AfkShopItemTile (copy), getItemColorRarity (copy)
    local _ = p2.useState

    local function v2(p3) -- line: 24
        -- upvalues: Flamework (copy), AudioCategory (copy), ColorUtil (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), ClientStore (copy), BedwarsAppIds (copy), AfkShopItemMeta (copy), GameSound (copy), Theme (copy), getItemColorRarity (copy)
        local v3 = AfkShopItemMeta[p3]

        AudioManager:playAudio(GameSound.UI_OPEN)

        local v4 = ClientStore:getState().Afk.profileData.afkCurrency.currAmount >= v3.price

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Purchase " .. v3.name .. "?",
            Body = "Are you sure you want to purchase the <font transparency=\"0\" color=\"" .. ColorUtil.richTextColor(getItemColorRarity(v3.price)) .. "\"><b>[" .. v3.name .. "]</b></font> for <font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\"><b>" .. tostring(v3.price) .. " Afk Coins</b></font>?",
            PrimaryBtnProps = {
                Text = v4 and "Purchase" or "Can't Afford",
                BackgroundColor3 = if v4 then Theme.backgroundSuccess else Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "Cancel"
            },
            OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 38
                -- upvalues: p3 (copy), v4 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                if not v4 then
                    return nil
                end

                if KnitClient.Controllers.AfkShopController:purchaseItem(p3) then
                    AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                        category = AudioCategory.UI
                    })
                else
                    AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                end
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 51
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
    local ShopItems = p1.ShopItems

    local function v8(p5, p6) -- line: 62
        -- upvalues: p1 (copy), v2 (copy), src (copy), AfkShopItemMeta (copy), AfkShopItemTile (copy)
        local AfkShopItemsPurchased = p1.AfkShopItemsPurchased
        local n1 = 0

        for i = 1, #AfkShopItemsPurchased do
            local v10 = AfkShopItemsPurchased[i]
            local _ = i - 1

            if v10.item == p5 then
                n1 += 1
            end
        end

        local maxPurchases = AfkShopItemMeta[p5].maxPurchases

        if maxPurchases == nil then
            maxPurchases = 1
        end

        local v11 = maxPurchases <= n1

        return src.createElement(AfkShopItemTile, {
            Item = p5,
            SoldOut = v11,
            MaxPurchases = maxPurchases,
            TimesPurchased = n1,
            PromptPurchase = v2,
            LayoutOrder = p6
        })
    end

    local v12 = table.create(#ShopItems)

    for v13, v14 in ShopItems do
        v12[v13] = v8(v14, v13 - 1, ShopItems)
    end

    local t5 = {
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
    local v15 = #t6

    for v16, v17 in v12 do
        t6[v15 + v16] = v17
    end

    t4.ShopList = src.createElement(AutoCanvasScrollingFrame, t5, t6)

    return src.createFragment({
        EventShop = src.createElement(Empty, t3, t4)
    })
end

return {
    AfkShopComponent = src2.new(src)(v1)
}
