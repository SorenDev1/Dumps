-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, TextInputComponent = out.Empty, out.TextInputComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 12
    -- upvalues: Empty (copy), TextInputComponent (copy), src (copy), v1 (copy), Theme (copy)
    local useState, _ = p2.useState, p2.useValue
    local v3, v4 = useState("")

    local function v5(p3) -- line: 16
        -- upvalues: v1 (copy)
        local v6 = not v1.startsWith(p3, "rbxassetid://") and tonumber(p3)

        if v6 ~= 0 and v6 == v6 and v6 then
            return "rbxassetid://" .. p3
        end

        return p3
    end

    local StartingValue = p1.StartingValue

    if StartingValue == nil then
        StartingValue = string.lower(v3)
    end

    local v7 = not v1.startsWith(StartingValue, "rbxassetid://") and tonumber(StartingValue)

    if v7 ~= 0 and v7 == v7 and v7 then
        StartingValue = "rbxassetid://" .. StartingValue
    end

    local t1 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0)
    }
    local ContainerProps = p1.ContainerProps

    if ContainerProps then
        for v8, v9 in ContainerProps do
            t1[v8] = v9
        end
    end

    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        })
    }
    local v10 = #t2
    local t3 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.new(0.5, 0, 0, 60),
        AnchorPoint = Vector2.new(0, 1),
        Image = StartingValue,
        ScaleType = Enum.ScaleType.Crop,
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    }
    local v11 = #t4
    local v12 = StartingValue == "" and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        Text = "NO IMAGE",
        TextTransparency = 0.1,
        TextSize = 12,
        Size = UDim2.new(1, 0, 0, 12),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = Color3.new(1, 1, 1),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    })

    if v12 then
        t4[v11 + 1] = v12
    end

    t2[v10 + 1] = src.createElement("ImageLabel", t3, t4)

    local t5 = {
        LayoutOrder = 2,
        Size = UDim2.new(0.5, 0, 0, 46)
    }
    local t6 = {}
    local v13 = #t6
    local t7 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 12)
    }
    local InputBoxLabel = p1.InputBoxLabel

    t7.Text = if InputBoxLabel == nil then "Image Asset Id" else InputBoxLabel
    t7.TextXAlignment = Enum.TextXAlignment.Left
    t7.TextColor3 = Color3.new(1, 1, 1)
    t7.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t7.TextTransparency = 0.1
    t7.TextSize = 12
    t6[v13 + 1] = src.createElement("TextLabel", t7)

    local t8 = {}
    local t9 = {
        Position = UDim2.fromOffset(0, 18),
        Size = UDim2.new(1, 0, 0, 28)
    }
    local StartingValue2 = p1.StartingValue

    t9.Text = if StartingValue2 == nil then "" else StartingValue2
    t9.PlaceholderText = "rbxassetid://12345"
    t9.ClearTextOnFocus = false
    t9.TextXAlignment = Enum.TextXAlignment.Left
    t8.TextBox = t9

    t8.OnFocusLost = function(p4) -- line: 120
        -- upvalues: p1 (copy), v4 (copy)
        p1.OnInput(p4)
        v4(p4)
    end

    t8.MaxCharacters = 30
    t6[v13 + 2] = src.createElement(TextInputComponent, t8, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    })
    t2[v10 + 2] = src.createElement(Empty, t5, t6)

    return src.createFragment({
        ImageInputContainer = src.createElement(Empty, t1, t2)
    })
end

return {
    ImageInput = src2.new(src)(v2)
}
