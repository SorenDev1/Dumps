-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClanShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "shop", "clan-shop").ClanShop
local ClanUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-type").ClanUpgradeType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ClanProfilePageLayout = RuntimeLib.import(script, script.Parent.Parent, "clan-profile-page-layout").ClanProfilePageLayout
local PillCounter = RuntimeLib.import(script, script.Parent.Parent, "war-tab", "pill-counter").PillCounter
local ClanProfileShop = RuntimeLib.import(script, script.Parent, "clan-profile-shop").ClanProfileShop

local function v1(p1) -- line: 12
    -- upvalues: Empty (copy), src (copy), ClanShop (copy), ClanUpgradeType (copy), BedwarsImageId (copy), ClanProfilePageLayout (copy), PillCounter (copy), ClanProfileShop (copy)
    local t1 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        })
    }
    local v2 = #t1
    local t2 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 20)
    }
    local t3 = {}
    local v3 = #t3
    local t4 = {
        Size = UDim2.fromScale(0.65, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v4 = #t5
    local t6 = {
        Icon = ClanShop.ClanShopCurrencyMeta[ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN].icon
    }
    local clanContributionShop = p1.store.Clans.clanContributionShop

    if clanContributionShop ~= nil then
        clanContributionShop = clanContributionShop.clanContributionCoins
    end

    t6.Amount = if clanContributionShop == nil then 0 else clanContributionShop
    t6.Tooltip = ClanShop.ClanShopCurrencyMeta[ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN].name
    t6.FrameProps = {
        LayoutOrder = 1,
        Size = UDim2.new(0, 125, 1, 0)
    }
    t5[v4 + 1] = src.createElement(PillCounter, t6)

    local t7 = {
        Icon = BedwarsImageId.CLAN_CRYSTAL
    }
    local clanWarCoins = p1.Clan.clanWarCoins

    t7.Amount = if clanWarCoins == nil then 0 else clanWarCoins
    t7.Tooltip = ClanShop.ClanShopCurrencyMeta[ClanShop.ClanShopCurrency.CLAN_WAR_CRYSTAL].name
    t7.FrameProps = {
        LayoutOrder = 2,
        Size = UDim2.new(0, 125, 1, 0)
    }
    t5[v4 + 2] = src.createElement(PillCounter, t7)

    local t8 = {
        Icon = ClanShop.ClanShopCurrencyMeta[ClanShop.ClanShopCurrency.CLAN_COIN].icon
    }
    local myClan = p1.store.Clans.myClan

    if myClan ~= nil then
        myClan = myClan.coins
    end

    t8.Amount = if myClan == nil then 0 else myClan
    t8.Tooltip = ClanShop.ClanShopCurrencyMeta[ClanShop.ClanShopCurrency.CLAN_COIN].name
    t8.FrameProps = {
        LayoutOrder = 3,
        Size = UDim2.new(0, 125, 1, 0)
    }
    t5[v4 + 3] = src.createElement(PillCounter, t8)
    t3[v3 + 1] = src.createElement(Empty, t4, t5)
    t1.Header = src.createElement(Empty, t2, t3)

    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, -40)
    }
    local t10 = {}
    local v5 = #t10
    local t11 = {
        ClanShopTier = p1.Clan.upgrades[ClanUpgradeType.SHOP]
    }

    t10[v5 + 1] = src.createElement(ClanProfileShop, t11)
    t1[v2 + 1] = src.createElement(Empty, t9, t10)

    return src.createElement(ClanProfilePageLayout, {}, t1)
end

return {
    ClanProfileShopTab = src2.new(src)(v1)
}
