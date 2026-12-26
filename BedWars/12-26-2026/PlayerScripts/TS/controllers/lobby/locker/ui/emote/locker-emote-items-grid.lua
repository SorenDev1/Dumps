-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, DeviceUtil, ElementGrid = out.AudioCategory, out.ColorUtil, out.DeviceUtil, out.ElementGrid
local Empty, GridElement, AudioManager = out.Empty, out.GridElement, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local EmoteShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "battle-pass", "ui", "RewardShowcase", "emote-showcase").EmoteShowcase
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "screen-space")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local SquareCheckBoxTextButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "square-check-box-text-button").SquareCheckBoxTextButton
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local LockerTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local LockerConstants = RuntimeLib.import(script, script.Parent.Parent.Parent, "locker-constants").LockerConstants
local v2 = RuntimeLib.import(script, script.Parent.Parent, "locker-catalog-grid")
local createLockerCatalogGridSlots, LockerCatalogGridPlaceholder = v2.createLockerCatalogGridSlots, v2.LockerCatalogGridPlaceholder
local v3 = RuntimeLib.import(script, script.Parent.Parent, "locker-catalog-filter")
local LockerCatalogFilterDropdown, matchesLockerCatalogFilter = v3.LockerCatalogFilterDropdown, v3.matchesLockerCatalogFilter
local LockerEquippedOverlay = RuntimeLib.import(script, script.Parent.Parent, "locker-equipped-overlay").LockerEquippedOverlay
local LockerUnownedOverlay = RuntimeLib.import(script, script.Parent.Parent, "locker-unowned-overlay").LockerUnownedOverlay

