-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Button, ColorUtil, Empty = out.AutoCanvasScrollingFrame, out.Button, out.ColorUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: AutoCanvasScrollingFrame (copy), Button (copy), ColorUtil (copy), Empty (copy), Maid (copy), src (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = Maid.new()

    useEffect(function() -- line: 16
        -- upvalues: v2 (copy)
        return function() -- line: 17
            -- upvalues: v2 (copy)
            v2:DoCleaning()
        end
    end, {})

    local t1 = {
        DisplayOrder = 22,
        ResetOnSpawn = false
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.fromScale(0.3, 0.8),
        Position = UDim2.new(0, 10, 0.5, 0),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        CustomKitSelection_Header = src.createElement(Empty, {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.9, 0.08),
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0)
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Text = "Select a Custom Kit",
                TextScaled = true,
                Size = UDim2.fromScale(1, 1),
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.GothamBold
            })
        })
    }
    local _ = #t4
    local t5 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.92),
        Position = UDim2.fromScale(0, 0.08),
        AnchorPoint = Vector2.new(0, 0)
    }
    local t6 = {}
    local v3 = #t6
    local CustomKits = p1.CustomKits

    local function v4(p3, _) -- line: 67
        -- upvalues: p1 (copy), Button (copy), src (copy), Theme (copy)
        return src.createElement(Button, {
            LayoutOrder = 100,
            Selectable = true,
            ZIndex = 60,
            Size = UDim2.fromScale(0.9, 0.1),
            BackgroundColor3 = Theme.buttonPrimary,
            Text = p3.name,
            OnClick = function() -- OnClick | line: 74
                -- upvalues: p3 (copy), p1 (copy)
                p1.OnKitClicked(p3)
            end,
            TextLabel = {
                ZIndex = 61,
                Size = UDim2.fromScale(0.9, 0.8),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }
        })
    end

    local v6 = table.create(#CustomKits)

    for v7, v8 in CustomKits do
        v6[v7] = v4(v8, v7 - 1, CustomKits)
    end

    local t8 = {
        ScrollingFrameProps = {
            Size = UDim2.fromScale(1, 1),
            ScrollingDirection = Enum.ScrollingDirection.Y
        }
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0.02, 0)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.02, 0),
            PaddingBottom = UDim.new(0.02, 0),
            PaddingLeft = UDim.new(0.02, 0),
            PaddingRight = UDim.new(0.02, 0)
        })
    }
    local v9 = #t9

    for v10, v11 in v6 do
        t9[v9 + v10] = v11
    end

    t6[v3 + 1] = src.createElement(AutoCanvasScrollingFrame, t8, t9)
    t4.CustomKitSelection_Content = src.createElement(Empty, t5, t6)
    t2.CustomKitCreation_Main_Frame = src.createElement("Frame", t3, t4)

    return src.createFragment({
        CustomKitCreation_MainGui = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    CustomKitGame_KitSelectionGUI = src2.new(src)(v1)
}
