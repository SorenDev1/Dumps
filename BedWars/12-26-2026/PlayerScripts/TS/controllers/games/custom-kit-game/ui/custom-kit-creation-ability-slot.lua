-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, Empty = out.Button, out.ColorUtil, out.DeviceUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CustomKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-util").CustomKitUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 14
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Maid (copy), src (copy), CustomKitUtil (copy), BedwarsImageId (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = Maid.new()

    useEffect(function() -- line: 18
        -- upvalues: v2 (copy)
        return function() -- line: 19
            -- upvalues: v2 (copy)
            v2:DoCleaning()
        end
    end, {})

    return src.createFragment({
        CustomKitCreation_KitSelection_AbilitySlotGUI = src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 30 or 45),
            LayoutOrder = p1.LayoutOrder
        }, {
            if p1.Ability == nil then src.createElement(Empty, {
                LayoutOrder = p1.LayoutOrder,
                Size = UDim2.fromScale(1, 1)
            }, {
                AbilityName = src.createElement("TextLabel", {
                    Text = "N/A",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 0,
                    Size = UDim2.new(0.2, 0, 0, DeviceUtil.isSmallScreen() and 30 or 40),
                    Position = UDim2.fromScale(0, 0.5),
                    AnchorPoint = Vector2.new(0, 0.5),
                    TextColor3 = Color3.fromRGB(150, 150, 150),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size24 else Enum.FontSize.Size28,
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                src.createElement(Button, {
                    LayoutOrder = 1,
                    Text = "CREATE ABILITY",
                    Selectable = true,
                    ZIndex = 60,
                    Size = UDim2.new(0.7, 0, 0, DeviceUtil.isSmallScreen() and 30 or 40),
                    Position = UDim2.fromScale(1, 0.5),
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = Theme.buttonPrimary,
                    OnClick = function() -- OnClick | line: 53
                        -- upvalues: p1 (copy)
                        p1.OnClicked()
                    end,
                    TextLabel = {
                        ZIndex = 61,
                        TextSize = 26,
                        Size = UDim2.fromScale(0.8, 0.55),
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                    }
                })
            }) else src.createElement(Empty, {
                LayoutOrder = p1.LayoutOrder,
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0.02, 0),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                src.createElement("TextLabel", {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    RichText = true,
                    TextScaled = true,
                    ZIndex = 60,
                    Size = UDim2.fromScale(0.78, 1),
                    Position = UDim2.fromScale(0, 0.5),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Text = "<b>" .. p1.Ability.name .. "</b> <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(125, 125, 125)) .. "\">(" .. tostring(CustomKitUtil.getTotalAbilityCost(p1.Ability)) .. " points)</font>",
                    TextColor3 = ColorUtil.WHITE,
                    Font = Enum.Font.Roboto,
                    TextXAlignment = Enum.TextXAlignment.Left
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 26
                    })
                }),
                src.createElement(Empty, {
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0.2, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0.1, 0)
                    }),
                    EditButton = src.createElement("ImageButton", {
                        Size = UDim2.fromScale(0.495, 0.6),
                        Position = UDim2.fromScale(0, 0.5),
                        AnchorPoint = Vector2.new(0, 0.5),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        [src.Event.Activated] = function() -- line: 110
                            -- upvalues: p1 (copy)
                            p1.OnClicked()
                        end,
                        [src.Event.MouseEnter] = function(p3) -- line: 113
                            p3.ImageTransparency = 0.3
                        end,
                        [src.Event.MouseLeave] = function(p4) -- line: 116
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
                        Size = UDim2.fromScale(0.495, 0.6),
                        Position = UDim2.fromScale(0, 0.5),
                        AnchorPoint = Vector2.new(0, 0.5),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        [src.Event.Activated] = function() -- line: 135
                            -- upvalues: p1 (copy)
                            p1.OnDeleteClicked()
                        end,
                        [src.Event.MouseEnter] = function(p5) -- line: 138
                            p5.ImageTransparency = 0.3
                        end,
                        [src.Event.MouseLeave] = function(p6) -- line: 141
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
    })
end

return {
    CustomKitCreation_AbilitySlot = src2.new(src)(v1)
}
