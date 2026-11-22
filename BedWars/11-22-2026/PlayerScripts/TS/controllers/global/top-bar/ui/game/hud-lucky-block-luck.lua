-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent, "top-bar-theme").TopBarTheme

local function v1(p1, p2) -- line: 14
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), Workspace (copy), images (copy), TopBarCard (copy), TopBarTheme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(1)

    useEffect(function() -- line: 18
        -- upvalues: v3 (copy), Workspace (copy)
        local connection = Workspace:GetAttributeChangedSignal("LuckyBlockLuck"):Connect(function() -- line: 19
            -- upvalues: v3 (copy), Workspace (copy)
            local LuckyBlockLuck = Workspace:GetAttribute("LuckyBlockLuck")

            if LuckyBlockLuck ~= nil then
                v3((math.round(LuckyBlockLuck)))
            end
        end)

        return function() -- line: 25
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    return src.createElement(TopBarCard, {
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = images.ui.hud.hud_lucky_block_icon,
            Size = UDim2.new(0, 16, 0, 16),
            ImageColor3 = Color3.fromRGB(54, 158, 15)
        }, {
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Current Luck",
                    TextSize = 14,
                    Font = Enum.Font.SourceSansBold,
                    TextColor3 = Color3.fromRGB(54, 158, 15),
                    Limits = Vector2.new(300, 60)
                })
            })
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextSize = 16,
            Text = tostring(v2),
            AutomaticSize = Enum.AutomaticSize.X,
            FontFace = TopBarTheme.fontFace,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE
        })
    })
end

local v4 = src2.new(src)(v1)

return {
    HudLuckyBlockLuckHud = src3.connect(function(_, p4) -- line: 62
        local t1 = {}

        for v5, v6 in p4 do
            t1[v5] = v6
        end

        return t1
    end)(v4)
}
