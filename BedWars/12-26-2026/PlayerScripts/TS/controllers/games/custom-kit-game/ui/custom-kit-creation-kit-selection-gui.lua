-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Button, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.Button, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CustomKitConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-constants").CustomKitConstants
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CustomKitCreation_KitSelection_SlotGUI = RuntimeLib.import(script, script.Parent, "custom-kit-creation-kit-selection-slot-gui").CustomKitCreation_KitSelection_SlotGUI

local function v1(p1, p2) -- line: 13
    -- upvalues: AutoCanvasScrollingFrame (copy), Button (copy), DeviceUtil (copy), Empty (copy), src (copy), CustomKitConstants (copy), Theme (copy), CustomKitCreation_KitSelection_SlotGUI (copy)
    local _, _ = p2.useState, p2.useEffect

    local function v2(p3) -- line: 16
        -- upvalues: p1 (copy)
        p1.OnKitSlotClicked(p3)
    end

    local t1 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {}
    local v3 = #t2
    local CustomKits = p1.CustomKits

    local function v4(p4, p5) -- line: 28
        -- upvalues: p1 (copy), v2 (copy), src (copy), CustomKitCreation_KitSelection_SlotGUI (copy)
        local t3 = {
            Index = p5,
            Kit = p4,
            LayoutOrder = p5
        }
        local CurrentKit = p1.CurrentKit

        if CurrentKit ~= nil then
            CurrentKit = CurrentKit.id
        end

        t3.Selected = CurrentKit == p4.id

        t3.OnClicked = function() -- line: 39
            -- upvalues: p5 (copy), v2 (copy)
            return v2(p5)
        end

        t3.OnEditClicked = function() -- line: 42
            -- upvalues: p5 (copy), p1 (copy)
            return p1.OnEditKitSlotClicked(p5)
        end

        t3.OnDeleteClicked = function() -- line: 45
            -- upvalues: p5 (copy), p1 (copy)
            return p1.OnDeleteKitSlotClicked(p5)
        end

        return src.createElement(CustomKitCreation_KitSelection_SlotGUI, t3)
    end

    local v6 = table.create(#CustomKits)

    for v7, v8 in CustomKits do
        v6[v7] = v4(v8, v7 - 1, CustomKits)
    end

    local t4 = {
        ScrollingFrameProps = {
            Size = UDim2.fromScale(1, 1),
            ScrollingDirection = Enum.ScrollingDirection.Y
        }
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.01, 0)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.02, 0),
            PaddingBottom = UDim.new(0.02, 0),
            PaddingLeft = UDim.new(0.02, 0),
            PaddingRight = UDim.new(0.02, 0)
        })
    }
    local v9 = #t5

    for v10, v11 in v6 do
        t5[v9 + v10] = v11
    end

    local v12 = #t5
    local v13 = #p1.CustomKits < CustomKitConstants.MaxKits and src.createElement(Button, {
        LayoutOrder = 100,
        Text = "ADD NEW KIT",
        Selectable = true,
        ZIndex = 60,
        Size = UDim2.new(0.5, 0, 0, DeviceUtil.isSmallScreen() and 35 or 45),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.buttonPrimary,
        OnClick = function() -- OnClick | line: 89
            -- upvalues: p1 (copy)
            p1.OnAddKitSlotClicked()
        end,
        TextLabel = {
            ZIndex = 61,
            Size = UDim2.fromScale(0.8, 0.55),
            TextXAlignment = Enum.TextXAlignment.Center,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }
    })

    if v13 then
        t5[v12 + 1] = v13
    end

    t2[v3 + 1] = src.createElement(AutoCanvasScrollingFrame, t4, t5)

    return src.createFragment({
        CustomKitCreation_KitSelectionGUI = src.createElement(Empty, t1, t2)
    })
end

return {
    CustomKitCreation_KitSelectionGUI = src2.new(src)(v1)
}
