-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AutoCanvasScrollingFrame, ColorUtil, Countdown = out.AudioCategory, out.AutoCanvasScrollingFrame, out.ColorUtil, out.Countdown
local DeviceUtil, Empty, Padding, AudioManager = out.DeviceUtil, out.Empty, out.Padding, out.AudioManager
local UILayers = out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ShopItemTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "shop-item-tile").ShopItemTile
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local getClanHqBackgroundMusicMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-background-music-meta").getClanHqBackgroundMusicMeta
local ClanShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "shop", "clan-shop").ClanShop
local ClanShopItemsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "shop", "clan-shop-item-meta").ClanShopItemsMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-meta")
local ClanUpgradeMeta, ClanUpgradeTypeMeta = v2.ClanUpgradeMeta, v2.ClanUpgradeTypeMeta
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BackgroundMusicPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "background-music-priority").BackgroundMusicPriority
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v3(p1, p2) -- line: 35
    -- upvalues: Flamework (copy), AudioCategory (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), v1 (copy), Maid (copy), src (copy), ShopItemTile (copy), ClientStore (copy), BedwarsAppIds (copy), ClanUtil (copy), getClanHqBackgroundMusicMeta (copy), ClanShop (copy), ClanShopItemsMeta (copy), ClanUpgradeMeta (copy), ClanUpgradeTypeMeta (copy), EventUtil (copy), BedwarsImageId (copy), BackgroundMusicPriority (copy), GameSound (copy), Theme (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v4, v5 = useState(nil)
    local v6 = useMemo(function() -- line: 40
        -- upvalues: Maid (copy)
        return Maid.new()
    end, {})

    useEffect(function() -- line: 43
        -- upvalues: DeviceUtil (copy), KnitClient (copy), ClientStore (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        if ClientStore:getState().Clans.clanContributionShop == nil then
            KnitClient.Controllers.ClanShopController:requestClanShopData()
        end
    end, {})
    useEffect(function() -- line: 51
        -- upvalues: v6 (copy)
        return function() -- line: 52
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, {})

    local v7 = v4 ~= nil

    local function v8(p3) -- line: 57
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.ClanShopController:purchaseItem(p3)
    end

    local function v9(p4) -- line: 60
        -- upvalues: ColorUtil (copy), src (copy), ClanUpgradeTypeMeta (copy), BedwarsImageId (copy), Theme (copy)
        return src.createFragment({
            ShopItemLockedOverlay = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.2,
                ZIndex = 10,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.15, 0),
                    PaddingBottom = UDim.new(0.15, 0),
                    PaddingLeft = UDim.new(0.05, 0),
                    PaddingRight = UDim.new(0.05, 0)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    Padding = UDim.new(0.1, 0)
                }),
                LockedIcon = src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    ZIndex = 10,
                    Size = UDim2.fromScale(1, 0.3),
                    Image = BedwarsImageId.LOCK_SOLID
                }),
                LockedMessage = src.createElement("TextLabel", {
                    AutomaticSize = "Y",
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    ZIndex = 10,
                    Size = UDim2.fromScale(1, 0),
                    Text = "<b>Unlocked with <font color=\"" .. ColorUtil.richTextColor(Theme.mcYellow) .. "\">(" .. ClanUpgradeTypeMeta[p4.ItemClanUpgrade.type].name .. " Lv." .. tostring(p4.ItemClanUpgrade.level) .. ")</font> upgrade</b>",
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                })
            })
        })
    end

    local t5 = {
        Size = UDim2.new(1, 0, 1, 0)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v11, v12 in FrameProps do
            t5[v11] = v12
        end
    end

    local t6 = {}
    local _ = #t6
    local t7 = {
        ScrollingFrameProps = {
            LayoutOrder = 2,
            Selectable = false,
            Size = UDim2.fromScale(1, 1)
        }
    }
    local t10 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 2,
                Horizontal = 2
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        }),
        src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 18)
        }, {
            src.createElement("TextLabel", {
                Text = "Clan Contribution Shop",
                TextXAlignment = "Left",
                TextScaled = true,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            CountdownContainer = src.createElement(Empty, {
                AutomaticSize = "X",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(0.95, 0.5),
                Size = UDim2.fromScale(0.5, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center",
                    HorizontalAlignment = "Right",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 6)
                }),
                src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.75),
                    Image = BedwarsImageId.HUD_TIMER_ICON
                }),
                src.createElement(Countdown, {
                    PostText = "<font transparency=\"0.3\" size=\"12\">  Shop Refresh</font>",
                    EndTime = ClanUtil.resetTime:getNextWeeklyResetTime(),
                    CountdownConfig = {
                        days = true,
                        hours = true,
                        seperator = ":"
                    },
                    TextLabel = {
                        AutomaticSize = "X",
                        TextScaled = false,
                        TextSize = 14,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0, 1),
                        TextXAlignment = Enum.TextXAlignment.Right
                    }
                })
            })
        })
    }
    local v15 = #t10
    local v16 = v1.entries(ClanShopItemsMeta)

    local function v17(p5, p6) -- line: 199
        return p5[2].unlockedFromTier < p6[2].unlockedFromTier
    end

    table.sort(v16, v17)

    local function v18(p7) -- line: 203
        -- upvalues: ClanShop (copy)
        local _ = p7[1]

        return p7[2].currency == ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN
    end

    local t11 = {}
    local n1 = 0

    for v19, v20 in v16 do
        local _ = v19 - 1
        local _ = v20[1]

        if v20[2].currency == ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN == true then
            n1 += 1
            t11[n1] = v20
        end
    end

    local function v21(p8) -- line: 218
        -- upvalues: p1 (copy), v9 (copy), Flamework (copy), AudioCategory (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), ShopItemTile (copy), BedwarsAppIds (copy), ClanShop (copy), ClanUpgradeMeta (copy), EventUtil (copy), GameSound (copy), Theme (copy)
        local v22 = p8[1]
        local v23 = p8[2]
        local v24 = ClanUpgradeMeta[v23.unlockedFromTier]
        local ClanUpgrades = p1.ClanUpgrades

        if ClanUpgrades ~= nil then
            ClanUpgrades = ClanUpgrades[v24.type]
        end

        local v25 = if ClanUpgrades then ClanUpgradeMeta[ClanUpgrades] else nil

        if v25 ~= nil then
            v25 = v25.level
        end

        if v25 == nil then
            v25 = 0
        end

        local v26 = v24.level <= v25
        local ClanContributionCoins = p1.ClanContributionCoins

        if ClanContributionCoins == nil then
            ClanContributionCoins = 0
        end

        local v27 = v23.price <= ClanContributionCoins
        local ClanContributionPurchaseHistory = p1.ClanContributionPurchaseHistory

        if ClanContributionPurchaseHistory ~= nil then
            local t12 = {}
            local n2 = 0

            for v28, v29 in ClanContributionPurchaseHistory do
                local _ = v28 - 1

                if v29.itemType == v22 == true then
                    n2 += 1
                    t12[n2] = v29
                end
            end

            ClanContributionPurchaseHistory = #t12
        end

        local maxPurchasesPerCycle = v23.maxPurchasesPerCycle

        if maxPurchasesPerCycle == nil then
            maxPurchasesPerCycle = 1
        end

        local t13 = {}
        local v30 = #t13
        local v31 = not v26 and src.createElement(v9, {
            ItemClanUpgrade = v24
        })

        if v31 then
            t13[v30 + 1] = v31
        end

        t13[#t13 + 1] = src.createElement(ShopItemTile, {
            Item = {
                id = v22,
                Name = v23.name,
                Image = v23.image
            },
            Currency = {
                Icon = ClanShop.ClanShopCurrencyMeta[v23.currency].icon,
                Name = ClanShop.ClanShopCurrencyMeta[v23.currency].name,
                Price = v23.price
            },
            CanAfford = v27,
            MaxPurchases = maxPurchasesPerCycle,
            TimesPurchased = ClanContributionPurchaseHistory,
            OnClick = function() -- OnClick | line: 291
                -- upvalues: v22 (copy), v23 (copy), ClanContributionPurchaseHistory (ref), maxPurchasesPerCycle (ref), v26 (copy), v27 (copy), Flamework (copy), AudioCategory (copy), ColorUtil (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), ClanShop (copy), EventUtil (copy), GameSound (copy), Theme (copy)
                local v33 = ClanContributionPurchaseHistory

                if ClanContributionPurchaseHistory == nil then
                    v33 = 0
                end

                if maxPurchasesPerCycle <= v33 or not v26 or not v27 then
                    return nil
                end

                AudioManager:playAudio(GameSound.UI_OPEN)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
                    Title = "Purchase " .. v23.name .. "?",
                    Body = "Are you sure you want to purchase the <font transparency=\"0\" color=\"" .. ColorUtil.richTextColor(EventUtil.getItemColorRarity(v23.price)) .. "\"><b>[" .. v23.name .. "]</b></font> for <font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\"><b>" .. tostring(v23.price) .. " " .. ClanShop.ClanShopCurrencyMeta[v23.currency].name .. "</b></font>?",
                    PrimaryBtnProps = {
                        Text = v27 and "Purchase" or "Can't Afford",
                        BackgroundColor3 = if v27 then Theme.backgroundSuccess else Theme.backgroundError
                    },
                    SecondaryBtnProps = {
                        Text = "Cancel"
                    },
                    OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 317
                        -- upvalues: v22 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                        KnitClient.Controllers.ClanShopController:purchaseItem(v22):andThen(function(p10) -- line: 319
                            -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
                            if p10.success then
                                AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                                    category = AudioCategory.UI
                                })
                            else
                                AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                            end
                        end)
                    end,
                    OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 330
                        -- upvalues: Flamework (copy), UILayers (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
                    end
                })
            end,
            RarityColor = v23.rarityColor
        })

        return src.createFragment({
            ShopItemTileWrapper = src.createElement(Empty, {}, t13)
        })
    end

    local t17 = {}
    local n3 = 0

    for v37, v38 in t11 do
        local v39 = v21(v38, v37 - 1, t11)

        if v39 ~= nil then
            n3 += 1
            t17[n3] = v39
        end
    end

    local t18 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0)
    }
    local t19 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            FillDirectionMaxCells = 4,
            SortOrder = "LayoutOrder",
            CellSize = UDim2.new(0, 136, 0, 162),
            CellPadding = UDim2.fromOffset(8, 8)
        })
    }
    local v40 = #t19

    for v41, v42 in t17 do
        t19[v40 + v41] = v42
    end

    t10[v15 + 1] = src.createElement(Empty, t18, t19)
    t10[v15 + 2] = src.createElement("TextLabel", {
        Text = "Crystal Shop",
        TextXAlignment = "Left",
        TextScaled = true,
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, 18),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    local v43 = v1.entries(ClanShopItemsMeta)

    local function v44(p11, p12) -- line: 383
        return p11[2].unlockedFromTier < p12[2].unlockedFromTier
    end

    table.sort(v43, v44)

    local function v45(p13) -- line: 387
        -- upvalues: ClanShop (copy)
        local _ = p13[1]

        return p13[2].currency == ClanShop.ClanShopCurrency.CLAN_WAR_CRYSTAL
    end

    local t20 = {}
    local n4 = 0

    for v46, v47 in v43 do
        local _ = v46 - 1
        local _ = v47[1]

        if v47[2].currency == ClanShop.ClanShopCurrency.CLAN_WAR_CRYSTAL == true then
            n4 += 1
            t20[n4] = v47
        end
    end

    local function v48(p14) -- line: 402
        -- upvalues: p1 (copy), v4 (copy), v5 (copy), v6 (copy), v9 (copy), v7 (copy), Flamework (copy), AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), ShopItemTile (copy), BedwarsAppIds (copy), getClanHqBackgroundMusicMeta (copy), ClanShop (copy), ClanUpgradeMeta (copy), EventUtil (copy), BedwarsImageId (copy), BackgroundMusicPriority (copy), GameSound (copy), Theme (copy)
        local v49 = p14[1]
        local v50 = p14[2]
        local v51 = ClanUpgradeMeta[v50.unlockedFromTier]
        local ClanUpgrades = p1.ClanUpgrades

        if ClanUpgrades ~= nil then
            ClanUpgrades = ClanUpgrades[v51.type]
        end

        local v52 = if ClanUpgrades then ClanUpgradeMeta[ClanUpgrades] else nil

        if v52 ~= nil then
            v52 = v52.level
        end

        if v52 == nil then
            v52 = 0
        end

        local v53 = v51.level <= v52
        local Crystals = p1.Crystals

        if Crystals == nil then
            Crystals = 0
        end

        local v54 = v50.price <= Crystals
        local items = v50.items

        local function v55(p15) -- line: 430
            return p15.clanHqSkybox ~= nil
        end

        local v56

        for v57, v58 in items do
            local _ = v57 - 1

            if v58.clanHqSkybox ~= nil == true then
                v56 = v58
                break
            end

            v56 = nil
        end

        local items2 = v50.items

        local function v59(p16) -- line: 444
            return p16.clanHqBackgroundMusic ~= nil
        end

        local v60

        for v61, v62 in items2 do
            local _ = v61 - 1

            if v62.clanHqBackgroundMusic ~= nil == true then
                v60 = v62
                break
            end

            v60 = nil
        end

        local n5 = 0
        local v63 = if v56 == nil then v56 else v56.clanHqSkybox
        local n6 = 0

        if v63 then
            local OwnedClanHqSkyboxes = p1.OwnedClanHqSkyboxes

            if OwnedClanHqSkyboxes ~= nil then
                local clanHqSkybox = v56.clanHqSkybox

                OwnedClanHqSkyboxes = table.find(OwnedClanHqSkyboxes, clanHqSkybox) ~= nil
            end

            if OwnedClanHqSkyboxes then
                n5 = 1
                n6 = 1
            end
        elseif if v60 == nil then v60 else v60.clanHqBackgroundMusic then
            local OwnedClanHqMusic = p1.OwnedClanHqMusic

            if OwnedClanHqMusic ~= nil then
                local clanHqBackgroundMusic = v60.clanHqBackgroundMusic

                OwnedClanHqMusic = table.find(OwnedClanHqMusic, clanHqBackgroundMusic) ~= nil
            end

            if OwnedClanHqMusic then
                n5 = 1
                n6 = 1
            end
        end

        local maxPurchasesPerCycle = v50.maxPurchasesPerCycle

        if maxPurchasesPerCycle == nil then
            maxPurchasesPerCycle = 1
        end

        local t21 = {}
        local v64 = #t21
        local v65 = not v53 and src.createElement(v9, {
            ItemClanUpgrade = v51
        })

        if v65 then
            t21[v64 + 1] = v65
        end

        local v66 = #t21

        t21[v66 + 1] = src.createElement(ShopItemTile, {
            Item = {
                id = v49,
                Name = v50.name,
                Image = v50.image
            },
            Currency = {
                Icon = ClanShop.ClanShopCurrencyMeta[v50.currency].icon,
                Name = ClanShop.ClanShopCurrencyMeta[v50.currency].name,
                Price = v50.price
            },
            CanAfford = v54,
            MaxPurchases = maxPurchasesPerCycle,
            TimesPurchased = n6,
            OnClick = function() -- OnClick | line: 515
                -- upvalues: v49 (copy), v50 (copy), n5 (ref), maxPurchasesPerCycle (ref), v53 (copy), v54 (copy), Flamework (copy), AudioCategory (copy), ColorUtil (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), ClanShop (copy), EventUtil (copy), GameSound (copy), Theme (copy)
                local v68 = n5

                if v68 == nil then
                    v68 = 0
                end

                if maxPurchasesPerCycle <= v68 or not v53 or not v54 then
                    return nil
                end

                AudioManager:playAudio(GameSound.UI_OPEN)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
                    Title = "Purchase " .. v50.name .. "?",
                    Body = "Are you sure you want to purchase the <font transparency=\"0\" color=\"" .. ColorUtil.richTextColor(EventUtil.getItemColorRarity(v50.price)) .. "\"><b>[" .. v50.name .. "]</b></font> for <font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\"><b>" .. tostring(v50.price) .. " " .. ClanShop.ClanShopCurrencyMeta[v50.currency].name .. "</b></font>?",
                    PrimaryBtnProps = {
                        Text = v54 and "Purchase" or "Can't Afford",
                        BackgroundColor3 = if v54 then Theme.backgroundSuccess else Theme.backgroundError
                    },
                    SecondaryBtnProps = {
                        Text = "Cancel"
                    },
                    OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 541
                        -- upvalues: v49 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                        KnitClient.Controllers.ClanShopController:purchaseItem(v49):andThen(function(p18) -- line: 543
                            -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
                            if p18.success then
                                AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                                    category = AudioCategory.UI
                                })
                            else
                                AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                            end
                        end)
                    end,
                    OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 554
                        -- upvalues: Flamework (copy), UILayers (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
                    end
                })
            end,
            RarityColor = v50.rarityColor
        })

        if v60 then
            local createElement = src.createElement
            local t25 = {
                Size = UDim2.fromScale(0.65, 0.5),
                Position = UDim2.fromScale(0.5, 0.325),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }
            local createElement2 = src.createElement
            local t26 = {
                Size = UDim2.fromScale(1, 0.2),
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                BackgroundColor3 = Theme.backgroundSecondary,
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ImageTransparency = 1,
                ScaleType = Enum.ScaleType.Fit
            }
            local MouseButton1Click = src.Event.MouseButton1Click
            local v72 = v60

            t26[MouseButton1Click] = function() -- line: 575
                -- upvalues: v72 (copy), v5 (copy), v6 (copy), v7 (copy), DeviceUtil (copy), KnitClient (copy), getClanHqBackgroundMusicMeta (copy), BackgroundMusicPriority (copy)
                if v7 then
                    v5(nil)
                    v6:DoCleaning()
                else
                    local v73 = if DeviceUtil.isHoarceKat() then nil else KnitClient.Controllers.BackgroundMusicController:getActiveTrack()

                    if v73 ~= nil then
                        v73 = v73.Asset
                    end

                    v6:GiveTask(function() -- line: 586
                        -- upvalues: v73 (ref), DeviceUtil (copy), KnitClient (copy), BackgroundMusicPriority (copy)
                        if v73 ~= "" and v73 then
                            if not DeviceUtil.isHoarceKat() then
                                KnitClient.Controllers.BackgroundMusicController:startMusic(v73, BackgroundMusicPriority.MENU)
                            end

                            return
                        end

                        return nil
                    end)

                    if v72.clanHqBackgroundMusic then
                        v5(v72.clanHqBackgroundMusic)

                        if not DeviceUtil.isHoarceKat() then
                            KnitClient.Controllers.BackgroundMusicController:startMusic(getClanHqBackgroundMusicMeta(v72.clanHqBackgroundMusic).soundId, BackgroundMusicPriority.MENU)
                        end
                    end
                end
            end

            v60 = createElement(Empty, t25, {
                createElement2("ImageButton", t26, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    }),
                    src.createElement("UIPadding", {
                        PaddingRight = UDim.new(0.05, 0),
                        PaddingLeft = UDim.new(0.05, 0)
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    }),
                    src.createElement("UIPadding", {
                        PaddingRight = UDim.new(0.05, 0),
                        PaddingLeft = UDim.new(0.05, 0)
                    }),
                    src.createElement("TextLabel", {
                        Text = "PREVIEW",
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        LayoutOrder = 3,
                        Size = UDim2.fromScale(0.5, 1),
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.fromScale(0.75, 0.5),
                        TextXAlignment = Enum.TextXAlignment.Right,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(0.15, 1),
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.fromScale(1, 0.5),
                        Image = if v7 and v60.clanHqBackgroundMusic == v4 then BedwarsImageId.PAUSE_SOLID else BedwarsImageId.TRIANGLE_ARROW_RIGHT
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        })
                    })
                })
            })
        end

        if v60 then
            t21[v66 + 2] = v60
        end

        return src.createFragment({
            ShopItemTileWrapper = src.createElement(Empty, {}, t21)
        })
    end

    local t28 = {}
    local n7 = 0

    for v79, v80 in t20 do
        local v81 = v48(v80, v79 - 1, t20)

        if v81 ~= nil then
            n7 += 1
            t28[n7] = v81
        end
    end

    local t29 = {
        AutomaticSize = "Y",
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0)
    }
    local t30 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            FillDirectionMaxCells = 4,
            SortOrder = "LayoutOrder",
            CellSize = UDim2.new(0, 136, 0, 162),
            CellPadding = UDim2.fromOffset(8, 8)
        })
    }
    local v82 = #t30

    for v83, v84 in t28 do
        t30[v82 + v83] = v84
    end

    t10[v15 + 3] = src.createElement(Empty, t29, t30)
    t10[v15 + 4] = src.createElement("TextLabel", {
        Text = "Clan Coin Shop",
        TextXAlignment = "Left",
        TextScaled = true,
        BackgroundTransparency = 1,
        LayoutOrder = 5,
        Size = UDim2.new(1, 0, 0, 18),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    local v85 = v1.entries(ClanShopItemsMeta)

    local function v86(p19, p20) -- line: 693
        return p19[2].unlockedFromTier < p20[2].unlockedFromTier
    end

    table.sort(v85, v86)

    local function v87(p21) -- line: 697
        -- upvalues: p1 (copy), ClanShop (copy)
        local _ = p21[1]
        local v88 = p21[2]
        local v89 = v88.currency == ClanShop.ClanShopCurrency.CLAN_COIN

        if v89 then
            local v90 = false

            for v91, v92 in v88.items do
                local _ = v91 - 1
                local v93 = v92.clanBorder ~= nil

                if v93 then
                    local OwnedClanBorders = p1.OwnedClanBorders
                    local clanBorder = v92.clanBorder

                    v93 = table.find(OwnedClanBorders, clanBorder) ~= nil
                end

                if v93 then
                    v90 = true
                    break
                end
            end

            v89 = not v90
        end

        return v89
    end

    local t31 = {}
    local n8 = 0

    for v94, v95 in v85 do
        if v87(v95, v94 - 1, v85) == true then
            n8 += 1
            t31[n8] = v95
        end
    end

    local function v96(p22) -- line: 735
        -- upvalues: p1 (copy), v9 (copy), Flamework (copy), AudioCategory (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), ShopItemTile (copy), BedwarsAppIds (copy), ClanShop (copy), ClanUpgradeMeta (copy), EventUtil (copy), GameSound (copy), Theme (copy)
        local v97 = p22[1]
        local v98 = p22[2]
        local v99 = ClanUpgradeMeta[v98.unlockedFromTier]
        local ClanUpgrades = p1.ClanUpgrades

        if ClanUpgrades ~= nil then
            ClanUpgrades = ClanUpgrades[v99.type]
        end

        local v100 = if ClanUpgrades then ClanUpgradeMeta[ClanUpgrades] else nil

        if v100 ~= nil then
            v100 = v100.level
        end

        if v100 == nil then
            v100 = 0
        end

        local v101 = v99.level <= v100
        local ClanCoins = p1.ClanCoins

        if ClanCoins == nil then
            ClanCoins = 0
        end

        local v102 = v98.price <= ClanCoins
        local t32 = {}
        local v103 = #t32
        local v104 = not v101 and src.createElement(v9, {
            ItemClanUpgrade = v99
        })

        if v104 then
            t32[v103 + 1] = v104
        end

        t32[#t32 + 1] = src.createElement(ShopItemTile, {
            MaxPurchases = 1,
            Item = {
                id = v97,
                Name = v98.name,
                Image = v98.image
            },
            Currency = {
                Icon = ClanShop.ClanShopCurrencyMeta[v98.currency].icon,
                Name = ClanShop.ClanShopCurrencyMeta[v98.currency].name,
                Price = v98.price
            },
            CanAfford = v102,
            OnClick = function() -- OnClick | line: 784
                -- upvalues: v97 (copy), v98 (copy), v101 (copy), v102 (copy), Flamework (copy), AudioCategory (copy), ColorUtil (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), ClanShop (copy), EventUtil (copy), GameSound (copy), Theme (copy)
                if not v101 or not v102 then
                    return nil
                end

                AudioManager:playAudio(GameSound.UI_OPEN)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
                    Title = "Purchase " .. v98.name .. "?",
                    Body = "Are you sure you want to purchase the <font transparency=\"0\" color=\"" .. ColorUtil.richTextColor(EventUtil.getItemColorRarity(v98.price)) .. "\"><b>[" .. v98.name .. "]</b></font> for <font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\"><b>" .. tostring(v98.price) .. " " .. ClanShop.ClanShopCurrencyMeta[v98.currency].name .. "</b></font>?",
                    PrimaryBtnProps = {
                        Text = v102 and "Purchase" or "Can't Afford",
                        BackgroundColor3 = if v102 then Theme.backgroundSuccess else Theme.backgroundError
                    },
                    SecondaryBtnProps = {
                        Text = "Cancel"
                    },
                    OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 802
                        -- upvalues: v97 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                        KnitClient.Controllers.ClanShopController:purchaseItem(v97):andThen(function(p24) -- line: 804
                            -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
                            if p24.success then
                                AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                                    category = AudioCategory.UI
                                })
                            else
                                AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                            end
                        end)
                    end,
                    OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 815
                        -- upvalues: Flamework (copy), UILayers (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
                    end
                })
            end,
            RarityColor = v98.rarityColor
        })

        return src.createFragment({
            ShopItemTileWrapper = src.createElement(Empty, {}, t32)
        })
    end

    local t36 = {}
    local n9 = 0

    for v109, v110 in t31 do
        local v111 = v96(v110, v109 - 1, t31)

        if v111 ~= nil then
            n9 += 1
            t36[n9] = v111
        end
    end

    local t37 = {
        AutomaticSize = "Y",
        LayoutOrder = 6,
        Size = UDim2.fromScale(1, 0)
    }
    local t38 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            FillDirectionMaxCells = 4,
            SortOrder = "LayoutOrder",
            CellSize = UDim2.new(0, 136, 0, 162),
            CellPadding = UDim2.fromOffset(8, 8)
        })
    }
    local v112 = #t38

    for v113, v114 in t36 do
        t38[v112 + v113] = v114
    end

    t10[v15 + 5] = src.createElement(Empty, t37, t38)
    t6.ShopList = src.createElement(AutoCanvasScrollingFrame, t7, t10)

    return src.createFragment({
        ClanProfileShop = src.createElement(Empty, t5, t6)
    })
