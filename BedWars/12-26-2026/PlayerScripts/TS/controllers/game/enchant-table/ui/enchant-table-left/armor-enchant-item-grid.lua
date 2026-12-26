-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ArmorEnchantMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-meta").ArmorEnchantMeta
local ArmorEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").ArmorEnchantType
local ArmorEnchantItemFrame = RuntimeLib.import(script, script.Parent, "armor-enchant-item-frame").ArmorEnchantItemFrame

local function v2(p1, p2) -- line: 10
    -- upvalues: Empty (copy), v1 (copy), src (copy), ArmorEnchantMeta (copy), ArmorEnchantType (copy), ArmorEnchantItemFrame (copy)
    local _ = p2.useState
    local _math = math
    local v3 = v1.values(ArmorEnchantType)

    local function v4(p3) -- line: 14
        -- upvalues: ArmorEnchantMeta (copy)
        return not ArmorEnchantMeta[p3].disabled
    end

    local t1 = {}
    local n1 = 0

    for v5, v6 in v3 do
        local _ = v5 - 1

        if not ArmorEnchantMeta[v6].disabled == true then
            n1 += 1
            t1[n1] = v6
        end
    end

    local v7 = #t1
    local v8 = _math.max(v7, 6)
    local t2 = {
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }
    local t3 = {}
    local v9 = #t3
    local v10 = v1.values(ArmorEnchantType)
    local t4 = {}
    local n2 = 0

    for v11, v12 in v10 do
        local _ = v11 - 1
        local v13 = if ArmorEnchantMeta[v12].disabled then nil else src.createElement(ArmorEnchantItemFrame, {
            EnchantTableType = p1.EnchantTableType,
            ArmorEnchant = v12
        })

        if v13 ~= nil then
            n2 += 1
            t4[n2] = v13
        end
    end

    local t5 = {
        Size = UDim2.fromScale(0.95, 0.95),
        Position = UDim2.fromScale(0, 0)
    }
    local t7 = {
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 2,
            VerticalAlignment = "Top",
            HorizontalAlignment = "Center",
            CellSize = UDim2.fromScale(0.5, 1 / math.ceil(v8 / 2)),
            CellPadding = UDim2.new(0, 0, 0.02, 0)
        })
    }
    local v15 = #t7

    for v16, v17 in t4 do
        t7[v15 + v16] = v17
    end

    t3[v9 + 1] = src.createElement(Empty, t5, t7)

    return src.createFragment({
        ArmorEnchantsImageGrid = src.createElement(Empty, t2, t3)
    })
end

return {
    ArmorEnchantItemGrid = src2.new(src)(v2)
}
