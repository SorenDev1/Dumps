-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, DropdownComponent, Empty = out.DeviceUtil, out.DropdownComponent, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local deepCopy = v1.deepCopy
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local DropdownSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "dropdown-searchbar").DropdownSearchbar
local MapBrowser = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-browser", "map-browser-constants").MapBrowser
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-browser", "map-browser-types")
local MapBrowserQueryFields, MapBrowserSortFields, SortPreference = v2.MapBrowserQueryFields, v2.MapBrowserSortFields, v2.SortPreference
local MapBrowserTagsGrid = RuntimeLib.import(script, script.Parent, "map-browser-tags-grid").MapBrowserTagsGrid
local t1 = {
    {
        text = "ALL",
        value = "all"
    },
    {
        text = "MAP TITLE",
        value = MapBrowserQueryFields["0" + 1]
    },
    {
        text = "MAP DESCRIPTION",
        value = MapBrowserQueryFields["1" + 1]
    },
    {
        text = "CREATOR",
        value = MapBrowserQueryFields["2" + 1]
    },
    {
        text = "MAP CODE",
        value = MapBrowserQueryFields["3" + 1]
    }
}
local t2 = {
    "dislikes"
}
local v3 = deepCopy(MapBrowserSortFields)

local function v4(p1) -- line: 38
    -- upvalues: t2 (copy)
    return table.find(t2, p1) == nil
end

local t3 = {}
local n1 = 0

for v5, v6 in v3 do
    local _ = v5 - 1

    if table.find(t2, v6) == nil == true then
        n1 += 1
        t3[n1] = v6
    end
end

local function v7(p2) -- line: 53
    return {
        text = "SORT: " .. string.upper(p2),
        value = p2
    }
end

