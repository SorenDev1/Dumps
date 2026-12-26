-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local AudioManager, TooltipContainer, UIUtil = out.AudioManager, out.TooltipContainer, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, UserInputService = services.TweenService, services.UserInputService
local Badge = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "badge").Badge
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local ConsumableStatus = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableStatus
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-shop").BedwarsKitShop
local getBedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").getBedwarsClassMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "misc", "kit-viewport").KitViewport
local KitShopItemCard = src.Component:extend("KitShopItemCard")

function KitShopItemCard.init(p1) -- line: 32
    -- upvalues: Maid (copy), src (copy)
    p1.hoverMaid = Maid.new()
    p1.ref = src.createRef()
    p1.maid = Maid.new()
end

function KitShopItemCard.didMount(p2) -- line: 37
    -- upvalues: DeviceUtil (copy), AudioManager (copy), UIUtil (copy), UserInputService (copy), BedwarsKit (copy), GameSound (copy)
    if #UserInputService:GetConnectedGamepads() ~= 0 then
        local v2 = p2.ref:getValue()

        if v2 then
            p2.maid:GiveTask(v2.SelectionGained:Connect(function() -- line: 41
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
            end))

            if p2.props.Kit == BedwarsKit.NONE and not DeviceUtil.isHoarceKat() then
                UIUtil:selectGui(v2)
            end
        end
    end
end

function KitShopItemCard.willUnmount(p3) -- line: 50
    p3.maid:DoCleaning()
end

