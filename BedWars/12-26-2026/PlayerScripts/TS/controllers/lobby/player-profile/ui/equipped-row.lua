-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local LabelledText = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "labelled-text", "labelled-text").LabelledText
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 8
    -- upvalues: src (copy), LabelledText (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = p1.Size or UDim2.new(1, 0, 0, 100),
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        }),
        EquipImageSide = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.35, 1)
        }, {
            EquipImageWrapper = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.9, 0.9),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Theme.backgroundSecondary
            }, {
                EquipImage = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = if p1.None then UDim2.fromScale(0.7, 0.7) else UDim2.fromScale(0.95, 0.95),
                    Image = if p1.None then BedwarsImageId.CANCEL else p1.Image,
                    ScaleType = Enum.ScaleType.Fit,
                    ImageColor3 = if p1.None then Theme.textPrimary else nil,
                    ImageTransparency = p1.None and 0.5 or 0
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                })
            })
        }),
        EquipInfoSide = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.6, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                Padding = UDim.new(0.1, 0)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.1, 0)
            }),
            EquipType = src.createElement(LabelledText, {
                LayoutOrder = 0,
                ImageLeft = true,
                TextScale = 1,
                FrameProps = {
                    Size = UDim2.fromScale(1, 0.22)
                },
                Image = p1.Icon,
                ImageProps = {
                    ImageColor3 = Theme.textPrimary
                },
                Text = "<b>" .. p1.Type .. "</b>",
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                TextProps = {
                    TextColor3 = Theme.textPrimary
                },
                Padding = UDim.new(0, 1)
            }),
            EquipName = src.createElement("TextLabel", {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                TextScaled = true,
                Size = UDim2.fromScale(1, 0.2),
                Text = p1.Name,
                TextColor3 = Theme.textSecondary,
                TextXAlignment = Enum.TextXAlignment.Left
            })
        })
    })
end

return {
    EquippedRow = src2.new(src)(v1)
}
