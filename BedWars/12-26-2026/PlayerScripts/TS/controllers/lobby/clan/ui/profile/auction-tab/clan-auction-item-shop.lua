-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, Countdown, DropdownComponent = out.AutoCanvasScrollingFrame, out.ColorUtil, out.Countdown, out.DropdownComponent
local Empty = out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanAuctionCompletedItemShopCard = RuntimeLib.import(script, script.Parent, "clan-auction-completed-item-shop-card").ClanAuctionCompletedItemShopCard
local ClanAuctionItemShopCard = RuntimeLib.import(script, script.Parent, "clan-auction-item-shop-card").ClanAuctionItemShopCard
local t1 = {
    {
        text = "Price Ascending",
        value = "PRICE_ASC"
    },
    {
        text = "Price Descending",
        value = "PRICE_DESC"
    }
}

local function v1(p1, p2) -- line: 27
    local t2 = {}

    if p1 ~= nil then
        local function v2(p3) -- line: 31
            -- upvalues: p2 (copy), t2 (copy)
            local AuctionId = p3.AuctionId
            local v3, v4

            if AuctionId == "" then
                v4 = true
            elseif AuctionId then
                v3 = p2

                if p2 ~= nil then
                    v3 = p2[p3.AuctionId]
                end

                v4 = false
            else
                v4 = true
            end

            if v4 then
                v3 = nil
            end

            local AuctionItemIds = p3.AuctionItemIds
            local v5

            if AuctionItemIds ~= nil then
                v5 = AuctionItemIds
            else
                local v6 = if v3 == nil then v3 else v3.activeItemsIds

                if v6 ~= nil then
                    v5 = v6
                else
                    v5 = {}
                end
            end

            for v7, v8 in v5 do
                local _ = v7 - 1

                table.insert(t2, v8)
            end
        end

        for v9, v10 in p1 do
            v2(v10, v9, p1)
        end
    end

    return t2
end

local function v11(p4, p5) -- line: 70
    local t3 = {}

    if p4 ~= nil then
        local function v12(p6) -- line: 76
            -- upvalues: p5 (copy), t3 (copy)
            if p6.AuctionId == nil then
                return nil
            end

            local v13 = p5

            if p5 ~= nil then
                v13 = p5[p6.AuctionId]
            end

            local AuctionItemIds = p6.AuctionItemIds
            local v14

            if AuctionItemIds ~= nil then
                v14 = AuctionItemIds
            else
                local v15 = if v13 == nil then v13 else v13.activeItemsIds

                if v15 ~= nil then
                    v14 = v15
                else
                    v14 = {}
                end
            end

            table.insert(t3, {
                Name = p6.Name,
                AuctionId = p6.AuctionId,
                AuctionItemIds = v14,
                OutbidAuctionItemIds = p6.OutbidAuctionItemIds or {}
            })
        end

        for v16, v17 in p4 do
            v12(v17, v16, p4)
        end
    end

    return t3
end

