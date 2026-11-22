-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local SquareCheckBoxTextButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "square-check-box-text-button").SquareCheckBoxTextButton
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta")
local BedwarsKitSkinMeta, getSkinsForKit = v1.BedwarsKitSkinMeta, v1.getSkinsForKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local KitDetailsItemListContainer = RuntimeLib.import(script, script.Parent.Parent, "kit-details-item-list-container").KitDetailsItemListContainer
local KitDetailsInfoCardButtons = RuntimeLib.import(script, script.Parent, "kit-details-info-card-buttons", "kit-details-info-card-buttons").KitDetailsInfoCardButtons
local KitDetailsKitInfoCard = RuntimeLib.import(script, script.Parent, "kit-details-kit-info-card").KitDetailsKitInfoCard
local KitDetailsKitSkinCard = RuntimeLib.import(script, script.Parent, "kit-details-kit-skin-card").KitDetailsKitSkinCard
local KitDetailsSkinVariantSelect = RuntimeLib.import(script, script.Parent, "kit-details-skin-variant-select").KitDetailsSkinVariantSelect

local function v2(p1, p2) -- line: 18
    -- upvalues: Empty (copy), src (copy), SquareCheckBoxTextButton (copy), ClientStore (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), getSkinsForKit (copy), default (copy), KitDetailsItemListContainer (copy), KitDetailsInfoCardButtons (copy), KitDetailsKitInfoCard (copy), KitDetailsKitSkinCard (copy), KitDetailsSkinVariantSelect (copy)
    local _ = p2.useState
    local v3 = if p1.SelectedKit then getSkinsForKit(p1.SelectedKit) else nil
    local t1 = {
        BedwarsKitSkin.DEFAULT
    }
    local v4 = #t1
    local v5 = v3 or {}

    table.move(v5, 1, #v5, v4 + 1, t1)

    local function v6(p3) -- line: 28
        -- upvalues: BedwarsKitSkinMeta (copy)
        local variantOfSkin = BedwarsKitSkinMeta[p3].variantOfSkin

        if variantOfSkin ~= nil then
            variantOfSkin = variantOfSkin.parentSkin
        end

        if variantOfSkin then
            return variantOfSkin == p3
        end

        return true
    end

    local t2 = {}
    local n1 = 0

    for v7, v8 in t1 do
        local _ = v7 - 1
        local variantOfSkin = BedwarsKitSkinMeta[v8].variantOfSkin

        if variantOfSkin ~= nil then
            variantOfSkin = variantOfSkin.parentSkin
        end

        if (not variantOfSkin or variantOfSkin == v8) == true then
            n1 += 1
            t2[n1] = v8
        end
    end

    local v9 = if p1.SelectedKitSkin then BedwarsKitSkinMeta[p1.SelectedKitSkin] else nil
    local t3 = {}

    for v10, v11 in p1 do
        t3[v10] = v11
    end

    t3.SelectedKit = nil
    t3.SelectedKitSkin = nil
    t3.SetSelectedKitSkin = nil
    t3.SelectedKitBundle = nil
    t3.store = nil

    local t4 = {}

    for v12, v13 in t3 do
        t4[v12] = v13
    end

    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(KitDetailsKitInfoCard, {
            Size = UDim2.fromScale(1, 0.5),
            SelectedKit = p1.SelectedKit,
            SelectedKitSkin = p1.SelectedKitSkin,
            SelectedKitBundle = p1.SelectedKitBundle
        })
    }
    local v14 = #t5
    local v15 = p1.SelectedKit and src.createElement(KitDetailsInfoCardButtons, {
        Size = UDim2.fromScale(1, 0.175),
        SelectedKit = p1.SelectedKit,
        store = p1.store
    })

    if v15 then
        t5[v14 + 1] = v15
    end

    local v16 = #t5
    local v17 = t2 ~= nil and p1.SelectedKit

    if v17 then
        local t6 = {
            Size = UDim2.fromScale(1, 0.325)
        }
        local t7 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 5)
            })
        }
        local v18 = #t7
        local SelectedKitSkin = p1.SelectedKitSkin

        if SelectedKitSkin then
            SelectedKitSkin = if v9 ~= nil then v9.variantOfSkin else v9
            SelectedKitSkin = SelectedKitSkin and src.createElement(KitDetailsSkinVariantSelect, {
                Size = UDim2.fromScale(0.5, 1),
                SelectedKitSkin = p1.SelectedKitSkin,
                SetSelectedSkin = p1.SetSelectedKitSkin,
                store = p1.store
            })
        end

        local t9 = {
            Size = UDim2.fromScale(1, 0.1)
        }
        local t10 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement(SquareCheckBoxTextButton, {
                Selectable = true,
                Size = UDim2.fromScale(0.5, 1),
                Text = {
                    Text = "Use Kit Skin",
                    Bold = true,
                    TextXAlignment = Enum.TextXAlignment.Left
                },
                Checked = p1.store.Bedwars.useKitSkin,
                OnChecked = function(p4) -- OnChecked | line: 141
                    -- upvalues: ClientStore (copy), default (copy)
                    default.Client:Get("BedwarsSetUseKitSkin"):CallServerAsync({
                        useKitSkin = p4
                    }):andThen(function() -- line: 145
                    end):catch(function(p5) -- line: 146
                        warn(p5)
                    end)
                    ClientStore:dispatch({
                        type = "SetUseKitSkin",
                        useKitSkin = p4
                    })
                end,
                UIListLayoutProps = {
                    HorizontalAlignment = Enum.HorizontalAlignment.Left
                }
            })
        }
        local v19 = #t10

        if SelectedKitSkin then
            t10[v19 + 1] = SelectedKitSkin
        end

        t7[v18 + 1] = src.createElement(Empty, t9, t10)
        t7[v18 + 2] = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.9)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 5)
            }),
            src.createElement(KitDetailsItemListContainer, {
                CellPadding = 10,
                Size = UDim2.fromScale(1, 1),
                CalculateCellSize = function(p6, p7) -- CalculateCellSize | line: 173
                    return UDim2.fromOffset(p6.X / 3.5 - 10, p6.Y - p7 - 10)
                end,
                CanvasOffset = function(p8, _) -- CanvasOffset | line: 176
                    return Vector2.new(p8.X / 3.5 * 0.05, 0)
                end,
                SetItems = function(p10) -- SetItems | line: 179
                    -- upvalues: p1 (copy), t2 (copy), src (copy), KitDetailsKitSkinCard (copy)
                    local function v22(p11) -- line: 181
                        -- upvalues: p10 (copy), p1 (copy), src (copy), KitDetailsKitSkinCard (copy)
                        return src.createElement(KitDetailsKitSkinCard, {
                            store = p1.store,
                            Size = p10,
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Kit = p1.SelectedKit,
                            Skin = p11,
                            SelectedKitSkin = p1.SelectedKitSkin,
                            SetSelectedKitSkin = p1.SetSelectedKitSkin
                        })
                    end

                    local v23 = table.create(#t2)

                    for v24, v25 in t2 do
                        v23[v24] = v22(v25, v24 - 1, t2)
                    end

                    return v23
                end
            })
        })
        v17 = src.createElement(Empty, t6, t7)
    end

    if v17 then
        t5[v16 + 1] = v17
    end

    return src.createElement(Empty, t4, t5)
end

return {
    KitDetailsLeftContainer = src2.new(src)(v2)
}
