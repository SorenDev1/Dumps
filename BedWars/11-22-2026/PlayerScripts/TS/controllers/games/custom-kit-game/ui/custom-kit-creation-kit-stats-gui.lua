-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil, Empty, TextInputComponent = out.AutoCanvasScrollingFrame, out.DeviceUtil, out.Empty, out.TextInputComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CustomKitConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-constants").CustomKitConstants
local CustomKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-util").CustomKitUtil
local CustomKitCreation_AbilitySlot = RuntimeLib.import(script, script.Parent, "custom-kit-creation-ability-slot").CustomKitCreation_AbilitySlot
local CustomKitCreation_StatSlot = RuntimeLib.import(script, script.Parent, "custom-kit-creation-stat-slot").CustomKitCreation_StatSlot

local function v2(p1, p2) -- line: 16
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), Empty (copy), TextInputComponent (copy), v1 (copy), Maid (copy), src (copy), CustomKitConstants (copy), CustomKitUtil (copy), CustomKitCreation_AbilitySlot (copy), CustomKitCreation_StatSlot (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(p1.CurrentKit)
    local v5 = Maid.new()

    useEffect(function() -- line: 21
        -- upvalues: v5 (copy)
        return function() -- line: 22
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end
    end, {})

    local function v6(p3) -- line: 34
        -- upvalues: p1 (copy), v3 (copy), v4 (copy)
        local abilities = v3.abilities
        local t1 = {}
        local n1 = 0

        for v7, v8 in abilities do
            if v7 - 1 ~= p3 == true then
                n1 += 1
                t1[n1] = v8
            end
        end

        v3.abilities = t1
        v4(v3)
        p1.OnDeleteAbilityClicked(p3)
        p1.OnPointsChanged(v3)
    end

    local t2 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t3 = {}
    local v9 = #t3
    local v10 = v1.entries(v3.abilities)

    local function v11(p4, p5) -- line: 60
        -- upvalues: p1 (copy), v3 (copy), v6 (copy), src (copy), CustomKitUtil (copy), CustomKitCreation_AbilitySlot (copy)
        local _ = p4[1]
        local _ = p4[2]

        return src.createElement(CustomKitCreation_AbilitySlot, {
            Index = 0,
            LayoutOrder = p5 + 100,
            Ability = CustomKitUtil.getAbilityInSlot(v3, p5),
            OnClicked = function() -- OnClicked | line: 67
                -- upvalues: p5 (copy), p1 (copy), v3 (copy)
                p1.OnAbilityClicked(p5)
                p1.OnPointsChanged(v3)
            end,
            OnDeleteClicked = function() -- OnDeleteClicked | line: 70
                -- upvalues: p5 (copy), p1 (copy), v6 (copy)
                v6(p5)
                p1.OnChangesMade()
            end
        })
    end

    local v12 = table.create(#v10)

    for v13, v14 in v10 do
        v12[v13] = v11(v14, v13 - 1, v10)
    end

    local t5 = {
        WaitForAbsoluteSize = true,
        AdditionalSpace = 50,
        ScrollingFrameProps = {
            Size = UDim2.fromScale(1, 1),
            ScrollingDirection = Enum.ScrollingDirection.Y
        }
    }
    local t6 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        CustomKitCreation_KitStats_NameLabel = src.createElement("TextLabel", {
            AutomaticSize = "X",
            Text = "NAME",
            TextTransparency = 0,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = -100,
            Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 30 or 45),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextSize = DeviceUtil.isSmallScreen() and 18 or 24,
            TextXAlignment = Enum.TextXAlignment.Left
        }),
        src.createElement(Empty, {
            LayoutOrder = -99,
            Size = UDim2.new(1, 0, 0, 45)
        }, {
            CustomKitCreation_KitStats_NameInput = src.createElement(TextInputComponent, {
                MaxCharacters = 20,
                TextBox = {
                    PlaceholderText = "Kit Name",
                    ClearTextOnFocus = false,
                    Size = UDim2.fromScale(1, 1),
                    Text = p1.CurrentKit.name,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextSize = DeviceUtil.isSmallScreen() and 24 or 28
                },
                OnFocusLost = function(p6) -- OnFocusLost | line: 129
                    -- upvalues: p1 (copy)
                    p1.CurrentKit.name = p6
                    p1.OnNameChanged(p1.CurrentKit)
                    p1.OnChangesMade()
                end
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.02, 0),
                    PaddingBottom = UDim.new(0.02, 0),
                    PaddingLeft = UDim.new(0.02, 0),
                    PaddingRight = UDim.new(0.02, 0)
                })
            })
        }),
        CustomKitCreation_KitStats_Label1 = src.createElement("TextLabel", {
            AutomaticSize = "X",
            Text = "ABILITY",
            TextTransparency = 0,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 30 or 45),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextSize = DeviceUtil.isSmallScreen() and 18 or 24,
            TextXAlignment = Enum.TextXAlignment.Left
        })
    }
    local v15 = #t6

    for v16, v17 in v12 do
        t6[v15 + v16] = v17
    end

    local v18 = #t6
    local v19 = #v3.abilities < CustomKitConstants.MaxAbilities and src.createElement(CustomKitCreation_AbilitySlot, {
        Index = 0,
        LayoutOrder = 200,
        Ability = nil,
        OnClicked = function() -- OnClicked | line: 167
            -- upvalues: p1 (copy), v3 (copy)
            local v20 = #v3.abilities

            p1.OnAbilityClicked(v20)
            p1.OnPointsChanged(v3)
            p1.OnChangesMade()
        end,
        OnDeleteClicked = function() -- OnDeleteClicked | line: 171
            -- upvalues: p1 (copy), v3 (copy), v6 (copy)
            v6(#v3.abilities)
            p1.OnChangesMade()
        end
    })

    if v19 then
        t6[v18 + 1] = v19
    end

    local v21 = #t6

    t6.CustomKitCreation_KitStats_Label2 = src.createElement("TextLabel", {
        AutomaticSize = "X",
        Text = "STATS",
        TextTransparency = 0,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 300,
        Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 30 or 45),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextSize = DeviceUtil.isSmallScreen() and 18 or 24,
        TextXAlignment = Enum.TextXAlignment.Left
    })

    local v22 = v1.entries(v3.stats)

    local function v23(p7, _) -- line: 194
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), src (copy), CustomKitConstants (copy), CustomKitUtil (copy), CustomKitCreation_StatSlot (copy)
        local v24 = p7[1]
        local v25 = p7[2]

        return src.createElement(CustomKitCreation_StatSlot, {
            LayoutOrder = 400 + ((table.find(CustomKitConstants.StatOrder, v24) or 0) - 1),
            CustomKit = v3,
            StatType = v24,
            StatLevel = v25,
            OnDecreaseStatLevelClick = function(p9) -- OnDecreaseStatLevelClick | line: 202
                -- upvalues: v25 (copy), p1 (copy), v3 (copy), v4 (copy), CustomKitUtil (copy)
                if not CustomKitUtil.canDecreaseStat(v3, p9, v25) then
                    return
                end

                v3.stats[p9] = v25 - 1
                v4(v3)
                p1.OnPointsChanged(v3)
                p1.OnChangesMade()
            end,
            OnIncreaseStatLevelClick = function(p10) -- OnIncreaseStatLevelClick | line: 213
                -- upvalues: v25 (copy), p1 (copy), v3 (copy), v4 (copy), CustomKitUtil (copy)
                if not CustomKitUtil.canIncreaseStat(v3, p10, v25) then
                    return
                end

                v3.stats[p10] = v25 + 1
                v4(v3)
                p1.OnPointsChanged(v3)
                p1.OnChangesMade()
            end
        })
    end

    local v26 = table.create(#v22)

    for v27, v28 in v22 do
        v26[v27] = v23(v28, v27 - 1, v22)
    end

    for v29, v30 in v26 do
        t6[v21 + v29] = v30
    end

    t3[v9 + 1] = src.createElement(AutoCanvasScrollingFrame, t5, t6)

    return src.createFragment({
        CustomKitCreation_KitStatsGUI = src.createElement(Empty, t2, t3)
    })
end

return {
    CustomKitCreation_KitStatsGUI = src2.new(src)(v2)
}
