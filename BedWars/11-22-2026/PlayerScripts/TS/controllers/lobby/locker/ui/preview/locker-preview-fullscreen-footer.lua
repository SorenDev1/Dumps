-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Empty = out.Button, out.ColorUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1) -- line: 12
    -- upvalues: Button (copy), ColorUtil (copy), Empty (copy), KnitClient (copy), src (copy), BedwarsImageId (copy), Theme (copy)
    return src.createFragment({
        LockerPreviewFullscreenBackground = src.createFragment({
            LockerPreviewFullscreenBackground = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.2,
                ZIndex = -1,
                Size = UDim2.new(2, 0, 0.15, 0),
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UISizeConstraint", {
                    MaxSize = Vector2.new(1e999, 75)
                })
            })
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0.15, 0),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1)
        }, {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(1e999, 75)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            LockerPreviewRight = src.createElement(Empty, {
                Size = UDim2.fromScale(0.5, 1),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.5)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 20),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                src.createElement("TextLabel", {
                    TextScaled = true,
                    RichText = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 0,
                    Size = UDim2.fromScale(0.5, 1),
                    Text = "<b>" .. p1.name .. "</b> <font transparency='.4'>(" .. p1.previewName .. ")</font>",
                    TextColor3 = ColorUtil.WHITE,
                    Font = Enum.Font.Roboto,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextYAlignment = Enum.TextYAlignment.Center
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 24
                    })
                }),
                ReplayButton = src.createElement(Button, {
                    Text = "<b>REPLAY</b>",
                    LayoutOrder = 1,
                    BackgroundColor3 = Theme.backgroundPrimary,
                    Size = UDim2.fromScale(0.5, 1),
                    OnClick = function() -- OnClick | line: 77
                        -- upvalues: p1 (copy), KnitClient (copy)
                        KnitClient.Controllers.LockerPreviewController:preview(p1.previewItem)
                    end,
                    CornerRadius = UDim.new(0, 6),
                    Visible = p1.canReplay
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 3.795918367346939,
                        DominantAxis = "Height"
                    })
                })
            }),
            LockerPreviewLeft = src.createElement(Empty, {
                Size = UDim2.fromScale(0.5, 1),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 10),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                ReturnButton = src.createElement(Button, {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Image = BedwarsImageId.ARROW_LEFT,
                    Size = UDim2.fromScale(0.2, 1),
                    OnClick = function() -- OnClick | line: 106
                        -- upvalues: p1 (copy), KnitClient (copy)
                        KnitClient.Controllers.LockerPreviewController:closeFullscreenPreview()

                        if p1.onClose then
                            p1.onClose()
                        end
                    end,
                    CornerRadius = UDim.new(0, 6)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1,
                        DominantAxis = "Height"
                    })
                })
            })
        })
    })
end

return {
    LockerPreviewFullscreenFooter = src2.new(src)(v1)
}
