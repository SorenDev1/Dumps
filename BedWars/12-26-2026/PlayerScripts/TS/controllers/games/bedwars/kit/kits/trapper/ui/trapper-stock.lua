-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local useAbilityStockScale = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "use-ability-stock-scale").useAbilityStockScale
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local TrapperTraps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants").TrapperTraps
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-util")
local getPlacedTrapCount, getSelectedTrap, getTrapCount, trapCountAttribute = v1.getPlacedTrapCount, v1.getSelectedTrap, v1.getTrapCount, v1.trapCountAttribute
local trapPlacedAttribute = v1.trapPlacedAttribute
local v2 = RuntimeLib.import(script, script.Parent, "trapper-stock-icon")
local TRAPPER_STOCK_ICON_SIZE, TrapperStockIcon = v2.TRAPPER_STOCK_ICON_SIZE, v2.TrapperStockIcon
local v3 = Vector2.new(TRAPPER_STOCK_ICON_SIZE.X * #TrapperTraps + (#TrapperTraps - 1) * 4, TRAPPER_STOCK_ICON_SIZE.Y)

local function v4(p1, p2) -- line: 26
    -- upvalues: Flamework (copy), DeviceUtil (copy), Maid (copy), src (copy), Players (copy), UserInputService (copy), useAbilityStockScale (copy), ConfigType (copy), getConfig (copy), TrapperTraps (copy), getPlacedTrapCount (copy), getSelectedTrap (copy), getTrapCount (copy), trapCountAttribute (copy), trapPlacedAttribute (copy), TrapperStockIcon (copy), v3 (copy)
    local useState, useEffect, useMemo, useBinding = p2.useState, p2.useEffect, p2.useMemo, p2.useBinding
    local v5 = useMemo(function() -- line: 32
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v6 = useAbilityStockScale(p2, v5, p1.InAbilityBar)
    local v7, v8 = useBinding(if DeviceUtil.isMobileControls() then UDim2.new(-0.15, 0, 1, -12) else UDim2.new(0, 0, 0, -8))
    local _, v9 = useState(0)

    useEffect(function() -- line: 38
        -- upvalues: v9 (copy), Maid (copy), Players (copy), TrapperTraps (copy), trapCountAttribute (copy), trapPlacedAttribute (copy)
        local v10 = Maid.new()
        local t1 = {
            "TrapperSelectedTrap"
        }

        for _, v11 in TrapperTraps do
            local v12 = trapCountAttribute(v11)
            local v13 = trapPlacedAttribute(v11)

            table.insert(t1, v12)
            table.insert(t1, v13)
        end

        for _, v14 in t1 do
            v10:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(v14):Connect(function() -- line: 50
                -- upvalues: v9 (copy)
                return v9(function(p3) -- line: 51
                    return p3 + 1
                end)
            end))
        end

        return function() -- line: 56
            -- upvalues: v10 (copy)
            return v10:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 60
        -- upvalues: p1 (copy), v5 (copy), v8 (copy), Flamework (copy), DeviceUtil (copy), Maid (copy), UserInputService (copy)
        local v15 = v5:getValue()
        local v16

        if not v15 or p1.InAbilityBar or DeviceUtil.isMobileControls() then
            return nil
        else
            v16 = Maid.new()

            local v18 = Maid.new()

            v16:GiveTask(v18)

            local v19 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController")

            local function v20(p4) -- line: 69
                -- upvalues: v15 (copy), v18 (copy), v8 (copy), DeviceUtil (copy), UserInputService (copy)
                v18:DoCleaning()

                local function v21() -- line: 71
                    -- upvalues: p4 (copy), v15 (copy), v8 (copy), DeviceUtil (copy)
                    local AbilityButtons = p4:FindFirstChild("AbilityButtons")

                    if not (if AbilityButtons == nil then AbilityButtons else AbilityButtons:IsA("GuiObject")) or DeviceUtil.isGamepadControls() then
                        v8(UDim2.new(0, 0, 0, -8))

                        return nil
                    end

                    if v15.AbsoluteSize.Y <= 0 then
                        return nil
                    end

                    local v22 = AbilityButtons.AbsolutePosition.Y + AbilityButtons.AbsoluteSize.Y

                    v8(UDim2.fromScale(0, (v22 - v15.AbsolutePosition.Y) / v15.AbsoluteSize.Y))
                end

                local function v23(p5) -- line: 91
                    -- upvalues: v21 (copy), v18 (copy)
                    if p5.Name ~= "AbilityButtons" or not p5:IsA("GuiObject") then
                        return nil
                    end

                    v18:GiveTask(p5:GetPropertyChangedSignal("AbsolutePosition"):Connect(v21))
                    v18:GiveTask(p5:GetPropertyChangedSignal("AbsoluteSize"):Connect(v21))
                    v21()
                end

                v18:GiveTask(p4.ChildAdded:Connect(v23))
                v18:GiveTask(p4.ChildRemoved:Connect(v21))
                v18:GiveTask(v15:GetPropertyChangedSignal("AbsolutePosition"):Connect(v21))
                v18:GiveTask(v15:GetPropertyChangedSignal("AbsoluteSize"):Connect(v21))
                v18:GiveTask(UserInputService.GamepadConnected:Connect(v21))
                v18:GiveTask(UserInputService.GamepadDisconnected:Connect(v21))

                local Children = p4:GetChildren()

                for v24, v25 in Children do
                    v23(v25, v24 - 1, Children)
                end

                v21()
            end

            v16:GiveTask(v19.actionBarMounted:Connect(function(_, p7) -- line: 111
                -- upvalues: v20 (copy)
                return v20(p7)
            end))

            local v26 = v19.actionBarRef:getValue()

            if v26 then
                v20(v26)
            end
        end

        return function() -- line: 118
            -- upvalues: v16 (ref)
            return v16:DoCleaning()
        end
    end, {})

    local v27 = getSelectedTrap(Players.LocalPlayer)
    local v28 = getConfig(ConfigType.DisablePlacementLimits)
    local t2 = {
        [src.Ref] = v5,
        Size = v6:map(function(p8) -- line: 126
            -- upvalues: p1 (copy), v3 (copy)
            if p1.InAbilityBar then
                return (UDim2.fromOffset(v3.X * p8, 52 * p8))
            end

            return (UDim2.new(0, v3.X * p8, 1, 0))
        end),
        LayoutOrder = if p1.InAbilityBar then 1000 else nil,
        BackgroundTransparency = 1
    }
    local t3 = {}
    local _ = #t3

    local function v29(p9, p10) -- line: 134
        -- upvalues: p1 (copy), v27 (copy), v28 (copy), src (copy), Players (copy), getPlacedTrapCount (copy), getTrapCount (copy), TrapperStockIcon (copy)
        return src.createFragment({
            [p9] = src.createElement(TrapperStockIcon, {
                TrapType = p9,
                StockCount = getTrapCount(Players.LocalPlayer, p9),
                PlacedCount = getPlacedTrapCount(Players.LocalPlayer, p9),
                Selected = p9 == v27,
                PlacementLimitDisabled = v28,
                LayoutOrder = p10,
                OnSelect = p1.OnSelect
            })
        })
    end

    local v31 = table.create(#TrapperTraps)

    for v32, v33 in TrapperTraps do
        v31[v32] = v29(v33, v32 - 1, TrapperTraps)
    end

    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, p1.InAbilityBar and 0 or 1),
        Position = if p1.InAbilityBar then v6:map(function(p11) -- line: 155
            return UDim2.fromOffset(0, 2 * p11)
        end) else v7,
        Size = UDim2.fromOffset(v3.X, v3.Y)
    }
    local t5 = {
        src.createElement("UIScale", {
            Scale = v6
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        })
    }
    local v34 = #t5

    for v35, v36 in v31 do
        t5[v34 + v35] = v36
    end

    t3.TrapPanel = src.createElement("Frame", t4, t5)

    return src.createFragment({
        TrapperStock = src.createElement("Frame", t2, t3)
    })
end

return {
    TrapperStock = src2.new(src)(v4)
}
