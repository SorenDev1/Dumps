-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, DeviceUtil, Empty, Padding = out.ButtonComponent, out.DeviceUtil, out.Empty, out.Padding
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-item-types")
local LockerCategoryToTab, LockerItemCategory = v2.LockerCategoryToTab, v2.LockerItemCategory
local LockerTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local LockerEmoteRadialWheel = RuntimeLib.import(script, script.Parent.Parent, "locker", "ui", "emote", "locker-emote-radial-wheel").LockerEmoteRadialWheel
local CollectionItemsSection = RuntimeLib.import(script, script.Parent, "collection-items-section").CollectionItemsSection
local CollectionSectionMeta = RuntimeLib.import(script, script.Parent, "collection-sections").CollectionSectionMeta
local ItemSkinSelector = RuntimeLib.import(script, script.Parent, "item-skins", "item-skin-selector").ItemSkinSelector
local t1 = {
    [LockerItemCategory.BED_SKIN] = true,
    [LockerItemCategory.WIN_EFFECT] = true,
    [LockerItemCategory.BED_BREAK_EFFECT] = true,
    [LockerItemCategory.KILL_EFFECT] = true
}

local function v3(p1, p2) -- line: 25
    -- upvalues: ButtonComponent (copy), DeviceUtil (copy), Empty (copy), Padding (copy), v1 (copy), src (copy), LockerCategoryToTab (copy), LockerItemCategory (copy), LockerTab (copy), LockerEmoteRadialWheel (copy), CollectionItemsSection (copy), CollectionSectionMeta (copy), ItemSkinSelector (copy), t1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4, v5 = useState(nil)

    useEffect(function() -- line: 29
        -- upvalues: p1 (copy), v5 (copy)
        if not (p1.BackButtonClickCount > 0) then
            return
        end

        v5(nil)

        local SetShouldShowBackButton = p1.SetShouldShowBackButton

        if SetShouldShowBackButton ~= nil then
            SetShouldShowBackButton(false)
        end
    end, { p1.BackButtonClickCount })

    local v6

    if v4 then
        v6 = src.createElement(ItemSkinSelector, {
            AppId = "ItemSkinSelector",
            BaseItemSkinType = v4
        })
    else
        local t2 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                SortOrder = "LayoutOrder",
                HorizontalFlex = Enum.UIFlexAlignment.SpaceAround
            })
        }
        local _ = #t2
        local v7 = v1.entries(CollectionSectionMeta)

        local function v8(p3, p4) -- line: 54
            local layoutOrder = p3[2].layoutOrder

            if layoutOrder == nil then
                layoutOrder = 100
            end

            local layoutOrder2 = p4[2].layoutOrder

            if layoutOrder2 == nil then
                layoutOrder2 = 100
            end

            return layoutOrder < layoutOrder2
        end

        table.sort(v7, v8)

        local function v9(p5, p6) -- line: 66
            -- upvalues: p1 (copy), v5 (copy), src (copy), CollectionItemsSection (copy)
            local v10 = p5[1]

            if p5[2].skinBaseItemTypes then
                return src.createElement(CollectionItemsSection, {
                    Section = v10,
                    Loading = p1.RandomSelectionsLoading,
                    Size = UDim2.fromScale(1, 0.23),
                    SetSelectedBaseItemSkin = function(p7) -- SetSelectedBaseItemSkin | line: 76
                        -- upvalues: p1 (copy), v5 (copy)
                        v5(p7)

                        local SetShouldShowBackButton = p1.SetShouldShowBackButton

                        if SetShouldShowBackButton ~= nil then
                            SetShouldShowBackButton(true)
                        end
                    end,
                    GamepadShouldAutoSelect = p6 == 0
                })
            end

            return nil
        end

        local t3 = {}
        local n1 = 0

        for v11, v12 in v7 do
            local v13 = v9(v12, v11 - 1, v7)

            if v13 ~= nil then
                n1 += 1
                t3[n1] = v13
            end
        end

        local t4 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.4, 1)
        }
        local t5 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Top",
                HorizontalAlignment = "Left",
                Padding = UDim.new(0.0266, 0)
            })
        }
        local v14 = #t5

        for v15, v16 in t3 do
            t5[v14 + v15] = v16
        end

        t2.ItemSkins = src.createFragment({
            ItemSkins = src.createElement(Empty, t4, t5)
        })

        local v17 = v1.entries(CollectionSectionMeta)

        local function v18(p8, p9) -- line: 117
            local layoutOrder = p8[2].layoutOrder

            if layoutOrder == nil then
                layoutOrder = 100
            end

            local layoutOrder2 = p9[2].layoutOrder

            if layoutOrder2 == nil then
                layoutOrder2 = 100
            end

            return layoutOrder < layoutOrder2
        end

        table.sort(v17, v18)

        local function v19(p10) -- line: 129
            -- upvalues: p1 (copy), src (copy), LockerCategoryToTab (copy), CollectionItemsSection (copy), t1 (copy)
            local v20 = p10[1]
            local v21 = p10[2]

            if not v21.lockerCategory then
                return nil
            end

            local t6 = {
                Section = v20
            }

            t6.Loading = p1.RandomSelectionsLoading and t1[v21.lockerCategory] ~= nil
            t6.Size = UDim2.fromScale(0.48, 0.23)

            t6.OnLockerClick = function() -- line: 145
                -- upvalues: v21 (copy), p1 (copy), LockerCategoryToTab (copy)
                local v22 = LockerCategoryToTab[v21.lockerCategory]
                local OnLockerItemClick = p1.OnLockerItemClick

                if OnLockerItemClick ~= nil then
                    OnLockerItemClick(v21.lockerCategory, v22)
                end
            end

            return src.createElement(CollectionItemsSection, t6)
        end

        local t7 = {}
        local n2 = 0

        for v23, v24 in v17 do
            local v25 = v19(v24, v23 - 1, v17)

            if v25 ~= nil then
                n2 += 1
                t7[n2] = v25
            end
        end

        local t8 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.32, 1)
        }
        local t9 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Top",
                HorizontalAlignment = "Left",
                Wraps = true,
                Padding = UDim.new(0.0266, 0)
            })
        }
        local v26 = #t9

        for v27, v28 in t7 do
            t9[v26 + v27] = v28
        end

        t2.LockerItems = src.createFragment({
            LockerItems = src.createElement(Empty, t8, t9)
        })
        t2.Other = src.createFragment({
            Other = src.createElement(Empty, {
                LayoutOrder = 3,
                Size = UDim2.fromScale(0.22, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    VerticalAlignment = "Top",
                    HorizontalAlignment = "Left",
                    SortOrder = "LayoutOrder",
                    VerticalFlex = Enum.UIFlexAlignment.Fill,
                    Padding = UDim.new(0.03, 0)
                }),
                EmotesSection = src.createElement(Empty, {
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.7)
                }, {
                    Title = src.createElement("TextLabel", {
                        Text = "EMOTES",
                        TextScaled = true,
                        TextXAlignment = "Left",
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 0.06),
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    }),
                    src.createElement(LockerEmoteRadialWheel, {
                        LayoutOrder = 3,
                        Size = UDim2.new(1, 0, 0.8, 0),
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.fromScale(0.5, 0.12),
                        SelectedEmotes = p1.SelectedEmotes,
                        SetSelectedSlot = function(_) -- SetSelectedSlot | line: 217
                            -- upvalues: p1 (copy), LockerItemCategory (copy), LockerTab (copy)
                            local OnLockerItemClick = p1.OnLockerItemClick

                            if OnLockerItemClick ~= nil then
                                OnLockerItemClick(LockerItemCategory.EMOTE, LockerTab.EMOTES)
                            end

                            return nil
                        end
                    })
                }),
                ConsumablesSection = src.createElement(Empty, {
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0.3)
                }, {
                    Title = src.createElement("TextLabel", {
                        Text = "CONSUMABLES",
                        TextScaled = true,
                        TextXAlignment = "Left",
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 0.15),
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    }),
                    src.createElement(ButtonComponent, {
                        Text = "View Consumables",
                        TextScaled = true,
                        Size = UDim2.fromScale(0.8, 0.35),
                        Position = UDim2.fromScale(0, 0.2),
                        OnClick = function() -- OnClick | line: 243
                            -- upvalues: p1 (copy), LockerTab (copy)
                            local OnLockerItemClick = p1.OnLockerItemClick

                            if OnLockerItemClick ~= nil then
                                OnLockerItemClick(nil, LockerTab.CONSUMABLES)
                            end
                        end
                    }, {
                        src.createElement(Padding, {
                            Padding = UDim.new(0.1, 0)
                        })
                    })
                })
            })
        })
        v6 = src.createFragment(t2)
    end

    local t17 = {
        Position = UDim2.fromScale(0.5, 0.535),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.9, DeviceUtil.isSmallScreen() and 0.75 or 0.78)
    }
    local t18 = {}

    t18[#t18 + 1] = v6

    return src.createFragment({
        Container = src.createElement(Empty, t17, t18)
    })
end

return {
    CollectionCore = src2.new(src)(v3)
}
