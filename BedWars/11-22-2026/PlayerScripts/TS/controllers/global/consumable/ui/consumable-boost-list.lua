-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local ConsumableCategory, ConsumableStatus = v2.ConsumableCategory, v2.ConsumableStatus
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local ConsumableBoost = RuntimeLib.import(script, script.Parent, "consumable-boost").ConsumableBoost

local function v3(p1, p2) -- line: 14
    -- upvalues: Empty (copy), src (copy), PlaceUtil (copy), ConsumableBoost (copy)
    local _ = p2.useState
    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local _ = #t2
    local activeBoosts = p1.activeBoosts

    local function v4(p3) -- line: 22
        -- upvalues: src (copy), ConsumableBoost (copy)
        return src.createElement(ConsumableBoost, {
            Consumable = p3
        })
    end

    local v5 = table.create(#activeBoosts)

    for v6, v7 in activeBoosts do
        local _ = v6 - 1

        v5[v6] = src.createElement(ConsumableBoost, {
            Consumable = v7
        })
    end

    local t3 = {
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0.01, 0.99),
        Size = UDim2.fromScale(0.1, PlaceUtil.isGameServer() and 0.05 or 0.07)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v8 = #t4

    for v9, v10 in v5 do
        t4[v8 + v9] = v10
    end

    t2.ConsumableBoostList = src.createElement(Empty, t3, t4)

    return src.createFragment({
        ConsumableBoostList = src.createElement("ScreenGui", t1, t2)
    })
end

local v11 = src2.new(src)(v3)

return {
    ConsumableBoostList = src3.connect(function(p4, p5) -- line: 54
        -- upvalues: v1 (copy), getConsumableMeta (copy), ConsumableCategory (copy), ConsumableStatus (copy)
        local v12 = v1.entries(p4.Consumable.record)

        local function v13(p6) -- line: 56
            -- upvalues: getConsumableMeta (copy), ConsumableCategory (copy), ConsumableStatus (copy)
            local _ = p6[1]
            local v14 = p6[2]

            if v14.status ~= ConsumableStatus.ACTIVE then
                return nil
            end

            local t5 = {
                ConsumableCategory.BATTLE_PASS_XP,
                ConsumableCategory.ARMOR_TRIM_XP
            }
            local category = getConsumableMeta(v14.consumable).category

            if table.find(t5, category) == nil then
                return
            end

            return v14
        end

        local t6 = {}
        local n1 = 0

        for v15, v16 in v12 do
            local v17 = v13(v16, v15 - 1, v12)

            if v17 ~= nil then
                n1 += 1
                t6[n1] = v17
            end
        end

        local t7 = {}

        for v18, v19 in p5 do
            t7[v18] = v19
        end

        t7.activeBoosts = t6

        return t7
    end)(v11)
}