local v9 = table.create(#t3)

for v10, v11 in t3 do
    local _ = v10 - 1

    v9[v10] = {
        text = "SORT: " .. string.upper(v11),
        value = v11
    }
end

local v12 = v1.entries(SortPreference)

local function v13(p3) -- line: 67
    local v14 = p3[1]
    local v15 = p3[2]

    return {
        text = "SORT: " .. string.upper(v14),
        value = tostring(v15)
    }
end

local v17 = table.create(#v12)

for v18, v19 in v12 do
    local _ = v18 - 1
    local v20 = v19[1]
    local v21 = v19[2]

    v17[v18] = {
        text = "SORT: " .. string.upper(v20),
        value = tostring(v21)
    }
end

local function v22(p4, p5) -- line: 82
    -- upvalues: DeviceUtil (copy), DropdownComponent (copy), Empty (copy), KnitClient (copy), src (copy), DropdownSearchbar (copy), MapBrowser (copy), MapBrowserQueryFields (copy), SortPreference (copy), MapBrowserTagsGrid (copy), t1 (copy), v9 (copy), v17 (copy)
    local useState, useBinding, useEffect = p5.useState, p5.useBinding, p5.useEffect
    local v23, v24 = useState(v9[1].value)
    local v25 = tonumber(v17[2].value)

    if v25 == nil then
        v25 = SortPreference.DESCENDING
    end

    local v26, v27 = useState(v25)
    local v28, v29 = useState("")
    local v30, v31 = useState(false)
    local v32, v33 = useBinding({})
    local v34, v35 = useBinding(0)

    local function v36(p6, _, p8) -- line: 96
        -- upvalues: p4 (copy), v23 (copy), v26 (copy), v29 (copy), v30 (copy), v32 (copy), KnitClient (copy), MapBrowserQueryFields (copy)
        local t4 = {}
        local v37 = if p8 == nil then p8 else p8.queryField

        if v37 ~= "" and v37 then
            local v38

            for v39, v40 in MapBrowserQueryFields do
                local _ = v39 - 1

                if v40 == (if p8 == nil then p8 else p8.queryField) == true then
                    v38 = v40
                    break
                end

                v38 = nil
            end

            if v38 then
                table.insert(t4, v38)
            end
        end

        v29(p6)
        p4.SetLoading(true)

        local t5 = {
            search = p6,
            queryFields = if #t4 == 0 then nil else t4,
            sortBy = v23,
            sortPreference = v26,
            filterTags = v32:getValue(),
            skip = if p8 == nil then p8 else p8.skip,
            featured = v30
        }
        local CustomMapBrowserController = KnitClient.Controllers.CustomMapBrowserController
        local t6 = {}

        for v42, v43 in t5 do
            t6[v42] = v43
        end

        CustomMapBrowserController:searchMap(t6):andThen(function(p9) -- line: 149
            -- upvalues: t5 (copy), p4 (copy)
            if p9 then
                p4.onSearchComplete(t5, p9)
            end

            p4.SetLoading(false)
        end)
    end

    useEffect(function() -- line: 157
        -- upvalues: p4 (copy), v28 (copy), v34 (copy), v35 (copy), v36 (copy), DeviceUtil (copy), MapBrowser (copy)
        if v34:getValue() == p4.Page then
            return nil
        end

        if not DeviceUtil.isHoarceKat() then
            v36(v28, false, {
                skip = (p4.Page - 1) * MapBrowser.MAPS_PER_PAGE
            })
        end

        v35(p4.Page)
    end, { p4.Page })

    return src.createFragment({
        CustomMapsBrowserSearch = src.createElement(Empty, {
            LayoutOrder = 1,
            ZIndex = 100,
            Size = p4.Size or UDim2.fromScale(1, 0.12)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4)
            }),
            SearchContainer = src.createElement(Empty, {
                LayoutOrder = 1,
                ZIndex = 100,
                Size = UDim2.new(1, 0, 0.625, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0.01, 0)
                }),
                src.createElement(DropdownSearchbar, {
                    Size = UDim2.new(0.68, 0, 1, 0),
                    DropdownItems = t1,
                    OnFocusLost = function(p10, p11, p12, _) -- OnFocusLost | line: 196
                        -- upvalues: v36 (copy)
                        if p11 then
                            v36(p10, p11, {
                                queryField = p12
                            })
                        end
                    end,
                    Searchbar = {
                        PlaceHolderText = "SEARCH",
                        HideSearchIcon = true,
                        DisplaySearchButton = true,
                        Size = UDim2.fromScale(0.81, 1)
                    },
                    FrameProps = {
                        LayoutOrder = 1,
                        ZIndex = 100
                    }
                }),
                SortByDropdown = src.createElement(DropdownComponent, {
                    LayoutOrder = 2,
                    Size = UDim2.new(0.125, 0, 0.825, 0),
                    DefaultItem = v9[1],
                    Items = v9,
                    OnItemSelected = function(p14) -- OnItemSelected | line: 218
                        -- upvalues: v24 (copy)
                        v24(p14)
                    end
                }),
                SortPreferenceDropdown = src.createElement(DropdownComponent, {
                    LayoutOrder = 3,
                    Size = UDim2.new(0.175, 0, 0.825, 0),
                    DefaultItem = v17[2],
                    Items = v17,
                    OnItemSelected = function(p15) -- OnItemSelected | line: 227
                        -- upvalues: v27 (copy)
                        local v45 = tonumber(p15)

                        if v45 ~= 0 and v45 == v45 and v45 then
                            v27(v45)
                        end
                    end
                })
            }),
            src.createElement(MapBrowserTagsGrid, {
                Featured = true,
                OnChange = function(_, _, p18) -- OnChange | line: 237
                    -- upvalues: v33 (copy)
                    v33(p18)
                end,
                OnSelectFeatured = function(p19) -- OnSelectFeatured | line: 240
                    -- upvalues: v31 (copy)
                    v31(p19)
                end,
                FrameProps = {
                    Size = UDim2.new(1, 0, 0.35, 0)
                }
            })
        })
    })
end

return {
    CustomMapsBrowserSearch = src2.new(src)(v22)
}
