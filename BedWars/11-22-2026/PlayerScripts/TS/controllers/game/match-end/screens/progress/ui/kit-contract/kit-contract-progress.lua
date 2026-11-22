-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta

local function v2(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), v1 (copy), src (copy), BedwarsKit (copy), getBedwarsKitMeta (copy)
    local _, _ = p2.useState, p2.useEffect
    local renderImage = getBedwarsKitMeta(p1.EquippedKit or BedwarsKit.NONE).renderImage
    local t1 = {
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.5
        }),
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(1e999, 50)
        }),
        KitRenderImage = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 10,
            Size = UDim2.fromScale(0.3, 0.9),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            ScaleType = Enum.ScaleType.Fit,
            Image = renderImage
        })
    }
    local v3 = #t2
    local v4 = v1.entries(p1.KitStatsDelta)

    local function v5(p3) -- line: 37
        -- upvalues: ColorUtil (copy), src (copy)
        local v6 = p3[1]
        local v7 = p3[2]

        if v7 <= 0 then
            return nil
        end

        return src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            TextTransparency = 0.1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.4),
            Text = "+" .. tostring(v7) .. " " .. string.upper(v6),
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        })
    end

    local t3 = {}
    local n1 = 0

    for v8, v9 in v4 do
        local v10 = v5(v9, v8 - 1, v4)

        if v10 ~= nil then
            n1 += 1
            t3[n1] = v10
        end
    end

    local t4 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.68, 1),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v11 = #t5

    for v12, v13 in t3 do
        t5[v11 + v12] = v13
    end

    t2[v3 + 1] = src.createElement("Frame", t4, t5)

    return src.createElement("Frame", t1, t2)
end

return {
    KitContractProgress = src2.new(src)(v2)
}
