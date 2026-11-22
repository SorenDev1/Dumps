-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Padding = out.ColorUtil, out.DeviceUtil, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Padding (copy), src (copy), Theme (copy), images (copy)
    local _ = p2.useState
    local t1 = {
        EU = images.ui.regions.region_icons_2,
        SEA = images.ui.regions.region_icons_3,
        NA = images.ui.regions.region_icons
    }
    local t2 = {
        ResetOnSpawn = false
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        AutomaticSize = "X",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.fromScale(0.99, 0.99),
        Size = UDim2.fromScale(0.065, 0.05),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t6 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3,
            AspectType = "ScaleWithParentSize",
            DominantAxis = "Height"
        }),
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(234, 45)
        }),
        src.createElement("UIGradient", {
            Rotation = 45,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Theme.buttonPrimary),
                ColorSequenceKeypoint.new(1, Theme.buttonPrimary)
            })
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 6)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local _ = #t6
    local t7 = {
        Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 1 or 0.8, DeviceUtil.isSmallScreen() and 1 or 0.8)
    }

    t7.Image = t1[p1.Region]
    t7.SizeConstraint = "RelativeYY"
    t7.ScaleType = "Fit"
    t7.ImageColor3 = ColorUtil.WHITE
    t7.ImageTransparency = 0.3
    t7.BackgroundTransparency = 1
    t7.LayoutOrder = 2
    t6.RegionIcon = src.createElement("ImageLabel", t7, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    })
    t6.Region = src.createElement("TextLabel", {
        AutomaticSize = "X",
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        TextTransparency = 0.5,
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.fromScale(0, 1),
        Text = "<b>" .. p1.Region .. "</b>",
        TextScaled = not DeviceUtil.isSmallScreen(),
        TextColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    t3.QueueRegionButton = src.createElement("ImageButton", t4, t6)

    return src.createFragment({
        QueueRegionDisplay = src.createElement("ScreenGui", t2, t3)
    })
end

return {
    QueueRegionButton = src2.new(src)(v1)
}
