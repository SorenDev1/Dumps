-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar")
local AutoCompleteSearchbar, SearchbarShowImageFunc = v2.AutoCompleteSearchbar, v2.SearchbarShowImageFunc
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta")
local BedwarsKitSkinMeta, MAX_NEW_SKIN_AGE = v3.BedwarsKitSkinMeta, v3.MAX_NEW_SKIN_AGE
local RobuxProductType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "store-consts").RobuxProductType
local RobuxStoreItemShowcaseCard = RuntimeLib.import(script, script.Parent.Parent, "robux-store-item-showcase-card").RobuxStoreItemShowcaseCard
local v4 = v1.entries(BedwarsKitSkinMeta)

local function v5(p1) -- line: 20
    local _ = p1[1]

    return not p1[2].hideInShop
end

local t1 = {}
local n1 = 0

for v6, v7 in v4 do
    local _ = v6 - 1
    local _ = v7[1]

    if not v7[2].hideInShop == true then
        n1 += 1
        t1[n1] = v7
    end
end

local function v8(p2, p3) -- line: 36
    -- upvalues: Flamework (copy), Empty (copy), KnitClient (copy), src (copy), AutoCompleteSearchbar (copy), SearchbarShowImageFunc (copy), BedwarsAppIds (copy), MAX_NEW_SKIN_AGE (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy), t1 (copy)
    local useState, _, useValue = p3.useState, p3.useEffect, p3.useValue
    local v9, v10 = useState(t1)
    local v11 = os.time()

    local function v12(p4) -- line: 42
        local _ = p4[1]
        local v13 = p4[2]

        return {
            key = v13.name,
            image = v13.renderImage
        }
    end

    local v15 = table.create(#t1)

    for v16, v17 in t1 do
        local _ = v16 - 1
        local _ = v17[1]
        local v18 = v17[2]

        v15[v16] = {
            key = v18.name,
            image = v18.renderImage
        }
    end

    local v19 = useValue(v15)
    local t2 = {}
    local n2 = 0

    for v20, v21 in v9 do
        local _ = v20 - 1
        local releaseTime = v21[2].releaseTime

        if releaseTime == nil then
            releaseTime = 0
        end

        if v11 - releaseTime <= MAX_NEW_SKIN_AGE == true then
            n2 += 1
            t2[n2] = v21
        end
    end

    local function v22(p5, p6) -- line: 76
        return (p5[2].kit or "") < (p6[2].kit or "")
    end

    table.sort(t2, v22)

    local t3 = {}
    local n3 = 0

    for v23, v24 in v9 do
        local _ = v23 - 1
        local releaseTime = v24[2].releaseTime

        if releaseTime == nil then
            releaseTime = 0
        end

        if v11 - releaseTime > MAX_NEW_SKIN_AGE == true then
            n3 += 1
            t3[n3] = v24
        end
    end

    local function v25(p7, p8) -- line: 99
        return (p7[2].kit or "") < (p8[2].kit or "")
    end

    table.sort(t3, v25)

    local function v26(p9) -- line: 104
        -- upvalues: Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
        KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
            kitSkin = p9
        }, {
            onOpen = function() -- onOpen | line: 108
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.LobbyHudController:unmountLobbyHud()
                KnitClient.Controllers.HotbarController:unmountHotbar()
            end,
            onClose = function() -- onClose | line: 112
                -- upvalues: Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.STORE_MENU_APP, {
                    DefaultPageId = "KitSkins",
                    AppId = BedwarsAppIds.STORE_MENU_APP
                })
                KnitClient.Controllers.LobbyHudController:unmountLobbyHud()
                KnitClient.Controllers.HotbarController:unmountHotbar()
                KnitClient.Controllers.LockerPreviewController:closePreview()
            end
        })
    end

    local t4 = {
        Size = UDim2.new(1, -16, 1, 0)
    }
    local t7 = {
        src.createElement(AutoCompleteSearchbar, {
            InputText = "",
            PlaceHolderText = "Kit Skin Name",
            Size = UDim2.fromScale(0.55, 0.08),
            Items = v19.value,
            OnTextChange = function(_, p11) -- OnTextChange | line: 132
                -- upvalues: v10 (copy), t1 (copy)
                local t6 = {}
                local n4 = 0

                for v27, v28 in t1 do
                    local _ = v27 - 1
                    local _ = v28[1]
                    local name = v28[2].name

                    if table.find(p11, name) ~= nil == true then
                        n4 += 1
                        t6[n4] = v28
                    end
                end

                v10(t6)
            end,
            ShowImage = SearchbarShowImageFunc.MANUAL,
            BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        })
    }
    local _ = #t7

    local function v29(p12, p13) -- line: 157
        -- upvalues: p2 (copy), v26 (copy), src (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
        local v30 = p12[1]
        local v31 = p12[2]

        if not v31.product then
            return nil
        end

        return src.createElement(RobuxStoreItemShowcaseCard, {
            AspectRatio = 0.74,
            New = true,
            Title = v31.name,
            Image = v31.renderImage,
            Product = {
                Price = v31.product.priceRobux,
                ProductId = v31.product.devProductId,
                GiftType = v30,
                ProductType = RobuxProductType.DevProduct
            },
            IsOwned = table.find(p2.OwnedKitSkins, v30) ~= nil,
            GamepadShouldAutoSelect = p13 == 0,
            OnClick = function() -- OnClick | line: 176
                -- upvalues: v30 (copy), v26 (copy)
                return v26(v30)
            end
        })
    end

    local t9 = {}
    local n5 = 0

    for v32, v33 in t2 do
        local v34 = v29(v33, v32 - 1, t2)

        if v34 ~= nil then
            n5 += 1
            t9[n5] = v34
        end
    end

    local t10 = {
        Size = UDim2.fromScale(1, 0.9),
        Position = UDim2.fromScale(0, 0.1)
    }
    local t11 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 4,
            SortOrder = "LayoutOrder",
            CellSize = UDim2.new(0.25, -9, 0, 200),
            CellPadding = UDim2.new(0, 12, 0, 10)
        })
    }
    local v35 = #t11

    for v36, v37 in t9 do
        t11[v35 + v36] = v37
    end

    local v38 = #t11

    local function v39(p14, p15) -- line: 210
        -- upvalues: p2 (copy), t2 (copy), v26 (copy), src (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
        local v40 = p14[1]
        local v41 = p14[2]

        if not v41.product then
            return nil
        end

        return src.createElement(RobuxStoreItemShowcaseCard, {
            AspectRatio = 0.74,
            Title = v41.name,
            Image = v41.renderImage,
            Product = {
                Price = v41.product.priceRobux,
                ProductId = v41.product.devProductId,
                GiftType = v40,
                ProductType = RobuxProductType.DevProduct
            },
            IsOwned = table.find(p2.OwnedKitSkins, v40) ~= nil,
            GamepadShouldAutoSelect = not (#t2 > 0) and p15 == 0,
            OnClick = function() -- OnClick | line: 228
                -- upvalues: v40 (copy), v26 (copy)
                return v26(v40)
            end
        })
    end

    local t13 = {}
    local n6 = 0

    for v42, v43 in t3 do
        local v44 = v39(v43, v42 - 1, t3)

        if v44 ~= nil then
            n6 += 1
            t13[n6] = v44
        end
    end

    for v45, v46 in t13 do
        t11[v38 + v45] = v46
    end

    t7.ListContainer = src.createElement(Empty, t10, t11)

    return src.createFragment({
        KitSkinList = src.createElement(Empty, t4, t7)
    })
end

local v47 = src2.new(src)(v8)

return {
    KitSkinStoreList = src3.connect(function(p16, p17) -- line: 253
        local t14 = {}

        for v48, v49 in p17 do
            t14[v48] = v49
        end

        t14.OwnedKitSkins = p16.Bedwars.ownedKitSkins

        return t14
    end)(v47)
}
