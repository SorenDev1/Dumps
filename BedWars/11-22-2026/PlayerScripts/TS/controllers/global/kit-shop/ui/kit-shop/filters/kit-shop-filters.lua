-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Checkbox, DropdownComponent, Empty = out.Checkbox, out.DropdownComponent, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class").BedwarsClass
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local t10 = {
    {
        text = "Any Class",
        value = ""
    },
    {
        text = "Fighter",
        value = tostring(BedwarsClass.FIGHTER)
    },
    {
        text = "Movement",
        value = tostring(BedwarsClass.MOVEMENT)
    },
    {
        text = "Economy",
        value = tostring(BedwarsClass.ECONOMY)
    },
    {
        text = "Ranged",
        value = tostring(BedwarsClass.RANGED)
    },
    {
        text = "Support",
        value = tostring(BedwarsClass.SUPPORT)
    },
    {
        text = "Destroyer",
        value = tostring(BedwarsClass.DESTROYER)
    },
    {
        text = "Tank",
        value = tostring(BedwarsClass.TANK)
    },
    {
        text = "Defender",
        value = tostring(BedwarsClass.DEFENDER)
    }
}
local t11 = {
    {
        text = "Default Sort",
        value = ""
    },
    {
        text = "A → Z",
        value = "A → Z"
    },
    {
        text = "Z → A",
        value = "Z → A"
    }
}

local function v1(p1, p2) -- line: 49
    -- upvalues: Checkbox (copy), DropdownComponent (copy), Empty (copy), src (copy), Theme (copy), t10 (copy), t11 (copy)
    local _, _ = p2.useEffect, p2.useState

    return src.createElement(Empty, {
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder,
        Visible = p1.Visible
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0.03, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(Checkbox, {
            Text = "<b>Kit Unlocked</b>",
            AspectRatio = 4.866666666666666,
            LayoutOrder = 0,
            Value = p1.KitUnlockedToggle,
            SetValue = p1.SetKitUnlockedToggle,
            Size = UDim2.fromScale(0.16, 1),
            BoxColor = Theme.backgroundSecondary
        }),
        src.createElement(Checkbox, {
            Text = "<b>Battlepass</b>",
            AspectRatio = 4.866666666666666,
            LayoutOrder = 1,
            Value = p1.BattlePassKitsToggle,
            SetValue = p1.SetBattlePassKitsToggle,
            Size = UDim2.fromScale(0.16, 1),
            BoxColor = Theme.backgroundSecondary
        }),
        src.createElement(Checkbox, {
            Text = "<b>Favorited</b>",
            AspectRatio = 4.866666666666666,
            LayoutOrder = 2,
            Value = p1.FavoritedToggle,
            SetValue = p1.SetFavoritedToggle,
            Size = UDim2.fromScale(0.16, 1),
            BoxColor = Theme.backgroundSecondary
        }),
        src.createElement(DropdownComponent, {
            LayoutOrder = 3,
            DefaultItem = t10[1],
            Items = t10,
            OnItemSelected = p1.SetKitClassFilter,
            Size = UDim2.fromScale(0.2, 1)
        }),
        src.createElement(DropdownComponent, {
            LayoutOrder = 4,
            DefaultItem = t11[1],
            Items = t11,
            OnItemSelected = p1.SetKitSortAlgorithm,
            Size = UDim2.fromScale(0.2, 1)
        })
    })
end

return {
    KitShopFilters = src2.new(src)(v1)
}