function KitShopItemCard.render(p4) -- line: 53
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), TooltipContainer (copy), KnitClient (copy), v1 (copy), src (copy), TweenService (copy), Badge (copy), ClientStore (copy), getBattlePassMetadata (copy), ConsumableStatus (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), getBedwarsClassMeta (copy), BedwarsImageId (copy), GameSound (copy), KitViewport (copy)
    local v3 = getBedwarsKitMeta(p4.props.Kit)
    local v4 = p4.props.SelectionMode == "VIEW_ONLY"
    local v5 = v3.gamepassId ~= nil or v3.devProductId ~= nil
    local store

    if p4.props.Kit then
        store = p4.props.store

        if store ~= nil then
            store = store.Bedwars.favoriteKits[p4.props.Kit] ~= nil
        end

        if store == nil then
            store = false
        end
    else
        store = false
    end

    local v6

    if DeviceUtil.isHoarceKat() then
        v6 = p4.props.Kit == BedwarsKit.NONE or getBedwarsKitMeta(p4.props.Kit).freeKit

        if not v6 then
            local ownedKits = ClientStore:getState().Bedwars.ownedKits
            local Kit = p4.props.Kit

            v6 = table.find(ownedKits, Kit) ~= nil
        end
    else
        v6 = KnitClient.Controllers.UnlockController:isKitOwned(p4.props.Kit)
    end

    local v7

    if v4 then
        v7 = p4.props.Selected
    else
        v7 = p4.props.store.Bedwars.kit == p4.props.Kit

        if not (p4.props.store.Bedwars.kit or p4.props.Kit) then
            v7 = true
        end
    end

    local v8 = BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p4.props.Kit, p4.props.store.Bedwars.freeKitLevel)
    local v9 = BedwarsKitShop.FreeKitRotation.getFreeKitLevelReq(p4.props.Kit)
    local limitedTime = v3.limitedTime

    if v3.unlockedInBattlePass == nil then
    end

    local myClan = p4.props.store.Clans.myClan

    if myClan ~= nil then
        myClan = myClan.kitShop.unlocks[p4.props.Kit] ~= nil
    end

    if myClan == nil then
        myClan = false
    end

    local v10

    for v11, v12 in (v1.entries(p4.props.store.Consumable.record)) do
        local _ = v11 - 1
        local _ = v12[1]
        local v13 = v12[2]
        local v14 = v13.status == ConsumableStatus.ACTIVE

        if v14 then
            local extraData = v13.extraData

            if extraData ~= nil then
                extraData = extraData.rentedKit
            end

            v14 = extraData == p4.props.Kit
        end

        if v14 == true then
            v10 = v12
            break
        end

        v10 = nil
    end

    if v10 ~= nil then
        v10 = v10[2]
    end

    local v15 = v10 ~= nil
    local v16 = if v3.kitClass == nil then nil else getBedwarsClassMeta(v3.kitClass)
    local t1 = {
        [src.Ref] = p4.ref,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = if not v6 or p4.props.SelectionMode ~= "OPEN_DETAILS" then ColorUtil.BLACK else Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = p4.props.Selected and 0.25 or 0.5,
        BorderSizePixel = v7 and 1 or 0,
        BorderMode = "Outline",
        BorderColor3 = ColorUtil.hexColor(16771973),
        LayoutOrder = p4.props.LayoutOrder,
        AutoButtonColor = false,
        Selectable = true,
        [src.Event.MouseButton1Click] = function() -- line: 150
            -- upvalues: p4 (copy), v4 (copy), AudioManager (copy), GameSound (copy)
            if v4 then
                return nil
            end

            AudioManager:playAudio(GameSound.UI_CLICK)
            p4.props.OnClick()
        end,
        [src.Event.MouseButton2Click] = function() -- line: 157
            -- upvalues: p4 (copy), v4 (copy), AudioManager (copy), GameSound (copy)
            if v4 then
                return nil
            end

            AudioManager:playAudio(GameSound.UI_CLICK)

            local OnRightClick = p4.props.OnRightClick

            if OnRightClick ~= nil then
                OnRightClick()
            end
        end,
        [src.Event.MouseEnter] = function(p5) -- line: 167
            -- upvalues: p4 (copy), v4 (copy), TweenService (copy)
            if v4 then
                return nil
            end

            p4.hoverMaid:DoCleaning()

            if p4.props.Selected then
                return
            end

            local v17 = TweenService:Create(p5, TweenInfo.new(0.12), {
                BackgroundTransparency = 0.25
            })

            p4.hoverMaid:GiveTask(function() -- line: 176
                -- upvalues: v17 (copy)
                v17:Cancel()
            end)
            v17:Play()
        end,
        [src.Event.MouseLeave] = function(p6) -- line: 182
            -- upvalues: p4 (copy), v4 (copy), TweenService (copy)
            if v4 then
                return nil
            end

            p4.hoverMaid:DoCleaning()

            if p4.props.Selected then
                return
            end

            local v19 = TweenService:Create(p6, TweenInfo.new(0.12), {
                BackgroundTransparency = p4.props.Selected and 0.25 or 0.5
            })

            p4.hoverMaid:GiveTask(function() -- line: 191
                -- upvalues: v19 (copy)
                v19:Cancel()
            end)
            v19:Play()
        end
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.02, 0)
        }),
        src.createElement("UIStroke", {
            Color = if p4.props.Selected then Color3.fromRGB(255, 227, 66) else ColorUtil.WHITE,
            Thickness = p4.props.Selected and 2 or 1,
            Transparency = p4.props.Selected and 0 or 0.5
        })
    }
    local v21 = #t4

    store = store and not v4 and src.createElement("ImageLabel", {
        ImageTransparency = 0.8,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 0.9),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Image = BedwarsImageId.STAR_ALT_SOLID
    })

    if store then
        t4[v21 + 1] = store
    end

    local v22 = #t4

    t4[v22 + 1] = src.createElement(Empty, {
        Size = UDim2.fromScale(0.92, 0.92),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement(KitViewport, {
            Kit = p4.props.Kit,
            ImageTransparency = p4.props.Banned and 0.6 or 0
        })
    })

    local v24 = p4.props.Banned and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.75, 0.75),
        Image = BedwarsImageId.BLOCK_ICON,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v24 then
        t4[v22 + 2] = v24
    end

    local v25 = #t4
    local v26 = v8 and not v4

    if v26 then
        local v27 = (if v9 == nil then 0 else v9) > 0

        if v27 then
            local t7 = {
                BackgroundTransparency = 0,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.6),
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundColor3 = ColorUtil.hexColor(2789761)
            }
            local t8 = {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(6, 6)
                })
            }
            local v28 = #t8
            local t9 = {
                Size = UDim2.fromScale(0.9, 0.9),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Text = if (if v9 == nil then 0 else v9) > 0 then "Lv. " .. tostring(v9) else ""
            }

            t9.Font = "Roboto"
            t9.TextScaled = true
            t9.BackgroundTransparency = 1
            t9.BorderSizePixel = 0
            t9.TextColor3 = Color3.fromRGB(255, 255, 255)
            t9.TextXAlignment = Enum.TextXAlignment.Center
            t9.LayoutOrder = 2
            t8[v28 + 1] = src.createElement("TextLabel", t9)
            v27 = src.createElement("Frame", t7, t8)
        end

        local t10 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.22),
            Image = BedwarsImageId.BANNER_HORIZONTAL,
            Position = UDim2.fromScale(0.5, -0.01),
            AnchorPoint = Vector2.new(0.5, 0),
            ImageColor3 = Color3.fromRGB(255, 255, 255)
        }
        local t11 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.8421052631578947
            }),
            src.createElement("TextLabel", {
                Text = "FREE THIS WEEK!",
                TextScaled = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                Size = UDim2.fromScale(0.75, 0.45),
                Position = UDim2.fromScale(0.5, 0.13),
                AnchorPoint = Vector2.new(0.5, 0),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        }
        local v29 = #t11

        if v27 then
            t11[v29 + 1] = v27
        end

        v26 = src.createElement("ImageLabel", t10, t11)
    end

    if v26 then
        t4[v25 + 1] = v26
    end

    local v30 = #t4

    limitedTime = limitedTime and not v4 and not v8 and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.22),
        Image = BedwarsImageId.BANNER_HORIZONTAL,
        Position = UDim2.fromScale(0.5, -0.01),
        AnchorPoint = Vector2.new(0.5, 0),
        ImageColor3 = Color3.fromRGB(252, 122, 122)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.8421052631578947
        }),
        src.createElement("TextLabel", {
            Text = "LIMITED",
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            Size = UDim2.fromScale(0.75, 0.45),
            Position = UDim2.fromScale(0.5, 0.13),
            AnchorPoint = Vector2.new(0.5, 0),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })

    if limitedTime then
        t4[v30 + 1] = limitedTime
    end

    local v31 = #t4

    t4.KitTrainingIcons = src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.16),
        AnchorPoint = Vector2.new(-1, 0),
        Position = UDim2.fromScale(0.03, 0.03)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.05, 0)
        })
    })

    local t12 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.16),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(0.97, 0.03)
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v32 = #t13
    local featured = v3.featured and not v4 and src.createElement(Badge, {
        Text = v3.featured.text,
        TextLabelProps = {
            LayoutOrder = 90
        },
        BackgroundColor = v3.featured.backgroundColor
    })

    if featured then
        t13[v32 + 1] = featured
    end

    local v33 = #t13
    local v34 = v15 and src.createElement("TextLabel", {
        SizeConstraint = "RelativeYY",
        Text = "⏰",
        TextScaled = true,
        BackgroundTransparency = 1,
        LayoutOrder = 97,
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Unlocked with Rental Pass",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })

    if v34 then
        t13[v33 + 1] = v34
    end

    local v35 = #t13
    local v36 = myClan and src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        LayoutOrder = 98,
        Size = UDim2.fromScale(1, 1),
        Image = BedwarsImageId.CLAN
    }, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Unlocked by Clan",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })

    if v36 then
        t13[v35 + 1] = v36
    end

    local v37 = #t13
    local v38 = not v6 and (if v5 or v3.bedCoinProduct ~= nil then not v4 and src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        LayoutOrder = 100,
        Size = UDim2.fromScale(1, 1),
        Image = BedwarsImageId.BED_COIN_ICON
    }, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Purchasable",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    }) else false)

    if v38 then
        t13[v37 + 1] = v38
    end

    local v39 = #t13
    local v40 = v3.battlepassSeason and src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        LayoutOrder = 99,
        Size = UDim2.fromScale(1, 1),
        Image = getBattlePassMetadata(v3.battlepassSeason).icon
    }, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                TextSize = 16,
                Text = "BP Season " .. string.gsub(v3.battlepassSeason, "season", ""),
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })

    if v40 then
        t13[v39 + 1] = v40
    end

    t4.KitCategoryIcons = src.createElement("Frame", t12, t13)

    if v3 then
        local t14 = {
            BackgroundTransparency = 0.55,
            Size = UDim2.fromScale(1, 0.16),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }
        local t15 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.035, 0)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.03, 0)
            }),
            src.createElement(Empty, {
                LayoutOrder = 0
            })
        }
        local v41 = #t15
        local createFragment, t16, createElement, t17, v42, v43

        if v16 then
            if v16.imageId == "" then
                v43 = false
            else
                createFragment = src.createFragment
                t16 = {}
                createElement = src.createElement
                t17 = {
                    BackgroundTransparency = 1,
                    ScaleType = "Fit",
                    LayoutOrder = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(0.12, 0.75),
                    Image = v16.imageId
                }
                v42 = if p4.props.Banned then 0.35 else 0
                t17.ImageTransparency = v42
                t16.KitClass = createElement("ImageLabel", t17, {
                    src.createElement(TooltipContainer, {}, {
                        src.createElement(AutoSizedText, {
                            TextSize = 16,
                            Text = v16.display,
                            Font = Enum.Font.SourceSansBold
                        })
                    }),
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
                v43 = createFragment(t16)
            end
        else
            v43 = v16
        end

        if v43 then
            t15[v41 + 1] = v43
        end

        t15[#t15 + 1] = src.createElement("TextLabel", {
            TextScaled = true,
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.fromScale(0.8, 0.8),
            Text = v3.name,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextTransparency = p4.props.Banned and 0.35 or 0
        })
        v3 = src.createFragment({
            KitNameTag = src.createElement("Frame", t14, t15)
        })
    end

    t4[v31 + 1] = v3

    return src.createElement("ImageButton", t1, t4)
end

return {
    KitShopItemCard = KitShopItemCard
}
