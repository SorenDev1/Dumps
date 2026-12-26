-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local HalloweenUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-meta").HalloweenUpgradeMeta
local HalloweenUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-type").HalloweenUpgradeType
local ClassSelectionColors = RuntimeLib.import(script, script.Parent, "halloween-ability-selection-constants").ClassSelectionColors
local v1 = RuntimeLib.import(script, script.Parent, "halloween-ability-tree-choices")
local HalloweenAbilityTreeChoices, UPGRADE_CARD_SIZE = v1.HalloweenAbilityTreeChoices, v1.UPGRADE_CARD_SIZE
local v2 = src.createBinding(1)
local t1 = {
    HalloweenUpgradeType.DAMAGE_INCREASE,
    HalloweenUpgradeType.MAX_HEALTH_INCREASE,
    HalloweenUpgradeType.CRIT_CHANCE_INCREASE,
    HalloweenUpgradeType.HEAL_INCREMENT,
    HalloweenUpgradeType.KAIDA_COOLDOWN,
    HalloweenUpgradeType.DEATH_ADDER_MULTI_SHOT
}

local function v3(_, p2) -- line: 14
    -- upvalues: src (copy), HalloweenUpgradeMeta (copy), ClassSelectionColors (copy), HalloweenAbilityTreeChoices (copy), UPGRADE_CARD_SIZE (copy), v2 (copy), t1 (copy)
    local v4, v5 = p2.useState("Click an upgrade to preview selection.")
    local t2 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ClassSelectionColors.PANEL
    }
    local t3 = {}
    local v6 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(UPGRADE_CARD_SIZE.X * 2 + 12, UPGRADE_CARD_SIZE.Y * 3 + 112)
    }
    local t5 = {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "HALLOWEEN UPGRADE CHOICES",
            TextSize = 20,
            Size = UDim2.new(1, 0, 0, 28),
            Font = Enum.Font.GothamBold,
            TextColor3 = ClassSelectionColors.HIGHLIGHT
        })
    }
    local v7 = #t5

    local function v8(p3, p4) -- line: 41
        -- upvalues: v5 (copy), src (copy), HalloweenUpgradeMeta (copy), HalloweenAbilityTreeChoices (copy), v2 (copy)
        return src.createElement(HalloweenAbilityTreeChoices, {
            UpgradeType = p3,
            LayoutOrder = p4,
            Hotkey = if p4 % 2 == 0 then Enum.KeyCode.Z else Enum.KeyCode.X,
            Appear = v2,
            OnPick = function() -- OnPick | line: 47
                -- upvalues: p3 (copy), v5 (copy), HalloweenUpgradeMeta (copy)
                return v5("Selected: " .. HalloweenUpgradeMeta[p3].displayName)
            end
        })
    end

    local v10 = table.create(#t1)

    for v11, v12 in t1 do
        v10[v11] = v8(v12, v11 - 1, t1)
    end

    local t7 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 40),
        Size = UDim2.fromOffset(UPGRADE_CARD_SIZE.X * 2 + 12, UPGRADE_CARD_SIZE.Y * 3 + 24)
    }
    local t8 = {
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 2,
            CellSize = UDim2.fromOffset(UPGRADE_CARD_SIZE.X, UPGRADE_CARD_SIZE.Y),
            CellPadding = UDim2.fromOffset(12, 12),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v13 = #t8

    for v14, v15 in v10 do
        t8[v13 + v14] = v15
    end

    t5[v7 + 1] = src.createElement("Frame", t7, t8)
    t5[v7 + 2] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextWrapped = true,
        TextSize = 16,
        Position = UDim2.fromOffset(0, UPGRADE_CARD_SIZE.Y * 3 + 72),
        Size = UDim2.new(1, 0, 0, 28),
        Text = v4,
        Font = Enum.Font.Gotham,
        TextColor3 = ClassSelectionColors.TEXT
    })
    t3[v6 + 1] = src.createElement("Frame", t4, t5)

    return src.createElement("Frame", t2, t3)
end

local v16 = src2.new(src)(v3)

return function(p5) -- line: 90
    -- upvalues: src (copy), v16 (copy)
    local v17 = src.mount(src.createElement(v16), p5)

    return function() -- line: 92
        -- upvalues: v17 (copy), src (copy)
        return src.unmount(v17)
    end
end
