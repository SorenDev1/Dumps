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

local v6 = table.create(#v2)

for v7, v8 in v2 do
    local _ = v7 - 1
    local _ = v8[1]
    local v9 = v8[2]

    v6[v7] = {
        text = StringUtil.capitalizeFirstLetter(v9),
        value = v9
    }
end

local function v10(_, p3) -- line: 36
    -- upvalues: CircularSpinner (copy), DeviceUtil (copy), Empty (copy), Padding (copy), KnitClient (copy), src (copy), Pagination (copy), DropdownSearchbar (copy), ClanUtil (copy), SearchClansField (copy), HoarcekatDummyClanSearchList (copy), ClanMenuSearchClanList (copy), ClanSearchInspectCard (copy), v6 (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local v11, v12 = useState("")
    local v13, v14 = useState(SearchClansField.Name)
    local v15, v16 = useState(1)
    local v17, v18 = useState(if DeviceUtil.isHoarceKat() then HoarcekatDummyClanSearchList else {})
    local v19, v20 = useState(false)
    local v21, v22 = useState(nil)
    local v23

    local function v24(p4, p5) -- line: 49
        -- upvalues: v13 (copy), v16 (copy), v18 (copy), v20 (copy), v22 (copy), v23 (ref), KnitClient (copy)
        local v25 = p5
        local v26 = p5

        if p5 == nil then
            v25 = 1
            v26 = 1
        end

        if p4 == "" or not p4 then
            v23()
        else
            v20(true)
            KnitClient.Controllers.ClanSearchController:searchClan({
                keyword = p4,
                searchField = v13,
                page = math.max(v26 - 1, 0)
            }):andThen(function(p6) -- line: 60
                -- upvalues: v25 (ref), v16 (copy), v18 (copy), v20 (copy), v22 (copy)
                local t2 = {}
                local v28 = #t2
                local v29 = if p6 == nil then p6 else p6.clans

                if v29 == nil then
                    v29 = {}
                end

                table.move(v29, 1, #v29, v28 + 1, t2)
                v18(t2)
                v16(v25)

                if #t2 ~= 0 then
                    v22(t2[1])
                end

                v20(false)
            end)
        end
    end

    v23 = function(p7) -- line: 85
        -- upvalues: v18 (copy), v20 (copy), v22 (copy), KnitClient (copy)
        if p7 then
            v20(true)
        end

        KnitClient.Controllers.ClanSearchController:getRecommenedClans():andThen(function(p8) -- line: 90
            -- upvalues: p7 (copy), v18 (copy), v20 (copy), v22 (copy)
            local t3 = {}
            local v30 = #t3
            local v31 = if p8 == nil then p8 else p8.clans

            if v31 == nil then
                v31 = {}
            end

            table.move(v31, 1, #v31, v30 + 1, t3)
            v18(t3)

            if #t3 ~= 0 then
                v22(t3[1])
            end

            if p7 then
                v20(false)
            end
        end):catch(function(_) -- line: 111
            -- upvalues: p7 (copy), v20 (copy)
            if p7 then
                v20(false)
            end
        end)
    end

    local function v32(p10) -- line: 117
        -- upvalues: v18 (copy), v20 (copy), v22 (copy), KnitClient (copy)
        if p10 then
            v20(true)
        end

        return KnitClient.Controllers.ClanSearchController:getRandomClans():andThen(function(p11) -- line: 122
            -- upvalues: p10 (copy), v18 (copy), v20 (copy), v22 (copy)
            local t4 = {}
            local v33 = #t4
            local v34 = if p11 == nil then p11 else p11.clans

            if v34 == nil then
                v34 = {}
            end

            table.move(v34, 1, #v34, v33 + 1, t4)
            v18(t4)

            if #t4 ~= 0 then
                v22(t4[1])
            end

            if p10 then
                v20(false)
            end
        end):catch(function(_) -- line: 143
            -- upvalues: p10 (copy), v20 (copy)
            if p10 then
                v20(false)
            end
        end)
    end

    useEffect(function() -- line: 152
        -- upvalues: v32 (copy), DeviceUtil (copy)
        if not DeviceUtil.isHoarceKat() then
            v32(true)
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
    local v35 = #t6
    local v36

    if v19 then
        v36 = src.createElement(CircularSpinner, {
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
        local v37

        if #v17 == 0 then
            v37 = src.createElement("TextLabel", {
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
            local v38 = #t7
            local t8 = {
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0.76, 0),
                Clans = v17,
                SelectedClanId = if v21 == nil then v21 else v21.clanId
            }

            t8.SetSelectedClan = v22
            t7[v38 + 1] = src.createElement(ClanMenuSearchClanList, t8)

            if v11 ~= nil then
                local v39 = src.createElement(Pagination, {
                    NumPagesAroundCurr = 0,
                    Page = v15,
                    OnPageChage = function(p13) -- OnPageChage | line: 202
                        -- upvalues: v11 (copy), v16 (copy), v24 (copy)
                        v16(p13)
                        v24(v11, p13)
                    end,
                    FrameProps = {
                        LayoutOrder = 4,
                        Size = UDim2.new(1, 0, 0.06, 0)
                    }
                })

                if v39 then
                    t7[v38 + 2] = v39
                end
            end

            v37 = src.createFragment(t7)
        end

        local t11 = {}

        t11[#t11 + 1] = v37
        v36 = src.createFragment(t11)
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
            DropdownItems = v6,
            OnFocusLost = function(p14, p15) -- OnFocusLost | line: 251
                -- upvalues: v12 (copy), v24 (copy)
                if not p15 then
                    return nil
                end

                v12(p14)
                v24(p14)
            end,
            OnDropdownValueChange = function(p16) -- OnDropdownValueChange | line: 258
                -- upvalues: v14 (copy)
                v14(p16)
            end,
            Searchbar = {
                HideSearchIcon = true,
                DisplaySearchButton = true,
                Size = UDim2.fromScale(0.85, 1),
                PlaceHolderText = "Search clan " .. v13,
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

    t14[#t14 + 1] = v36
    t6.LeftContainer = src.createElement(Empty, t12, t14)

    local v41 = v21 ~= nil and src.createElement(ClanSearchInspectCard, {
        Clan = v21
    })

    if v41 then
        t6[v35 + 1] = v41
    end

    return src.createElement(Empty, t5, t6)
end

return {
    ClanMenuSearchTab = src2.new(src)(v10)
}
