-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, CornerFiller, ImageId = out.ButtonComponent, out.ColorUtil, out.CornerFiller, out.ImageId
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), CornerFiller (copy), ImageId (copy), src (copy), Theme (copy)
    local _ = p2.useState
    local Size = p1.Size

    if Size == nil then
        Size = UDim2.new(1, 0, 0, 46)
    end

    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 1,
        Size = Size,
        BackgroundColor3 = Theme.backgroundTertiary,
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        })
    }
    local v2 = #t2
    local v3 = p1.CornerFill and src.createElement(CornerFiller, {
        BottomLeft = true,
        BottomRight = true
    })

    if v3 then
        t2[v2 + 1] = v3
    end

    local v4 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t4 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 10),
            PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 12)
        }),
        src.createElement("ImageLabel", {
            ScaleType = "Fit",
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.75, 0.75),
            Image = p1.ImageId,
            ImageColor3 = Theme.textPrimary
        })
    }
    local v5 = #t4
    local t5 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        }),
        src.createElement("TextLabel", {
            RichText = true,
            TextSize = 15,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = p1.Text,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Enum.Font.Roboto
        })
    }
    local v6 = #t6
    local v7 = p1.MiddleElementEmbed and src.createElement("Frame", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5)
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(18, 12.5)
        }, {
            src.createElement("ImageLabel", {
                Rotation = 47,
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(18, 12.5),
                Image = ImageId.WIFI_SOLID,
                ImageColor3 = ColorUtil.hexColor(16752398)
            })
        }),
        src.createElement("TextLabel", {
            RichText = true,
            TextSize = 15,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = p1.MiddleElementEmbed.rightText,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Enum.Font.Roboto
        })
    })

    if v7 then
        t6[v6 + 1] = v7
    end

    t4[v5 + 1] = src.createElement("Frame", t5, t6)
    t2[v4 + 1] = src.createElement("Frame", t3, t4)

    local v8 = p1[src.Children]

    if v8 then
        for v9, v10 in v8 do
            if type(v9) == "number" then
                t2[v4 + 1 + v9] = v10
            else
                t2[v9] = v10
            end
        end
    end

    local v11 = #t2
    local Button = p1.Button and not p1.ButtonHidden and src.createElement(ButtonComponent, {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0.25, -10, 0.5, 0),
        Text = p1.Button.text,
        OnClick = p1.Button.onClick
    })

    if Button then
        t2[v11 + 1] = Button
    end

    return src.createElement("Frame", t1, t2)
end

return {
    SocialConnectionsConnectInfoCard = src2.new(src)(v1)
}
