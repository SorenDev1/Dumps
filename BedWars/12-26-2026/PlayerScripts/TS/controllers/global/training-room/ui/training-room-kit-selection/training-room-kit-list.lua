-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local KitShopFilters = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "kit-shop", "filters", "kit-shop-filters").KitShopFilters
local KitShopItemCard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "lobby-kit-shop", "shop-items", "lobby-kit-shop-item-card").KitShopItemCard
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta")
local BedwarsBPKits, BedwarsKitMeta, getBedwarsKitMeta = v2.BedwarsBPKits, v2.BedwarsKitMeta, v2.getBedwarsKitMeta
local BedwarsKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-shop").BedwarsKitShop
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v3(p1, p2) -- line: 21
    -- upvalues: DeviceUtil (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), KitShopFilters (copy), KitShopItemCard (copy), AutoCompleteSearchbar (copy), BattlePassUtils (copy), BedwarsKit (copy), BedwarsBPKits (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4, v5 = useState(Vector2.new(584, 443))
    local v6, v7 = useState(443)
    local v8, v9 = useState(false)
    local v10, v11 = useState(false)
    local v12, v13 = useState(false)
    local v14, v15 = useState("")
    local v16, v17 = useState("")
    local v18, v19 = useState({})
    local v20, v21 = useState({})
    local v22, v23 = useState({})
    local v25 = math.floor(v4.X * 0.2191780821917808)
    local v27 = math.floor(v4.X * 0.03571428571428571)

    local function v28() -- line: 43
        -- upvalues: p1 (copy), v8 (copy), v12 (copy), v14 (copy), v16 (copy), v18 (copy), v20 (copy), v22 (copy), getBedwarsKitMeta (copy)
        local ownedKits = p1.store.Bedwars.ownedKits
        local v29 = if #v22 == 0 then v18 else v22
        local v30

        if v12 then
            local function v31(p3) -- line: 48
                -- upvalues: getBedwarsKitMeta (copy)
                if p3.bedwarsKit then
                    return getBedwarsKitMeta(p3.bedwarsKit).unlockedInBattlePass
                end

                return false
            end

            v30 = {}

            local n1 = 0

            for v32, v33 in v29 do
                local _ = v32 - 1

                if (if v33.bedwarsKit then getBedwarsKitMeta(v33.bedwarsKit).unlockedInBattlePass else false) == true then
                    n1 += 1
                    v30[n1] = v33
                end
            end
        else
            v30 = v29
        end

        local v34 = v30

        if v8 then
            v34 = {}

            local n2 = 0

            for v35, v36 in v30 do
                local _ = v35 - 1
                local v37 = false

                if v36.bedwarsKit then
                    local bedwarsKit = v36.bedwarsKit

                    v37 = table.find(ownedKits, bedwarsKit) ~= nil
                end

                if v37 == true then
                    n2 += 1
                    v34[n2] = v36
                end
            end
        end

        if v14 ~= "" then
            local t1 = {}
            local n3 = 0

            for v38, v39 in v34 do
                local _ = v38 - 1

                if not not (v39.bedwarsKit and tostring(getBedwarsKitMeta(v39.bedwarsKit).kitClass) == v14) == true then
                    n3 += 1
                    t1[n3] = v39
                end
            end

            v34 = t1
        end

        if v16 ~= "" then
            local alphabetized

            if v16 == "A → Z" then
                function alphabetized(p4, p5) -- line: 113
                    return p4 < p5
                end
            elseif v16 == "Z → A" then
                function alphabetized(p6, p7) -- line: 120
                    return p7 < p6
                end
            end

            local function v41(p8, p9) -- line: 128
                -- upvalues: alphabetized (ref), getBedwarsKitMeta (copy)
                local v42 = if p8.bedwarsKit then string.lower(getBedwarsKitMeta(p8.bedwarsKit).name) else ""
                local v43 = if p9.bedwarsKit then string.lower(getBedwarsKitMeta(p9.bedwarsKit).name) else ""

                return alphabetized(v42, v43)
            end

            table.sort(v34, v41)
        end

        if v34 == v20 then
            return v18
        end

        return v34
    end

    local function v44(p10, p11) -- line: 147
        -- upvalues: v18 (copy), v23 (copy), v28 (copy), getBedwarsKitMeta (copy)
        if p10 == "" then
            v23({})

            return (v28())
        end

        local t2 = {}

        local function v45(p12) -- line: 154
            -- upvalues: t2 (copy), v18 (copy), getBedwarsKitMeta (copy)
            local v46

            for v47, v48 in v18 do
                local _ = v47 - 1

                if (if v48.bedwarsKit then string.lower(getBedwarsKitMeta(v48.bedwarsKit).name) == string.lower(p12) else nil) == true then
                    v46 = v48
                    break
                end

                v46 = nil
            end

            if v46 then
                table.insert(t2, v46)
            end
        end

        for v49, v50 in p11 do
            v45(v50, v49 - 1, p11)
        end

        v23(t2)

        return t2
    end

    useEffect(function() -- line: 181
        -- upvalues: p1 (copy), v19 (copy), v21 (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), BattlePassUtils (copy), BedwarsBPKits (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
        local function v51(p13, p14) -- line: 182
            -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
            local function v52(p15) -- line: 184
                -- upvalues: getBedwarsKitMeta (copy)
                return not getBedwarsKitMeta(p15).hiddenInShop
            end

            local t3 = {}
            local n4 = 0

            for v53, v54 in p13 do
                local _ = v53 - 1

                if not getBedwarsKitMeta(v54).hiddenInShop == true then
                    n4 += 1
                    t3[n4] = v54
                end
            end

            local t4 = {}
            local n5 = 0

            for v55, v56 in t3 do
                local _ = v55 - 1

                if (if if p14 == nil then p14 else p14.includeFreeKits then BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(v56, p1.store.Bedwars.freeKitLevel) else not BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(v56, p1.store.Bedwars.freeKitLevel)) == true then
                    n5 += 1
                    t4[n5] = v56
                end
            end

            local function v57(p16) -- line: 214
                -- upvalues: getBedwarsKitMeta (copy)
                if getBedwarsKitMeta(p16).hiddenInShopTillUnlocked then
                end

                return true
            end

            local t5 = {}
            local n6 = 0

            for v58, v59 in t4 do
                local _ = v58 - 1

                if getBedwarsKitMeta(v59).hiddenInShopTillUnlocked then
                end

                n6 += 1
                t5[n6] = v59
            end

            local function v60(p17) -- line: 232
                -- upvalues: p14 (copy), p1 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKitMeta (copy), BedwarsKitShop (copy)
                local v61 = BedwarsKitMeta[p17]

                if v61.battlepassSeason ~= nil then
                    local v62 = p14

                    if p14 ~= nil then
                        v62 = p14.includeBattlePassKits
                    end

                    if not v62 then
                        return false
                    end

                    if not DeviceUtil.isHoarceKat() and KnitClient.Controllers.UnlockController.allKitsUnlocked or BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p17, p1.store.Bedwars.freeKitLevel) then
                        return true
                    end
                end

                local v63 = p14

                if p14 ~= nil then
                    v63 = p14.includeFeaturedKits
                end

                return not (not v63 and v61.featured ~= nil)
            end

            local t6 = {}
            local n7 = 0

            for v64, v65 in t5 do
                if v60(v65, v64 - 1, t5) == true then
                    n7 += 1
                    t6[n7] = v65
                end
            end

            local function v66(p18, p19) -- line: 277
                -- upvalues: BedwarsKitMeta (copy)
                local v67 = BedwarsKitMeta[p18]
                local v68 = BedwarsKitMeta[p19]

                return v67.name < v68.name
            end

            table.sort(t6, v66)

            local function v69(p20) -- line: 283
                return {
                    bedwarsKit = p20
                }
            end

            local v71 = table.create(#t6)

            for v72, v73 in t6 do
                local _ = v72 - 1

                v71[v72] = {
                    bedwarsKit = v73
                }
            end

            return v71
        end

        local v74 = v51(v1.values(BedwarsKitShop.ShopKits), {
            includeFreeKits = true,
            includeBattlePassKits = true
        })
        local v75 = v1.values(BedwarsKitShop.ShopKits)

        local function v76(p21) -- line: 304
            -- upvalues: getBedwarsKitMeta (copy)
            return getBedwarsKitMeta(p21).featured ~= nil
        end

        local t7 = {}
        local n8 = 0

        for v77, v78 in v75 do
            local _ = v77 - 1

            if getBedwarsKitMeta(v78).featured ~= nil == true then
                n8 += 1
                t7[n8] = v78
            end
        end

        local v79 = v51(t7, {
            includeFeaturedKits = true
        })
        local v80 = v51(BedwarsBPKits[BattlePassUtils.BATTLE_PASS_SEASON], {
            includeBattlePassKits = true
        })
        local v81 = v51(v1.values(BedwarsKitShop.ShopKits))
        local v82 = v1.entries(BedwarsBPKits)

        local function v83(p22, p23) -- line: 328
            local v84 = p22[1]
            local _ = p22[2]
            local v85 = p23[1]
            local _ = p23[2]

            return v85 < v84
        end

        table.sort(v82, v83)

        local function v86(p24, p25) -- line: 336
            -- upvalues: v51 (copy), BattlePassUtils (copy)
            local v87 = p25[1]
            local v88 = p25[2]

            if v87 == BattlePassUtils.BATTLE_PASS_SEASON then
                return p24
            end

            local t8 = {}
            local v89 = #t8
            local v90 = #p24

            table.move(p24, 1, v90, v89 + 1, t8)

            local v91 = v89 + v90
            local v92 = v51(v88, {
                includeBattlePassKits = true
            })

            table.move(v92, 1, #v92, v91 + 1, t8)

            return t8
        end

        local v93 = {}

        for i = 1, #v82 do
            v93 = v86(v93, v82[i], i - 1, v82)
        end

        local t9 = {}
        local v94 = #t9
        local v95 = #v74

        table.move(v74, 1, v95, v94 + 1, t9)

        local v96 = v94 + v95
        local v97 = #v79

        table.move(v79, 1, v97, v96 + 1, t9)

        local v98 = v96 + v97
        local v99 = #v80

        table.move(v80, 1, v99, v98 + 1, t9)

        local v100 = v98 + v99
        local v101 = #v81

        table.move(v81, 1, v101, v100 + 1, t9)

        local v102 = v100 + v101

        table.move(v93, 1, #v93, v102 + 1, t9)
        v19(t9)

        local t10 = {}
        local v103 = #t10
        local v104 = #v74

        table.move(v74, 1, v104, v103 + 1, t10)

        local v105 = v103 + v104
        local v106 = #v79

        table.move(v79, 1, v106, v105 + 1, t10)

        local v107 = v105 + v106
        local v108 = #v80

        table.move(v80, 1, v108, v107 + 1, t10)

        local v109 = v107 + v108
        local v110 = #v81

        table.move(v81, 1, v110, v109 + 1, t10)

        local v111 = v109 + v110

        table.move(v93, 1, #v93, v111 + 1, t10)
        v21(t10)
    end, {
        v8,
        v12,
        v14,
        v16,
        p1.store.Bedwars.ownedKits
    })
    useEffect(function() -- line: 396
        -- upvalues: v18 (copy), v21 (copy), v28 (copy)
        if #v18 == 0 then
            return nil
        end

        v21((v28()))
    end, { v8, v12, v14, v16 })

    local t11 = {
        BorderSizePixel = 0,
        Size = p1.Size,
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t13 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.03, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.03, 0),
            PaddingRight = UDim.new(0.03, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.01, 0)
        }),
        src.createElement(KitShopFilters, {
            LayoutOrder = 1,
            Visible = true,
            Size = UDim2.fromScale(1, 0.05),
            SetKitUnlockedToggle = function(p26) -- SetKitUnlockedToggle | line: 424
                -- upvalues: v9 (copy)
                v9(p26)
            end,
            SetBattlePassKitsToggle = function(p27) -- SetBattlePassKitsToggle | line: 427
                -- upvalues: v13 (copy)
                v13(p27)
            end,
            SetKitClassFilter = function(p28) -- SetKitClassFilter | line: 430
                -- upvalues: v15 (copy)
                v15(p28)
            end,
            SetKitSortAlgorithm = function(p29) -- SetKitSortAlgorithm | line: 433
                -- upvalues: v17 (copy)
                v17(p29)
            end,
            SetFavoritedToggle = function(p30) -- SetFavoritedToggle | line: 436
                -- upvalues: v11 (copy)
                v11(p30)
            end,
            FavoritedToggle = v10,
            KitUnlockedToggle = v8,
            BattlePassKitsToggle = v12,
            KitClassFilter = v14,
            KitSortAlgorirthm = v16
        })
    }
    local v115 = #t13
    local t14 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, DeviceUtil.isSmallScreen() and 0.08 or 0.06, 0)
    }
    local t15 = {}
    local v116 = #t15
    local t16 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.6, 1)
    }

    local function v117(p31, p32) -- line: 458
        -- upvalues: getBedwarsKitMeta (copy)
        if p32.bedwarsKit then
            table.insert(p31, {
                key = getBedwarsKitMeta(p32.bedwarsKit).name
            })
        end

        return p31
    end

    local t18 = {}

    for i = 1, #v18 do
        local v118 = v18[i]
        local _ = i - 1

        if v118.bedwarsKit then
            table.insert(t18, {
                key = getBedwarsKitMeta(v118.bedwarsKit).name
            })
        end
    end

    t16.Items = t18
    t16.InputText = ""

    t16.OnTextChange = function(p33, p34) -- line: 477
        -- upvalues: v21 (copy), v44 (copy)
        v21((v44(p33, p34)))
    end

    t16.PlaceHolderText = "Search Kit"
    t15[v116 + 1] = src.createElement(AutoCompleteSearchbar, t16)
    t13[v115 + 1] = src.createElement(Empty, t14, t15)

    local t20 = {
        Size = UDim2.new(1, 0, DeviceUtil.isSmallScreen() and 0.87 or 0.89, 0),
        CanvasSize = UDim2.new(1, 0, 0.07, v6 + 36),
        ScrollingDirection = "Y",
        ScrollBarThickness = 6,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        [src.Change.AbsoluteSize] = function(p35) -- line: 491
            -- upvalues: v5 (copy)
            v5(p35.AbsoluteSize)
        end,
        LayoutOrder = 2
    }
    local t21 = {}
    local v119 = #t21

    local function v120(p36, p37) -- line: 498
        -- upvalues: p1 (copy), src (copy), KitShopItemCard (copy)
        if p36.bedwarsKit then
            local bedwarsKit = p36.bedwarsKit

            return src.createElement(KitShopItemCard, {
                Kit = bedwarsKit,
                Selected = p1.SelectedKit == bedwarsKit,
                LayoutOrder = p37,
                store = p1.store,
                OnClick = function() -- OnClick | line: 506
                    -- upvalues: bedwarsKit (copy), p1 (copy)
                    p1.SetSelectedKit(bedwarsKit)
                end
            })
        end
    end

    local t23 = {}
    local n9 = 0

    for v121, v122 in v20 do
        local v123 = v120(v122, v121 - 1, v20)

        if v123 ~= nil then
            n9 += 1
            t23[n9] = v123
        end
    end

    local t24 = {
        Position = UDim2.fromScale(0, 0.01),
        Size = UDim2.fromScale(0.99, 0.9)
    }
    local t27 = {
        src.createElement("UIGridLayout", {
            CellSize = UDim2.fromOffset(v25, v25),
            CellPadding = UDim2.fromOffset(v27, v27),
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            FillDirectionMaxCells = 4,
            [src.Change.AbsoluteCellCount] = function(p38) -- line: 535
                -- upvalues: v7 (copy)
                v7(p38.AbsoluteContentSize.Y)
            end
        }),
        src.createElement(KitShopItemCard, {
            LayoutOrder = -2,
            Kit = BedwarsKit.NONE,
            Selected = p1.SelectedKit == BedwarsKit.NONE,
            store = p1.store,
            OnClick = function() -- OnClick | line: 544
                -- upvalues: p1 (copy), BedwarsKit (copy)
                p1.SetSelectedKit(BedwarsKit.NONE)
            end
        })
    }
    local v125 = #t27

    for v126, v127 in t23 do
        t27[v125 + v126] = v127
    end

    t21[v119 + 1] = src.createElement(Empty, t24, t27)
    t13[v115 + 2] = src.createElement("ScrollingFrame", t20, t21)

    return src.createElement("Frame", t11, t13)
end

return {
    TrainingRoomKitList = src2.new(src)(v3)
}
