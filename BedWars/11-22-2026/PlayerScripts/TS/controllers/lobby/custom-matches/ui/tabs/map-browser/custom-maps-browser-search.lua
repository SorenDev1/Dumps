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

local v8 = table.create(#t3)

for v9, v10 in t3 do
    local _ = v9 - 1

    v8[v9] = {
        text = "SORT: " .. string.upper(v10),
        value = v10
    }
end

local v11 = v1.entries(SortPreference)

local function v12(p3) -- line: 67
    local v13 = p3[1]
    local v14 = p3[2]

    return {
        text = "SORT: " .. string.upper(v13),
        value = tostring(v14)
    }
end

local v15 = table.create(#v11)

for v16, v17 in v11 do
    local _ = v16 - 1
    local v18 = v17[1]
    local v19 = v17[2]

    v15[v16] = {
        text = "SORT: " .. string.upper(v18),
        value = tostring(v19)
    }
end

local function v20(p4, p5) -- line: 82
    -- upvalues: DeviceUtil (copy), DropdownComponent (copy), Empty (copy), KnitClient (copy), src (copy), DropdownSearchbar (copy), MapBrowser (copy), MapBrowserQueryFields (copy), SortPreference (copy), MapBrowserTagsGrid (copy), t1 (copy), v8 (copy), v15 (copy)
    local useState, useBinding, useEffect = p5.useState, p5.useBinding, p5.useEffect
    local v21, v22 = useState(v8[1].value)
    local v23 = tonumber(v15[2].value)

    if v23 == nil then
        v23 = SortPreference.DESCENDING
    end

    local v24, v25 = useState(v23)
    local v26, v27 = useState("")
    local v28, v29 = useState(false)
    local v30, v31 = useBinding({})
    local v32, v33 = useBinding(0)

    local function v34(p6, _, p8) -- line: 96
        -- upvalues: p4 (copy), v21 (copy), v24 (copy), v27 (copy), v28 (copy), v30 (copy), KnitClient (copy), MapBrowserQueryFields (copy)
        local t4 = {}
        local v35 = if p8 == nil then p8 else p8.queryField

        if v35 ~= "" and v35 then
            local v36

            for v37, v38 in MapBrowserQueryFields do
                local _ = v37 - 1

                if v38 == (if p8 == nil then p8 else p8.queryField) == true then
                    v36 = v38
                    break
                end

                v36 = nil
            end

            if v36 then
                table.insert(t4, v36)
            end
        end

        v27(p6)
        p4.SetLoading(true)

        local t5 = {
            search = p6,
            queryFields = if #t4 == 0 then nil else t4,
            sortBy = v21,
            sortPreference = v24,
            filterTags = v30:getValue(),
            skip = if p8 == nil then p8 else p8.skip,
            featured = v28
        }
        local CustomMapBrowserController = KnitClient.Controllers.CustomMapBrowserController
        local t6 = {}

        for v40, v41 in t5 do
            t6[v40] = v41
        end

        CustomMapBrowserController:searchMap(t6):andThen(function(p9) -- line: 149
            -- upvalues: t5 (copy), p4 (copy)
            p4.onSearchComplete(t5, p9)
            p4.SetLoading(false)
        end)
    end

    useEffect(function() -- line: 155
        -- upvalues: p4 (copy), v26 (copy), v32 (copy), v33 (copy), v34 (copy), DeviceUtil (copy), MapBrowser (copy)
        if v32:getValue() == p4.Page then
            return nil
        end

        if not DeviceUtil.isHoarceKat() then
            v34(v26, false, {
                skip = (p4.Page - 1) * MapBrowser.MAPS_PER_PAGE
            })
        end

        v33(p4.Page)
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
                    OnFocusLost = function(p10, p11, p12, _) -- OnFocusLost | line: 194
                        -- upvalues: v34 (copy)
                        if p11 then
                            v34(p10, p11, {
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
                    DefaultItem = v8[1],
                    Items = v8,
                    OnItemSelected = function(p14) -- OnItemSelected | line: 216
                        -- upvalues: v22 (copy)
                        v22(p14)
                    end
                }),
                SortPreferenceDropdown = src.createElement(DropdownComponent, {
                    LayoutOrder = 3,
                    Size = UDim2.new(0.175, 0, 0.825, 0),
                    DefaultItem = v15[2],
                    Items = v15,
                    OnItemSelected = function(p15) -- OnItemSelected | line: 225
                        -- upvalues: v25 (copy)
                        local v43 = tonumber(p15)

                        if v43 ~= 0 and v43 == v43 and v43 then
                            v25(v43)
                        end
                    end
                })
            }),
            src.createElement(MapBrowserTagsGrid, {
                Featured = true,
                OnChange = function(_, _, p18) -- OnChange | line: 235
                    -- upvalues: v31 (copy)
                    v31(p18)
                end,
                OnSelectFeatured = function(p19) -- OnSelectFeatured | line: 238
                    -- upvalues: v29 (copy)
                    v29(p19)
                end,
                FrameProps = {
                    Size = UDim2.new(1, 0, 0.35, 0)
                }
            })
        })
    })
end

return {
    CustomMapsBrowserSearch = src2.new(src)(v20)
}
