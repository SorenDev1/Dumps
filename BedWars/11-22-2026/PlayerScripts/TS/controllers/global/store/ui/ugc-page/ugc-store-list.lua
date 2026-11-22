-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar")
local AutoCompleteSearchbar, SearchbarShowImageFunc = v2.AutoCompleteSearchbar, v2.SearchbarShowImageFunc
local MAX_NEW_SKIN_AGE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").MAX_NEW_SKIN_AGE
local RobuxProductType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "store-consts").RobuxProductType
local UgcMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ugc", "ugc-meta").UgcMeta
local RobuxStoreItemShowcaseCard = RuntimeLib.import(script, script.Parent.Parent, "robux-store-item-showcase-card").RobuxStoreItemShowcaseCard

local function v3(p1, p2) -- line: 18
    -- upvalues: DeviceUtil (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), AutoCompleteSearchbar (copy), SearchbarShowImageFunc (copy), MAX_NEW_SKIN_AGE (copy), RobuxProductType (copy), UgcMeta (copy), RobuxStoreItemShowcaseCard (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local v4, v5 = useState(v1.entries(UgcMeta))
    local v6 = os.time()

    useEffect(function() -- line: 24
        -- upvalues: DeviceUtil (copy), KnitClient (copy)
        if not DeviceUtil.isHoarceKat() and not KnitClient.Controllers.UgcController:hasRequestedOwnedUgcData() then
            KnitClient.Controllers.UgcController:requestOwnedUgcData()
        end
    end, {})

    local function v7(p3) -- line: 31
        local _ = p3[1]
        local v8 = p3[2]

        return {
            key = v8.name,
            image = v8.image.render
        }
    end

    local v9 = table.create(#v4)

    for v10, v11 in v4 do
        local _ = v10 - 1
        local _ = v11[1]
        local v12 = v11[2]

        v9[v10] = {
            key = v12.name,
            image = v12.image.render
        }
    end

    local v13 = useValue(v9)
    local t1 = {}
    local n1 = 0

    for v14, v15 in v4 do
        local _ = v14 - 1
        local releaseTime = v15[2].releaseTime

        if releaseTime == nil then
            releaseTime = 0
        end

        if v6 - releaseTime <= MAX_NEW_SKIN_AGE == true then
            n1 += 1
            t1[n1] = v15
        end
    end

    local function v16(p4, p5) -- line: 65
        local name = p4[2].name

        if name == nil then
            name = ""
        end

        local name2 = p5[2].name

        if name2 == nil then
            name2 = ""
        end

        return name < name2
    end

    table.sort(t1, v16)

    local t2 = {}
    local n2 = 0

    for v17, v18 in v4 do
        local _ = v17 - 1
        local releaseTime = v18[2].releaseTime

        if releaseTime == nil then
            releaseTime = 0
        end

        if v6 - releaseTime > MAX_NEW_SKIN_AGE == true then
            n2 += 1
            t2[n2] = v18
        end
    end

    local function v19(p6, p7) -- line: 96
        local name = p6[2].name

        if name == nil then
            name = ""
        end

        local name2 = p7[2].name

        if name2 == nil then
            name2 = ""
        end

        return name < name2
    end

    table.sort(t2, v19)

    local t3 = {
        Size = UDim2.new(1, -16, 1, 0)
    }
    local t6 = {
        src.createElement(AutoCompleteSearchbar, {
            InputText = "",
            PlaceHolderText = "Name",
            Size = UDim2.fromScale(0.55, 0.08),
            Items = v13.value,
            OnTextChange = function(_, p9) -- OnTextChange | line: 118
                -- upvalues: v5 (copy), v1 (copy), UgcMeta (copy)
                local v20 = v1.entries(UgcMeta)
                local t5 = {}
                local n3 = 0

                for v21, v22 in v20 do
                    local _ = v21 - 1
                    local _ = v22[1]
                    local name = v22[2].name

                    if table.find(p9, name) ~= nil == true then
                        n3 += 1
                        t5[n3] = v22
                    end
                end

                v5(t5)
            end,
            ShowImage = SearchbarShowImageFunc.MANUAL,
            BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        })
    }
    local _ = #t6

    local function v23(p10, p11) -- line: 144
        -- upvalues: p1 (copy), src (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
        local v24 = p10[1]
        local v25 = p10[2]

        return src.createElement(RobuxStoreItemShowcaseCard, {
            AspectRatio = 0.74,
            New = true,
            Title = v25.name .. (v25.limited and " (LIMITED)" or ""),
            Image = v25.image.render,
            Product = {
                Price = v25.basePrice,
                UgcType = v24,
                ProductType = RobuxProductType.BedwarsUGC
            },
            IsOwned = table.find(p1.OwnedUGC, v24) ~= nil,
            ProductImageProps = {
                ImageTransparency = v25.robuxStoreDisablePurchase and 0.36 or 0
            },
            DisablePurchase = v25.robuxStoreDisablePurchase,
            GamepadShouldAutoSelect = p11 == 0
        })
    end

    local t9 = {}
    local n4 = 0

    for v26, v27 in t1 do
        local v28 = v23(v27, v26 - 1, t1)

        if v28 ~= nil then
            n4 += 1
            t9[n4] = v28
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
    local v29 = #t11

    for v30, v31 in t9 do
        t11[v29 + v30] = v31
    end

    local v32 = #t11

    local function v33(p12, p13) -- line: 194
        -- upvalues: p1 (copy), t1 (copy), src (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
        local v34 = p12[1]
        local v35 = p12[2]

        return src.createElement(RobuxStoreItemShowcaseCard, {
            AspectRatio = 0.74,
            Title = v35.name .. (v35.limited and " (LIMITED)" or ""),
            Image = v35.image.render,
            Product = {
                Price = v35.basePrice,
                UgcType = v34,
                ProductType = RobuxProductType.BedwarsUGC
            },
            IsOwned = table.find(p1.OwnedUGC, v34) ~= nil,
            ProductImageProps = {
                ImageTransparency = v35.robuxStoreDisablePurchase and 0.36 or 0
            },
            DisablePurchase = v35.robuxStoreDisablePurchase,
            GamepadShouldAutoSelect = not (#t1 > 0) and p13 == 0
        })
    end

    local t14 = {}
    local n5 = 0

    for v36, v37 in t2 do
        local v38 = v33(v37, v36 - 1, t2)

        if v38 ~= nil then
            n5 += 1
            t14[n5] = v38
        end
    end

    for v39, v40 in t14 do
        t11[v32 + v39] = v40
    end

    t6.ListContainer = src.createElement(Empty, t10, t11)

    return src.createFragment({
        ItemListContainer = src.createElement(Empty, t3, t6)
    })
end

local v41 = src2.new(src)(v3)

return {
    UGCStoreList = src3.connect(function(p14, p15) -- line: 234
        local t15 = {}

        for v42, v43 in p15 do
            t15[v42] = v43
        end

        t15.OwnedUGC = p14.Lobby.ownedUGC

        return t15
    end)(v41)
}
