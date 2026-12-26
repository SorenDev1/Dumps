-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, DividerComponent = out.Button, out.ColorUtil, out.DeviceUtil, out.DividerComponent
local Empty = out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Ripple = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "ripple").Ripple
local CustomKitConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-constants").CustomKitConstants
local CustomKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-util").CustomKitUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CustomKitCreation_AbilityCustomizationGUI = RuntimeLib.import(script, script.Parent, "custom-kit-creation-ability-customization-gui").CustomKitCreation_AbilityCustomizationGUI
local CustomKitCreation_KitSelectionGUI = RuntimeLib.import(script, script.Parent, "custom-kit-creation-kit-selection-gui").CustomKitCreation_KitSelectionGUI
local CustomKitCreation_KitStatsGUI = RuntimeLib.import(script, script.Parent, "custom-kit-creation-kit-stats-gui").CustomKitCreation_KitStatsGUI
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.KitSelection = "kit-selection"
t1["kit-selection"] = "KitSelection"
self.KitStats = "kit-stats"
t1["kit-stats"] = "KitStats"
self.AbilityCustomization = "ability-customization"
t1["ability-customization"] = "AbilityCustomization"

local function v2(p1, p2) -- line: 34
    -- upvalues: Flamework (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), DividerComponent (copy), Empty (copy), Maid (copy), src (copy), Ripple (copy), CustomKitConstants (copy), CustomKitUtil (copy), default (copy), Theme (copy), CustomKitCreation_AbilityCustomizationGUI (copy), CustomKitCreation_KitSelectionGUI (copy), CustomKitCreation_KitStatsGUI (copy), self (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(self.KitSelection)
    local v5, v6 = useState(nil)
    local v7, v8 = useState(nil)
    local v9, v10 = useState(nil)
    local v11, v12 = useState("Custom Kit Creation")
    local v13, v14 = useState("")
    local v15, v16 = useState(false)
    local v17, v18 = useState(false)
    local v19, v20 = useState(false)
    local v21 = Maid.new()

    useEffect(function() -- line: 49
        -- upvalues: v21 (copy)
        return function() -- line: 50
            -- upvalues: v21 (copy)
            v21:DoCleaning()
        end
    end, {})

    local v22, v23

    local function v24(p3) -- line: 55
        -- upvalues: p1 (copy), v22 (ref), v23 (ref)
        v22(p1.CustomKits[p3 + 1])
        v23(p3)
    end

    local v25

    local function v26() -- line: 60
        -- upvalues: p1 (copy), v4 (copy), v6 (copy), v8 (copy), v12 (copy), v16 (copy), v18 (copy), v25 (ref), CustomKitConstants (copy), CustomKitUtil (copy), default (copy), self (copy)
        if #p1.CustomKits >= CustomKitConstants.MaxKits then
            return nil
        end

        local v27 = CustomKitUtil.getNewKit()

        table.insert(p1.CustomKits, v27)
        v8(v27)
        v6(v27)
        v12(v27.name)
        v4(self.KitStats)
        v16(true)
        v25(v27)
        v18(true)
        default.Client:Get("CustomKitCreation_SetKit"):SendToServer({
            customKit = v27
        })
    end

    local function v28(p4) -- line: 79
        -- upvalues: p1 (copy), v18 (copy)
        local CustomKits = p1.CustomKits

        table.remove(CustomKits, p4 + 1)
        v18(true)
    end

    v23 = function(p5) -- line: 85
        -- upvalues: p1 (copy), v4 (copy), v8 (copy), v12 (copy), v16 (copy), v25 (ref), self (copy)
        v12(p1.CustomKits[p5 + 1].name)
        v8(p1.CustomKits[p5 + 1])
        v25(p1.CustomKits[p5 + 1])
        v4(self.KitStats)
        v16(true)
    end

    v25 = function(p6) -- line: 92
        -- upvalues: v7 (copy), v14 (copy), ColorUtil (copy), CustomKitConstants (copy), CustomKitUtil (copy)
        if not (p6 or v7) then
            return nil
        end

        local v29 = CustomKitUtil.getTotalKitCost(p6 or v7)

        v14("Points used: <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 230, 69)) .. "\"><b>" .. tostring(v29) .. " / " .. tostring(CustomKitConstants.MaxKitPoints) .. "</b></font>")
    end

    local function v32(p7) -- line: 99
        -- upvalues: v4 (copy), v7 (copy), v10 (copy), v12 (copy), v16 (copy), CustomKitConstants (copy), CustomKitUtil (copy), self (copy)
        local v33 = CustomKitUtil.getAbilityInSlot(v7, p7)
        local v34

        if v33 then
            v34 = v33
        else
            local v35 = v7

            if v7 ~= nil then
                v35 = v7.abilities
            end

            if v35 == nil or #v7.abilities >= CustomKitConstants.MaxAbilities then
                return nil
            end

            v34 = CustomKitUtil.getNewAbility()
            v7.abilities[p7 + 1] = v34
        end

        v10(v34)
        v4(self.AbilityCustomization)
        v16(true)
        v12(v7.name .. " > " .. v34.name)
    end

    local function v36(_) -- line: 121
    end

    local function v37() -- line: 122
        -- upvalues: v3 (copy), v4 (copy), v7 (copy), v8 (copy), v10 (copy), v12 (copy), v16 (copy), self (copy)
        if v3 == self.AbilityCustomization then
            v4(self.KitStats)
            v10(nil)

            local v38 = v7

            if v7 ~= nil then
                v38 = v7.name
            end

            v12((tostring(v38)))
        elseif v3 == self.KitStats then
            v4(self.KitSelection)
            v8(nil)
            v12("Custom Kit Creation")
            v16(false)
        end
    end

    local function v39(p9) -- line: 138
        -- upvalues: v12 (copy)
        v12(p9.name)
    end

    local function v40() -- line: 156
        -- upvalues: v18 (copy)
        v18(true)
    end

    v22 = function(p10) -- line: 159
        -- upvalues: v5 (copy), v6 (copy), default (copy)
        v6(p10)

        if v5 == nil then
            return nil
        end

        default.Client:Get("CustomKitCreation_SetKit"):SendToServer({
            customKit = v5
        })
    end

    local t4 = {
        DisplayOrder = 19,
        ResetOnSpawn = false
    }
    local t5 = {}
    local _ = #t5
    local t6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.3, 0.9),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 10, 0.5, 0),
        BackgroundColor3 = ColorUtil.BLACK,
        Visible = not v19
    }
    local t7 = {}
    local v41 = #t7

    v17 = v17 and src.createFragment({
        CustomKitCreation_Main_SaveButton = src.createElement(Button, {
            Text = "Save Changes",
            Selectable = true,
            ZIndex = 60,
            Size = UDim2.new(0.4, 0, 0, DeviceUtil.isSmallScreen() and 25 or 40),
            Position = UDim2.new(1, 0, 0, 10),
            AnchorPoint = Vector2.new(1, 1),
            BackgroundColor3 = Color3.fromRGB(0, 170, 0),
            OnClick = function() -- OnClick | line: 193
                -- upvalues: p1 (copy), v5 (copy), v7 (copy), v18 (copy), v22 (ref), Flamework (copy)
                task.spawn(function() -- line: 142
                    -- upvalues: p1 (copy), v5 (copy), v7 (copy), v18 (copy), v22 (ref), Flamework (copy)
                    local v42 = p1.OnSave()
                    local v43

                    if v42 then
                        v18(false)
                        v43 = v7 == nil
                    else
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                            message = "Couldn't save your kit changes. Make sure all of your kits are under the point limit."
                        })
                    end

                    if not (v42 and v43 or not v42) then
                        v22(v5)
                    end
                end)
            end,
            TextLabel = {
                ZIndex = 61,
                Size = UDim2.fromScale(0.8, 0.55)
            }
        }, {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(150, 9999)
            }),
            src.createElement(Ripple)
        })
    })

    if v17 then
        t7[v41 + 1] = v17
    end

    t7[#t7 + 1] = src.createElement("UISizeConstraint", {
        MinSize = Vector2.new(300, 0)
    })
    t5.SaveButton_Container = src.createElement(Empty, t6, t7)
    t5.MinimizeButton_Container = src.createElement(Empty, {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.3, 0.9),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 10, 0.5, 0),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        CustomKitCreation_Main_MinimizeButton = src.createElement(Button, {
            Selectable = true,
            ZIndex = 60,
            Size = UDim2.new(0.4, 0, 0, DeviceUtil.isSmallScreen() and 25 or 40),
            Position = UDim2.new(0, 0, 0, 10),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = Theme.backgroundPrimary,
            Text = v19 and "SHOW" or "HIDE",
            OnClick = function() -- OnClick | line: 231
                -- upvalues: v19 (copy), v20 (copy)
                v20(not v19)
            end,
            TextLabel = {
                ZIndex = 61,
                Size = UDim2.fromScale(0.8, 0.55),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }
        }, {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(150, 9999)
            })
        }),
        src.createElement("UISizeConstraint", {
            MinSize = Vector2.new(300, 0)
        })
    })

    local t12 = {
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.fromScale(0.3, 0.85),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 10, 0.5, 10),
        BackgroundColor3 = ColorUtil.BLACK,
        Visible = not v19
    }
    local t13 = {
        src.createElement("UISizeConstraint", {
            MinSize = Vector2.new(300, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.02, 0)
        })
    }
    local v44 = #t13
    local t14 = {
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 0.07)
    }
    local t15 = {
        CustomKitCreation_Main_Header_Frame = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.95, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }, {
            CustomKitCreation_Main_Header_Text = src.createElement("TextLabel", {
                TextTransparency = 0,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Text = v11,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size18 else Enum.FontSize.Size28,
                TextXAlignment = Enum.TextXAlignment.Left
            })
        })
    }
    local v45 = #t15
    local v46 = v15 and src.createElement(Button, {
        Text = "Back",
        Selectable = true,
        ZIndex = 60,
        Size = UDim2.fromScale(0.2, 0.8),
        Position = UDim2.fromScale(0.99, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = Theme.mcDarkGray,
        OnClick = function() -- OnClick | line: 312
            -- upvalues: v37 (copy)
            v37()
        end,
        TextLabel = {
            ZIndex = 61,
            Size = UDim2.fromScale(0.8, 0.55)
        }
    })

    if v46 then
        t15[v45 + 1] = v46
    end

    t13.CustomKitCreation_Main_Header = src.createElement(Empty, t14, t15)
    v15 = v15 and src.createFragment({
        CustomKitCreation_Sub_Header = src.createElement(Empty, {
            LayoutOrder = 10,
            Size = UDim2.fromScale(1, 0.06)
        }, {
            CustomKitCreation_Sub_Header_Frame = src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.95, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }, {
                CustomKitCreation_Sub_Header_Text = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    TextTransparency = 0,
                    RichText = true,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Text = v13,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.Roboto,
                    FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size18 else Enum.FontSize.Size24,
                    TextXAlignment = Enum.TextXAlignment.Left
                })
            })
        })
    })

    if v15 then
        t13[v44 + 1] = v15
    end

    t13[#t13 + 1] = src.createElement(DividerComponent, {
        LayoutOrder = 20,
        Size = UDim2.new(0.95, 0, 0, 10)
    })

    local t26 = {
        LayoutOrder = 100,
        Size = UDim2.fromScale(1, 0.9)
    }
    local t27 = {}
    local v47 = #t27
    local v48 = v3 == self.KitSelection and src.createElement(CustomKitCreation_KitSelectionGUI, {
        CustomKits = p1.CustomKits,
        CurrentKit = v5,
        OnKitSlotClicked = v24,
        OnAddKitSlotClicked = v26,
        OnEditKitSlotClicked = v23,
        OnDeleteKitSlotClicked = v28
    })

    if v48 then
        t27[v47 + 1] = v48
    end

    local v49 = #t27
    local v50 = v3 == self.KitStats and v7 and src.createElement(CustomKitCreation_KitStatsGUI, {
        CurrentKit = v7,
        OnAbilityClicked = v32,
        OnDeleteAbilityClicked = v36,
        OnPointsChanged = v25,
        OnNameChanged = v39,
        OnChangesMade = v40
    })

    if v50 then
        t27[v49 + 1] = v50
    end

    local v51 = #t27
    local v52 = v3 == self.AbilityCustomization and v7 and v9 and src.createElement(CustomKitCreation_AbilityCustomizationGUI, {
        CustomKit = v7,
        Ability = v9,
        UpdateCurrentAbility = v10,
        OnPointsChanged = v25,
        OnChangesMade = v40
    })

    if v52 then
        t27[v51 + 1] = v52
    end

    t13.CustomKitCreation_Main_Content = src.createElement(Empty, t26, t27)
    t5.CustomKitCreation_Main_Frame = src.createElement("Frame", t12, t13)

    return src.createFragment({
        CustomKitCreation_MainGui = src.createElement("ScreenGui", t4, t5)
    })
end

return {
    CustomKitCreation_MainGUI = src2.new(src)(v2)
}
