-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, TimedProgressBar = out.ColorUtil, out.Empty, out.TimedProgressBar
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local CraftingStatus = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "crafting-entity", "crafting-entity-types").CraftingStatus
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local IngredientBox = RuntimeLib.import(script, script.Parent, "ingredient-box").IngredientBox

local function v2(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), Empty (copy), TimedProgressBar (copy), v1 (copy), src (copy), Workspace (copy), CraftingStatus (copy), getItemMeta (copy), IngredientBox (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(0)
    local MaxNumIngredients = p1.MaxNumIngredients

    if MaxNumIngredients == nil then
        MaxNumIngredients = 3
    end

    local v5 = MaxNumIngredients - #p1.Inventory
    local t1 = {}
    local n1 = 0
    local v6 = false

    while true do
        if v6 then
            n1 += 1
        else
            v6 = true
        end

        if n1 < v5 then
            table.insert(t1, (src.createElement(IngredientBox)))
            continue
        end

        break
    end

    local Text = p1.Text

    useEffect(function() -- line: 42
        -- upvalues: p1 (copy), v4 (copy), Workspace (copy), CraftingStatus (copy)
        if p1.CraftingStatus == CraftingStatus.crafting then
            local timeToCraft = p1.timeToCraft

            v4(Workspace:GetServerTimeNow() + timeToCraft)
        end
    end, { p1.CraftingStatus })

    local t2 = {
        MaxDistance = 35,
        ExtentsOffsetWorldSpace = Vector3.new(0, 1, 0),
        AlwaysOnTop = true,
        ResetOnSpawn = false,
        Size = UDim2.fromScale(7, 3),
        SizeOffset = Vector2.new(0, 1)
    }
    local t3 = {}
    local v8 = #t3
    local v9 = p1.CraftingStatus == CraftingStatus.crafting and v3 > 0 and src.createElement(TimedProgressBar, {
        HideOnComplete = true,
        EndTime = v3,
        ProgressBarConfig = {
            BarColor = ColorUtil.WHITE
        },
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 0.1)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    })

    if v9 then
        t3[v8 + 1] = v9
    end

    local _ = #t3
    local t4 = {
        BackgroundTransparency = 0.3,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0.13),
        Size = UDim2.fromScale(1, 0.87),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0),
            PaddingRight = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.05, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        Title = src.createElement("TextLabel", {
            SizeConstraint = "RelativeYY",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            TextXAlignment = "Center",
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.15),
            Text = Text,
            TextColor3 = ColorUtil.WHITE
        })
    }
    local _ = #t5
    local v10 = v1.entries(p1.Inventory)

    local function v11(p3) -- line: 114
        -- upvalues: src (copy), getItemMeta (copy), IngredientBox (copy)
        local _ = p3[1]
        local v13 = getItemMeta(p3[2])

        return src.createElement(IngredientBox, {
            Amount = 1,
            Image = v13.image
        })
    end

    local v15 = table.create(#v10)

    for v16, v17 in v10 do
        local _ = v16 - 1
        local _ = v17[1]
        local v19 = getItemMeta(v17[2])

        v15[v16] = src.createElement(IngredientBox, {
            Amount = 1,
            Image = v19.image
        })
    end

    local t6 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.75)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v20 = #t7

    for v21, v22 in v15 do
        t7[v20 + v21] = v22
    end

    local v23 = #t7

    for v24, v25 in t1 do
        t7[v23 + v24] = v25
    end

    t5.IngredientList = src.createElement(Empty, t6, t7)
    t3.Container = src.createElement("Frame", t4, t5)

    return src.createFragment({
        BrewingCauldronBillboard = src.createElement("BillboardGui", t2, t3)
    })
end

return {
    BrewingCauldron = src2.new(src)(v2)
}
