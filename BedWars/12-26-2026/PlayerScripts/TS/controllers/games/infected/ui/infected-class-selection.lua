-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, DeviceUtil, Empty = out.ColorUtil, out.DarkBackground, out.DeviceUtil, out.Empty
local ScaleComponent, SlideIn, WidgetComponent = out.ScaleComponent, out.SlideIn, out.WidgetComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local InfectedVariantMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-variant-meta").InfectedVariantMeta
local InfectedClassSelectButton = RuntimeLib.import(script, script.Parent, "infected-class-select-button").InfectedClassSelectButton

local function v2(p1, p2) -- line: 19
    -- upvalues: Flamework (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), ScaleComponent (copy), SlideIn (copy), WidgetComponent (copy), v1 (copy), src (copy), Workspace (copy), InfectedVariantMeta (copy), InfectedClassSelectButton (copy)
    local _ = p2.useState
    local t1 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.4,
            AppId = p1.AppId
        })
    }
    local v3 = #t2
    local t3 = {}
    local _ = #t3
    local t4 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(1102, 805),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t5 = {}
    local v4 = #t5
    local t6 = {
        MaximumSize = Vector2.new(1102, 805)
    }
    local ViewportSize = Workspace.CurrentCamera.ViewportSize
    local v5 = Vector2.new(1, 0)
    local v6 = Vector2.new(20, 20)

    t6.ScreenPadding = ViewportSize * v5 / 2 + v6
    t5[v4 + 1] = src.createElement(ScaleComponent, t6)

    local t7 = {
        ClipsDescendents = false,
        Title = "Class Selection",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 59
            -- upvalues: p1 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end,
        ContentUIPadding = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 5)
        })
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.01, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        Title = src.createElement("TextLabel", {
            Text = "Select a Variant",
            TextScaled = true,
            TextYAlignment = "Center",
            TextStrokeTransparency = 1,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.8, 0.1),
            FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        })
    }
    local _ = #t8
    local v7 = v1.entries(InfectedVariantMeta)

    local function v8(p3, p4) -- line: 91
        -- upvalues: src (copy), InfectedClassSelectButton (copy)
        local v9 = p3[1]
        local v10 = p3[2]

        return src.createElement(InfectedClassSelectButton, {
            VariantType = v9,
            Metadata = v10,
            LayoutOrder = p4
        })
    end

    local v12 = table.create(#v7)

    for v13, v14 in v7 do
        local v15 = v13 - 1
        local v16 = v14[1]
        local v17 = v14[2]

        v12[v13] = src.createElement(InfectedClassSelectButton, {
            VariantType = v16,
            Metadata = v17,
            LayoutOrder = v15
        })
    end

    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.8)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }
    local v18 = #t10

    for v19, v20 in v12 do
        t10[v18 + v19] = v20
    end

    t8.SelectionButons = src.createElement(Empty, t9, t10)
    t5[v4 + 2] = src.createElement(WidgetComponent, t7, t8)
    t3[p1.AppId] = src.createElement("Frame", t4, t5)
    t2[v3 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createFragment({
        InfectedClassSelectionGUI = src.createElement("ScreenGui", t1, t2)
    })
end

local v21 = src2.new(src)(v2)

return {
    InfectedClassSelection = src3.connect(function(_, p6) -- line: 132
        local t11 = {}

        for v22, v23 in p6 do
            t11[v22] = v23
        end

        return t11
    end)(v21)
}
