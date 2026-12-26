-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, DividerComponent = out.ColorUtil, out.DeviceUtil, out.DividerComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), DividerComponent (copy), src (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState
    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        AutomaticSize = "Y",
        BackgroundColor3 = Theme.backgroundTertiary,
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }
    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, DeviceUtil.isSmallScreen() and 10 or 16),
            PaddingBottom = UDim.new(0, DeviceUtil.isSmallScreen() and 10 or 16),
            PaddingLeft = UDim.new(DeviceUtil.isSmallScreen() and 0.04 or 0.04, 0),
            PaddingRight = UDim.new(DeviceUtil.isSmallScreen() and 0.04 or 0.04, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 16)
        })
    }
    local v3 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 40)
    }
    local t5 = {}
    local v4 = #t5
    local t6 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.75, 0, 0, 28)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        UpdateTitle = src.createElement("TextLabel", {
            AutomaticSize = "XY",
            BackgroundTransparency = 1,
            TextScaled = true,
            TextYAlignment = "Top",
            TextXAlignment = "Left",
            LayoutOrder = 1,
            Size = UDim2.new(0, 0, 0, 0),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Theme.textPrimary,
            Text = p1.GameUpdate.title
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 20 or 28
            })
        })
    }
    local v5 = #t7
    local v6 = p1.GameUpdate.pinned and src.createFragment({
        PinnedIcon = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.5, 1),
            Image = BedwarsImageId.THUMB_TACK_SOLID,
            ImageColor3 = Theme.backgroundSuccess
        })
    })

    if v6 then
        t7[v5 + 1] = v6
    end

    t5.UpdateTitleRow = src.createElement("Frame", t6, t7)
    t5.UpdateDate = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextYAlignment = "Bottom",
        TextXAlignment = "Right",
        TextTransparency = 0.6,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 0, 0, 21),
        Size = UDim2.new(0.25, 0, 0, 16),
        Font = Enum.Font.Roboto,
        TextColor3 = ColorUtil.WHITE,
        Text = p1.GameUpdate.date
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = DeviceUtil.isSmallScreen() and 12 or 16
        })
    })
    t5[v4 + 1] = src.createElement(DividerComponent, {
        Margin = 0,
        LayoutOrder = 2,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.new(0, 0, 1, 0),
        BarPosition = {
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.new(0, 0, 0, 0)
        }
    })
    t3.UpdateHeader = src.createElement("Frame", t4, t5)
    t3.UpdateBody = src.createElement("TextLabel", {
        AutomaticSize = "Y",
        BackgroundTransparency = 1,
        RichText = true,
        TextWrapped = true,
        TextYAlignment = "Top",
        TextXAlignment = "Left",
        LayoutOrder = 4,
        Size = UDim2.fromScale(0.95, 0),
        Font = Enum.Font.Roboto,
        TextSize = DeviceUtil.isSmallScreen() and 14 or 18,
        TextColor3 = ColorUtil.WHITE,
        Text = p1.GameUpdate.body
    })

    local image = p1.GameUpdate.image

    if image then
        local height = p1.GameUpdate.image.height

        if height == nil then
            height = 125
        end

        local t13 = {
            Size = UDim2.new(1, 0, 0, height),
            BackgroundTransparency = 1,
            Image = p1.GameUpdate.image.assetId,
            ScaleType = "Fit",
            SizeConstraint = "RelativeXX",
            LayoutOrder = 3
        }
        local t14 = {}
        local v7 = #t14
        local v8 = p1.GameUpdate.image.aspectRatio ~= nil and src.createElement("UIAspectRatioConstraint", {
            AspectRatio = p1.GameUpdate.image.aspectRatio
        })

        if v8 then
            t14[v7 + 1] = v8
        end

        image = src.createFragment({
            UpdateImage = src.createElement("ImageLabel", t13, t14)
        })
    end

    if image then
        t3[v3 + 1] = image
    end

    return src.createFragment({
        UpdateNotesCard = src.createElement("Frame", t1, t3)
    })
end

return {
    GameUpdateCard = src2.new(src)(v1)
}
