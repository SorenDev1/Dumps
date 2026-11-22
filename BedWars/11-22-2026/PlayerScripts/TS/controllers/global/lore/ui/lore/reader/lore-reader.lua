-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.DeviceUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 14
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), Empty (copy), Maid (copy), src (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), Theme (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4 = src.createRef()
    local _, v5 = useState(0)
    local v6, v7 = useState(0)
    local v8, v9 = useState(0)
    local v10, v11 = useState(0)
    local v12 = if DeviceUtil.isSmallScreen() then 0.8 else 1
    local v13 = getBedwarsKitMeta(p1.SelectedKit)

    if not v13.lore then
        return src.createFragment()
    end

    local subtitle = v13.lore.subtitle
    local v14 = subtitle ~= "" and not not subtitle

    useEffect(function() -- line: 34
        -- upvalues: v2 (copy), v3 (copy), v4 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), Maid (copy)
        local v15 = v2:getValue()
        local v16 = v3:getValue()
        local v17 = v4:getValue()

        if not (v15 and v16 and v17) then
            return nil
        end

        local v18 = Maid.new()

        v18:GiveTask(v15:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- line: 42
            -- upvalues: v15 (copy), v5 (copy), v7 (copy)
            v5(math.ceil(v15.CanvasPosition.Y) / math.ceil(v15.CanvasSize.Y.Offset - v15.AbsoluteSize.Y))
            v7((math.clamp(v15.CanvasPosition.Y / v15.AbsoluteSize.Y, 0, 1)))
        end))
        v18:GiveTask(v15:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 46
            -- upvalues: v15 (copy), v9 (copy)
            v9(v15.AbsoluteSize.Y)
        end))
        v18:GiveTask(v16:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 49
            -- upvalues: v16 (copy), v11 (copy)
            v11(v16.AbsoluteSize.Y)
        end))

        return function() -- line: 52
            -- upvalues: v18 (copy)
            v18:DoCleaning()
        end
    end, {})

    local t1 = {
        BorderSizePixel = 0,
        ZIndex = -10,
        Size = p1.Size,
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {}
    local v22 = #t4
    local t5 = {
        Size = UDim2.fromScale(1, 1)
    }
    local backgroundImage = v13.lore.backgroundImage

    t5.Image = if backgroundImage == nil then images.ui.loading.scene_loading_background else backgroundImage
    t5.ScaleType = Enum.ScaleType.Crop
    t5.ZIndex = -4
    t4.BackgroundImage = src.createElement("ImageLabel", t5, {
        BackgroundImageTint = src.createElement("Frame", {
            BackgroundTransparency = 0.5,
            ZIndex = -3,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        })
    })

    local v23 = v13.lore.disableKitImage ~= true and src.createFragment({
        KitRender = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = -2,
            Size = UDim2.fromScale(1, 1),
            Image = v13.renderImage,
            ScaleType = Enum.ScaleType.Fit
        })
    })

    if v23 then
        t4[v22 + 1] = v23
    end

    local _ = #t4

    t4.AlphaGradient = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ZIndex = -1,
        Size = UDim2.fromScale(1, 1),
        Image = images.ui.lore.lore_reader_alpha_gradient,
        ImageTransparency = 0.5 + v6,
        ScaleType = Enum.ScaleType.Stretch
    })
    t4.Fade = src.createElement("Frame", {
        ZIndex = 0,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = math.clamp(1 - v6, 0.4, 1),
        Size = UDim2.fromScale(1, 1)
    })
    t2.Background = src.createElement(Empty, t3, t4)

    local t7 = {
        WaitForAbsoluteSize = true,
        ScrollingFrameRef = v2
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        src.createElement("UIPadding", {
            PaddingBottom = UDim.new(0, 30)
        }),
        Box = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v8 - v10)
        })
    }
    local v25 = #t8
    local t9 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        [src.Ref] = v3
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 30),
            PaddingBottom = UDim.new(0, 30)
        }),
        Title = src.createElement("TextLabel", {
            LayoutOrder = 1,
            Font = "GothamBold",
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = v13.name,
            TextColor3 = Color3.fromRGB(227, 212, 191),
            TextSize = v12 * 40,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    }
    local v26 = #t10
    local v27 = v14 and src.createFragment({
        Subtitle = src.createElement("TextLabel", {
            LayoutOrder = 2,
            Font = "GothamBold",
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = v13.lore.subtitle,
            TextColor3 = Color3.fromRGB(222, 204, 176),
            TextSize = v12 * 15,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })

    if v27 then
        t10[v26 + 1] = v27
    end

    local _ = #t10

    t10.StoryTitle = src.createElement("TextLabel", {
        LayoutOrder = 2,
        Font = "GothamBold",
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Text = v13.lore.storyTitle,
        TextColor3 = Color3.fromRGB(205, 164, 103),
        TextSize = v12 * 23,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    })
    t10.Scroll = src.createElement(Empty, {
        LayoutOrder = 3,
        AutomaticSize = Enum.AutomaticSize.XY
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 10),
            PaddingBottom = UDim.new(0, -20)
        }),
        ScrollText = src.createElement("TextLabel", {
            LayoutOrder = 1,
            Text = "SCROLL TO BEGIN",
            Font = "GothamBold",
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            TextColor3 = Color3.fromRGB(224, 212, 196),
            TextSize = v12 * 12.5,
            TextTransparency = v6 * 2,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        }),
        ScrollArrow = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromOffset(35, 35),
            Image = BedwarsImageId.ARROW_DOWN_1,
            ImageColor3 = Color3.fromRGB(224, 212, 196),
            ImageTransparency = v6 * 2,
            ScaleType = Enum.ScaleType.Fit
        })
    })
    t8.Header = src.createElement(Empty, t9, t10)
    t8.Body = src.createElement("TextLabel", {
        LayoutOrder = 3,
        [src.Ref] = v4,
        Size = UDim2.new(0.75, 0, 1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextColor3 = Color3.fromRGB(245, 229, 206),
        Font = "Gotham",
        TextSize = v12 * 25,
        RichText = true,
        TextWrapped = true,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Text = v13.lore.story,
        LineHeight = 1.1
    })

    local v28 = v13.lore.author ~= nil and src.createFragment({
        Credits = src.createElement("TextLabel", {
            LayoutOrder = 4,
            Font = "Gotham",
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = "by " .. v13.lore.author,
            TextColor3 = Color3.fromRGB(222, 204, 176),
            TextSize = v12 * 15,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })

    if v28 then
        t8[v25 + 1] = v28
    end

    t8[#t8 + 1] = src.createElement("Frame", {
        BackgroundTransparency = 0.25,
        LayoutOrder = 4,
        Size = UDim2.new(0.6, 0, 0, 5),
        BackgroundColor3 = Color3.fromRGB(205, 164, 103)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    })
    t2.Reader = src.createElement(AutoCanvasScrollingFrame, t7, t8)

    return src.createFragment({
        LoreReader = src.createElement("Frame", t1, t2)
    })
end

return {
    LoreReader = src2.new(src)(v1)
}
