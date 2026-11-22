-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil = out.Button, out.ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1) -- line: 10
    -- upvalues: Button (copy), ColorUtil (copy), src (copy), BedwarsKitMeta (copy), Theme (copy)
    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = p1.Size
    }, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 8)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.6, 1)
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Size = UDim2.fromScale(1, 0.8),
                Text = BedwarsKitMeta[p1.SelectedKit].name .. " Armor Trim",
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.SourceSansBold,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            })
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.4, 1)
        }, {
            ViewAllArmorTrimsButton = src.createElement(Button, {
                LayoutOrder = 2,
                Text = p1.ViewAll and "<b>Return to Selection</b>" or "<b>View All Armor Trims</b>",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(0.95, 0.5),
                Size = UDim2.fromScale(0.6, 0.8),
                BackgroundColor3 = Theme.backgroundPrimary,
                OnClick = function() -- OnClick | line: 51
                    -- upvalues: p1 (copy)
                    p1.OnViewAll()
                end
            })
        })
    })
end

return {
    ArmorTrimToolbar = src2.new(src)(v1)
}
