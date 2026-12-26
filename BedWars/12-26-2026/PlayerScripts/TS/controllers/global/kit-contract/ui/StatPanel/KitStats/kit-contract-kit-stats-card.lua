-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local KitContractUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-utils").KitContractUtils
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local KitContractKitStatsCardRow = RuntimeLib.import(script, script.Parent, "kit-contract-kit-stats-card-row").KitContractKitStatsCardRow
local t1 = {
    wins = BedwarsImageId.TROPHY_SOLID,
    kills = BedwarsImageId.SKULL_SOLID
}

local function v2(p1, p2) -- line: 19
    -- upvalues: ColorUtil (copy), Empty (copy), v1 (copy), src (copy), BedwarsKitMeta (copy), KitContractRewards (copy), KitContractUtils (copy), MathUtil (copy), KitContractKitStatsCardRow (copy), t1 (copy)
    local _ = p2.useState
    local t2 = {}

    for v3, v4 in p1 do
        t2[v3] = v4
    end

    t2.SelectedKit = nil
    t2.UserKitStatProfile = nil
    t2.HighestUnlockedTier = nil

    local v5 = v1.entries(p1.UserKitStatProfile)

    local function v6(p3) -- line: 30
        return {
            key = p3[1],
            value = p3[2]
        }
    end

    local v8 = table.create(#v5)

    for v9, v10 in v5 do
        local _ = v9 - 1

        v8[v9] = {
            key = v10[1],
            value = v10[2]
        }
    end

    local v11 = {}
    local v12 = KitContractRewards[p1.SelectedKit]

    if v12 ~= nil then
        v12 = v12.kitStats
    end

    if v12 then
        local v13 = v1.entries(v12)

        local function v14(p4) -- line: 53
            local _ = p4[1]

            return {
                value = 0,
                key = p4[2]
            }
        end

        v11 = table.create(#v13)

        for v16, v17 in v13 do
            local _ = v16 - 1
            local _ = v17[1]

            v11[v16] = {
                value = 0,
                key = v17[2]
            }
        end
    end

    local function v18(p5) -- line: 70
        -- upvalues: v8 (copy)
        local key, _ = p5.key, p5.value
        local v19 = false

        for v20, v21 in v8 do
            local _ = v20 - 1

            if v21.key == key then
                v19 = true
                break
            end
        end

        return not v19
    end

    local t3 = {}
    local n1 = 0

    for v22, v23 in v11 do
        if v18(v23, v22 - 1, v11) == true then
            n1 += 1
            t3[n1] = v23
        end
    end

    for v24, v25 in t3 do
        local _ = v24 - 1

        table.insert(v8, v25)
    end

    local t4 = {}

    for v26, v27 in t2 do
        t4[v26] = v27
    end

    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.03, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.085, 0),
            PaddingLeft = UDim.new(0.085, 0),
            PaddingTop = UDim.new(0.055, 0),
            PaddingBottom = UDim.new(0.055, 0)
        }),
        src.createElement(Empty, {
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.24)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.15, 0)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 0.39),
                Text = BedwarsKitMeta[p1.SelectedKit].name .. " Contract",
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            }),
            src.createElement(KitContractKitStatsCardRow, {
                StatTitle = "Level",
                LayoutOrder = 1,
                StatValue = tostring(p1.HighestUnlockedTier),
                Size = UDim2.new(1, -8, 0.545, 0),
                BackgroundColor3 = KitContractUtils.ProgressColor
            })
        })
    }
    local v33 = #t7
    local t8 = {
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 0.7)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = "Kit Stats",
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.13),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    }
    local v34 = #t9

    local function v35(p6, p7) -- line: 187
        -- upvalues: t1 (copy)
        local v36 = t1[p6.key]
        local v37 = t1[p7.key]
        local v38
        local v39 = v36

        if v36 == "" then
        elseif v36 then
            v38 = v37 ~= "" and v37
            v39 = not v38
        end

        return not (v39 == "" or not v39)
    end

    table.sort(v8, v35)

    local function v40(p8) -- line: 201
        -- upvalues: src (copy), MathUtil (copy), KitContractKitStatsCardRow (copy), t1 (copy)
        local key, value = p8.key, p8.value

        return src.createElement(KitContractKitStatsCardRow, {
            BackgroundTransparency = 0.3,
            StatImage = t1[key],
            StatTitle = string.upper((string.sub(key, 0, 1))) .. string.lower((string.sub(key, 2))),
            StatValue = tostring(MathUtil.roundToDecimalPlaces(value, 2))
        })
    end

    local v42 = table.create(#v8)

    for v43, v44 in v8 do
        v42[v43] = v40(v44, v43 - 1, v8)
    end

    local t11 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ScrollBarThickness = 3,
        ScrollBarImageTransparency = 0.3,
        Size = UDim2.fromScale(1, 0.845),
        CanvasSize = UDim2.new(1, -5, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        VerticalScrollBarInset = Enum.ScrollBarInset.Always,
        ScrollBarImageColor3 = ColorUtil.WHITE
    }
    local t12 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            CellSize = UDim2.new(1, -3, 0.2, 0),
            CellPadding = UDim2.new(0, 0, 0, 5),
            HorizontalAlignment = Enum.HorizontalAlignment.Left
        })
    }
    local v45 = #t12

    for v46, v47 in v42 do
        t12[v45 + v46] = v47
    end

    t9[v34 + 1] = src.createElement("ScrollingFrame", t11, t12)
    t7[v33 + 1] = src.createElement(Empty, t8, t9)

    return src.createFragment({
        KitContractStatsCard = src.createElement(Empty, t4, t7)
    })
end

return {
    KitContractKitStatsCard = src2.new(src)(v2)
}
