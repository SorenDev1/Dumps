-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, Empty, Padding, ScaleComponent = out.DarkBackground, out.Empty, out.Padding, out.ScaleComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local AfkShopUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-utils").AfkShopUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AfkShopAppNavbar = RuntimeLib.import(script, script.Parent, "afk-navbar", "afk-shop-app-navbar").AfkShopAppNavbar
local AfkShopComponent = RuntimeLib.import(script, script.Parent, "afk-shop-component", "afk-shop-component").AfkShopComponent

local function v1(p1, p2) -- line: 15
    -- upvalues: DarkBackground (copy), Empty (copy), Padding (copy), ScaleComponent (copy), src (copy), AfkShopUtils (copy), Theme (copy), AfkShopAppNavbar (copy), AfkShopComponent (copy)
    local shop, shop2 = p2.useState("shop")
    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 0.05,
        Selectable = false,
        AutoButtonColor = false,
        Active = true,
        Modal = true,
        Size = UDim2.fromOffset(690, 480),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Theme.backgroundSecondary,
        ScaleType = Enum.ScaleType.Crop
    }
    local t4 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(1035, 720),
            ScreenPadding = Vector2.new(80, 80)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        }),
        src.createElement(AfkShopAppNavbar, {
            AfkDataProfile = p1.afkDataProfile,
            Page = shop,
            SetPage = shop2
        })
    }
    local _ = #t4
    local t5 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.9)
    }
    local t6 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 8,
                Horizontal = 14
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.02, 0)
        }),
        PageDescription = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextTransparency = 0.3,
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.04),
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Text = "Gain " .. AfkShopUtils.currencyName .. " from the AFK Area!",
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    }
    local v2 = #t6
    local t7 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.94)
    }
    local t8 = {}
    local v3 = #t8
    local v4 = string.lower(shop) == "shop" and src.createElement(AfkShopComponent, {
        ShopItems = AfkShopUtils.shop.items,
        AfkShopItemsPurchased = p1.afkDataProfile.afkCurrency.itemsPurchased
    })

    if v4 then
        t8[v3 + 1] = v4
    end

    t6[v2 + 1] = src.createElement(Empty, t7, t8)
    t4.Content = src.createElement(Empty, t5, t6)
    t2.AfkShopApp = src.createElement("ImageButton", t3, t4)

    return src.createFragment({
        AfkShop = src.createElement("ScreenGui", t1, t2)
    })
end

local v5 = src2.new(src)(v1)

return {
    AfkShopApp = src3.connect(function(p3, p4) -- line: 113
        local t9 = {}

        for v6, v7 in p4 do
            t9[v6] = v7
        end

        t9.afkDataProfile = p3.Afk.profileData

        return t9
    end)(v5)
}
