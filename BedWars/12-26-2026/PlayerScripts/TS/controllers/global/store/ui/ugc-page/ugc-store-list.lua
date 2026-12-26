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

    local v10 = table.create(#v4)

    for v11, v12 in v4 do
        local _ = v11 - 1
        local _ = v12[1]
        local v13 = v12[2]

        v10[v11] = {
            key = v13.name,
            image = v13.image.render
        }
    end

    local v14 = useValue(v10)
    local t1 = {}
    local n1 = 0

    for v15, v16 in v4 do
        local _ = v15 - 1
        local releaseTime = v16[2].releaseTime

        if releaseTime == nil then
            releaseTime = 0
        end

        if v6 - releaseTime <= MAX_NEW_SKIN_AGE == true then
            n1 += 1
            t1[n1] = v16
        end
    end

    local function v17(p4, p5) -- line: 65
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

    table.sort(t1, v17)

    local t2 = {}
    local n2 = 0

    for v18, v19 in v4 do
        local _ = v18 - 1
        local releaseTime = v19[2].releaseTime

        if releaseTime == nil then
            releaseTime = 0
        end

        if v6 - releaseTime > MAX_NEW_SKIN_AGE == true then
            n2 += 1
            t2[n2] = v19
        end
    end

    local function v20(p6, p7) -- line: 96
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

    table.sort(t2, v20)

    local t3 = {
        Size = UDim2.new(1, -16, 1, 0)
    }
    local t6 = {
        src.createElement(AutoCompleteSearchbar, {
            InputText = "",
            PlaceHolderText = "Name",
            Size = UDim2.fromScale(0.55, 0.08),
            Items = v14.value,
            OnTextChange = function(_, p9) -- OnTextChange | line: 118
                -- upvalues: v5 (copy), v1 (copy), UgcMeta (copy)
                local v21 = v1.entries(UgcMeta)
                local t5 = {}
                local n3 = 0

                for v22, v23 in v21 do
                    local _ = v22 - 1
                    local _ = v23[1]
                    local name = v23[2].name

                    if table.find(p9, name) ~= nil == true then
                        n3 += 1
                        t5[n3] = v23
                    end
                end

                v5(t5)
            end,
            ShowImage = SearchbarShowImageFunc.MANUAL,
            BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        })
    }
    local _ = #t6

    local function v24(p10, p11) -- line: 144
        -- upvalues: p1 (copy), src (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
        local v25 = p10[1]
        local v26 = p10[2]

        return src.createElement(RobuxStoreItemShowcaseCard, {
            AspectRatio = 0.74,
            New = true,
            Title = v26.name .. (v26.limited and " (LIMITED)" or ""),
            Image = v26.image.render,
            Product = {
                Price = v26.basePrice,
                UgcType = v25,
                ProductType = RobuxProductType.BedwarsUGC
            },
            IsOwned = table.find(p1.OwnedUGC, v25) ~= nil,
            ProductImageProps = {
                ImageTransparency = v26.robuxStoreDisablePurchase and 0.36 or 0
            },
            DisablePurchase = v26.robuxStoreDisablePurchase,
            GamepadShouldAutoSelect = p11 == 0
        })
    end

    local t9 = {}
    local n4 = 0

    for v27, v28 in t1 do
        local v29 = v24(v28, v27 - 1, t1)

        if v29 ~= nil then
            n4 += 1
            t9[n4] = v29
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
    local v30 = #t11

    for v31, v32 in t9 do
        t11[v30 + v31] = v32
    end

    local v33 = #t11

    local function v34(p12, p13) -- line: 194
        -- upvalues: p1 (copy), t1 (copy), src (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
        local v35 = p12[1]
        local v36 = p12[2]

        return src.createElement(RobuxStoreItemShowcaseCard, {
            AspectRatio = 0.74,
            Title = v36.name .. (v36.limited and " (LIMITED)" or ""),
            Image = v36.image.render,
            Product = {
                Price = v36.basePrice,
                UgcType = v35,
                ProductType = RobuxProductType.BedwarsUGC
            },
            IsOwned = table.find(p1.OwnedUGC, v35) ~= nil,
            ProductImageProps = {
                ImageTransparency = v36.robuxStoreDisablePurchase and 0.36 or 0
            },
            DisablePurchase = v36.robuxStoreDisablePurchase,
            GamepadShouldAutoSelect = not (#t1 > 0) and p13 == 0
        })
    end

    local t14 = {}
    local n5 = 0

    for v37, v38 in t2 do
        local v39 = v34(v38, v37 - 1, t2)

        if v39 ~= nil then
            n5 += 1
            t14[n5] = v39
        end
    end

    for v40, v41 in t14 do
        t11[v33 + v40] = v41
    end

    t6.ListContainer = src.createElement(Empty, t10, t11)

    return src.createFragment({
        ItemListContainer = src.createElement(Empty, t3, t6)
    })
end

local v42 = src2.new(src)(v3)

return {
    UGCStoreList = src3.connect(function(p14, p15) -- line: 234
        local t15 = {}

        for v43, v44 in p15 do
            t15[v43] = v44
        end

        t15.OwnedUGC = p14.Lobby.ownedUGC

        return t15
    end)(v42)
}
