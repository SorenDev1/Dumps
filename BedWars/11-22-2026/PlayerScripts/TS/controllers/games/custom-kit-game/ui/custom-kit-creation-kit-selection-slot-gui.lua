-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, Empty = out.Button, out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 11
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), BedwarsImageId (copy)
    local _, _ = p2.useState, p2.useEffect

    return src.createFragment({
        CustomKitCreation_KitSelection_SlotGUI = src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 40 or 50),
            LayoutOrder = p1.LayoutOrder
        }, {
            SelectButton = src.createElement(Button, {
                BorderSizePixel = 0,
                LayoutOrder = p1.LayoutOrder,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.WHITE,
                BackgroundTransparency = p1.Selected and 0.7 or 0.8,
                OnClick = function() -- OnClick | line: 25
                    -- upvalues: p1 (copy)
                    p1.OnClicked()
                end,
                CornerRadius = UDim.new(0, 0)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.01, 0),
                    PaddingBottom = UDim.new(0.01, 0),
                    PaddingLeft = UDim.new(0.01, 0),
                    PaddingRight = UDim.new(0.01, 0)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0.02, 0),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                KitName = src.createElement("TextLabel", {
                    LayoutOrder = 0,
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    ZIndex = 60,
                    Size = UDim2.fromScale(0.75, 0.6),
                    Position = UDim2.fromScale(1, 0.5),
                    AnchorPoint = Vector2.new(1, 0.5),
                    Text = p1.Kit.name,
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                EditButton = src.createElement("ImageButton", {
                    Size = UDim2.fromScale(0.1, 0.6),
                    Position = UDim2.fromScale(0, 0.5),
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    [src.Event.Activated] = function() -- line: 62
                        -- upvalues: p1 (copy)
                        p1.OnEditClicked()
                    end,
                    [src.Event.MouseEnter] = function(p3) -- line: 65
                        p3.ImageTransparency = 0.3
                    end,
                    [src.Event.MouseLeave] = function(p4) -- line: 68
                        p4.ImageTransparency = 0
                    end,
                    Image = BedwarsImageId.EDIT_FILLED_ICON,
                    ZIndex = 120,
                    LayoutOrder = 2,
                    Selectable = true,
                    ScaleType = Enum.ScaleType.Fit
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                }),
                TrashButton = src.createElement("ImageButton", {
                    Size = UDim2.fromScale(0.1, 0.6),
                    Position = UDim2.fromScale(0, 0.5),
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    [src.Event.Activated] = function() -- line: 87
                        -- upvalues: p1 (copy)
                        p1.OnDeleteClicked()
                    end,
                    [src.Event.MouseEnter] = function(p5) -- line: 90
                        p5.ImageTransparency = 0.3
                    end,
                    [src.Event.MouseLeave] = function(p6) -- line: 93
                        p6.ImageTransparency = 0
                    end,
                    Image = BedwarsImageId.TRASH_ICON,
                    ZIndex = 120,
                    LayoutOrder = 3,
                    Selectable = true,
                    ScaleType = Enum.ScaleType.Fit
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            })
        })
    })
end

return {
    CustomKitCreation_KitSelection_SlotGUI = src2.new(src)(v1)
}
