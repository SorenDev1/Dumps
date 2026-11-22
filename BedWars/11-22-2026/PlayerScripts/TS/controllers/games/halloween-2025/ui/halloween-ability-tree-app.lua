-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HalloweenUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-type").HalloweenUpgradeType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local HalloweenAbilityTreeChoiceArea = RuntimeLib.import(script, script.Parent, "halloween-ability-tree-choice-area").HalloweenAbilityTreeChoiceArea
local HalloweenLevelRing = RuntimeLib.import(script, script.Parent, "halloween-level-ring").HalloweenLevelRing

local function v1(_, p2) -- line: 12
    -- upvalues: DeviceUtil (copy), src (copy), Players (copy), HalloweenUpgradeType (copy), default (copy), HalloweenAbilityTreeChoiceArea (copy), HalloweenLevelRing (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local HalloweenLevel = Players.LocalPlayer:GetAttribute("HalloweenLevel")

    if HalloweenLevel == nil then
        HalloweenLevel = 1
    end

    local v2, v3 = useState(HalloweenLevel)
    local HalloweenExperience = Players.LocalPlayer:GetAttribute("HalloweenExperience")

    if HalloweenExperience == nil then
        HalloweenExperience = 0
    end

    local v4, v5 = useState(HalloweenExperience)
    local v6, v7 = useState(false)
    local v8, v9 = useState(1)
    local v10, v11 = useState(HalloweenUpgradeType.DAMAGE_INCREASE)
    local v12, v13 = useState(HalloweenUpgradeType.DAMAGE_INCREASE)
    local v14, v15 = useState(nil)
    local v16 = DeviceUtil.isMobileControls()
    local v17 = if v16 then 56 else 76

    useEffect(function() -- line: 33
        -- upvalues: v15 (copy), Players (copy)
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if not PlayerGui then
            return nil
        end

        local function v18(p3) -- line: 38
            -- upvalues: v15 (copy)
            if p3:IsA("Frame") and p3.Name == "ItemsHotbar" then
                v15(p3)
            end
        end

        local connection = PlayerGui.DescendantAdded:Connect(v18)
        local connection2 = PlayerGui.DescendantRemoving:Connect(function(p4) -- line: 44
            -- upvalues: v15 (copy)
            if p4:IsA("Frame") and p4.Name == "ItemsHotbar" then
                v15(nil)
            end
        end)

        for v19, descendant in (PlayerGui:GetDescendants()) do
            local _ = v19 - 1

            if descendant:IsA("Frame") and descendant.Name == "ItemsHotbar" then
                v15(descendant)
            end
        end

        return function() -- line: 53
            -- upvalues: connection (copy), connection2 (copy)
            connection:Disconnect()
            connection2:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 59
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), Players (copy), default (copy)
        local connection = Players.LocalPlayer:GetAttributeChangedSignal("HalloweenLevel"):Connect(function() -- line: 60
            -- upvalues: v3 (copy), Players (copy)
            local HalloweenLevel = Players.LocalPlayer:GetAttribute("HalloweenLevel")

            if HalloweenLevel == nil then
                HalloweenLevel = 1
            end

            v3(HalloweenLevel)
        end)
        local connection2 = Players.LocalPlayer:GetAttributeChangedSignal("HalloweenExperience"):Connect(function() -- line: 67
            -- upvalues: v5 (copy), Players (copy)
            local HalloweenExperience = Players.LocalPlayer:GetAttribute("HalloweenExperience")

            if HalloweenExperience == nil then
                HalloweenExperience = 0
            end

            v5(HalloweenExperience)
        end)
        local connection3 = default.Client:GetNamespace("Halloween2025Remotes"):Get("PlayerLevelUp"):Connect(function(p5) -- line: 75
            -- upvalues: v7 (copy), v9 (copy), v11 (copy), v13 (copy)
            v9(p5.level)

            if p5.ability1 ~= nil then
                v11(p5.ability1)
            end

            if p5.ability2 ~= nil then
                v13(p5.ability2)
            end

            v7(true)
        end)

        return function() -- line: 85
            -- upvalues: connection (copy), connection2 (copy), connection3 (copy)
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()
        end
    end, {})

    local v20 = src.createFragment({
        HalloweenLevelHud = src.createElement("Frame", {
            LayoutOrder = 30,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, v17 + 20, 1, 0)
        }, {
            src.createElement(HalloweenLevelRing, {
                Level = v2,
                Experience = v4,
                RingSize = v17,
                MobileControls = v16
            })
        })
    })
    local t1 = {
        DisplayOrder = 10,
        ResetOnSpawn = false
    }
    local t2 = {}
    local v21 = #t2
    local v22 = v14 and src.createElement(src.Portal, {
        target = v14
    }, { v20 })

    if v22 then
        t2[v21 + 1] = v22
    end

    local v23 = #t2

    v6 = v6 and src.createFragment({
        ["Upgrade" .. tostring(v8)] = src.createElement(HalloweenAbilityTreeChoiceArea, {
            level = v8,
            halloweenAbilityOne = v10,
            halloweenAbilityTwo = v12,
            onSelected = function() -- onSelected | line: 125
                -- upvalues: v7 (copy)
                return v7(false)
            end
        })
    })

    if v6 then
        t2[v23 + 1] = v6
    end

    return src.createElement("ScreenGui", t1, t2)
end

local v25 = src2.new(src)(v1)

return {
    HalloweenAbilityTreeApp = src3.connect(function(_, p7) -- line: 136
        local t5 = {}

        for v26, v27 in p7 do
            t5[v26] = v27
        end

        return t5
    end)(v25)
}
