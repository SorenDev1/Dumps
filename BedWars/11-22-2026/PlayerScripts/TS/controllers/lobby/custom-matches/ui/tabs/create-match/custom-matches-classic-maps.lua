-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, Empty, ImageGrid = out.ButtonComponent, out.Empty, out.ImageGrid
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Searchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "searchbar").Searchbar
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local getMapMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-meta").getMapMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local no_image = images.ui.common.placeholders.no_image

local function v1(p1, p2) -- line: 14
    -- upvalues: ButtonComponent (copy), Empty (copy), ImageGrid (copy), src (copy), Searchbar (copy), getMapMeta (copy), Theme (copy), no_image (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState("")
    local v4, v5 = useState(true)
    local v6, v7 = useState("")
    local maps = p1.SelectedGamemode.metadata.maps

    local function v8(p3) -- line: 22
        return p3.mapName
    end

    local v9 = table.create(#maps)

    for v10, v11 in maps do
        local _ = v10 - 1

        v9[v10] = v11.mapName
    end

    local function v12(p4) -- line: 32
        -- upvalues: getMapMeta (copy), no_image (copy)
        local v13 = string.split(p4, "_")[1]
        local v14 = getMapMeta(p4)

        if v14 ~= nil then
            v14 = v14.mapImage
        end

        local v15 = if v13 == "" then v13 else v13 and v14
        local v16, v17

        if v15 == "" then
            v17 = no_image
        elseif v15 then
            v16 = v14[v13]

            if v16 == nil then
                v16 = no_image
            end

            v17 = v16
        else
            v17 = no_image
        end

        return {
            imageId = v17,
            alt = string.gsub(string.split(p4, "_")[2], "-", " "),
            id = p4
        }
    end

    local v18 = table.create(#v9)

    for v19, v20 in v9 do
        v18[v19] = v12(v20, v19 - 1, v9)
    end

    table.insert(v18, 1, {
        alt = "Random",
        id = "",
        imageId = no_image
    })

    local v21 = string.lower(v2)

    local function v22(p5) -- line: 72
        -- upvalues: v21 (copy)
        if #v21 == 0 then
            return true
        end

        if string.find(string.lower(p5.alt), v21, 1, true) == nil then
            return string.find(string.lower(p5.id), v21, 1, true) ~= nil
        end

        return true
    end

    local t2 = {}
    local n1 = 0

    for v23, v24 in v18 do
        if v22(v24, v23 - 1, v18) == true then
            n1 += 1
            t2[n1] = v24
        end
    end

    local function v25(p6, p7) -- line: 88
        -- upvalues: v4 (copy)
        if p6.id == p7.id then
            return false
        end

        if p6.id == "" then
            return true
        end

        if p7.id == "" then
            return false
        end

        if p6.id == "to4_Sandbox" then
            return true
        end

        if p7.id == "to4_Sandbox" then
            return false
        end

        local v26 = string.lower(p6.alt)
        local v27 = string.lower(p7.alt)

        if v26 == v27 then
            if v4 then
                return p6.id < p7.id
            end

            return p6.id > p7.id
        end

        if v4 then
            return v26 < v27
        end

        return v27 < v26
    end

    table.sort(t2, v25)

    local n2 = -1

    for v28, v29 in t2 do
        local _ = v28 - 1

        if v29.id == v6 == true then
            n2 = v28 - 1
            break
        end
    end

    useEffect(function() -- line: 126
        -- upvalues: p1 (copy), v7 (copy)
        v7("")
        p1.setMapInfo({
            queueType = p1.SelectedGamemode.queueType,
            selectedMap = {
                name = "Random",
                id = ""
            }
        })
    end, { p1.SelectedGamemode })

    local t3 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v30, v31 in FrameProps do
            t3[v30] = v31
        end
    end

    return src.createFragment({
        CustomMatchesDefaultMaps = src.createElement(Empty, t3, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextTransparency = 0.1,
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 14),
                Text = "<b>SELECT A MAP (" .. tostring(#t2) .. ")</b>",
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Roboto
            }),
            MapControls = src.createElement(Empty, {
                Size = UDim2.new(1, 0, 0, 28),
                Position = UDim2.fromOffset(0, 22)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4)
                }),
                src.createElement(Searchbar, {
                    PlaceHolderText = "SEARCH MAPS...",
                    MaxTextSize = 20,
                    LayoutOrder = 1,
                    Size = UDim2.new(0.35, 0, 1, 0),
                    InputText = v2,
                    OnTextChange = v3,
                    BarColor = Theme.interactionPrimary,
                    CornerRadius = UDim.new(0, 5)
                }),
                SortButton = src.createElement(ButtonComponent, {
                    TextSize = 12,
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(104, 28),
                    Text = "SORT: " .. (v4 and "A-Z" or "Z-A"),
                    BackgroundColor3 = Theme.interactionPrimary,
                    CornerRadius = UDim.new(0, 5),
                    OnClick = function() -- OnClick | line: 188
                        -- upvalues: v4 (copy), v5 (copy)
                        return v5(not v4)
                    end
                })
            }),
            [p1.SelectedGamemode.metadata.title .. ":" .. v2 .. ":" .. (if v4 then "ascending" else "descending")] = src.createElement(ImageGrid, {
                UpdateContainerSize = false,
                ToFriendlyCase = false,
                Size = UDim2.new(1, 0, 1, -58),
                Position = UDim2.fromOffset(0, 58),
                ScrollingDirection = Enum.ScrollingDirection.Y,
                Images = t2,
                CurrentIndex = n2,
                OnSelectionChange = function(p8, p9, p10) -- OnSelectionChange | line: 199
                    -- upvalues: p1 (copy), v7 (copy)
                    v7(p8)
                    p1.setMapInfo({
                        queueType = p1.SelectedGamemode.queueType,
                        selectedMap = {
                            id = p8,
                            name = p9,
                            thumbnail = p10
                        }
                    })
                end,
                ImageSize = UDim2.new(0.24, 0, 0, 86)
            })
        })
    })
end

return {
    CustomMatchesClassicMaps = src2.new(src)(v1)
}