local function v4(p1, p2) -- line: 30
    -- upvalues: AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), ElementGrid (copy), Empty (copy), GridElement (copy), AudioManager (copy), src (copy), EmoteShowcase (copy), v1 (copy), AutoCompleteSearchbar (copy), SquareCheckBoxTextButton (copy), EmoteMeta (copy), EmoteType (copy), LockerTab (copy), GameSound (copy), LockerConstants (copy), createLockerCatalogGridSlots (copy), LockerCatalogGridPlaceholder (copy), LockerCatalogFilterDropdown (copy), matchesLockerCatalogFilter (copy), LockerEquippedOverlay (copy), LockerUnownedOverlay (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v5, v6 = useState(p1.Elements)
    local v7, v8 = useState("")
    local v9, v10 = useState(false)
    local all, all2 = useState("all")

    useEffect(function() -- line: 38
        -- upvalues: p1 (copy), v6 (copy), v8 (copy), all2 (copy)
        v6(p1.Elements)
        v8("")
        all2("all")
    end, { p1.Elements })

    local Elements = p1.Elements

    local function v11(p3) -- line: 44
        return p3.owned == false
    end

    local t1 = {}
    local n1 = 0

    for v12, v13 in Elements do
        local _ = v12 - 1

        if v13.owned == false == true then
            n1 += 1
            t1[n1] = v13
        end
    end

    local v14 = #t1
    local v15 = useMemo(function() -- line: 58
        -- upvalues: v5 (copy), v9 (copy), all (copy), EmoteMeta (copy), matchesLockerCatalogFilter (copy)
        local t2 = {}
        local n2 = 0

        for v16, v17 in v5 do
            local _ = v16 - 1

            if matchesLockerCatalogFilter(v17.owned ~= false, v17.availabilityStatus, all) == true then
                n2 += 1
                t2[n2] = v17
            end
        end

        if not v9 then
            return t2
        end

        local function v18(p4) -- line: 75
            -- upvalues: EmoteMeta (copy)
            local v19 = EmoteMeta[p4.itemEnum]

            if v19 ~= nil then
                v19 = v19.animation
            end

            return v19 ~= nil
        end

        local t3 = {}
        local n3 = 0

        for v20, v21 in t2 do
            local _ = v20 - 1
            local v22 = EmoteMeta[v21.itemEnum]

            if v22 ~= nil then
                v22 = v22.animation
            end

            if v22 ~= nil == true then
                n3 += 1
                t3[n3] = v21
            end
        end

        return t3
    end, { v5, all, v9 })
    local v23 = if DeviceUtil.isSmallScreen() then LockerConstants.SEARCH_BAR_HEIGHT_SMALL else LockerConstants.SEARCH_BAR_HEIGHT
    local v24 = useMemo(function() -- line: 99
        -- upvalues: v15 (copy)
        local function v25(p5) -- line: 100
            return {
                id = p5.itemEnum,
                imageId = p5.imageId,
                alt = p5.name,
                lockerItem = p5
            }
        end

        local v27 = table.create(#v15)

        for v28, v29 in v15 do
            local _ = v28 - 1

            v27[v28] = {
                id = v29.itemEnum,
                imageId = v29.imageId,
                alt = v29.name,
                lockerItem = v29
            }
        end

        return v27
    end, { v15 })
    local v30 = useMemo(function() -- line: 116
        -- upvalues: p1 (copy), v7 (copy), v9 (copy), all (copy), v24 (copy), AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), ElementGrid (copy), GridElement (copy), AudioManager (copy), src (copy), EmoteShowcase (copy), v1 (copy), EmoteMeta (copy), EmoteType (copy), LockerTab (copy), GameSound (copy), LockerConstants (copy), createLockerCatalogGridSlots (copy), LockerCatalogGridPlaceholder (copy), LockerEquippedOverlay (copy), LockerUnownedOverlay (copy)
        local v31 = if DeviceUtil.isSmallScreen() then 3 else 4
        local v32 = createLockerCatalogGridSlots(v24, function(p6) -- line: 118
            return p6.lockerItem.owned ~= false
        end, v31, all == "all")
        local n4 = -1

        for v33, v34 in v32 do
            local _ = v33 - 1
            local v35 = v34.kind == "item"

            if v35 then
                local id = v34.item.id
                local SelectedElement = p1.SelectedElement

                if SelectedElement ~= nil then
                    SelectedElement = SelectedElement.itemEnum
                end

                v35 = id == SelectedElement
            end

            if v35 == true then
                n4 = v33 - 1
                break
            end

            n4 = -1
        end

        local function v36(p7) -- line: 143
            -- upvalues: EmoteType (copy)
            if p7.kind == "item" then
                return p7.item.id ~= EmoteType.NONE
            end

            return false
        end

        local n5 = -1

        for v37, v38 in v32 do
            local _ = v37 - 1

            if (v38.kind == "item" and v38.item.id ~= EmoteType.NONE) == true then
                n5 = v37 - 1
                break
            end
        end

        local v39 = if not (n4 >= 0 and n4 < LockerConstants.LAZY_LOAD_INITIAL_ITEM_COUNT) then math.max(n5, 0) else n4
        local t4 = {
            LazyLoad = {
                LoadThresholdScale = 0.5,
                InitialItemCount = LockerConstants.LAZY_LOAD_INITIAL_ITEM_COUNT,
                ResetKey = p1.Tab .. ":" .. v7 .. ":" .. tostring(v9) .. ":" .. all
            },
            ElementSize = UDim2.new(0.187, 0, 0, 120),
            DefaultElement = n4,
            ScrollingFrameProps = {
                Size = UDim2.new(1, 0, 1, -40),
                Position = UDim2.fromOffset(0, 45),
                ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
                VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left
            },
            UIPaddingProps = {
                PaddingRight = UDim.new(0, 0),
                PaddingLeft = UDim.new(0, 10),
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, 60)
            },
            UIGridLayoutProps = {
                CellSize = UDim2.new(if DeviceUtil.isSmallScreen() then 0.33 else 0.25, 0, 0, if DeviceUtil.isSmallScreen() then 70 else v1.ViewSizeX() * 0.54 / 5.5) - UDim2.fromOffset(7, 0)
            }
        }

        local function v40(p8, p9) -- line: 184
            -- upvalues: v31 (copy), n4 (ref), v39 (copy), p1 (copy), AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), GridElement (copy), AudioManager (copy), src (copy), EmoteShowcase (copy), EmoteMeta (copy), LockerTab (copy), GameSound (copy), LockerConstants (copy), LockerCatalogGridPlaceholder (copy), LockerEquippedOverlay (copy), LockerUnownedOverlay (copy)
            if p8.kind == "item" then
                local item = p8.item
                local v41 = item.lockerItem.owned == false
                local v42 = item.lockerItem.availabilityStatus == "unobtainable"
                local id = item.id
                local EquippedElement = p1.EquippedElement

                if EquippedElement ~= nil then
                    EquippedElement = EquippedElement.itemEnum
                end

                local v43 = id == EquippedElement
                local v44 = false

                if p1.Tab == LockerTab.EMOTES then
                    local v45 = EmoteMeta[item.id]

                    v44 = v45 and v45.animation ~= nil
                end

                local t7 = {
                    Index = p9,
                    CurrentIndex = if v43 then -1 else n4,
                    Image = item.imageId,
                    ImageButtonProps = {
                        ImageColor3 = if v41 then Color3.fromRGB(145, 145, 145) else ColorUtil.WHITE,
                        ImageTransparency = v41 and 0.25 or 0
                    },
                    TextElement = {
                        TextStrokeTransparency = 0.5,
                        Text = item.alt,
                        TextColor3 = if v41 then Color3.fromRGB(175, 175, 175) else ColorUtil.WHITE,
                        TextStrokeColor3 = ColorUtil.BLACK,
                        TextSize = if DeviceUtil.isSmallScreen() then LockerConstants.ELEMENT_TEXT_SIZE_SMALL else LockerConstants.ELEMENT_TEXT_SIZE
                    },
                    OnClick = function() -- OnClick | line: 220
                        -- upvalues: item (copy), v41 (copy), p1 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                        if v41 then
                            p1.SetElement(item.lockerItem)

                            return nil
                        end

                        if item.id then
                            local EquippedElement = p1.EquippedElement

                            if EquippedElement ~= nil then
                                EquippedElement = EquippedElement.itemEnum
                            end

                            if EquippedElement == item.id then
                                return nil
                            end

                            p1.OnSelectionChange(item.id, p1.SelectedSlot)
                            AudioManager:playAudio(GameSound.ARMOR_EQUIP, {
                                category = AudioCategory.COSMETICS
                            })
                        end
                    end,
                    GamepadShouldAutoSelect = p9 == v39
                }
                local t10 = {}
                local v46 = #t10

                v44 = v44 and src.createElement(EmoteShowcase, {
                    Emote = item.id,
                    Transparency = if v41 then 0.55 else nil
                })

                if v44 then
                    t10[v46 + 1] = v44
                end

                local v47 = #t10
                local v48 = v43 and src.createElement(LockerEquippedOverlay)

                if v48 then
                    t10[v47 + 1] = v48
                end

                local v49 = #t10
                local v50

                if v41 then
                    local availabilityDescription

                    if v42 then
                        availabilityDescription = item.lockerItem.availabilityDescription

                        if availabilityDescription == nil then
                            availabilityDescription = "This reward is no longer obtainable."
                        end
                    end

                    local t12 = {
                        UnobtainableDescription = availabilityDescription
                    }

                    v50 = src.createElement(LockerUnownedOverlay, t12)
                else
                    v50 = v41
                end

                if v50 then
                    t10[v49 + 1] = v50
                end

                return src.createElement(GridElement, t7, t10)
            end

            return src.createElement(LockerCatalogGridPlaceholder, {
                Index = p9,
                ColumnCount = if p8.kind == "divider" then v31 else nil
            })
        end

        local v52 = table.create(#v32)

        for v53, v54 in v32 do
            v52[v53] = v40(v54, v53 - 1, v32)
        end

        local t14 = {}
        local v55 = #t14

        for v56, v57 in v52 do
            t14[v55 + v56] = v57
        end

        return src.createFragment({
            [p1.Tab .. "List"] = src.createElement(ElementGrid, t4, t14)
        })
    end, {
        v24,
        p1.SelectedSlot,
        p1.SelectedElement,
        p1.EquippedElement,
        v7,
        v9,
        all
    })
    local t15 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Size = p1.Size or UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = p1.LayoutOrder
    }
    local t16 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 14)
        }),
        src.createElement("UISizeConstraint", {
            MinSize = p1.MinSize,
            MaxSize = p1.MaxSize
        })
    }
    local v58 = #t16
    local t17 = {
        Size = UDim2.new(1, 0, 0, v23)
    }
    local t20 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(v14 > 0 and 0.025 or 0.1, 0)
        }),
        src.createElement(SquareCheckBoxTextButton, {
            Selectable = true,
            LayoutOrder = 2,
            Size = UDim2.new(v14 > 0 and 0.3 or 0.33, 0, 0.8, 0),
            Text = {
                Text = "Animated",
                Bold = false
            },
            Checked = v9,
            OnChecked = v10
        })
    }
    local v60 = #t20
    local t21 = {
        LayoutOrder = 1,
        Size = UDim2.new(v14 > 0 and 0.45 or 0.55, 0, 1, 0)
    }
    local t22 = {}
    local v61 = #t22
    local t23 = {
        Size = UDim2.new(1, -2, 1, 0),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local Elements2 = p1.Elements

    local function v62(p10, p11) -- line: 345
        local name = p11.name

        if name ~= "" and name then
            table.insert(p10, {
                key = name
            })
        end

        return p10
    end

    local t25 = {}

    for i = 1, #Elements2 do
        local v63 = Elements2[i]
        local _ = i - 1
        local name = v63.name

        if name ~= "" and name then
            table.insert(t25, {
                key = name
            })
        end
    end

    t23.Items = t25
    t23.InputText = v7

    t23.OnTextChange = function(p12, p13) -- line: 365
        -- upvalues: p1 (copy), v6 (copy), v8 (copy)
        local Elements = p1.Elements
        local t27 = {}
        local n6 = 0

        for v64, v65 in Elements do
            local _ = v64 - 1
            local name = v65.name

            if table.find(p13, name) ~= nil == true then
                n6 += 1
                t27[n6] = v65
            end
        end

        v6(t27)
        v8(p12)
    end

    t23.PlaceHolderText = "Search " .. tostring(if #v24 == 0 then if v9 then #p1.Elements else #p1.Elements - 1 elseif v9 then #v24 else #v24 - 1) .. " " .. p1.Tab
    t23.MaxCharLength = 30
    t23.BarColor = ColorUtil.BLACK
    t23.BarTransparency = 0.5
    t22[v61 + 1] = src.createElement(AutoCompleteSearchbar, t23, {
        src.createElement("UIStroke", {
            Transparency = 0.5,
            Thickness = 1,
            Color = ColorUtil.WHITE
        })
    })
    t20[v60 + 1] = src.createElement(Empty, t21, t22)

    local v67 = v14 > 0 and src.createElement(LockerCatalogFilterDropdown, {
        LayoutOrder = 3,
        Filter = all,
        SetFilter = all2,
        Size = UDim2.new(0.2, 0, 1, 0)
    })

    if v67 then
        t20[v60 + 2] = v67
    end

    t16[v58 + 1] = src.createElement(Empty, t17, t20)
    t16[v58 + 2] = v30

    return src.createFragment({
        Items = src.createElement("Frame", t15, t16)
    })
end

return {
    LockerEmoteItemsGrid = src2.new(src)(v4)
}
