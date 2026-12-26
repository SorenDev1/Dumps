-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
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

local function v2(p1, p2) -- line: 21
    -- upvalues: DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), SquareCheckBoxTextButton (copy), ClientStore (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), getSkinsForKit (copy), default (copy), KitDetailsItemListContainer (copy), KitDetailsInfoCardButtons (copy), KitDetailsKitInfoCard (copy), KitDetailsKitSkinCard (copy), KitDetailsSkinVariantSelect (copy)
    local _ = p2.useState
    local v3 = if p1.SelectedKit then getSkinsForKit(p1.SelectedKit) else nil
    local t1 = {
        BedwarsKitSkin.DEFAULT
    }
    local v4 = #t1
    local v5 = v3 or {}

    table.move(v5, 1, #v5, v4 + 1, t1)

    local function v6(p3) -- line: 31
        -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKitSkinMeta (copy)
        if BedwarsKitSkinMeta[p3].hideInShop then
            local v7

            if DeviceUtil.isHoarceKat() then
                local ownedKitSkins = p1.store.Bedwars.ownedKitSkins

                v7 = table.find(ownedKitSkins, p3) ~= nil
            else
                v7 = KnitClient.Controllers.UnlockController:isKitSkinUnlocked(p3)
            end

            if not v7 then
                return false
            end
        end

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

    for v8, v9 in t1 do
        if v6(v9, v8 - 1, t1) == true then
            n1 += 1
            t2[n1] = v9
        end
    end

    local v10 = if p1.SelectedKitSkin then BedwarsKitSkinMeta[p1.SelectedKitSkin] else nil
    local t3 = {}

    for v11, v12 in p1 do
        t3[v11] = v12
    end

    t3.SelectedKit = nil
    t3.SelectedKitSkin = nil
    t3.SetSelectedKitSkin = nil
    t3.SelectedKitBundle = nil
    t3.store = nil

    local t4 = {}

    for v13, v14 in t3 do
        t4[v13] = v14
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
    local v15 = #t5
    local v16 = p1.SelectedKit and src.createElement(KitDetailsInfoCardButtons, {
        Size = UDim2.fromScale(1, 0.175),
        SelectedKit = p1.SelectedKit,
        store = p1.store
    })

    if v16 then
        t5[v15 + 1] = v16
    end

    local v17 = #t5
    local v18 = t2 ~= nil and p1.SelectedKit

    if v18 then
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
        local v19 = #t7
        local SelectedKitSkin = p1.SelectedKitSkin

        if SelectedKitSkin then
            SelectedKitSkin = if v10 ~= nil then v10.variantOfSkin else v10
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
                OnChecked = function(p4) -- OnChecked | line: 158
                    -- upvalues: ClientStore (copy), default (copy)
                    default.Client:Get("BedwarsSetUseKitSkin"):CallServerAsync({
                        useKitSkin = p4
                    }):andThen(function() -- line: 162
                    end):catch(function(p5) -- line: 163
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
        local v20 = #t10

        if SelectedKitSkin then
            t10[v20 + 1] = SelectedKitSkin
        end

        t7[v19 + 1] = src.createElement(Empty, t9, t10)
        t7[v19 + 2] = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.9)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 5)
            }),
            src.createElement(KitDetailsItemListContainer, {
                CellPadding = 10,
                Size = UDim2.fromScale(1, 1),
                CalculateCellSize = function(p6, p7) -- CalculateCellSize | line: 190
                    return UDim2.fromOffset(p6.X / 3.5 - 10, p6.Y - p7 - 10)
                end,
                CanvasOffset = function(p8, _) -- CanvasOffset | line: 193
                    return Vector2.new(p8.X / 3.5 * 0.05, 0)
                end,
                SetItems = function(p10) -- SetItems | line: 196
                    -- upvalues: p1 (copy), t2 (copy), src (copy), KitDetailsKitSkinCard (copy)
                    local function v23(p11) -- line: 198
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

                    local v25 = table.create(#t2)

                    for v26, v27 in t2 do
                        v25[v26] = v23(v27, v26 - 1, t2)
                    end

                    return v25
                end
            })
        })
        v18 = src.createElement(Empty, t6, t7)
    end

    if v18 then
        t5[v17 + 1] = v18
    end

    return src.createElement(Empty, t4, t5)
end

return {
    KitDetailsLeftContainer = src2.new(src)(v2)
}
