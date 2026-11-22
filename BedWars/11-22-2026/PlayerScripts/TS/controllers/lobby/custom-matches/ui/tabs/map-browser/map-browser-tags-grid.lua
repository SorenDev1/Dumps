-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding = out.ColorUtil, out.Empty, out.Padding
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MapBrowserTags = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-browser", "map-browser-tags").MapBrowserTags
local MapSaveUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-save-util").MapSaveUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), v1 (copy), src (copy), MapBrowserTags (copy), MapSaveUtil (copy), Theme (copy)
    local useState = p2.useState
    local v3, v4 = useState(p1.DefaultTags or {})
    local v5, v6 = useState(false)
    local t1 = {
        LayoutOrder = 2,
        ZIndex = 100,
        Size = UDim2.new(1, 0, 0.35, 0)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v7, v8 in FrameProps do
            t1[v7] = v8
        end
    end

    local v9 = v1.values(MapBrowserTags)

    local function v10(p3, p4) -- line: 29
        return p3 < p4
    end

    table.sort(v9, v10)

    local function v11(p5, p6) -- line: 33
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), ColorUtil (copy), Padding (copy), src (copy), MapSaveUtil (copy), Theme (copy)
        local v12 = table.find(v3, p5) ~= nil

        return src.createFragment({
            TagPill = src.createElement("TextButton", {
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = "X",
                Position = UDim2.new(0.5, 0, 0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = string.upper(p5),
                TextSize = 9,
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
                BackgroundColor3 = if v12 then Theme.mcGold else ColorUtil.BLACK,
                BackgroundTransparency = 0.3,
                BorderSizePixel = 0,
                [src.Event.MouseEnter] = function(_) -- line: 49
                end,
                [src.Event.MouseLeave] = function(_) -- line: 50
                end,
                [src.Event.Activated] = function(_) -- line: 51
                    -- upvalues: p5 (copy), v12 (copy), p1 (copy), v3 (copy), v4 (copy), MapSaveUtil (copy)
                    if v12 then
                        local n1 = -1

                        for v13, v14 in v3 do
                            local _ = v13 - 1

                            if v14 == p5 == true then
                                n1 = v13 - 1
                                break
                            end
                        end

                        table.remove(v3, n1 + 1)
                        v4(v3)
                        p1.OnChange(p5, false, v3)
                    else
                        local v15 = #v3
                        local MaxTags = p1.MaxTags

                        if MaxTags == nil then
                            MaxTags = MapSaveUtil.MAP_MAX_TAGS
                        end

                        if MaxTags <= v15 then
                            return nil
                        end

                        local t4 = {}
                        local v16 = #t4
                        local v17 = #v3

                        table.move(v3, 1, v17, v16 + 1, t4)
                        t4[v16 + v17 + 1] = p5
                        v4(t4)

                        local t5 = {}
                        local v18 = #t5
                        local v19 = #v3

                        table.move(v3, 1, v19, v18 + 1, t5)
                        t5[v18 + v19 + 1] = p5
                        p1.OnChange(p5, true, t5)
                    end
                end,
                LayoutOrder = p6
            }, {
                src.createElement(Padding, {
                    Padding = {
                        Horizontal = 8,
                        Vertical = 4
                    }
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                })
            })
        })
    end

    local v20 = table.create(#v9)

    for v21, v22 in v9 do
        v20[v21] = v11(v22, v21 - 1, v9)
    end

    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        })
    }
    local v23 = #t6

    for v24, v25 in v20 do
        t6[v23 + v24] = v25
    end

    local v26 = #t6
    local Featured = p1.Featured

    Featured = Featured and src.createFragment({
        FeaturedTagPill = src.createElement("TextButton", {
            Size = UDim2.fromScale(0, 1),
            AutomaticSize = "X",
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = "⭐ FEATURED",
            TextSize = 9,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
            BackgroundColor3 = if v5 then Theme.mcGold else ColorUtil.BLACK,
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            [src.Event.Activated] = function(_) -- line: 143
                -- upvalues: p1 (copy), v5 (copy), v6 (copy)
                if v5 then
                    v6(false)

                    if p1.OnSelectFeatured then
                        p1.OnSelectFeatured(false)
                    end
                else
                    v6(true)

                    if p1.OnSelectFeatured then
                        p1.OnSelectFeatured(true)
                    end
                end
            end,
            LayoutOrder = #v1.values(MapBrowserTags) + 1
        }, {
            src.createElement(Padding, {
                Padding = {
                    Horizontal = 8,
                    Vertical = 4
                }
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        })
    })

    if Featured then
        t6[v26 + 1] = Featured
    end

    return src.createFragment({
        TagsContainer = src.createElement(Empty, t1, t6)
    })
end

return {
    MapBrowserTagsGrid = src2.new(src)(v2)
}
