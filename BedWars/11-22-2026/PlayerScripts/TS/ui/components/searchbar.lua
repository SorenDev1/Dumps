-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Padding = out.ColorUtil, out.DeviceUtil, out.Padding
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Padding (copy), v1 (copy), src (copy), BedwarsImageId (copy), Theme (copy)
    local _, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local t1 = {}

    for v3, v4 in p1 do
        t1[v3] = v4
    end

    local MaxCharLength = t1.MaxCharLength
    local v5 = MaxCharLength

    if MaxCharLength == nil then
        v5 = 50
    end

    local v6 = useValue(src.createRef())
    local v7 = p1.TextBoxRef or v6.value

    local function v8(p3) -- line: 27
        -- upvalues: p1 (copy), v5 (ref)
        if #p3.Text > v5 then
            p3.Text = string.sub(p3.Text, 0, 50)

            return nil
        end

        local OnTextChange = p1.OnTextChange

        if OnTextChange ~= nil then
            OnTextChange(p3.Text)
        end
    end

    useEffect(function() -- line: 38
        -- upvalues: p1 (copy), v7 (copy)
        local v9 = v7

        if v7 ~= nil then
            v9 = v7:getValue()
        end

        local v10 = v9 and p1.InputText

        if v10 ~= "" and v10 then
            v9.Text = p1.InputText
        end
    end, { p1.InputText })

    local t2 = {}

    for v11, v12 in p1 do
        t2[v11] = v12
    end

    t2.MaxCharLength = nil
    t2.InputText = nil
    t2.OnTextChange = nil
    t2.OnFocusLost = nil
    t2.PlaceHolderText = nil
    t2.DisplaySearchButton = nil
    t2.HideSearchIcon = nil
    t2.CustomSearchIcon = nil
    t2.MaxTextSize = nil
    t2.DisableEditing = nil
    t2.BarColor = nil
    t2.BarTransparency = nil
    t2.CornerRadius = nil
    t2.TextBoxRef = nil
    t2[src.Children] = nil

    local v13 = if p1[src.Children] then v1.values(p1[src.Children]) else nil
    local t3 = {
        Size = UDim2.new(1, 0, 1, -26)
    }
    local BarTransparency

    if p1.DisableEditing then
        BarTransparency = 0.45
    else
        BarTransparency = p1.BarTransparency

        if BarTransparency == nil then
            BarTransparency = 0
        end
    end

    t3.BackgroundTransparency = BarTransparency
    t3.BorderSizePixel = 0
    t3.BackgroundColor3 = p1.BarColor or Theme.backgroundTertiary
    t3.LayoutOrder = 1

    for v14, v15 in t2 do
        t3[v14] = v15
    end

    if v13 ~= nil then
        local function v16(p4) -- line: 93
            return string.lower(p4.component) == "uipadding"
        end

        local v17

        for v18, v19 in v13 do
            local _ = v18 - 1

            if v16(v19) == true then
                v17 = v19
                break
            end

            v17 = nil
        end

        v13 = v17
    end

    local v20 = not v13

    v20 = v20 and src.createElement(Padding, {
        Padding = {
            Vertical = 5,
            Horizontal = 8,
            Left = p1.HideSearchIcon and 10 or 0
        }
    })

    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = p1.CornerRadius or UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        })
    }
    local v21 = #t7

    if v20 then
        t7[v21 + 1] = v20
    end

    local v22 = #t7
    local v23 = not p1.HideSearchIcon

    v23 = v23 and src.createElement("ImageLabel", {
        ScaleType = "Fit",
        SizeConstraint = "RelativeYY",
        ImageTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.8 or 0.6),
        Image = BedwarsImageId.SEARCH_SOLID
    })

    if v23 then
        t7[v22 + 1] = v23
    end

    local v24 = #t7
    local t9 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(0.99 - ((p1.DisplaySearchButton and 0.05 or 0) + (p1.HideSearchIcon and 0 or 0.05)), -((p1.DisplaySearchButton and 6 or 0) + (p1.HideSearchIcon and 0 or 6)), 1, 0)
    }
    local t10 = {}
    local v25 = #t10
    local t11 = {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromScale(1, 0.7),
        Text = "",
        PlaceholderText = p1.PlaceHolderText,
        BackgroundTransparency = 1,
        BackgroundColor3 = ColorUtil.WHITE,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        PlaceholderColor3 = if p1.DisableEditing then Color3.fromRGB(89, 92, 117) else Color3.fromRGB(107, 110, 136),
        TextTransparency = p1.DisableEditing and 0.4 or 0,
        TextScaled = true,
        Font = Enum.Font.Roboto,
        ClearTextOnFocus = false,
        [src.Ref] = v7,
        AutoLocalize = false,
        [src.Change.Text] = v8,
        [src.Event.FocusLost] = function(p5, p6, p7) -- line: 173
            -- upvalues: p1 (copy)
            local OnFocusLost = p1.OnFocusLost

            if OnFocusLost ~= nil then
                OnFocusLost(p5.Text, p6, p7)
            end
        end,
        TextEditable = not p1.DisableEditing,
        Selectable = not p1.DisableEditing
    }
    local t12 = {}
    local v26 = #t12
    local t13 = {
        MaxTextSize = p1.MaxTextSize
    }

    t12[v26 + 1] = src.createElement("UITextSizeConstraint", t13)
    t10[v25 + 1] = src.createElement("TextBox", t11, t12)
    t7.SearchInput = src.createElement("Frame", t9, t10)

    local DisplaySearchButton = p1.DisplaySearchButton

    if DisplaySearchButton then
        local t14 = {
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = "RelativeYY",
            BackgroundColor3 = Color3.fromRGB(72, 168, 120),
            BorderSizePixel = 1,
            LayoutOrder = 3,
            [src.Event.Activated] = function() -- line: 201
                -- upvalues: p1 (copy), v7 (copy)
                local v27 = v7

                if v7 ~= nil then
                    v27 = v7:getValue()

                    if v27 ~= nil then
                        v27 = v27.Text
                    end
                end

                if v27 ~= nil then
                    local OnFocusLost = p1.OnFocusLost

                    if OnFocusLost ~= nil then
                        OnFocusLost(v27, true)
                    end
                end
            end
        }
        local t15 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        }
        local _ = #t15
        local t16 = {
            ScaleType = "Fit",
            SizeConstraint = "RelativeYY",
            Size = UDim2.fromScale(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }
        local CustomSearchIcon = p1.CustomSearchIcon

        t16.Image = if CustomSearchIcon == nil then BedwarsImageId.SEARCH_SOLID else CustomSearchIcon
        t16.ImageColor3 = Color3.fromRGB(95, 224, 159)
        t16.BackgroundTransparency = 1
        t15.SearchIcon = src.createElement("ImageLabel", t16)
        DisplaySearchButton = src.createFragment({
            SearchButton = src.createElement("ImageButton", t14, t15)
        })
    end

    if DisplaySearchButton then
        t7[v24 + 1] = DisplaySearchButton
    end

    local v28 = #t7
    local v29 = p1[src.Children]

    if v29 then
        for v30, v31 in v29 do
            if type(v30) == "number" then
                t7[v28 + v30] = v31
            else
                t7[v30] = v31
            end
        end
    end

    return src.createFragment({
        Searchbar = src.createElement("Frame", t3, t7)
    })
end

return {
    Searchbar = src2.new(src)(v2)
}
