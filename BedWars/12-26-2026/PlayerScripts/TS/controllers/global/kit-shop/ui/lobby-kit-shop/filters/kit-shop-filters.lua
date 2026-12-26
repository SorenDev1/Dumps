-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DropdownComponent, Empty = out.ColorUtil, out.DropdownComponent, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local SquareCheckBoxTextButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "square-check-box-text-button").SquareCheckBoxTextButton
local BedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").BedwarsClassMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local t1 = {
    {
        text = "All Classes",
        value = ""
    }
}
local v2 = v1.entries(BedwarsClassMeta)

local function v3(p1, p2) -- line: 18
    return p1[2].display < p2[2].display
end

table.sort(v2, v3)

local function v4(p3) -- line: 22
    -- upvalues: t1 (copy)
    local v5 = p3[1]
    local v6 = p3[2]

    table.insert(t1, {
        text = v6.display,
        value = tostring(v5),
        icon = v6.imageId
    })
end

for v7, v8 in v2 do
    local _ = v7 - 1
    local v9 = v8[1]
    local v10 = v8[2]

    table.insert(t1, {
        text = v10.display,
        value = tostring(v9),
        icon = v10.imageId
    })
end

local t4 = {}
local self = setmetatable({}, {
    __index = t4
})

self.ALL = 0
t4[0] = "ALL"
self.OWNED = 1
t4[1] = "OWNED"
self.UNLOCKED = 2
t4[2] = "UNLOCKED"
self.NOT_OWNED = 3
t4[3] = "NOT_OWNED"

local t10 = {
    {
        text = "All",
        value = tostring(self.ALL)
    },
    {
        text = "Owned",
        value = tostring(self.OWNED),
        icon = BedwarsImageId.UNLOCK_SOLID
    },
    {
        text = "Not Owned",
        value = tostring(self.NOT_OWNED),
        icon = BedwarsImageId.BED_COIN_ICON
    }
}

local function v12(p4, p5) -- line: 62
    -- upvalues: ColorUtil (copy), DropdownComponent (copy), Empty (copy), src (copy), SquareCheckBoxTextButton (copy), t1 (copy), t10 (copy)
    local _ = p5.useState
    local t11 = {}

    for v13, v14 in p4 do
        t11[v13] = v14
    end

    t11.SetKitClassFilter = nil
    t11.SetOwnedFilter = nil
    t11.SetFavoritedToggle = nil
    t11.KitClassFilter = nil
    t11.OwnedFilter = nil
    t11.FavoritedToggle = nil

    local t12 = {}

    for v15, v16 in t11 do
        t12[v15] = v16
    end

    local t13 = {
        src.createElement("UIListLayout", {
            HorizontalFlex = "SpaceBetween",
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.25, 0),
            PaddingBottom = UDim.new(0.15, 0)
        })
    }
    local v17 = #t13
    local t14 = {
        ButtonTransparency = 0.5,
        Size = UDim2.fromScale(0.33, 1),
        ButtonColor = ColorUtil.BLACK
    }
    local v18

    for v19, v20 in t1 do
        local _ = v19 - 1

        if v20.value == p4.KitClassFilter == true then
            v18 = v20
            break
        end

        v18 = nil
    end

    t14.DefaultItem = if v18 == nil then t1[1] else v18
    t14.Items = t1
    t14.OnItemSelected = p4.SetKitClassFilter
    t14.LayoutOrder = 0
    t13[v17 + 1] = src.createElement(DropdownComponent, t14, {
        src.createElement("UIStroke", {
            Transparency = 0.5,
            Thickness = 1,
            Color = ColorUtil.WHITE
        })
    })

    local t15 = {
        ButtonTransparency = 0.5,
        Size = UDim2.fromScale(0.33, 1),
        ButtonColor = ColorUtil.BLACK
    }
    local v21

    for v22, v23 in t10 do
        local _ = v22 - 1

        if v23.value == p4.OwnedFilter == true then
            v21 = v23
            break
        end

        v21 = nil
    end

    t15.DefaultItem = if v21 == nil then t10[1] else v21
    t15.Items = t10
    t15.OnItemSelected = p4.SetOwnedFilter
    t15.LayoutOrder = 1
    t13[v17 + 2] = src.createElement(DropdownComponent, t15, {
        src.createElement("UIStroke", {
            Transparency = 0.5,
            Thickness = 1,
            Color = ColorUtil.WHITE
        })
    })
    t13[v17 + 3] = src.createElement(SquareCheckBoxTextButton, {
        Selectable = true,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.3, 0.8),
        Text = {
            Text = "Favorited",
            Bold = false
        },
        OnChecked = p4.SetFavoritedToggle,
        Checked = p4.FavoritedToggle
    })

    return src.createElement(Empty, t12, t13)
end

return {
    OwnedFilter = self,
    KitShopFilters = src2.new(src)(v12)
}
