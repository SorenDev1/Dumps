-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularSpinner, DeviceUtil, Empty, Padding = out.CircularSpinner, out.DeviceUtil, out.Empty, out.Padding
local StringUtil = out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Pagination = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "custom-matches", "ui", "tabs", "map-browser", "pagination", "pagination").Pagination
local DropdownSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "dropdown-searchbar").DropdownSearchbar
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local SearchClansField = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "http-clients", "clan", "requests", "search-clans-request").SearchClansField
local HoarcekatDummyClanSearchList = RuntimeLib.import(script, script.Parent.Parent, "dummy-clan-search-list").HoarcekatDummyClanSearchList
local ClanMenuSearchClanList = RuntimeLib.import(script, script.Parent, "clan-menu-search-clan-list").ClanMenuSearchClanList
local ClanSearchInspectCard = RuntimeLib.import(script, script.Parent, "clan-search-inspect-card").ClanSearchInspectCard
local v2 = v1.entries(SearchClansField)

local function v3(p1) -- line: 21
    -- upvalues: StringUtil (copy)
    local _ = p1[1]
    local v4 = p1[2]

    return {
        text = StringUtil.capitalizeFirstLetter(v4),
        value = v4
    }
end

local v5 = table.create(#v2)

for v6, v7 in v2 do
    local _ = v6 - 1
    local _ = v7[1]
    local v8 = v7[2]

    v5[v6] = {
        text = StringUtil.capitalizeFirstLetter(v8),
        value = v8
    }
end

local function v9(_, p3) -- line: 36
    -- upvalues: CircularSpinner (copy), DeviceUtil (copy), Empty (copy), Padding (copy), KnitClient (copy), src (copy), Pagination (copy), DropdownSearchbar (copy), ClanUtil (copy), SearchClansField (copy), HoarcekatDummyClanSearchList (copy), ClanMenuSearchClanList (copy), ClanSearchInspectCard (copy), v5 (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local v10, v11 = useState("")
    local v12, v13 = useState(SearchClansField.Name)
    local v14, v15 = useState(1)
    local v16, v17 = useState(if DeviceUtil.isHoarceKat() then HoarcekatDummyClanSearchList else {})
    local v18, v19 = useState(false)
    local v20, v21 = useState(nil)
    local v22

    local function v23(p4, p5) -- line: 49
        -- upvalues: v12 (copy), v15 (copy), v17 (copy), v19 (copy), v21 (copy), v22 (ref), KnitClient (copy)
        local v24 = p5
        local v25 = p5

        if p5 == nil then
            v24 = 1
            v25 = 1
        end

        if p4 == "" or not p4 then
            v22()
        else
            v19(true)
            KnitClient.Controllers.ClanSearchController:searchClan({
                keyword = p4,
                searchField = v12,
                page = math.max(v25 - 1, 0)
            }):andThen(function(p6) -- line: 60
                -- upvalues: v24 (ref), v15 (copy), v17 (copy), v19 (copy), v21 (copy)
                local t2 = {}
                local v27 = #t2
                local clans = p6.clans

                table.move(clans, 1, #clans, v27 + 1, t2)
                v17(t2)
                v15(v24)

                if #t2 ~= 0 then
                    v21(t2[1])
                end

                v19(false)
            end)
        end
    end

    v22 = function(p7) -- line: 78
        -- upvalues: v17 (copy), v19 (copy), v21 (copy), KnitClient (copy)
        if p7 then
            v19(true)
        end

        KnitClient.Controllers.ClanSearchController:getRecommenedClans():andThen(function(p8) -- line: 83
            -- upvalues: p7 (copy), v17 (copy), v19 (copy), v21 (copy)
            local t3 = {}
            local v28 = #t3
            local clans = p8.clans

            table.move(clans, 1, #clans, v28 + 1, t3)
            v17(t3)

            if #t3 ~= 0 then
                v21(t3[1])
            end

            if p7 then
                v19(false)
            end
        end):catch(function(_) -- line: 97
            -- upvalues: p7 (copy), v19 (copy)
            if p7 then
                v19(false)
            end
        end)
    end

    local function v29(p10) -- line: 103
        -- upvalues: v17 (copy), v19 (copy), v21 (copy), KnitClient (copy)
        if p10 then
            v19(true)
        end

        return KnitClient.Controllers.ClanSearchController:getRandomClans():andThen(function(p11) -- line: 108
            -- upvalues: p10 (copy), v17 (copy), v19 (copy), v21 (copy)
            local t4 = {}
            local v30 = #t4
            local clans = p11.clans

            table.move(clans, 1, #clans, v30 + 1, t4)
            v17(t4)

            if #t4 ~= 0 then
                v21(t4[1])
            end

            if p10 then
                v19(false)
            end
        end):catch(function(_) -- line: 122
            -- upvalues: p10 (copy), v19 (copy)
            if p10 then
                v19(false)
            end
        end)
    end

    useEffect(function() -- line: 131
        -- upvalues: v29 (copy), DeviceUtil (copy)
        if not DeviceUtil.isHoarceKat() then
            v29(true)
        end
    end, {})

    local t5 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        })
    }
    local v31 = #t6
    local v32

    if v18 then
        v32 = src.createElement(CircularSpinner, {
            LayoutOrder = 10,
            Size = UDim2.fromScale(0.3, 0.3),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    else
        local v33

        if #v16 == 0 then
            v33 = src.createElement("TextLabel", {
                Text = "No clans found from search",
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                TextSize = 16,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.fromScale(0.33, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            })
        else
            local t7 = {}
            local v34 = #t7
            local t8 = {
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0.76, 0),
                Clans = v16,
                SelectedClanId = if v20 == nil then v20 else v20.clanId
            }

            t8.SetSelectedClan = v21
            t7[v34 + 1] = src.createElement(ClanMenuSearchClanList, t8)

            if v10 ~= nil then
                local v35 = src.createElement(Pagination, {
                    NumPagesAroundCurr = 0,
                    Page = v14,
                    OnPageChage = function(p13) -- OnPageChage | line: 181
                        -- upvalues: v10 (copy), v15 (copy), v23 (copy)
                        v15(p13)
                        v23(v10, p13)
                    end,
                    FrameProps = {
                        LayoutOrder = 4,
                        Size = UDim2.new(1, 0, 0.06, 0)
                    }
                })

                if v35 then
                    t7[v34 + 2] = v35
                end
            end

            v33 = src.createFragment(t7)
        end

        local t11 = {}

        t11[#t11 + 1] = v33
        v32 = src.createFragment(t11)
    end

    local t12 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.6, 1)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement(DropdownSearchbar, {
            Size = UDim2.fromScale(1, 0.08),
            DropdownItems = v5,
            OnFocusLost = function(p14, p15) -- OnFocusLost | line: 230
                -- upvalues: v11 (copy), v23 (copy)
                if not p15 then
                    return nil
                end

                v11(p14)
                v23(p14)
            end,
            OnDropdownValueChange = function(p16) -- OnDropdownValueChange | line: 237
                -- upvalues: v13 (copy)
                v13(p16)
            end,
            Searchbar = {
                HideSearchIcon = true,
                DisplaySearchButton = true,
                Size = UDim2.fromScale(0.85, 1),
                PlaceHolderText = "Search clan " .. v12,
                MaxCharLength = ClanUtil.CLAN_TAG_MAX_CHAR_LIMIT
            },
            DropdownProps = {
                Size = UDim2.fromScale(0.15, 1)
            }
        }),
        TableHeadersWrapper = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.05),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0)
        }, {
            TableHeaders = src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.5, 1),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0)
            }, {
                src.createElement(Padding, {
                    Padding = {
                        Horizontal = 8
                    }
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Bottom",
                    HorizontalAlignment = "Right",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.03, 0)
                }),
                TableHeaderLevel = src.createElement("TextLabel", {
                    Text = "Lv.",
                    TextXAlignment = "Left",
                    TextYAlignment = "Bottom",
                    TextSize = 14,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0.33, 1),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                }),
                TableHeaderMembers = src.createElement("TextLabel", {
                    Text = "Members",
                    TextXAlignment = "Left",
                    TextYAlignment = "Bottom",
                    TextSize = 14,
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(0.33, 1),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            })
        })
    }

    t14[#t14 + 1] = v32
    t6.LeftContainer = src.createElement(Empty, t12, t14)

    local v37 = v20 ~= nil and src.createElement(ClanSearchInspectCard, {
        Clan = v20
    })

    if v37 then
        t6[v31 + 1] = v37
    end

    return src.createElement(Empty, t5, t6)
end

return {
    ClanMenuSearchTab = src2.new(src)(v9)
}
