-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta

local function v2(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), Empty (copy), v1 (copy), src (copy), getItemMeta (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        StudsOffsetWorldSpace = Vector3.new(0, 8, 0),
        ResetOnSpawn = false,
        MaxDistance = 200,
        Adornee = p1.Flag,
        Size = UDim2.fromScale(2, 2)
    }
    local t2 = {}
    local _ = #t2
    local v3 = v1.entries(p1.ItemsCollected)

    local function v4(p3, p4) -- line: 23
        -- upvalues: ColorUtil (copy), Empty (copy), src (copy), getItemMeta (copy)
        local v5 = p3[1]
        local v6 = p3[2]
        local v7 = getItemMeta(v5)

        return src.createFragment({
            ["StashItem_" .. v5] = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 0.2),
                LayoutOrder = p4 + 5
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center",
                    HorizontalAlignment = "Center",
                    Padding = UDim.new(0, 3),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                ItemImage = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    ScaleType = Enum.ScaleType.Fit,
                    Image = v7.image
                }),
                ItemAmount = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    Font = "Roboto",
                    RichText = true,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0, 1),
                    Text = "<b>" .. tostring(v6) .. "</b>",
                    TextColor3 = v7.displayNameColor or ColorUtil.WHITE
                })
            })
        })
    end

    local v10 = table.create(#v3)

    for v11, v12 in v3 do
        v10[v11] = v4(v12, v11 - 1, v3)
    end

    local t7 = {
        BackgroundTransparency = 0.3,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t8 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = ColorUtil.WHITE
        }),
        StashList = src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder"
        }),
        Title = src.createElement("TextLabel", {
            Text = "<b>Items Stolen</b>",
            Font = "Roboto",
            RichText = true,
            TextScaled = true,
            TextXAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.8, 0.2),
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v13 = #t8

    for v14, v15 in v10 do
        t8[v13 + v14] = v15
    end

    t2.PirateFlagStashContainer = src.createElement("Frame", t7, t8)

    return src.createFragment({
        PirateFlagStashGUI = src.createElement("BillboardGui", t1, t2)
    })
end

return {
    PirateFlagStash = src2.new(src)(v2)
}
