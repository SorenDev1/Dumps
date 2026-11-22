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

local function v4(p1, p2) -- line: 19
    -- upvalues: Flamework (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), AutoCompleteSearchbar (copy), SearchbarShowImageFunc (copy), BedwarsAppIds (copy), BedwarsKitSkinMeta (copy), MAX_NEW_SKIN_AGE (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
    local useState, _, useValue = p2.useState, p2.useEffect, p2.useValue
    local v5, v6 = useState(v1.entries(BedwarsKitSkinMeta))
    local v7 = os.time()

    local function v8(p3) -- line: 25
        local _ = p3[1]
        local v9 = p3[2]

        return {
            key = v9.name,
            image = v9.renderImage
        }
    end

    local v10 = table.create(#v5)

    for v11, v12 in v5 do
        local _ = v11 - 1
        local _ = v12[1]
        local v13 = v12[2]

        v10[v11] = {
            key = v13.name,
            image = v13.renderImage
        }
    end

    local v14 = useValue(v10)
    local t1 = {}
    local n1 = 0

    for v15, v16 in v5 do
        local _ = v15 - 1
        local releaseTime = v16[2].releaseTime

        if releaseTime == nil then
            releaseTime = 0
        end

        if v7 - releaseTime <= MAX_NEW_SKIN_AGE == true then
            n1 += 1
            t1[n1] = v16
        end
    end

    local function v17(p4, p5) -- line: 59
        return (p4[2].kit or "") < (p5[2].kit or "")
    end

    table.sort(t1, v17)

    local t2 = {}
    local n2 = 0

    for v18, v19 in v5 do
        local _ = v18 - 1
        local releaseTime = v19[2].releaseTime

        if releaseTime == nil then
            releaseTime = 0
        end

        if v7 - releaseTime > MAX_NEW_SKIN_AGE == true then
            n2 += 1
            t2[n2] = v19
        end
    end

    local function v20(p6, p7) -- line: 82
        return (p6[2].kit or "") < (p7[2].kit or "")
    end

    table.sort(t2, v20)

    local function v21(p8) -- line: 87
        -- upvalues: Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
        KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
            kitSkin = p8
        }, {
            onOpen = function() -- onOpen | line: 91
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.LobbyHudController:unmountLobbyHud()
                KnitClient.Controllers.HotbarController:unmountHotbar()
            end,
            onClose = function() -- onClose | line: 95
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

    local t3 = {
        Size = UDim2.new(1, -16, 1, 0)
    }
    local t6 = {
        src.createElement(AutoCompleteSearchbar, {
            InputText = "",
            PlaceHolderText = "Kit Skin Name",
            Size = UDim2.fromScale(0.55, 0.08),
            Items = v14.value,
            OnTextChange = function(_, p10) -- OnTextChange | line: 115
                -- upvalues: v6 (copy), v1 (copy), BedwarsKitSkinMeta (copy)
                local v22 = v1.entries(BedwarsKitSkinMeta)
                local t5 = {}
                local n3 = 0

                for v23, v24 in v22 do
                    local _ = v23 - 1
                    local _ = v24[1]
                    local name = v24[2].name

                    if table.find(p10, name) ~= nil == true then
                        n3 += 1
                        t5[n3] = v24
                    end
                end

                v6(t5)
            end,
            ShowImage = SearchbarShowImageFunc.MANUAL,
            BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        })
    }
    local _ = #t6

    local function v25(p11, p12) -- line: 141
        -- upvalues: p1 (copy), v21 (copy), src (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
        local v26 = p11[1]
        local v27 = p11[2]

        if not v27.product then
            return nil
        end

        return src.createElement(RobuxStoreItemShowcaseCard, {
            AspectRatio = 0.74,
            New = true,
            Title = v27.name,
            Image = v27.renderImage,
            Product = {
                Price = v27.product.priceRobux,
                ProductId = v27.product.devProductId,
                GiftType = v26,
                ProductType = RobuxProductType.DevProduct
            },
            IsOwned = table.find(p1.OwnedKitSkins, v26) ~= nil,
            GamepadShouldAutoSelect = p12 == 0,
            OnClick = function() -- OnClick | line: 160
                -- upvalues: v26 (copy), v21 (copy)
                return v21(v26)
            end
        })
    end

    local t8 = {}
    local n4 = 0

    for v28, v29 in t1 do
        local v30 = v25(v29, v28 - 1, t1)

        if v30 ~= nil then
            n4 += 1
            t8[n4] = v30
        end
    end

    local t9 = {
        Size = UDim2.fromScale(1, 0.9),
        Position = UDim2.fromScale(0, 0.1)
    }
    local t10 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 4,
            SortOrder = "LayoutOrder",
            CellSize = UDim2.new(0.25, -9, 0, 200),
            CellPadding = UDim2.new(0, 12, 0, 10)
        })
    }
    local v31 = #t10

    for v32, v33 in t8 do
        t10[v31 + v32] = v33
    end

    local v34 = #t10

    local function v35(p13, p14) -- line: 194
        -- upvalues: p1 (copy), t1 (copy), v21 (copy), src (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
        local v36 = p13[1]
        local v37 = p13[2]

        if not v37.product then
            return nil
        end

        return src.createElement(RobuxStoreItemShowcaseCard, {
            AspectRatio = 0.74,
            Title = v37.name,
            Image = v37.renderImage,
            Product = {
                Price = v37.product.priceRobux,
                ProductId = v37.product.devProductId,
                GiftType = v36,
                ProductType = RobuxProductType.DevProduct
            },
            IsOwned = table.find(p1.OwnedKitSkins, v36) ~= nil,
            GamepadShouldAutoSelect = not (#t1 > 0) and p14 == 0,
            OnClick = function() -- OnClick | line: 212
                -- upvalues: v36 (copy), v21 (copy)
                return v21(v36)
            end
        })
    end

    local t12 = {}
    local n5 = 0

    for v38, v39 in t2 do
        local v40 = v35(v39, v38 - 1, t2)

        if v40 ~= nil then
            n5 += 1
            t12[n5] = v40
        end
    end

    for v41, v42 in t12 do
        t10[v34 + v41] = v42
    end

    t6.ListContainer = src.createElement(Empty, t9, t10)

    return src.createFragment({
        KitSkinList = src.createElement(Empty, t3, t6)
    })
end

local v43 = src2.new(src)(v4)

return {
    KitSkinStoreList = src3.connect(function(p15, p16) -- line: 237
        local t13 = {}

        for v44, v45 in p16 do
            t13[v44] = v45
        end

        t13.OwnedKitSkins = p15.Bedwars.ownedKitSkins

        return t13
    end)(v43)
}
