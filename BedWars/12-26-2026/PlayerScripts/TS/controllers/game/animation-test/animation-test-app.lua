-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DarkBackground, Empty, SlideIn = out.AnimationUtil, out.DarkBackground, out.Empty, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 14
    -- upvalues: AnimationUtil (copy), DarkBackground (copy), Empty (copy), SlideIn (copy), src (copy), Players (copy), AutoCompleteSearchbar (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState({})
    local v4, v5 = useState("")
    local v6 = src.createRef()
    local v7 = ""

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v3 (copy), v4 (copy)
        if v4 == "" then
            v3(p1.AnimationMap)
        end
    end, {})

    local function v8(p3, _) -- line: 26
        -- upvalues: p1 (copy)
        local t1 = {}

        if p3 == "" then
            return t1
        end

        local AnimationMap = p1.AnimationMap
        local t2 = {}
        local n1 = 0

        for v9, v10 in AnimationMap do
            local _ = v9 - 1
            local v11 = string.lower(v10.Key)
            local v12 = string.lower(p3)
            local v13 = string.find(v11, v12)
            local v14 = if v13 ~= 0 and v13 == v13 and v13 then true else nil

            if v14 == true then
                n1 += 1
                t2[n1] = v10
            end
        end

        return t2
    end

    local function v15(p5) -- line: 53
        -- upvalues: v7 (ref)
        v7 = p5.Text
    end

    local t3 = {
        DisplayOrder = 20,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }
    local t4 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 1,
            AppId = p1.AppId,
            BackgroundColor = Theme.backgroundSecondary
        })
    }
    local v16 = #t4
    local t5 = {}
    local _ = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 0.8),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 1),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v17 = #t7
    local t8 = {
        LayoutOrder = 10,
        Size = UDim2.fromScale(0.3, 0.05)
    }
    local AnimationMap = p1.AnimationMap

    local function v18(p6, p7) -- line: 91
        table.insert(p6, {
            key = p7.Key
        })

        return p6
    end

    local t10 = {}

    for i = 1, #AnimationMap do
        local v19 = AnimationMap[i]
        local _ = i - 1

        table.insert(t10, {
            key = v19.Key
        })
    end

    t8.Items = t10
    t8.InputText = ""

    t8.OnTextChange = function(p8, p9) -- line: 108
        -- upvalues: v3 (copy), v5 (copy), v8 (copy)
        v5(p8)
        v3((v8(p8, p9)))
    end

    t8.PlaceHolderText = "Search Animations"
    t7[v17 + 1] = src.createElement(AutoCompleteSearchbar, t8)
    t7[v17 + 2] = src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        LayoutOrder = 20,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.05),
        BackgroundColor3 = Theme.backgroundPrimary
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("TextBox", {
            [src.Ref] = v6,
            RichText = true,
            ClearTextOnFocus = false,
            TextEditable = true,
            Text = v7,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 1),
            TextSize = 12,
            BackgroundTransparency = 0.5,
            BackgroundColor3 = Color3.fromRGB(83, 83, 83),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            ClipsDescendants = true,
            [src.Change.Text] = v15,
            LayoutOrder = 1
        }),
        src.createElement("TextButton", {
            Text = "Play",
            BackgroundTransparency = 0,
            BackgroundColor3 = Theme.backgroundPrimary,
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(0.19, 1),
            TextSize = 16,
            LayoutOrder = 2,
            BorderSizePixel = 0,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            [src.Event.MouseButton1Click] = function() -- line: 156
                -- upvalues: v7 (ref), AnimationUtil (copy), Players (copy)
                AnimationUtil:playAnimation(Players.LocalPlayer, v7)
            end
        })
    })

    local function v20(p10, p11) -- line: 164
        -- upvalues: AnimationUtil (copy), src (copy), Players (copy), Theme (copy)
        return src.createElement("TextButton", {
            Text = p10.Key,
            BackgroundTransparency = 0,
            BackgroundColor3 = Theme.backgroundPrimary,
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(1, 0.05),
            TextSize = 18,
            LayoutOrder = p11,
            BorderSizePixel = 0,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            [src.Event.MouseButton1Click] = function() -- line: 176
                -- upvalues: p10 (copy), AnimationUtil (copy), Players (copy)
                AnimationUtil:playAnimation(Players.LocalPlayer, p10.AssetId, {
                    looped = false
                })
            end
        })
    end

    local v22 = table.create(#v2)

    for v23, v24 in v2 do
        v22[v23] = v20(v24, v23 - 1, v2)
    end

    local t13 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageTransparency = 0.3,
        LayoutOrder = 30,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.XY,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 1),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v25 = #t14

    for v26, v27 in v22 do
        t14[v25 + v26] = v27
    end

    t7[v17 + 3] = src.createElement("ScrollingFrame", t13, t14)
    t5.Container = src.createElement(Empty, t6, t7)
    t4[v16 + 1] = src.createElement(SlideIn, {}, t5)

    return src.createFragment({
        AnimationTestScreenGUI = src.createElement("ScreenGui", t3, t4)
    })
end

local v28 = src2.new(src)(v1)

return {
    AnimationTestApp = src3.connect(function(_, p13) -- line: 224
        local t15 = {}

        for v29, v30 in p13 do
            t15[v29] = v30
        end

        return t15
    end)(v28)
}
