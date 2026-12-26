-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ButtonComponent, ColorUtil, DeviceUtil = out.Button, out.ButtonComponent, out.ColorUtil, out.DeviceUtil
local Empty = out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local LockerUtil = RuntimeLib.import(script, script.Parent.Parent, "locker-util").LockerUtil

local function v1(p1, p2) -- line: 13
    -- upvalues: Button (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), BedwarsImageId (copy), LockerUtil (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        Size = UDim2.new(0.75, 0, 0, 40),
        Position = UDim2.new(0.5, 0, 1, -10),
        AnchorPoint = Vector2.new(0.5, 1)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 12 or 6),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v2 = #t3
    local CanReplay = p1.CanReplay

    CanReplay = CanReplay and src.createElement(ButtonComponent, {
        BackgroundTransparency = 0.4,
        Text = "<b>REPLAY</b>",
        TextSize = 24,
        LayoutOrder = 1,
        Size = UDim2.new(0.8, -12, 1, 0),
        BackgroundColor3 = ColorUtil.BLACK,
        OnClick = function() -- OnClick | line: 37
            -- upvalues: p1 (copy), LockerUtil (copy)
            LockerUtil.previewElement(p1.Element, p1.Tab, true)
        end,
        CornerRadius = UDim.new(0, 10)
    })

    if CanReplay then
        t3[v2 + 1] = CanReplay
    end

    local _ = #t3

    t3.MaximizeButton = src.createElement(Button, {
        BackgroundTransparency = 0.4,
        LayoutOrder = 2,
        BackgroundColor3 = ColorUtil.BLACK,
        Size = UDim2.fromScale(0.2, 1),
        OnClick = function() -- OnClick | line: 51
            -- upvalues: p1 (copy), LockerUtil (copy)
            LockerUtil.openFullscreenPreview(p1.Element, p1.Tab)
        end,
        CornerRadius = UDim.new(0, 10)
    }, {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7, 0.7),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = BedwarsImageId.MAXIMIZE_ICON,
            ScaleType = Enum.ScaleType.Fit
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = "Height"
        })
    })

    return src.createElement(Empty, t1, t3)
end

return {
    LockerPreviewButtons = src2.new(src)(v1)
}
