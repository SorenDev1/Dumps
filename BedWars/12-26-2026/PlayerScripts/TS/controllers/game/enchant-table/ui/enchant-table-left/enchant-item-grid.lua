-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local isWeaponEnchantEnabled = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-meta").isWeaponEnchantEnabled
local WeaponEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").WeaponEnchantType
local EnchantItemFrame = RuntimeLib.import(script, script.Parent, "enchant-item-frame").EnchantItemFrame

local function v2(p1, p2) -- line: 11
    -- upvalues: Empty (copy), v1 (copy), src (copy), Workspace (copy), isWeaponEnchantEnabled (copy), WeaponEnchantType (copy), EnchantItemFrame (copy)
    local _ = p2.useState
    local GameType = Workspace:GetAttribute("GameType")
    local v3 = v1.values(WeaponEnchantType)
    local t1 = {}
    local n1 = 0

    for v4, v5 in v3 do
        local _ = v4 - 1

        if isWeaponEnchantEnabled(v5, GameType) == true then
            n1 += 1
            t1[n1] = v5
        end
    end

    local v7 = math.max(#t1, 6)
    local t2 = {
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }
    local t3 = {}
    local v8 = #t3
    local v10 = table.create(#t1)

    for v11, v12 in t1 do
        local _ = v11 - 1

        v10[v11] = src.createElement(EnchantItemFrame, {
            EnchantTableType = p1.EnchantTableType,
            Enchant = v12
        })
    end

    local t4 = {
        Size = UDim2.fromScale(0.95, 0.95),
        Position = UDim2.fromScale(0, 0)
    }
    local t6 = {
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 2,
            VerticalAlignment = "Top",
            HorizontalAlignment = "Center",
            CellSize = UDim2.fromScale(0.5, 1 / math.ceil(v7 / 2)),
            CellPadding = UDim2.new(0, 0, 0.02, 0)
        })
    }
    local v14 = #t6

    for v15, v16 in v10 do
        t6[v14 + v15] = v16
    end

    t3[v8 + 1] = src.createElement(Empty, t4, t6)

    return src.createFragment({
        EnchantsImageGrid = src.createElement(Empty, t2, t3)
    })
end

return {
    EnchantItemGrid = src2.new(src)(v2)
}
