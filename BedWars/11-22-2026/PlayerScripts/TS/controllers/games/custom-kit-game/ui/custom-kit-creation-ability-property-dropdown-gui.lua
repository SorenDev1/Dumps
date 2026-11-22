-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DropdownComponent, Empty = out.DropdownComponent, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CustomKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-util").CustomKitUtil

local function v1(p1, p2) -- line: 9
    -- upvalues: DropdownComponent (copy), Empty (copy), src (copy), CustomKitUtil (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = CustomKitUtil.getAbilityPropertyDropdownItems(p1.CommonProps.Ability, p1.CustomAbilityProperty)

    local function v3(p3) -- line: 13
        -- upvalues: v2 (copy)
        for v4, v5 in v2 do
            local _ = v4 - 1

            if v5.value == p3 == true then
                return v5
            end
        end

        return nil
    end

    local v6 = #v2 ~= 0

    if v6 then
        local t1 = {
            Size = UDim2.new(1, 0, 0, 50),
            LayoutOrder = p1.LayoutOrder
        }
        local t2 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 0),
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            CustomKitCreation_AbilityPropertyDropdown_Label = src.createElement("TextLabel", {
                TextTransparency = 0,
                TextSize = 20,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.45, 1),
                Text = p1.Label,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Left
            })
        }
        local _ = #t2
        local DefaultValue = p1.DefaultValue
        local t3 = {
            DefaultItem = DefaultValue ~= "" and DefaultValue and v3(p1.DefaultValue) or v2[1],
            Items = v2,
            OnItemSelected = function(p4) -- line: 58
                -- upvalues: p1 (copy)
                p1.OnItemChanged(p4)
            end,
            Size = UDim2.fromScale(0.55, 1),
            LayoutOrder = 1
        }
        local DefaultValue2 = p1.DefaultValue

        t2["CustomKitCreation_AbilityPropertyDropdown_" .. tostring(if DefaultValue2 == "" or not DefaultValue2 then v2[1] else v3(p1.DefaultValue))] = src.createElement(DropdownComponent, t3)

        local DefaultValue3 = p1.DefaultValue

        v6 = src.createFragment({
            ["CustomKitCreation_AbilityPropertyDropdownWrapper_" .. tostring(if DefaultValue3 == "" or not DefaultValue3 then v2[1] else v3(p1.DefaultValue))] = src.createElement(Empty, t1, t2)
        })
    end

    local t5 = {}
    local v9 = #t5

    if v6 then
        t5[v9 + 1] = v6
    end

    return src.createFragment(t5)
end

return {
    CustomKitCreation_AbilityPropertyDropdownGUI = src2.new(src)(v1)
}