end

local v115 = src2.new(src)(v3)

return {
    ClanProfileShop = src3.connect(function(p25, p26) -- line: 863
        local t39 = {}

        for v116, v117 in p26 do
            t39[v116] = v117
        end

        local clanContributionShop = p25.Clans.clanContributionShop

        t39.ClanContributionCoins = if clanContributionShop ~= nil then clanContributionShop.clanContributionCoins else clanContributionShop

        local clanContributionShop2 = p25.Clans.clanContributionShop

        t39.ClanContributionPurchaseHistory = if clanContributionShop2 ~= nil then clanContributionShop2.weekPurchaseHistory else clanContributionShop2

        local myClan = p25.Clans.myClan

        t39.Crystals = if myClan ~= nil then myClan.clanWarCoins else myClan

        local myClan2 = p25.Clans.myClan

        if myClan2 ~= nil then
            myClan2 = myClan2.clanHq

            if myClan2 ~= nil then
                myClan2 = myClan2.allSkyboxes
            end
        end

        t39.OwnedClanHqSkyboxes = myClan2

        local myClan3 = p25.Clans.myClan

        if myClan3 ~= nil then
            myClan3 = myClan3.clanHq

            if myClan3 ~= nil then
                myClan3 = myClan3.allLobbyMusic
            end
        end

        t39.OwnedClanHqMusic = myClan3

        local myClan4 = p25.Clans.myClan

        if myClan4 ~= nil then
            myClan4 = myClan4.borders
        end

        t39.OwnedClanBorders = if myClan4 == nil then {} else myClan4

        local myClan5 = p25.Clans.myClan

        t39.ClanCoins = if myClan5 ~= nil then myClan5.coins else myClan5

        local myClan6 = p25.Clans.myClan

        t39.ClanUpgrades = if myClan6 ~= nil then myClan6.upgrades else myClan6

        return t39
    end)(v115)
}
