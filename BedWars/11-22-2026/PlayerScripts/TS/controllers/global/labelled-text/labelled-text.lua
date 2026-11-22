-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 5
    -- upvalues: src (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        LayoutOrder = p1.LayoutOrder
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {}
    local v4 = #t2
    local t3 = {
        FillDirection = "Horizontal",
        VerticalAlignment = "Center",
        Padding = p1.Padding or UDim.new(0, 0),
        HorizontalAlignment = p1.HorizontalAlignment or "Center",
        SortOrder = Enum.SortOrder.LayoutOrder
    }
    local ListLayoutProps = p1.ListLayoutProps

    if ListLayoutProps then
        for v5, v6 in ListLayoutProps do
            t3[v5] = v6
        end
    end

    t2[v4 + 1] = src.createElement("UIListLayout", t3)

    local t4 = {
        Text = p1.Text
    }
    local _UDim2 = UDim2
    local TextScale = p1.TextScale

    if TextScale == nil then
        TextScale = 1
    end

    t4.Size = _UDim2.fromScale(0, TextScale)
    t4.TextColor3 = Color3.fromRGB(255, 255, 255)
    t4.TextXAlignment = Enum.TextXAlignment.Center
    t4.TextScaled = true
    t4.AutomaticSize = Enum.AutomaticSize.X
    t4.BorderSizePixel = 0
    t4.BackgroundTransparency = 1
    t4.RichText = true
    t4.Font = Enum.Font.Roboto
    t4.LayoutOrder = 1
    t4.TextTransparency = p1.Transparency

    local TextProps = p1.TextProps

    if TextProps then
        for v7, v8 in TextProps do
            t4[v7] = v8
        end
    end

    t2[v4 + 2] = src.createElement("TextLabel", t4)

    local _UDim2_2 = UDim2
    local ImageScale = p1.ImageScale

    if ImageScale == nil then
        ImageScale = 1
    end

    local t5 = {
        Size = _UDim2_2.fromScale(1, ImageScale),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = p1.Image,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScaleType = Enum.ScaleType.Fit,
        LayoutOrder = p1.ImageLeft and 0 or 2,
        ImageTransparency = p1.Transparency
    }
    local ImageProps = p1.ImageProps

    if ImageProps then
        for v9, v10 in ImageProps do
            t5[v9] = v10
        end
    end

    t2[v4 + 3] = src.createElement("ImageLabel", t5, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    return src.createElement("Frame", t1, t2)
end

return {
    LabelledText = src2.new(src)(v1)
}
