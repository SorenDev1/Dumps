-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local ClanKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "shop", "clan-kit-shop").ClanKitShop
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanProfileKitShopCard = RuntimeLib.import(script, script.Parent, "clan-profile-kit-shop-card").ClanProfileKitShopCard
local CountdownComponent = RuntimeLib.import(script, script.Parent, "countdown-component").CountdownComponent

local function v1(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), ClanMemberRank (copy), ClanUtil (copy), ClanKitShop (copy), BedwarsImageId (copy), Theme (copy), ClanProfileKitShopCard (copy), CountdownComponent (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4, v5 = useState(0)
    local t1 = {}

    for v6, v7 in p1 do
        t1[v6] = v7
    end

    t1.store = nil
    t1.Clan = nil

    local function v8(p3) -- line: 29
        -- upvalues: v2 (copy), v3 (copy), KnitClient (copy)
        if v2 then
            return nil
        end

        v3(true)
        KnitClient.Controllers.ClanController:kitShopPurchase(p3):andThen(function(p4) -- line: 35
            -- upvalues: v3 (copy)
            if p4 then
                v3(false)
            end
        end)
    end

    useEffect(function() -- line: 42
        -- upvalues: v5 (copy), ClanUtil (copy)
        v5((ClanUtil.resetTime:getNextWeeklyResetTime()))
    end, { p1.Clan.kitShop.id })

    local v10 = p1.Clan.level >= ClanKitShop.reqClanLevel

    local function v11() -- line: 47
        -- upvalues: ColorUtil (copy), src (copy), ClanKitShop (copy), BedwarsImageId (copy), Theme (copy)
        return src.createFragment({
            ShopLockedOverlay = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.4,
                ZIndex = 100,
                LayoutOrder = 3,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    Padding = UDim.new(0.1, 0)
                }),
                src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    ZIndex = 100,
                    Size = UDim2.fromScale(1, 0.15),
                    Image = BedwarsImageId.LOCK_SOLID
                }),
                src.createElement("TextLabel", {
                    AutomaticSize = "Y",
                    SizeConstraint = "RelativeXX",
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    ZIndex = 100,
                    Size = UDim2.fromScale(1, 0),
                    Text = "<b>Unlocked when <font color=\"" .. ColorUtil.richTextColor(Theme.mcYellow) .. "\">(Clan Lv." .. tostring(ClanKitShop.reqClanLevel) .. ")</font> reached</b>",
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 18
                    })
                })
            })
        })
    end

    local t5 = {}

    for v16, v17 in t1 do
        t5[v16] = v17
    end

    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0.04, 0)
        }),
        src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 40)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                Padding = UDim.new(0, 4)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Text = "<b>Unlock kits for your clan to use. Purchased kits last for 1 week.</b>",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            }),
            src.createElement(CountdownComponent, {
                PreText = "<font transparency=\"0.3\">New kits in: </font>",
                EndTime = v4,
                CountdownOptions = {
                    days = true,
                    hours = true,
                    seperator = " : "
                }
            })
        })
    }
    local v18 = #t6
    local t7 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.82)
    }
    local t8 = {}
    local v19 = #t8
    local v20 = not v10 and src.createElement(v11)

    if v20 then
        t8[v19 + 1] = v20
    end

    local _ = #t8
    local kits = p1.Clan.kitShop.kits

    local function v21(p5, p6) -- line: 156
        -- upvalues: p1 (copy), v2 (copy), v8 (copy), v10 (copy), DeviceUtil (copy), src (copy), ClanMemberRank (copy), ClanUtil (copy), ClanKitShop (copy), ClanProfileKitShopCard (copy)
        local _math = math
        local n1 = 0

        for _ in p1.Clan.members do
            n1 += 1
        end

        local v22 = ClanKitShop.getKitShopKitPrice(n1)
        local v23 = _math.ceil(v22)
        local v24 = p1.Clan.kitShop.unlocks[p5] ~= nil
        local v25 = p1.Clan.coins < v23
        local v26 = p6 + 1 > p1.Clan.kitShop.stock
        local v27 = if p1.store.Clans.myClanMember then not DeviceUtil.isHoarceKat() and ClanUtil.hasClanRank(p1.store.Clans.myClanMember, ClanMemberRank.ADMIN) else false

        return src.createElement(ClanProfileKitShopCard, {
            Kit = p5,
            Price = v23,
            Purchased = v24,
            CantBuy = not v10 or v25,
            Disabled = not v10 or not v27,
            OnPurchase = v8,
            Locked = v26,
            Loading = v2,
            Index = p6 + 1
        })
    end

    local v29 = table.create(#kits)

    for v30, v31 in kits do
        v29[v30] = v21(v31, v30 - 1, kits)
    end

    local t10 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 1)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v32 = #t11

    for v33, v34 in v29 do
        t11[v32 + v33] = v34
    end

    t8.KitShopCards = src.createElement(Empty, t10, t11)
    t6[v18 + 1] = src.createElement(Empty, t7, t8)

    return src.createFragment({
        ClanProfileKitShop = src.createElement(Empty, t5, t6)
    })
end

return {
    ClanProfileKitShop = src2.new(src)(v1)
}
