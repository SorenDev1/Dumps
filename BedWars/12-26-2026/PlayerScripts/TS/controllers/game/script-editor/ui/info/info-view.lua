-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RoadmapCard = RuntimeLib.import(script, script.Parent, "roadmap-card").RoadmapCard
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), Empty (copy), Maid (copy), src (copy), RoadmapCard (copy), images (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local v2, v3 = useState(1164)
    local v4 = useValue(src.createRef())

    useEffect(function() -- line: 21
        -- upvalues: v3 (copy), v4 (copy), Maid (copy)
        local v5 = Maid.new()
        local v6 = v4.value:getValue()

        if v6 then
            local function v7() -- line: 25
                -- upvalues: v6 (copy), v3 (copy)
                return v3(v6.AbsoluteSize.X)
            end

            v5:GiveTask(v6:GetPropertyChangedSignal("AbsoluteSize"):Connect(v7))
            v3(v6.AbsoluteSize.X)
        end

        return function() -- line: 31
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end
    end, {})

    local v9 = math.clamp((v2 - 64) / 1100, 0.55, 1.1)
    local v10 = v9 * p1.fontSizeScale
    local v12 = math.round(math.min(v9, 1) * 32)
    local v14 = math.round(math.min(v9, 1) * 24)
    local v16 = if math.min(v2 - v12 * 2, 1100) >= 978 * v10 then UDim2.new(0.4611451942740286, 0, 0, (math.round(125 * v10))) else UDim2.new(1, 0, 0, (math.round(125 * v10)))

    return src.createElement("ImageButton", {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
        [src.Ref] = v4.value
    }, {
        ContentScroll = src.createElement("ScrollingFrame", {
            ScrollBarImageTransparency = 0.35,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.fromOffset(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = math.round(6 * v10)
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, v12),
                PaddingRight = UDim.new(0, v12),
                PaddingTop = UDim.new(0, v14),
                PaddingBottom = UDim.new(0, v14)
            }),
            ContentPanel = src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Position = UDim2.fromScale(0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0)
            }, {
                src.createElement("UISizeConstraint", {
                    MaxSize = Vector2.new(1100, 10000)
                }),
                src.createElement("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, (math.round(17 * v10)))
                }),
                src.createElement("TextLabel", {
                    Text = "🍊 BedWars Scripting",
                    LineHeight = 1.05,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    TextWrapped = true,
                    Size = UDim2.new(1, 0, 0, (math.round(50 * v10))),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextSize = 50 * v10,
                    FontFace = Font.new("Arial", Enum.FontWeight.Light),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top
                }),
                src.createElement("TextLabel", {
                    Text = "Write scripts to create anything you want within BedWars. Scripts are written in Lua, the same language used to write Roblox scripts. Scripts will run automatically when the map loads.",
                    LineHeight = 1.05,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1.05,
                    TextWrapped = true,
                    Size = UDim2.new(1, 0, 0, (math.round(60 * v10))),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextSize = 30 * v10,
                    FontFace = Font.new("Arial", Enum.FontWeight.Light),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top
                }),
                src.createElement(Empty, {
                    LayoutOrder = 2
                }),
                src.createElement(Empty, {
                    LayoutOrder = 2.05
                }),
                src.createElement("TextLabel", {
                    Text = "📝️ Docs",
                    LineHeight = 1.05,
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    Size = UDim2.new(1, 0, 0, (math.round(50 * v10))),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextSize = 45 * v10,
                    FontFace = Font.new("Arial", Enum.FontWeight.Light),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top
                }),
                src.createElement("TextLabel", {
                    LineHeight = 1.05,
                    BackgroundTransparency = 1,
                    LayoutOrder = 3.05,
                    RichText = true,
                    TextWrapped = true,
                    Text = "Learn what you can build at " .. ColorUtil.richTextColorWrap(ColorUtil.hexColor(16738428), "docs.easy.gg/scripting"),
                    Size = UDim2.new(1, 0, 0, (math.round(33 * v10))),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextSize = 30 * v10,
                    FontFace = Font.new("Arial", Enum.FontWeight.Light),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top
                }),
                src.createElement(Empty, {
                    LayoutOrder = 4
                }),
                src.createElement(Empty, {
                    LayoutOrder = 4.05
                }),
                src.createElement("TextLabel", {
                    Text = "🗺️ Roadmap",
                    LineHeight = 1.05,
                    BackgroundTransparency = 1,
                    LayoutOrder = 5,
                    Size = UDim2.new(1, 0, 0, (math.round(50 * v10))),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextSize = 45 * v10,
                    FontFace = Font.new("Arial", Enum.FontWeight.Light),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top
                }),
                RoadmapFrame = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 5.05,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y
                }, {
                    src.createElement("UIListLayout", {
                        Wraps = true,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
                        Padding = UDim.new(0, 5)
                    }),
                    src.createElement(RoadmapCard, {
                        title = "VSCode Plugin",
                        description = "Write code with auto-complete. Scripts will sync to your BedWars editor.",
                        LayoutOrder = 1,
                        image = images.ui.script_editor.script_editor_vscode_plugin_image,
                        fontSizeScale = v10,
                        Size = v16
                    }),
                    src.createElement(RoadmapCard, {
                        title = "API Expansion",
                        description = "We are constantly adding more services to use.",
                        LayoutOrder = 2,
                        image = images.ui.script_editor.script_editor_api_expansion_image,
                        fontSizeScale = v10,
                        Size = v16
                    }),
                    src.createElement(RoadmapCard, {
                        title = "Game Browser",
                        description = "A way for players to join running matches of hosted maps.",
                        LayoutOrder = 3,
                        image = images.ui.script_editor.script_editor_game_browser_image,
                        fontSizeScale = v10,
                        Size = v16
                    }),
                    src.createElement(RoadmapCard, {
                        title = "Lua Syntax Highlight",
                        description = "Support Lua syntax highlighting for in-game code editor.",
                        LayoutOrder = 4,
                        released = true,
                        image = images.ui.script_editor.script_editor_lua_syntax_image,
                        fontSizeScale = v10,
                        Size = v16
                    }),
                    src.createElement(RoadmapCard, {
                        title = "Creative Tools",
                        description = "Access to fly, better world edit, and block protection.",
                        LayoutOrder = 5,
                        image = images.ui.script_editor.script_editor_creative_tools_image,
                        fontSizeScale = v10,
                        Size = v16
                    })
                })
            })
        })
    })
end

return {
    InfoView = src2.new(src)(v1)
}
