-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, DropdownComponent, Empty = out.ColorUtil, out.DeviceUtil, out.DropdownComponent, out.Empty
local Padding = out.Padding
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedcoinPurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "bedcoin-purchase-button").BedcoinPurchaseButton
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta")
local ArmorTrimMeta, ArmorTrimPackTypeMeta = v2.ArmorTrimMeta, v2.ArmorTrimPackTypeMeta
local ArmorTrimPackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimPackType
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local ArmorTrimProgressUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "progress", "armor-trim-progress-util").ArmorTrimProgressUtil
local BedCoinProductList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bed-coin", "bed-coin-product-list").BedCoinProductList
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v3 = RuntimeLib.import(script, script.Parent, "armor-trim-player-viewport")
local ArmorTrimPlayerViewport, DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION = v3.ArmorTrimPlayerViewport, v3.DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION

local function v4(p1, p2) -- line: 27
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), DropdownComponent (copy), Empty (copy), Padding (copy), KnitClient (copy), v1 (copy), src (copy), BedcoinPurchaseButton (copy), ClientStore (copy), ArmorTrimMeta (copy), ArmorTrimPackTypeMeta (copy), ArmorTrimPackType (copy), ArmorTrimUtil (copy), ArmorTrimProgressUtil (copy), BedCoinProductList (copy), BedwarsImageId (copy), Theme (copy), ArmorTrimPlayerViewport (copy), DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION (copy)
    local useState, _ = p2.useState, p2.useEffect
    local StartingSelection = p1.StartingSelection

    if StartingSelection ~= nil then
        StartingSelection = StartingSelection.armorSet
    end

    if StartingSelection == nil then
        StartingSelection = DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION.armorSet
    end

    local t1 = {
        armorSet = StartingSelection
    }
    local StartingSelection2 = p1.StartingSelection

    if StartingSelection2 ~= nil then
        StartingSelection2 = StartingSelection2.armorTrimColor
    end

    t1.armorTrimColor = if StartingSelection2 == nil then DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION.armorTrimColor else StartingSelection2

    local StartingSelection3 = p1.StartingSelection

    if StartingSelection3 ~= nil then
        StartingSelection3 = StartingSelection3.displayMode
    end

    t1.displayMode = if StartingSelection3 == nil then DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION.displayMode else StartingSelection3

    local v5, v6 = useState(t1)
    local v7, v8 = useState(false)
    local v9 = ClientStore:getState().ArmorTrim.allKitProgress[p1.SelectedKit]
    local v10 = v1.values(ArmorTrimPackType)
    local t2 = {}
    local n1 = 0

    for v11, v12 in v10 do
        local _ = v11 - 1

        if ((if v9 == nil then v9 else #v9 == 0) == false or v12 ~= ArmorTrimPackType.ALL_RANDOM) == true then
            n1 += 1
            t2[n1] = v12
        end
    end

    table.sort(t2)

    local function v13(p3) -- line: 88
        -- upvalues: v9 (copy), ArmorTrimPackTypeMeta (copy), ArmorTrimUtil (copy)
        return {
            text = ArmorTrimPackTypeMeta[p3].displayName,
            value = tostring(p3),
            locked = #ArmorTrimUtil.getUnlockableArmorTrims(v9 or {}, p3) == 0
        }
    end

    local v15 = table.create(#t2)

    for v16, v17 in t2 do
        v15[v16] = v13(v17, v16 - 1, t2)
    end

    local v18, v19 = useState(t2[1])
    local t4 = {
        OWNED = {
            Text = "Equip",
            BackgroundColor3 = Theme.backgroundSuccess,
            OnSelected = function() -- OnSelected | line: 108
                -- upvalues: p1 (copy), v5 (copy), DeviceUtil (copy), KnitClient (copy)
                if DeviceUtil.isHoarceKat() then
                    return nil
                end

                KnitClient.Controllers.ArmorTrimController:equipArmorTrimConfig(p1.SelectedKit, p1.ArmorTrimType, v5.armorTrimColor)
            end
        },
        EQUIPPED = {
            Text = "Equipped",
            BackgroundColor3 = Theme.backgroundSuccess,
            OnSelected = function() -- OnSelected | line: 118
                -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy)
                if DeviceUtil.isHoarceKat() then
                    return nil
                end

                KnitClient.Controllers.ArmorTrimController:equipArmorTrimConfig(p1.SelectedKit, nil, nil)
            end
        },
        LOCKED = {
            Text = "Locked",
            BackgroundColor3 = Theme.Gray
        },
        PURCHASE = {
            Text = tostring(BedCoinProductList.getProductInfo(38).cost),
            BackgroundColor3 = Theme.mcGold,
            OnSelected = function() -- OnSelected | line: 132
                -- upvalues: p1 (copy), v18 (copy), KnitClient (copy), ArmorTrimPackTypeMeta (copy)
                KnitClient.Controllers.BedCoinProductPurchaseController:purchase({
                    productId = ArmorTrimPackTypeMeta[v18].productId,
                    selectedKit = p1.SelectedKit
                })
            end
        }
    }
    local v20 = if p1.ArmorTrimType then ArmorTrimMeta[p1.ArmorTrimType].name else ""
    local t8 = {}

    for v21, v22 in p1 do
        t8[v21] = v22
    end

    t8.SelectedKit = nil
    t8.ArmorTrimType = nil
    t8.ArmorTrimEffectRank = nil
    t8.ButtonMode = nil
    t8.StartingSelection = nil
    t8.SelectionState = nil
    t8.xp = nil
    t8.ColorSignal = nil
    t8.ViewportProps = nil

    if p1.SelectionState == nil then
        p1.SelectionState = "LOCKED"
    end

    local v23

    if p1.SelectionState == "LOCKED" or p1.ArmorTrimType == nil then
        local t9 = {
            Size = UDim2.fromScale(1, 1)
        }

        for v24, v25 in t8 do
            t9[v24] = v25
        end

        local t10 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, 5),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            })
        }
        local v26 = #t10
        local ViewportProps = p1.ViewportProps

        if ViewportProps ~= nil then
            ViewportProps = ViewportProps.Size
        end

        if ViewportProps == nil then
            ViewportProps = p1.SelectionState == "PURCHASE"
        end

        local t11 = {}

        t11.Size = if ViewportProps then UDim2.fromScale(0.75, 0.65) else UDim2.fromScale(0.75, 0.75)

        local ViewportProps2 = p1.ViewportProps

        if ViewportProps2 ~= nil then
            ViewportProps2 = ViewportProps2.Position
        end

        if ViewportProps2 == nil then
            ViewportProps2 = p1.SelectionState == "PURCHASE"
        end

        t11.Position = if ViewportProps2 then UDim2.fromScale(0.5, 0.4) else UDim2.fromScale(0.5, 0.5)

        local ViewportProps3 = p1.ViewportProps

        if ViewportProps3 ~= nil then
            ViewportProps3 = ViewportProps3.AnchorPoint
        end

        t11.AnchorPoint = if ViewportProps3 == nil then Vector2.new(0.5, 0.5) else ViewportProps3
        t11.BackgroundColor3 = ColorUtil.darken(Theme.backgroundTertiaryCard, 0.5)

        local ViewportProps4 = p1.ViewportProps

        if ViewportProps4 ~= nil then
            ViewportProps4 = ViewportProps4.BorderSizePixel
        end

        t11.BorderSizePixel = if ViewportProps4 == nil then 0 else ViewportProps4

        local ViewportProps5 = p1.ViewportProps

        t11.BorderMode = if ViewportProps5 ~= nil then ViewportProps5.BorderMode else ViewportProps5

        local ViewportProps6 = p1.ViewportProps

        t11.BorderColor3 = if ViewportProps6 ~= nil then ViewportProps6.BorderColor3 else ViewportProps6

        local ViewportProps7 = p1.ViewportProps

        t11.ZIndex = if ViewportProps7 ~= nil then ViewportProps7.ZIndex else ViewportProps7

        local ViewportProps8 = p1.ViewportProps

        t11.ClipsDescendants = if ViewportProps8 ~= nil then ViewportProps8.ClipsDescendants else ViewportProps8

        local ViewportProps9 = p1.ViewportProps

        t11.Visible = if ViewportProps9 ~= nil then ViewportProps9.Visible else ViewportProps9

        local ViewportProps10 = p1.ViewportProps

        if ViewportProps10 ~= nil then
            ViewportProps10 = ViewportProps10.LayoutOrder
        end

        t11.LayoutOrder = if ViewportProps10 == nil then 1 else ViewportProps10

        local ViewportProps11 = p1.ViewportProps

        t11.BackgroundTransparency = if ViewportProps11 ~= nil then ViewportProps11.BackgroundTransparency else ViewportProps11

        local ViewportProps12 = p1.ViewportProps

        t11.Selectable = if ViewportProps12 ~= nil then ViewportProps12.Selectable else ViewportProps12
        t10[v26 + 1] = src.createElement("Frame", t11, {
            src.createElement(Padding, {
                Padding = UDim.new(0, 5)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.05, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.9, 0.9),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = BedwarsImageId.QUESTION_MARK_SOLID,
                ImageColor3 = Theme.backgroundPrimary,
                ScaleType = Enum.ScaleType.Fit
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.2, 0.2),
                Position = UDim2.fromScale(1, 0),
                AnchorPoint = Vector2.new(1, 0),
                Image = BedwarsImageId.LOCK_SOLID,
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.95, 0.2),
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                Text = if p1.SelectionState == "PURCHASE" then "" else "Requires T" .. tostring(ArmorTrimProgressUtil.NEXT_ARMOR_TRIM_TIER_UNLOCK + 1) .. " of previous Armor Trim",
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            })
        })

        local v33 = p1.SelectionState == "PURCHASE" and src.createFragment({
            ArmorTrimPackSelectionDropdown = src.createElement(Empty, {
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.75, 0.1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 1)
            }, {
                src.createElement(DropdownComponent, {
                    DisallowLockedSelection = true,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromOffset(0, 0),
                    DefaultItem = v15[1],
                    BackgroundColor3 = Color3.fromRGB(21, 21, 38),
                    Items = v15,
                    OnItemSelected = function(p4) -- OnItemSelected | line: 332
                        -- upvalues: v9 (copy), v19 (copy), ArmorTrimUtil (copy)
                        local v34 = tonumber(p4)

                        if #ArmorTrimUtil.getUnlockableArmorTrims(v9 or {}, v34) ~= 0 then
                            v19(v34)
                        end
                    end
                })
            })
        })

        if v33 then
            t10[v26 + 2] = v33
        end

        v23 = src.createElement("Frame", t9, t10)
    else
        local t16 = {}

        for v35, v36 in t8 do
            t16[v35] = v36
        end

        t16.ColorSignal = p1.ColorSignal
        t16.SelectedKit = p1.SelectedKit
        t16.ArmorTrimType = p1.ArmorTrimType
        t16.ArmorTrimEffectRank = p1.ArmorTrimEffectRank
        t16.ButtonMode = p1.ButtonMode
        t16.StartingSelection = p1.StartingSelection

        t16.OnSelectionChanged = function(p5) -- line: 173
            -- upvalues: p1 (copy), v6 (copy), KnitClient (copy)
            if p1.SelectionState == "EQUIPPED" then
                KnitClient.Controllers.ArmorTrimController:equipArmorTrimConfig(p1.SelectedKit, p1.ArmorTrimType, p5.armorTrimColor)
            end

            v6(p5)
        end

        t16.ViewportProps = p1.ViewportProps
        v23 = src.createElement(ArmorTrimPlayerViewport, t16)
    end

    local t17 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t18 = {
        src.createElement(Padding, {
            Padding = {
                Bottom = 5
            }
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            TextWrapped = true,
            Position = UDim2.fromScale(0.5, 0.125),
            Size = UDim2.fromScale(1, 0.1),
            AnchorPoint = Vector2.new(0.5, 1),
            Text = v20,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.SourceSansBold,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Bottom
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 32,
                MinTextSize = 16
            })
        })
    }

    t18[#t18 + 1] = v23

    local v37 = #t18
    local v38 = p1.xp ~= nil

    if v38 then
        local t19 = {
            Size = UDim2.fromScale(1, 1)
        }
        local t20 = {}
        local v39 = #t20
        local ViewportProps = p1.ViewportProps

        if ViewportProps ~= nil then
            ViewportProps = ViewportProps.Size
        end

        if ViewportProps == nil then
            ViewportProps = UDim2.fromScale(0.75, 0.75)
        end

        local t21 = {}

        t21.Size = ViewportProps

        local ViewportProps2 = p1.ViewportProps

        if ViewportProps2 ~= nil then
            ViewportProps2 = ViewportProps2.Position
        end

        t21.Position = if ViewportProps2 == nil then UDim2.fromScale(0.5, 0.5) else ViewportProps2

        local ViewportProps3 = p1.ViewportProps

        if ViewportProps3 ~= nil then
            ViewportProps3 = ViewportProps3.AnchorPoint
        end

        t21.AnchorPoint = if ViewportProps3 == nil then Vector2.new(0.5, 0.5) else ViewportProps3
        t21.ClipsDescendants = true
        t21.BackgroundTransparency = 1
        t20[v39 + 1] = src.createElement(Empty, t21, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.05, 0)
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(1, 0.03),
                Position = UDim2.fromScale(0, 1),
                AnchorPoint = Vector2.new(0, 1)
            }, {
                src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(math.min(p1.xp / ArmorTrimProgressUtil.getXpAtTier(ArmorTrimProgressUtil.getMaxTier()), 1), 1),
                    BackgroundColor3 = Theme.mcGreen
                })
            })
        })
        v38 = src.createElement(Empty, t19, t20)
    end

    if v38 then
        t18[v37 + 1] = v38
    end

    local v43 = #t18
    local t24, v44, v45

    if p1.SelectionState ~= "PURCHASE" or v18 == nil then
        t24 = {}
        t24.Position = UDim2.fromScale(0.5, 1)
        t24.AnchorPoint = Vector2.new(0.5, 1)
        t24.Size = UDim2.fromScale(0.5, 0.1)
        t24.BorderSizePixel = 0
        v44 = if v7 then ColorUtil.brighten(t4[p1.SelectionState].BackgroundColor3, 0.25) else t4[p1.SelectionState].BackgroundColor3
        v45 = false
    else
        v45 = true
    end

    local v46

    if v45 then
        v46 = src.createElement(BedcoinPurchaseButton, {
            BedcoinProductId = ArmorTrimPackTypeMeta[v18].productId,
            PurchaseButtonProps = {
                OnClick = function() -- OnClick | line: 442
                    -- upvalues: t4 (copy)
                    t4.PURCHASE.OnSelected()
                end,
                Position = UDim2.fromScale(0.5, 1),
                AnchorPoint = Vector2.new(0.5, 1),
                Size = UDim2.fromScale(0.5, 0.1)
            }
        })
    else
        t24.BackgroundColor3 = v44

        t24[src.Event.MouseEnter] = function() -- line: 457
            -- upvalues: v8 (copy)
            v8(true)
        end

        t24[src.Event.MouseLeave] = function() -- line: 460
            -- upvalues: v8 (copy)
            v8(false)
        end

        t24[src.Event.MouseButton1Click] = function() -- line: 463
            -- upvalues: p1 (copy), t4 (copy)
            local OnSelected = t4[p1.SelectionState or "LOCKED"].OnSelected

            if OnSelected ~= nil then
                OnSelected()
            end
        end

        local t27 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            }),
            src.createElement(Padding, {
                Padding = UDim.new(0, 5)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                RichText = true,
                Size = UDim2.fromScale(1, 1),
                Text = t4[p1.SelectionState or "LOCKED"].Text,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            })
        }
        local v47 = #t27

        if p1.SelectionState == "EQUIPPED" or v7 then
            v7 = src.createElement("UIStroke", {
                Thickness = 1,
                Color = if p1.SelectionState == "EQUIPPED" then Color3.fromRGB(255, 209, 97) else ColorUtil.WHITE
            }, {
                src.createElement("UIGradient", {
                    Rotation = -90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })
            })
        end

        if v7 then
            t27[v47 + 1] = v7
        end

        v46 = src.createElement("ImageButton", t24, t27)
    end

    t18[v43 + 1] = v46

    return src.createElement(Empty, t17, t18)
end

return {
    ArmorTrimViewportSelectionWrapper = src2.new(src)(v4)
}