local function v18(p7, p8, p9) -- line: 111
    local t5 = {}
    local v19 = #t5

    table.move(p7, 1, #p7, v19 + 1, t5)

    local function v20(p10, p11) -- line: 116
        -- upvalues: p8 (copy), p9 (copy)
        local v21 = p8[p10]
        local v22 = p8[p11]

        if v21 == nil or v22 == nil then
            return false
        end

        if p9 == "PRICE_ASC" then
            return v21.currentBid < v22.currentBid
        end

        return v21.currentBid > v22.currentBid
    end

    table.sort(t5, v20)

    return t5
end

local function v23(p12, p13) -- line: 131
    local t6 = {}
    local v24 = #t6

    table.move(p12, 1, #p12, v24 + 1, t6)

    local function v25(p14, p15) -- line: 136
        -- upvalues: p13 (copy)
        if p13 == "PRICE_ASC" then
            return p14.winningBidAmount < p15.winningBidAmount
        end

        return p14.winningBidAmount > p15.winningBidAmount
    end

    table.sort(t6, v25)

    return t6
end

local function v26(p16, p17) -- line: 142
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), Countdown (copy), DropdownComponent (copy), Empty (copy), src (copy), AutoCompleteSearchbar (copy), BedwarsImageId (copy), RewardUtils (copy), Theme (copy), ClanAuctionCompletedItemShopCard (copy), ClanAuctionItemShopCard (copy), t1 (copy), v1 (copy), v11 (copy), v18 (copy), v23 (copy)
    local useState, useEffect, useMemo = p17.useState, p17.useEffect, p17.useMemo
    local v27, v28 = useState("")
    local PRICE_ASC, PRICE_ASC2 = useState("PRICE_ASC")
    local v29 = useMemo(function() -- line: 148
        -- upvalues: p16 (copy)
        local t7 = {}
        local Auctions = p16.Auctions

        if Auctions ~= nil then
            for v30, v31 in Auctions do
                local _ = v30 - 1

                t7[v31.id] = v31
            end
        end

        return t7
    end, { p16.Auctions })
    local v32 = useMemo(function() -- line: 164
        -- upvalues: p16 (copy), v29 (copy), RewardUtils (copy), v1 (copy)
        local t8 = {}
        local AuctionGroups = p16.AuctionGroups

        local function v33(p18) -- line: 167
            -- upvalues: t8 (copy), p16 (copy), v29 (copy), RewardUtils (copy), v1 (copy)
            for v34, v35 in (v1(p18.Kind.ActiveAuctions, v29)) do
                local _ = v34 - 1
                local v36 = p16.AuctionItems[v35]

                if v36 ~= nil then
                    table.insert(t8, {
                        key = RewardUtils.getRewardName(v36.definition.reward)
                    })
                end
            end

            for v37, v38 in p18.Kind.PastAuctions or {} do
                local _ = v37 - 1

                table.insert(t8, {
                    key = RewardUtils.getRewardName(v38.reward)
                })
            end
        end

        for v39, v40 in AuctionGroups do
            v33(v40, v39 - 1, AuctionGroups)
        end

        return t8
    end, {
        p16.AuctionGroups,
        p16.AuctionItems,
        v29
    })
    local v41, v42 = useState(nil)
    local v43 = useMemo(function() -- line: 201
        -- upvalues: p16 (copy), v27 (copy), PRICE_ASC (copy), v29 (copy), v41 (copy), RewardUtils (copy), v11 (copy), v18 (copy), v23 (copy)
        local v44 = #v27 > 0
        local AuctionGroups = p16.AuctionGroups

        local function v45(p19) -- line: 204
            -- upvalues: v44 (copy), p16 (copy), PRICE_ASC (copy), v29 (copy), v41 (copy), RewardUtils (copy), v11 (copy), v18 (copy), v23 (copy)
            local v46 = v11(p19.Kind.ActiveAuctions, v29)

            local function v47(p20) -- line: 206
                -- upvalues: v44 (copy), p16 (copy), PRICE_ASC (copy), v41 (copy), RewardUtils (copy), v18 (copy)
                local t11 = {}
                local n1 = 0

                for v48, v49 in p20.AuctionItemIds do
                    local _ = v48 - 1
                    local v50 = p16.AuctionItems[v49]
                    local v51 = false

                    if v50 ~= nil then
                        if not v44 or v41 == nil then
                            v51 = true
                        else
                            local v52 = RewardUtils.getRewardName(v50.definition.reward)

                            v51 = table.find(v41, v52) ~= nil
                        end
                    end

                    if v51 == true then
                        n1 += 1
                        t11[n1] = v49
                    end
                end

                if #t11 == 0 then
                    return nil
                end

                local t12 = {}

                for v53, v54 in p20 do
                    t12[v53] = v54
                end

                t12.AuctionItemIds = v18(t11, p16.AuctionItems, PRICE_ASC)

                return t12
            end

            local t13 = {}
            local n2 = 0

            for v55, v56 in v46 do
                local v57 = v47(v56, v55 - 1, v46)

                if v57 ~= nil then
                    n2 += 1
                    t13[n2] = v57
                end
            end

            local v58 = p19.Kind.PastAuctions or {}
            local t14 = {}
            local n3 = 0

            for v59, v60 in v58 do
                local _ = v59 - 1
                local v61

                if not v44 or v41 == nil then
                    v61 = true
                else
                    local v62 = RewardUtils.getRewardName(v60.reward)

                    v61 = table.find(v41, v62) ~= nil
                end

                if v61 == true then
                    n3 += 1
                    t14[n3] = v60
                end
            end

            local t15 = {}

            for v63, v64 in p19 do
                t15[v63] = v64
            end

            t15.DisplayedActiveAuctionGroups = t13
            t15.DisplayedPastAuctions = v23(t14, PRICE_ASC)

            return t15
        end

        local t16 = {}
        local n4 = 0

        for v65, v66 in AuctionGroups do
            local v67 = v45(v66, v65 - 1, AuctionGroups)

            if v67 ~= nil then
                n4 += 1
                t16[n4] = v67
            end
        end

        return t16
    end, {
        v27,
        PRICE_ASC,
        p16.AuctionGroups,
        p16.AuctionItems,
        v29,
        v41
    })
    local v68 = useMemo(function() -- line: 294
        -- upvalues: v43 (copy)
        local t17 = {}

        local function v69(p21) -- line: 296
            -- upvalues: t17 (copy)
            local DisplayedActiveAuctionGroups = p21.DisplayedActiveAuctionGroups

            local function v70(p22) -- line: 298
                -- upvalues: t17 (copy)
                for v71, v72 in p22.AuctionItemIds do
                    local _ = v71 - 1

                    table.insert(t17, v72)

                    local _ = #t17
                end
            end

            for v73, v74 in DisplayedActiveAuctionGroups do
                v70(v74, v73 - 1, DisplayedActiveAuctionGroups)
            end
        end

        for v75, v76 in v43 do
            v69(v76, v75 - 1, v43)
        end

        return t17
    end, { v43 })
    local v77 = useMemo(function() -- line: 318
        -- upvalues: v43 (copy)
        local n5 = 0

        local function v78(p23) -- line: 320
            -- upvalues: n5 (ref)
            for v79, v80 in p23.DisplayedActiveAuctionGroups do
                local _ = v79 - 1
                local v81 = n5

                n5 = v81 + #v80.AuctionItemIds
            end

            local v82 = n5

            n5 = v82 + #p23.DisplayedPastAuctions
        end

        for v83, v84 in v43 do
            v78(v84, v83 - 1, v43)
        end

        return n5
    end, { v43 })

    useEffect(function() -- line: 335
        -- upvalues: p16 (copy), v68 (copy)
        if #v68 == 0 then
            return nil
        end

        local v85 = p16.ActiveAuctionItemId ~= nil

        if v85 then
            local ActiveAuctionItemId = p16.ActiveAuctionItemId

            v85 = table.find(v68, ActiveAuctionItemId) ~= nil
        end

        if v85 then
            return nil
        end

        p16.SetActiveAuctionItemId(v68[1])
    end, {
        v68,
        p16.ActiveAuctionItemId,
        p16.SetActiveAuctionItemId
    })

    local function v86(p24, p25) -- line: 349
        -- upvalues: v28 (copy), v42 (copy)
        v28(p24)

        if p24 == "" then
            v42(nil)

            return nil
        end

        v42(p25)
    end

    local t18 = {}

    for v87, v88 in p16 do
        t18[v87] = v88
    end

    t18.AuctionGroups = nil
    t18.ActiveAuctionItemId = nil
    t18.SetActiveAuctionItemId = nil
    t18.MyClanId = nil
    t18.BidderUserId = nil
    t18.Auctions = nil
    t18.AuctionItems = nil

    local t19 = {}

    for v89, v90 in t18 do
        t19[v89] = v90
    end

    local t20 = {
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0, 6)
        })
    }
    local v91 = #t20
    local t21 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t22 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local _ = #t22
    local t23 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 47)
    }
    local t24 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2)
        })
    }
    local v92 = #t24
    local t25 = {
        LayoutOrder = 1,
        ZIndex = 2,
        Size = UDim2.new(1, 0, 0, 25)
    }
    local t26 = {
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        }),
        src.createElement(AutoCompleteSearchbar, {
            BackgroundTransparency = 0,
            PlaceHolderText = "Search Bids",
            LayoutOrder = 1,
            Size = UDim2.new(0.65, 0, 1, 0),
            BackgroundColor3 = Theme.backgroundTertiary,
            Items = v32,
            InputText = v27,
            OnTextChange = v86
        })
    }
    local v93 = #t26
    local t27 = {
        ButtonTransparency = 0,
        Size = UDim2.new(0.35, 0, 1, 0),
        ButtonColor = Theme.backgroundTertiary,
        CornerRadius = UDim.new(0, 3)
    }
    local v94

    for v95, v96 in t1 do
        local _ = v95 - 1

        if v96.value == PRICE_ASC == true then
            v94 = v96
            break
        end

        v94 = nil
    end

    t27.DefaultItem = if v94 == nil then t1[1] else v94
    t27.Items = t1

    t27.OnItemSelected = function(p26) -- line: 457
        -- upvalues: PRICE_ASC2 (copy)
        return PRICE_ASC2((tostring(p26)))
    end

    t27.LayoutOrder = 2
    t27.ZIndex = 20
    t26[v93 + 1] = src.createElement(DropdownComponent, t27)
    t24[v92 + 1] = src.createElement(Empty, t25, t26)
    t24.InfoBar = src.createElement(Empty, {
        LayoutOrder = 2,
        ZIndex = 1,
        Size = UDim2.new(1, 0, 0, 20)
    }, {
        src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 1),
            AutomaticSize = Enum.AutomaticSize.X
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 3),
                PaddingBottom = UDim.new(0, 3)
            }),
            src.createElement("TextLabel", {
                TextTransparency = 0.5,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                Text = tostring(v77) .. " Result" .. (v77 == 1 and "" or "s"),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            })
        })
    })
    t22.SearchContainer = src.createElement(Empty, t23, t24)

    local function v98(p27, p28) -- line: 494
        -- upvalues: p16 (copy), v29 (copy), ColorUtil (copy), Countdown (copy), Empty (copy), src (copy), BedwarsImageId (copy), Theme (copy), ClanAuctionCompletedItemShopCard (copy), ClanAuctionItemShopCard (copy)
        local t31 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }
        local t32 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            })
        }
        local v99 = #t32
        local t33 = {
            Size = UDim2.new(1, 0, 0, p28 == 0 and 20 or 28),
            LayoutOrder = p28
        }
        local t34 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder
            })
        }
        local v100 = #t34
        local v101 = p28 ~= 0 and src.createFragment({
            src.createElement("Frame", {
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 4),
                BackgroundColor3 = Theme.backgroundPrimary
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                })
            }),
            src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 4)
            })
        })

        if v101 then
            t34[v100 + 1] = v101
        end

        local v102 = #t34
        local v103 = p27.Name ~= nil

        if v103 then
            local t35 = {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 20)
            }
            local t36 = {}
            local v104 = #t36
            local v105 = p27.Name ~= nil and src.createElement("TextLabel", {
                LayoutOrder = 1,
                TextTransparency = 0.15,
                TextScaled = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0, 1),
                Position = UDim2.fromScale(0, 0.5),
                AnchorPoint = Vector2.new(0, 0.5),
                AutomaticSize = Enum.AutomaticSize.X,
                Text = p27.Name,
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            })

            if v105 then
                t36[v104 + 1] = v105
            end

            v103 = src.createElement(Empty, t35, t36)
        end

        if v103 then
            t34[v102 + 1] = v103
        end

        t32[v99 + 1] = src.createElement(Empty, t33, t34)

        local v106

        if #p27.DisplayedPastAuctions == 0 and #p27.DisplayedActiveAuctionGroups == 0 then
            v106 = src.createElement("TextLabel", {
                LayoutOrder = 3,
                Text = "No auctions found.",
                TextScaled = true,
                TextTransparency = 0.45,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 20),
                AutomaticSize = Enum.AutomaticSize.X,
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
            })
        elseif #p27.DisplayedPastAuctions > 0 then
            local t37 = {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10)
                })
            }
            local _ = #t37
            local DisplayedPastAuctions = p27.DisplayedPastAuctions

            local function v107(p29, p30) -- line: 597
                -- upvalues: p28 (copy), src (copy), Theme (copy), ClanAuctionCompletedItemShopCard (copy)
                return src.createFragment({
                    [tostring(p28) .. "-past-" .. tostring(p30)] = src.createElement(ClanAuctionCompletedItemShopCard, {
                        LayoutOrder = p30,
                        BackgroundColor3 = Theme.backgroundTertiary,
                        WinningAuctionBid = p29
                    })
                })
            end

            local v109 = table.create(#DisplayedPastAuctions)

            for v110, v111 in DisplayedPastAuctions do
                v109[v110] = v107(v111, v110 - 1, DisplayedPastAuctions)
            end

            local t39 = {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y
            }
            local t40 = {
                src.createElement("UIGridLayout", {
                    FillDirectionMaxCells = 2,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    CellPadding = UDim2.fromOffset(8, 8),
                    CellSize = UDim2.new(0.5, -8, 0, 120)
                })
            }
            local v112 = #t40

            for v113, v114 in v109 do
                t40[v112 + v113] = v114
            end

            t37.CompletedBidsGrid = src.createFragment({
                CompletedBidsGrid = src.createElement("Frame", t39, t40)
            })
            v106 = src.createFragment(t37)
        else
            local DisplayedActiveAuctionGroups = p27.DisplayedActiveAuctionGroups

            local function v115(p31, p32) -- line: 639
                -- upvalues: p28 (copy), p16 (copy), v29 (copy), ColorUtil (copy), Countdown (copy), Empty (copy), src (copy), BedwarsImageId (copy), Theme (copy), ClanAuctionItemShopCard (copy)
                local v116 = v29[p31.AuctionId]
                local v117 = v116 ~= nil

                if v117 then
                    local t41 = {
                        LayoutOrder = 1,
                        Size = UDim2.new(1, 0, 0, 12)
                    }
                    local t42 = {}
                    local v118 = #t42
                    local v119 = p31.Name ~= nil and src.createElement("TextLabel", {
                        LayoutOrder = 1,
                        TextTransparency = 0.3,
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0, 1),
                        Position = UDim2.fromScale(0, 0.5),
                        AnchorPoint = Vector2.new(0, 0.5),
                        AutomaticSize = Enum.AutomaticSize.X,
                        Text = p31.Name,
                        TextColor3 = ColorUtil.WHITE,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
                    })

                    if v119 then
                        t42[v118 + 1] = v119
                    end

                    local _ = #t42

                    t42.CountdownTimer = src.createElement(Empty, {
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0, 1),
                        AutomaticSize = Enum.AutomaticSize.X,
                        Position = UDim2.fromScale(1, 0.5),
                        AnchorPoint = Vector2.new(1, 0.5)
                    }, {
                        src.createElement("UIListLayout", {
                            Padding = UDim.new(0, 6),
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            SortOrder = Enum.SortOrder.LayoutOrder
                        }),
                        src.createElement("ImageLabel", {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.fromScale(1, 1),
                            ScaleType = Enum.ScaleType.Fit,
                            Image = BedwarsImageId.HUD_TIMER_ICON
                        }, {
                            src.createElement("UIAspectRatioConstraint", {
                                AspectRatio = 1
                            })
                        }),
                        src.createElement(Countdown, {
                            PostText = "<font transparency=\"0.3\" size=\"12\">  Auction Ends</font>",
                            EndTime = v116.endEpochTime,
                            CountdownConfig = {
                                days = true,
                                hours = true,
                                seperator = ":"
                            },
                            TextLabel = {
                                TextScaled = false,
                                TextSize = 14,
                                LayoutOrder = 2,
                                Size = UDim2.fromScale(0, 1),
                                AutomaticSize = Enum.AutomaticSize.X,
                                TextXAlignment = Enum.TextXAlignment.Right
                            }
                        })
                    })
                    v117 = src.createElement(Empty, t41, t42)
                end

                local t43 = {
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = p32
                }
                local t44 = {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 4)
                    })
                }
                local v120 = #t44

                if v117 then
                    t44[v120 + 1] = v117
                end

                local _ = #t44
                local AuctionItemIds = p31.AuctionItemIds

                local function v121(p33, p34) -- line: 731
                    -- upvalues: p31 (copy), p28 (copy), p16 (copy), src (copy), Theme (copy), ClanAuctionItemShopCard (copy)
                    local v122 = p16.AuctionItems[p33]

                    if v122 == nil then
                        return nil
                    end

                    local t45 = {
                        LayoutOrder = p34,
                        BackgroundColor3 = Theme.backgroundTertiary,
                        AuctionItem = v122,
                        MyClanId = p16.MyClanId,
                        BidderUserId = p16.BidderUserId
                    }
                    local OutbidAuctionItemIds = p31.OutbidAuctionItemIds

                    t45.IsOutbid = table.find(OutbidAuctionItemIds, p33) ~= nil
                    t45.ActiveAuctionItemId = p16.ActiveAuctionItemId
                    t45.SetActiveAuctionItemId = p16.SetActiveAuctionItemId

                    return src.createFragment({
                        [tostring(p28) .. "-" .. p31.AuctionId .. "-" .. tostring(p34)] = src.createElement(ClanAuctionItemShopCard, t45)
                    })
                end

                local t47 = {}
                local n6 = 0

                for v123, v124 in AuctionItemIds do
                    local v125 = v121(v124, v123 - 1, AuctionItemIds)

                    if v125 ~= nil then
                        n6 += 1
                        t47[n6] = v125
                    end
                end

                local t48 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y
                }
                local t49 = {
                    src.createElement("UIGridLayout", {
                        FillDirectionMaxCells = 3,
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        CellPadding = UDim2.fromOffset(8, 8),
                        CellSize = UDim2.new(0.3333333333333333, -8, 0, 120)
                    })
                }
                local v126 = #t49

                for v127, v128 in t47 do
                    t49[v126 + v127] = v128
                end

                t44["ActiveBidsGrid-" .. p31.AuctionId] = src.createElement("Frame", t48, t49)

                return src.createFragment({
                    ["ActiveAuctionGroup-" .. tostring(p28) .. "-" .. p31.AuctionId] = src.createElement(Empty, t43, t44)
                })
            end

            local v130 = table.create(#DisplayedActiveAuctionGroups)

            for v131, v132 in DisplayedActiveAuctionGroups do
                v130[v131] = v115(v132, v131 - 1, DisplayedActiveAuctionGroups)
            end

            local t51 = {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10)
                })
            }
            local v133 = #t51

            for v134, v135 in v130 do
                t51[v133 + v134] = v135
            end

            v106 = src.createFragment(t51)
        end

        local t52 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }
        local t53 = {}

        t53[#t53 + 1] = v106
        t32[v99 + 2] = src.createElement(Empty, t52, t53)

        return src.createFragment({
            ["AuctionContainer-" .. tostring(p28)] = src.createElement(Empty, t31, t32)
        })
    end

    local v137 = table.create(#v43)

    for v138, v139 in v43 do
        v137[v138] = v98(v139, v138 - 1, v43)
    end

    local t54 = {
        ScrollingFrameProps = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 1, -51)
        }
    }
    local t55 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        })
    }
    local v140 = #t55

    for v141, v142 in v137 do
        t55[v140 + v141] = v142
    end

    t22.BidsList = src.createElement(AutoCanvasScrollingFrame, t54, t55)
    t20[v91 + 1] = src.createElement(Empty, t21, t22)

    return src.createFragment({
        ClanAuctionItemList = src.createElement(Empty, t19, t20)
    })
end

return {
    ClanAuctionItemShop = src2.new(src)(v26)
}
