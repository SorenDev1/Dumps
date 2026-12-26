-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, StringUtil, TabsComponent = out.AutoCanvasScrollingFrame, out.StringUtil, out.TabsComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local SuggestedPlayerListTabs = RuntimeLib.import(script, script.Parent.Parent, "gift-ui-types").SuggestedPlayerListTabs
local GiftingSuggestedListElement = RuntimeLib.import(script, script.Parent, "gifting-suggested-list-element").GiftingSuggestedListElement

local function v2(p1, p2) -- line: 16
    -- upvalues: AutoCanvasScrollingFrame (copy), StringUtil (copy), TabsComponent (copy), v1 (copy), src (copy), AutoCompleteSearchbar (copy), Theme (copy), SuggestedPlayerListTabs (copy), GiftingSuggestedListElement (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(p1.SuggestedPlayerListTab)
    local v5, v6 = useState({})
    local v7, v8 = useState({})

    useEffect(function() -- line: 23
        -- upvalues: p1 (copy), v3 (copy), v6 (copy), v8 (copy), SuggestedPlayerListTabs (copy)
        if v3 ~= SuggestedPlayerListTabs.SERVER or not p1.PlayersInServer then
            if v3 == SuggestedPlayerListTabs.FRIENDS and p1.Friends then
                local Friends = p1.Friends

                local function v9(p3) -- line: 44
                    return {
                        key = p3.name,
                        aliases = { p3.name }
                    }
                end

                local v11 = table.create(#Friends)

                for v12, v13 in Friends do
                    local _ = v12 - 1

                    v11[v12] = {
                        key = v13.name,
                        aliases = { v13.name }
                    }
                end

                v8(v11)
                v6(p1.Friends)
            end
        else
            local PlayersInServer = p1.PlayersInServer

            local function v14(p4) -- line: 26
                return {
                    key = p4.name,
                    aliases = {
                        p4.displayName,
                        p4.name
                    }
                }
            end

            local v16 = table.create(#PlayersInServer)

            for v17, v18 in PlayersInServer do
                local _ = v17 - 1

                v16[v17] = {
                    key = v18.name,
                    aliases = {
                        v18.displayName,
                        v18.name
                    }
                }
            end

            v8(v16)
            v6(p1.PlayersInServer)
        end
    end, {
        p1.Friends,
        p1.PlayersInServer,
        v3
    })

    local function v19(p5, p6) -- line: 75
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v6 (copy), SuggestedPlayerListTabs (copy)
        if p5 == "" then
            local v20 = {}

            if v3 == SuggestedPlayerListTabs.SERVER then
                if p1.PlayersInServer then
                    v20 = p1.PlayersInServer
                end
            elseif v3 == SuggestedPlayerListTabs.FRIENDS and p1.Friends then
                v20 = p1.Friends
            end

            v6(v20)

            return nil
        end

        local t1 = {}
        local n1 = 0

        for v21, v22 in v5 do
            local _ = v21 - 1
            local name = v22.name

            if table.find(p6, name) ~= nil == true then
                n1 += 1
                t1[n1] = v22
            end
        end

        v6(t1)
    end

    local t2 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = p1.Size,
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 12),
            PaddingRight = UDim.new(0, 16),
            PaddingLeft = UDim.new(0, 16)
        })
    }
    local v23 = #t3
    local t4 = {
        Value = v3
    }
    local v24 = v1.values(SuggestedPlayerListTabs)

    local function v25(p7) -- line: 129
        -- upvalues: StringUtil (copy)
        return {
            value = p7,
            text = StringUtil.capitalizeFirstLetter(p7)
        }
    end

    local v27 = table.create(#v24)

    for v28, v29 in v24 do
        local _ = v28 - 1

        v27[v28] = {
            value = v29,
            text = StringUtil.capitalizeFirstLetter(v29)
        }
    end

    t4.Tabs = v27

    t4.OnChange = function(p8) -- line: 142
        -- upvalues: v4 (copy)
        v4(p8.value)
    end

    t4.FrameProps = {
        LayoutOrder = 1
    }
    t3[v23 + 1] = src.createElement(TabsComponent, t4)
    t3[v23 + 2] = src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 28),
        BackgroundColor3 = Theme.backgroundPrimary
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 4),
            PaddingRight = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement(AutoCompleteSearchbar, {
            BackgroundTransparency = 1,
            InputText = "",
            PlaceHolderText = "Username",
            LayoutOrder = 2,
            AutoLocalize = false,
            Items = v7,
            Size = UDim2.new(0.85, 0, 0, 28),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            OnTextChange = v19
        })
    })

    local function v30(p9, p10) -- line: 178
        return p9.name < p10.name
    end

    table.sort(v5, v30)

    local v31

    if v5 ~= nil then
        v31 = {}

        local n2 = 0

        for v32, v33 in v5 do
            local v34 = if v32 - 1 >= 50 then nil else src.createElement(GiftingSuggestedListElement, {
                OfflineDisplayPlayer = v33,
                SetSelectedUser = p1.SetSelectedUser
            })

            if v34 ~= nil then
                n2 += 1
                v31[n2] = v34
            end
        end
    else
        v31 = v5
    end

    local t5 = {
        ScrollingFrameProps = {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 1, -70)
        }
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        })
    }
    local v35 = #t6

    for v36, v37 in v31 do
        t6[v35 + v36] = v37
    end

    t3[v23 + 3] = src.createElement(AutoCanvasScrollingFrame, t5, t6)

    return src.createElement("Frame", t2, t3)
end

return {
    GiftingSuggestedList = src2.new(src)(v2)
}
