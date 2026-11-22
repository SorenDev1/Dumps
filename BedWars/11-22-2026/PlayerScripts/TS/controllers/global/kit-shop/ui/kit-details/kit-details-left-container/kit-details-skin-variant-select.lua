-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, DropdownComponent = out.ColorUtil, out.DeviceUtil, out.DropdownComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit

local function v2(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), DropdownComponent (copy), KnitClient (copy), v1 (copy), src (copy), ClientStore (copy), BedwarsKitSkinMeta (copy), BedwarsKit (copy)
    local _ = p2.useState
    local SelectedKitSkin = p1.SelectedKitSkin
    local variantOfSkin = BedwarsKitSkinMeta[SelectedKitSkin].variantOfSkin

    if variantOfSkin ~= nil then
        variantOfSkin = variantOfSkin.parentSkin
    end

    if variantOfSkin ~= nil then
        SelectedKitSkin = variantOfSkin
    end

    local v3 = v1.entries(BedwarsKitSkinMeta)
    local t1 = {}
    local n1 = 0

    for v4, v5 in v3 do
        local _ = v4 - 1
        local _ = v5[1]
        local variantOfSkin = v5[2].variantOfSkin

        if variantOfSkin ~= nil then
            variantOfSkin = variantOfSkin.parentSkin
        end

        if variantOfSkin == SelectedKitSkin == true then
            n1 += 1
            t1[n1] = v5
        end
    end

    local function v6(p3, p4) -- line: 46
        local variantValue = p3[2].variantOfSkin.variantValue

        if variantValue == nil then
            variantValue = 0
        end

        local variantValue2 = p4[2].variantOfSkin.variantValue

        if variantValue2 == nil then
            variantValue2 = 0
        end

        return variantValue < variantValue2
    end

    table.sort(t1, v6)

    local function v7(p5) -- line: 59
        -- upvalues: p1 (copy), SelectedKitSkin (ref), DeviceUtil (copy), KnitClient (copy)
        local v8 = p5[1]
        local v9 = p5[2]
        local variantOfSkin = v9.variantOfSkin

        if variantOfSkin ~= nil then
            variantOfSkin = variantOfSkin.parentSkin
        end

        if variantOfSkin == SelectedKitSkin then
            local v10 = if DeviceUtil.isHoarceKat() then table.find(p1.store.Bedwars.ownedKitSkins, v8) ~= nil else KnitClient.Controllers.UnlockController:isKitSkinUnlocked(v8)

            return {
                text = v9.variantOfSkin.variantName,
                icon = v9.variantOfSkin.variantIconColor,
                value = v8,
                locked = not v10
            }
        end
    end

    local t2 = {}
    local n2 = 0

    for v11, v12 in t1 do
        local v13 = v7(v12, v11 - 1, t1)

        if v13 ~= nil then
            n2 += 1
            t2[n2] = v13
        end
    end

    local v14

    for v15, v16 in t2 do
        local _ = v15 - 1

        if v16.value == p1.SelectedKitSkin == true then
            v14 = v16
            break
        end

        v14 = nil
    end

    if not v14 then
        v14 = nil

        for v17, v18 in t2 do
            local _ = v17 - 1

            if v18.value == SelectedKitSkin == true then
                v14 = v18
                break
            end

            v14 = nil
        end
    end

    local t3 = {
        ButtonTransparency = 0.5,
        Size = p1.Size,
        ButtonColor = ColorUtil.BLACK,
        DefaultItem = v14
    }

    t3.PlaceholderText = if v14 ~= nil then v14.text else v14
    t3.Items = t2

    t3.OnItemSelected = function(p6) -- line: 128
        -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy), BedwarsKitSkinMeta (copy), BedwarsKit (copy)
        p1.SetSelectedSkin(p6)

        local v19 = BedwarsKitSkinMeta[p6]

        if not v19.kit then
            return nil
        end

        local v20 = not not (p1.store.Bedwars.equippedKitSkins and p6 == p1.store.Bedwars.equippedKitSkins[v19.kit or BedwarsKit.NONE])
        local v21

        if DeviceUtil.isHoarceKat() then
            local ownedKitSkins = p1.store.Bedwars.ownedKitSkins

            v21 = table.find(ownedKitSkins, p6) ~= nil
        else
            v21 = KnitClient.Controllers.UnlockController:isKitSkinUnlocked(p6)
        end

        if v21 and not v20 then
            if DeviceUtil.isHoarceKat() then
                ClientStore:dispatch({
                    type = "EquipKitSkin",
                    kit = v19.kit,
                    kitSkin = p6
                })
            else
                KnitClient.Controllers.KitSkinController:equipKitSkin(v19.kit, p6)
            end
        end
    end

    t3.LayoutOrder = p1.LayoutOrder

    return src.createFragment({
        KitShopVariantSelectDropdownComponent = src.createElement(DropdownComponent, t3, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIStroke", {
                Thickness = 1,
                Color = ColorUtil.WHITE
            })
        })
    })
end

return {
    KitDetailsSkinVariantSelect = src2.new(src)(v2)
}
