-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local HalloweenUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-meta").HalloweenUpgradeMeta
local HalloweenUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-type").HalloweenUpgradeType
local ClassSelectionColors = RuntimeLib.import(script, script.Parent, "halloween-ability-selection-constants").ClassSelectionColors
local HalloweenAbilityTreeChoiceArea = RuntimeLib.import(script, script.Parent, "halloween-ability-tree-choice-area").HalloweenAbilityTreeChoiceArea

local function v1(_, p2) -- line: 9
    -- upvalues: src (copy), HalloweenUpgradeMeta (copy), HalloweenUpgradeType (copy), ClassSelectionColors (copy), HalloweenAbilityTreeChoiceArea (copy)
    local useState = p2.useState
    local v2, v3 = useState(true)
    local v4, v5 = useState(0)
    local v6, v7 = useState("Click an upgrade, or press Z / X while the preview is focused.")
    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ClassSelectionColors.PANEL
    }
    local t3 = {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextWrapped = true,
            TextSize = 18,
            Position = UDim2.fromScale(0.05, 0.1),
            Size = UDim2.fromScale(0.9, 0.1),
            Text = v6,
            Font = Enum.Font.Gotham,
            TextColor3 = ClassSelectionColors.TEXT
        }),
        src.createElement("TextButton", {
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0.25),
            Size = UDim2.fromOffset(180, 40),
            Text = "REPLAY PICKER",
            Font = Enum.Font.GothamBold,
            TextSize = 16,
            BorderSizePixel = 0,
            TextColor3 = ClassSelectionColors.PANEL,
            BackgroundColor3 = ClassSelectionColors.HIGHLIGHT,
            [src.Event.Activated] = function() -- line: 40
                -- upvalues: v3 (copy), v5 (copy), v7 (copy)
                v7("Click an upgrade, or press Z / X while the preview is focused.")
                v3(true)
                v5(function(p3) -- line: 43
                    return p3 + 1
                end)
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            })
        })
    }
    local v9 = #t3

    v2 = v2 and src.createFragment({
        ["Picker" .. tostring(v4)] = src.createElement(HalloweenAbilityTreeChoiceArea, {
            level = 2,
            halloweenAbilityOne = HalloweenUpgradeType.DAMAGE_INCREASE,
            halloweenAbilityTwo = HalloweenUpgradeType.MAX_HEALTH_INCREASE,
            onPickUpgrade = function(p4) -- onPickUpgrade | line: 59
                -- upvalues: v7 (copy), HalloweenUpgradeMeta (copy)
                return v7("Selected: " .. HalloweenUpgradeMeta[p4].displayName)
            end,
            onSelected = function() -- onSelected | line: 62
                -- upvalues: v3 (copy)
                return v3(false)
            end
        })
    })

    if v2 then
        t3[v9 + 1] = v2
    end

    return src.createElement("Frame", t1, t3)
end

local v11 = src2.new(src)(v1)

return function(p5) -- line: 73
    -- upvalues: src (copy), v11 (copy)
    local v12 = src.mount(src.createElement(v11), p5)

    return function() -- line: 75
        -- upvalues: v12 (copy), src (copy)
        return src.unmount(v12)
    end
end
