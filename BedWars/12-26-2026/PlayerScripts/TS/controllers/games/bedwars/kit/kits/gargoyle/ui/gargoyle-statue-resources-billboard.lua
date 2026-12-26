-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = RuntimeLib.import(script, script.Parent, "gargoyle-inventory-ui")
local DISPLAYED_ITEM_TYPES, GARGOYLE_INVENTORY_ATTRIBUTE, readInventory = v1.DISPLAYED_ITEM_TYPES, v1.GARGOYLE_INVENTORY_ATTRIBUTE, v1.readInventory

local function v2(p1, p2) -- line: 19
    -- upvalues: src (copy), getItemMeta (copy), Theme (copy), DISPLAYED_ITEM_TYPES (copy), GARGOYLE_INVENTORY_ATTRIBUTE (copy), readInventory (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(readInventory(p1.statue))

    useEffect(function() -- line: 23
        -- upvalues: p1 (copy), v4 (copy), GARGOYLE_INVENTORY_ATTRIBUTE (copy), readInventory (copy)
        v4(readInventory(p1.statue))

        local connection = p1.statue:GetAttributeChangedSignal(GARGOYLE_INVENTORY_ATTRIBUTE):Connect(function() -- line: 25
            -- upvalues: p1 (copy), v4 (copy), readInventory (copy)
            return v4(readInventory(p1.statue))
        end)

        return function() -- line: 28
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, { p1.statue })

    local t1 = {}
    local n1 = 0

    for v5, v6 in DISPLAYED_ITEM_TYPES do
        local _ = v5 - 1
        local v7 = v3[v6]

        if v7 == nil then
            v7 = 0
        end

        if v7 > 0 == true then
            n1 += 1
            t1[n1] = v6
        end
    end

    local t2 = {
        MaxDistance = 60,
        ResetOnSpawn = false,
        Adornee = p1.statue,
        Enabled = #t1 ~= 0,
        StudsOffsetWorldSpace = Vector3.new(0, p1.heightOffset, 0),
        Size = UDim2.fromOffset(76, math.max(1, #t1) * 26 + 8)
    }
    local t3 = {}
    local v9 = #t3

    local function v10(p3, p4) -- line: 61
        -- upvalues: v3 (copy), src (copy), getItemMeta (copy)
        local t4 = {
            BackgroundTransparency = 1,
            LayoutOrder = p4,
            Size = UDim2.new(1, 0, 0, 26)
        }
        local t5 = {}
        local v11 = #t5
        local t6 = {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5)
        }
        local image = getItemMeta(p3).image

        t6.Image = if image == nil then "" else image
        t6.Size = UDim2.fromScale(0.85, 0.85)
        t6.SizeConstraint = Enum.SizeConstraint.RelativeYY
        t6.BackgroundTransparency = 1
        t5[v11 + 1] = src.createElement("ImageLabel", t6)

        local t7 = {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -2, 0.5, 0),
            Size = UDim2.new(1, -26, 0.75, 0)
        }
        local v12 = v3[p3]

        if v12 == nil then
            v12 = 0
        end

        t7.Text = tostring(v12)
        t7.Font = Enum.Font.Arcade
        t7.TextScaled = true
        t7.TextXAlignment = Enum.TextXAlignment.Left
        t7.TextColor3 = Color3.fromRGB(255, 255, 255)
        t7.TextStrokeTransparency = 0
        t7.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        t7.BackgroundTransparency = 1
        t5[v11 + 2] = src.createElement("TextLabel", t7)

        return src.createFragment({
            [p3] = src.createElement("Frame", t4, t5)
        })
    end

    local v14 = table.create(#t1)

    for v15, v16 in t1 do
        v14[v15] = v10(v16, v15 - 1, t1)
    end

    local t8 = {
        BackgroundTransparency = 0.25,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.Gray
    }
    local t9 = {
        src.createElement("UICorner"),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(255, 255, 255)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, 6),
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 4)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v17 = #t9

    for v18, v19 in v14 do
        t9[v17 + v18] = v19
    end

    t3[v9 + 1] = src.createElement("Frame", t8, t9)

    return src.createElement("BillboardGui", t2, t3)
end

return {
    GargoyleStatueResourcesBillboard = src2.new(src)(v2)
}
