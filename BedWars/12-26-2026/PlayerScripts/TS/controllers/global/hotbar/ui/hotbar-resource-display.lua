-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

local function v1(p1, p2) -- line: 8
    -- upvalues: Empty (copy), src (copy), getItemMeta (copy), ItemType (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0)
    local v6, v7 = useState(0)
    local v8, v9 = useState(0)

    local function v10(p3) -- line: 15
        -- upvalues: p1 (copy)
        local v11

        for v12, v13 in p1.ObservedInventory.inventory.items do
            local _ = v12 - 1

            if p3 == v13.itemType == true then
                v11 = v13
                break
            end

            v11 = nil
        end

        if v11 ~= nil then
            v11 = v11.amount
        end

        if v11 == nil then
            v11 = 0
        end

        return v11
    end

    useEffect(function() -- line: 39
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy), v10 (copy), ItemType (copy)
        v3((v10(ItemType.IRON)))
        v5((v10(ItemType.GOLD)))
        v7((v10(ItemType.DIAMOND)))
        v9((v10(ItemType.EMERALD)))
    end, { p1.ObservedInventory.inventory.items })

    local function v14(p4, p5) -- line: 45
        -- upvalues: Empty (copy), src (copy), getItemMeta (copy)
        local t1 = {
            Size = UDim2.fromScale(1, 0.25)
        }
        local t2 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Top",
                SortOrder = Enum.SortOrder.LayoutOrder
            })
        }
        local _ = #t2
        local t3 = {
            Size = UDim2.fromScale(1.5, 1.5),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }
        local image = getItemMeta(p4).image

        t3.Image = if image == nil then "" else image
        t3.BackgroundTransparency = 1
        t3.BorderSizePixel = 0
        t3.LayoutOrder = 0
        t2[p4 .. "Image"] = src.createElement("ImageLabel", t3)
        t2[p4 .. " Count"] = src.createElement("TextLabel", {
            TextScaled = true,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.75, 1),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Text = tostring(p5),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Left
        })

        return src.createFragment({
            [p4 .. "Frame"] = src.createElement(Empty, t1, t2)
        })
    end

    local t4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(1.06, 0),
        Size = UDim2.fromScale(0.2, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v15 = #t5
    local v16 = v2 > 0 and v14(ItemType.IRON, v2)

    if v16 then
        t5[v15 + 1] = v16
    end

    local v17 = #t5
    local v18 = v4 > 0 and v14(ItemType.GOLD, v4)

    if v18 then
        t5[v17 + 1] = v18
    end

    local v19 = #t5
    local v20 = v6 > 0 and v14(ItemType.DIAMOND, v6)

    if v20 then
        t5[v19 + 1] = v20
    end

    local v21 = #t5
    local v22 = v8 > 0 and v14(ItemType.EMERALD, v8)

    if v22 then
        t5[v21 + 1] = v22
    end

    return src.createFragment({
        HotbarResourceDisplay = src.createElement("Frame", t4, t5)
    })
end

return {
    HotbarResourceDisplay = src2.new(src)(v1)
}
