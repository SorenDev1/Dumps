-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ButtonComponent, ColorUtil, DarkBackground = out.AutoSizedText, out.ButtonComponent, out.ColorUtil, out.DarkBackground
local DeviceUtil, Empty, IconButton, Padding = out.DeviceUtil, out.Empty, out.IconButton, out.Padding
local ScaleComponent, SlideIn, AudioManager, UILayers = out.ScaleComponent, out.SlideIn, out.AudioManager, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-type")
local ClanUpgradeTier, ClanUpgradeType = v2.ClanUpgradeTier, v2.ClanUpgradeType
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local ConsumableCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableCategory
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local CrateConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-constants").CrateConstants
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-meta")
local AltarUpgradeTier, CrateMeta = v3.AltarUpgradeTier, v3.CrateMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CratePickerCrateList = RuntimeLib.import(script, script.Parent, "crate-picker-crate-list").CratePickerCrateList
local CratePickerRarityProbabilities = RuntimeLib.import(script, script.Parent, "crate-picker-rarity-probabilities").CratePickerRarityProbabilities
local CratePickerRewards = RuntimeLib.import(script, script.Parent, "crate-picker-rewards").CratePickerRewards
local v4 = Color3.fromHex("16ADED")

local function v5(p1, p2) -- line: 40
    -- upvalues: Flamework (copy), AutoSizedText (copy), ButtonComponent (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), Padding (copy), ScaleComponent (copy), SlideIn (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), v1 (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), ClanUpgradeTier (copy), ClanUpgradeType (copy), BedwarsImageId (copy), CrateConstants (copy), AltarUpgradeTier (copy), CrateMeta (copy), GameSound (copy), Theme (copy), CratePickerCrateList (copy), CratePickerRarityProbabilities (copy), CratePickerRewards (copy), v4 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v6, v7 = useState(nil)
    local v8, v9 = useState(AltarUpgradeTier.TIER_0)
    local v10 = UDim2.fromOffset(1050, 540)

    useEffect(function() -- line: 47
        -- upvalues: v9 (copy), AudioManager (copy), KnitClient (copy), ClientStore (copy), ClanUpgradeTier (copy), ClanUpgradeType (copy), AltarUpgradeTier (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)
        KnitClient.Controllers.ClanController:getMyClanProfileData():andThen(function() -- line: 50
            -- upvalues: v9 (copy), KnitClient (copy), ClientStore (copy), ClanUpgradeTier (copy), ClanUpgradeType (copy), AltarUpgradeTier (copy)
            local myClan = ClientStore:getState().Clans.myClan

            if myClan ~= nil then
                myClan = myClan.upgrades[ClanUpgradeType.CRATE_ALTAR]
            end

            if not KnitClient.Controllers.ClanHqLobby:isClanHq() then
                return nil
            end

            if myClan == ClanUpgradeTier.CRATE_ALTAR_1 then
                v9(AltarUpgradeTier.TIER_1)
            elseif myClan == ClanUpgradeTier.CRATE_ALTAR_2 then
                v9(AltarUpgradeTier.TIER_2)
            elseif myClan == ClanUpgradeTier.CRATE_ALTAR_3 then
                v9(AltarUpgradeTier.TIER_3)
            end
        end)

        if ClientStore:getState().Clans.myClan then
            KnitClient.Controllers.ClanShopController:requestClanShopData()
        end
    end, {})

    local function v11() -- line: 82
        -- upvalues: Flamework (copy), AudioManager (copy), GameSound (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("CratePicker")
        AudioManager:playAudio(GameSound.UI_CLOSE_2)
    end

    local function v12(p3) -- line: 86
        -- upvalues: p1 (copy), v6 (copy), Flamework (copy), AudioManager (copy), KnitClient (copy), ClientStore (copy), CrateConstants (copy), GameSound (copy)
        local v13 = p3 ~= nil and p3
        local v14

        if v13 then
            local clanContributionShop = ClientStore:getState().Clans.clanContributionShop

            if clanContributionShop ~= nil then
                clanContributionShop = clanContributionShop.clanContributionCoins
            end

            if clanContributionShop == nil then
                clanContributionShop = 0
            end

            v14 = clanContributionShop < CrateConstants.CRATE_UPGRADE_USAGE_COST
        else
            v14 = v13
        end

        if v14 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "Not enough clan contribution points available"
            })

            return nil
        end

        if not v6 then
            return
        end

        KnitClient.Controllers.CrateAltarController:pickCrate(v6, p1.CrateAltarId, v13)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("CratePicker")
        AudioManager:playAudio(GameSound.UI_CLOSE_2)
    end

    local function v15() -- line: 113
        -- upvalues: v12 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), ClientStore (copy), BedwarsAppIds (copy), CrateConstants (copy), GameSound (copy), Theme (copy)
        local clanContributionShop = ClientStore:getState().Clans.clanContributionShop

        if clanContributionShop ~= nil then
            clanContributionShop = clanContributionShop.clanContributionCoins
        end

        if clanContributionShop == nil then
            clanContributionShop = 0
        end

        local v16 = CrateConstants.CRATE_UPGRADE_USAGE_COST < clanContributionShop

        AudioManager:playAudio(GameSound.UI_OPEN)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Purchase crate upgrade?",
            Body = "Are you sure you want to purchase the crate upgrade for <b>" .. tostring(CrateConstants.CRATE_UPGRADE_USAGE_COST) .. "</b> clan contribution points?",
            PrimaryBtnProps = {
                Text = v16 and "Purchase" or "Can't Afford",
                BackgroundColor3 = if v16 then Theme.backgroundSuccess else Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "Cancel"
            },
            OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 134
                -- upvalues: v12 (copy)
                v12(true)
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 137
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local t3 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t4 = {
        src.createElement(DarkBackground, {
            AppId = "CratePicker",
            ImageButtonProps = {
                ZIndex = 0
            },
            OnClick = function() -- OnClick | line: 153
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLOSE_2)

                return true
            end
        })
    }
    local v18 = #t4
    local t5 = {}
    local _ = #t5
    local t6 = {
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Modal = true,
        Size = v10,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromHex("#333333")
    }
    local t7 = {
        src.createElement(ScaleComponent, {
            PowerRelationshipPastMaximum = 0.6,
            MaximumSize = Vector2.new(v10.X.Offset * 1.2, v10.Y.Offset * 1.2),
            ScreenPadding = Vector2.new(30, 30)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        }),
        Header = src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 44),
            BackgroundColor3 = Color3.fromRGB(29, 29, 29)
        }, {
            src.createElement(Padding, {
                Padding = {
                    Horizontal = 24,
                    Vertical = 8
                }
            }),
            src.createElement(AutoSizedText, {
                Text = "CHOOSE CRATE ",
                TextSize = 28,
                TextColor3 = ColorUtil.WHITE,
                Position = UDim2.fromScale(0, 0.5),
                AnchorPoint = Vector2.new(0, 0.5),
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.SourceSansBold
            }),
            src.createElement(IconButton, {
                Size = UDim2.new(0, 28, 0, 28),
                Image = BedwarsImageId.X,
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0.5),
                OnClick = v11
            })
        })
    }
    local _ = #t7
    local t8 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, -44)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        })
    }
    local _ = #t9
    local t10 = {
        LayoutOrder = 1,
        Size = UDim2.new(0.3, 0, 1, 0)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        })
    }
    local _ = #t11
    local t12 = {
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0.25, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    }
    local t13 = {
        src.createElement("UIGradient", {
            Rotation = 70,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 217, 17)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(199, 96, 0))
            })
        })
    }
    local v19 = #t13
    local v20 = v6 and src.createElement("ImageLabel", {
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.9),
        Image = CrateMeta[v6].image,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    })

    if v20 then
        t13[v19 + 1] = v20
    end

    t11.ShowcaseContainer = src.createElement("Frame", t12, t13)

    local t14 = {
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0.75, 0),
        BackgroundColor3 = Color3.fromRGB(39, 39, 39)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        src.createElement(Padding, {
            Padding = {
                Horizontal = 12,
                Vertical = 8
            }
        }),
        Title = src.createElement("TextLabel", {
            Font = "Roboto",
            TextXAlignment = "Left",
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.07),
            Text = "<b>" .. (if v6 then string.upper(CrateMeta[v6].displayName) else "SELECT A CRATE") .. "</b>",
            TextColor3 = ColorUtil.WHITE
        }),
        Subtitle = src.createElement("TextLabel", {
            Text = "<b>PROBABILITIES</b>",
            Font = "Roboto",
            TextXAlignment = "Left",
            RichText = true,
            TextScaled = true,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.04),
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v21 = #t15
    local v22 = v6 and src.createElement(CratePickerRarityProbabilities, {
        selectedCrate = v6
    })

    if v22 then
        t15[v21 + 1] = v22
    end

    local v23 = #t15
    local v24 = v6 and src.createFragment({
        [v6] = src.createElement(CratePickerRewards, {
            LayoutOrder = 4,
            crateType = v6,
            Size = UDim2.new(1, 0, 0.44, 8)
        })
    })

    if v24 then
        t15[v23 + 1] = v24
    end

    local v25 = #t15
    local v26

    if v6 then
        local t17 = {
            LayoutOrder = 5,
            Size = UDim2.fromScale(1, 0.12)
        }
        local t18 = {}
        local t20 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0),
                HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
            }),
            src.createElement(ButtonComponent, {
                Text = "OPEN",
                LayoutOrder = 0,
                Size = UDim2.fromScale(v8 == AltarUpgradeTier.TIER_0 and 1 or 0.45, 0.95),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = Theme.backgroundSuccess,
                OnClick = function() -- OnClick | line: 348
                    -- upvalues: v12 (copy)
                    return v12()
                end
            })
        }

        for v28, v29 in t20 do
            t18[v28] = v29
        end

        local v30 = #t18
        local v31 = v8 ~= AltarUpgradeTier.TIER_0 and src.createElement(ButtonComponent, {
            Text = "UPGRADED OPEN",
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.45, 0.95),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = v4,
            OnClick = v15
        })

        if v31 then
            t18[v30 + 1] = v31
        end

        v26 = src.createFragment({
            ActionButtons = src.createElement(Empty, t17, t18)
        })
    else
        v26 = v6
    end

    if v26 then
        t15[v25 + 1] = v26
    end

    t11.ItemDetailsContainer = src.createElement("Frame", t14, t15)
    t9.SidePanel = src.createElement(Empty, t10, t11)
    t9.List = src.createElement(Empty, {
        LayoutOrder = 1,
        Size = UDim2.new(0.7, 0, 1, 0)
    }, {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 28,
                Vertical = 28
            }
        }),
        if #v1.entries(p1.crates) == 0 then src.createFragment({
            DefaultMessage = src.createElement("TextLabel", {
                Text = "<b>YOU DON'T OWN ANY CRATES</b>",
                Font = "Roboto",
                TextXAlignment = "Center",
                RichText = true,
                TextScaled = true,
                TextTransparency = 0.3,
                BackgroundTransparency = 1,
                LayoutOrder = 4,
                Size = UDim2.fromScale(0.6, 0.15),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = ColorUtil.WHITE
            })
        }) else src.createElement(CratePickerCrateList, {
            crates = p1.crates,
            selectedCrate = v6,
            setSelectedCrate = v7
        })
    })
    t7.Content = src.createElement(Empty, t8, t9)
    t5.Container = src.createElement("ImageButton", t6, t7)
    t4[v18 + 1] = src.createElement(SlideIn, {}, t5)

    return src.createElement("ScreenGui", t3, t4)
end

local v34 = src2.new(src)(v5)

return {
    CratePickerApp = src3.connect(function(p4, p5) -- line: 412
        -- upvalues: v1 (copy), getConsumableMeta (copy), ConsumableCategory (copy)
        local v35 = v1.entries(p4.Consumable.inventory)

        local function v36(p6, p7) -- line: 414
            -- upvalues: getConsumableMeta (copy), ConsumableCategory (copy)
            local _ = p7[1]
            local v37 = p7[2]

            if getConsumableMeta(v37.consumable).category == ConsumableCategory.REWARD_CRATE then
                if p6[v37.consumable] then
                    table.insert(p6[v37.consumable], v37)
                else
                    p6[v37.consumable] = { v37 }
                end
            end

            return p6
        end

        local v39 = {}

        for i = 1, #v35 do
            v39 = v36(v39, v35[i], i - 1, v35)
        end

        local t23 = {}

        for v40, v41 in p5 do
            t23[v40] = v41
        end

        t23.crates = v39

        return t23
    end)(v34)
}
