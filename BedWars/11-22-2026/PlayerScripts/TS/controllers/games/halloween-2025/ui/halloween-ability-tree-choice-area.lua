-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, DeviceUtil = out.AudioManager, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local useTrail = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-spring", "src").useTrail
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players = services.ContextActionService, services.Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ClassSelectionColors = RuntimeLib.import(script, script.Parent, "halloween-ability-selection-constants").ClassSelectionColors
local HalloweenAbilityTreeChoices = RuntimeLib.import(script, script.Parent, "halloween-ability-tree-choices").HalloweenAbilityTreeChoices
local t1 = {
    HotbarHealthbarContainer = true,
    AbilityButtons = true
}

local function v1(p1, p2) -- line: 35
    -- upvalues: AudioManager (copy), DeviceUtil (copy), src (copy), Maid (copy), useTrail (copy), ContextActionService (copy), Players (copy), default (copy), GameSound (copy), ClassSelectionColors (copy), HalloweenAbilityTreeChoices (copy), t1 (copy)
    local useEffect, useMemo, useState = p2.useEffect, p2.useMemo, p2.useState
    local v2 = useMemo(function() -- line: 40
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v3 = DeviceUtil.isMobileControls()
    local v4 = if v3 then UDim2.new(0.5, 0, 0.82, -8) else UDim2.new(0.5, 0, 1, -190)
    local v5, v6 = useState(v4)

    useEffect(function() -- line: 47
        -- upvalues: v2 (copy), v3 (copy), v4 (copy), v6 (copy), DeviceUtil (copy), Maid (copy), Players (copy), t1 (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v7 = if v3 then 8 else 32
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local v8 = v2:getValue()

        if not (PlayerGui and v8) then
            return nil
        end

        local v9 = Maid.new()
        local t2 = {}

        local function v10() -- line: 60
            -- upvalues: v8 (copy), t2 (copy), v7 (copy), v4 (copy), v6 (copy)
            local Parent = v8.Parent

            if not (if Parent == nil then Parent else Parent:IsA("GuiBase2d")) then
                return nil
            end

            local v11

            for v12, _ in t2 do
                if not (v12.AbsoluteSize.Y <= 0) and v12.Visible then
                    v11 = if v11 ~= nil then math.min(v11, v12.AbsolutePosition.Y) else v12.AbsolutePosition.Y
                end
            end

            v6(if v11 == nil then v4 else UDim2.new(0.5, 0, 0, v11 - Parent.AbsolutePosition.Y - v7))
        end

        local function v14(p3) -- line: 82
            -- upvalues: t2 (copy), v10 (copy), Maid (copy), t1 (copy)
            local v15 = not p3:IsA("Frame")

            if not v15 then
                v15 = t1[p3.Name] == nil or t2[p3] ~= nil
            end

            if v15 then
                return nil
            end

            local v16 = Maid.new()

            v16:GiveTask(p3:GetPropertyChangedSignal("AbsolutePosition"):Connect(v10))
            v16:GiveTask(p3:GetPropertyChangedSignal("AbsoluteSize"):Connect(v10))
            v16:GiveTask(p3:GetPropertyChangedSignal("Visible"):Connect(v10))
            t2[p3] = v16
            v10()
        end

        v9:GiveTask(PlayerGui.DescendantAdded:Connect(v14))
        v9:GiveTask(PlayerGui.DescendantRemoving:Connect(function(p4) -- line: 104
            -- upvalues: t2 (copy), v10 (copy)
            if not p4:IsA("Frame") then
                return nil
            end

            local v17 = t2[p4]

            if not v17 then
                return nil
            end

            v17:DoCleaning()
            t2[p4] = nil
            v10()
        end))

        local Parent = v8.Parent

        if Parent ~= nil then
            Parent = Parent:IsA("GuiBase2d")
        end

        if Parent then
            v9:GiveTask(v8.Parent:GetPropertyChangedSignal("AbsolutePosition"):Connect(v10))
        end

        v9:GiveTask(function() -- line: 125
            -- upvalues: t2 (copy)
            local function v18(p5) -- line: 126
                return p5:DoCleaning()
            end

            for _, v19 in t2 do
                v19:DoCleaning()
            end

            return nil
        end)

        local Descendants = PlayerGui:GetDescendants()

        for v20, v21 in Descendants do
            v14(v21, v20 - 1, Descendants)
        end

        return function() -- line: 138
            -- upvalues: v9 (copy)
            return v9:DoCleaning()
        end
    end, {})

    local t3 = {
        {
            upgrade = p1.halloweenAbilityTwo,
            hotkey = Enum.KeyCode.Z
        },
        {
            upgrade = p1.halloweenAbilityOne,
            hotkey = Enum.KeyCode.X
        }
    }

    local function v22(p6) -- line: 149
        -- upvalues: p1 (copy), AudioManager (copy), default (copy), GameSound (copy)
        if p1.onPickUpgrade then
            p1.onPickUpgrade(p6)
        else
            AudioManager:playAudio(GameSound.UI_CLICK_2)
            default.Client:GetNamespace("Halloween2025Remotes"):Get("RequestSkillUpgrade"):SendToServer({
                halloweenUpgradeType = p6,
                level = p1.level
            })
        end

        p1.onSelected()
    end

    local v23 = #t3 + 1
    local t4 = {
        {}
    }
    local v24 = #t4

    table.move(t3, 1, #t3, v24 + 1, t4)

    local function v25() -- line: 167
        return {
            delay = 0.09,
            from = {
                alpha = 0
            },
            to = {
                alpha = 1
            },
            config = {
                tension = 380,
                friction = 18
            }
        }
    end

    local v26 = table.create(#t4)

    for v27, v28 in t4 do
        v26[v27] = v25(v28, v27 - 1, t4)
    end

    local v29 = useTrail(p2, v23, v26, {})

    useEffect(function() -- line: 190
        -- upvalues: t3 (copy), v22 (copy), ContextActionService (copy)
        local function v30(_, p8, p9) -- line: 192
            -- upvalues: t3 (copy), v22 (copy)
            if p8 ~= Enum.UserInputState.End then
                return Enum.ContextActionResult.Pass
            end

            local v31

            for v32, v33 in t3 do
                local _ = v32 - 1

                if v33.hotkey == p9.KeyCode == true then
                    v31 = v33
                    break
                end

                v31 = nil
            end

            if v31 then
                v22(v31.upgrade)
            end

            return Enum.ContextActionResult.Sink
        end

        local function v34(p10) -- line: 214
            return p10.hotkey
        end

        local v35 = table.create(#t3)

        for v36, v37 in t3 do
            local _ = v36 - 1

            v35[v36] = v37.hotkey
        end

        ContextActionService:BindAction("halloween-upgrade-pick", v30, false, unpack(v35))

        return function() -- line: 224
            -- upvalues: ContextActionService (copy)
            return ContextActionService:UnbindAction("halloween-upgrade-pick")
        end
    end, {
        p1.level,
        p1.halloweenAbilityOne,
        p1.halloweenAbilityTwo
    })

    local t5 = {
        [src.Ref] = v2,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = v5,
        Size = UDim2.fromOffset(0, 0),
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundTransparency = 1
    }
    local t6 = {
        src.createElement("UIScale", {
            Scale = (v3 or DeviceUtil.isSmallScreen()) and 0.85 or 1
        }),
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0, v3 and 4 or 6)
        }),
        Title = src.createElement("TextLabel", {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            RichText = true,
            Size = UDim2.fromOffset(0, v3 and 20 or 26),
            AutomaticSize = Enum.AutomaticSize.X,
            Text = "LEVEL " .. tostring(p1.level) .. "  ·  <font color=\"#ffffff\">PICK AN UPGRADE</font>",
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ClassSelectionColors.HIGHLIGHT,
            TextSize = v3 and 16 or 24,
            TextTransparency = v29[1].alpha:map(function(p11) -- line: 255
                return 1 - math.clamp(p11, 0, 1)
            end)
        }, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = ClassSelectionColors.PANEL,
                Transparency = v29[1].alpha:map(function(p12) -- line: 262
                    return 1 - math.clamp(p12, 0, 1)
                end)
            })
        })
    }
    local _ = #t6

    local function v40(p13, p14) -- line: 269
        -- upvalues: v22 (copy), v29 (copy), src (copy), HalloweenAbilityTreeChoices (copy)
        return src.createFragment({
            [p13.hotkey.Name] = src.createElement(HalloweenAbilityTreeChoices, {
                LayoutOrder = p14,
                UpgradeType = p13.upgrade,
                Hotkey = p13.hotkey,
                Appear = v29[p14 + 1 + 1].alpha,
                OnPick = function() -- OnPick | line: 276
                    -- upvalues: p13 (copy), v22 (copy)
                    return v22(p13.upgrade)
                end
            })
        })
    end

    local v41 = table.create(#t3)

    for v42, v43 in t3 do
        v41[v42] = v40(v43, v42 - 1, t3)
    end

    local t13 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(0, 0),
        AutomaticSize = Enum.AutomaticSize.XY
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, v3 and 8 or 12)
        })
    }
    local v44 = #t15

    for v45, v46 in v41 do
        t15[v44 + v45] = v46
    end

    t6.Cards = src.createElement("Frame", t13, t15)

    return src.createFragment({
        HalloweenUpgradePicker = src.createElement("Frame", t5, t6)
    })
end

return {
    HalloweenAbilityTreeChoiceArea = src2.new(src)(v1)
}
