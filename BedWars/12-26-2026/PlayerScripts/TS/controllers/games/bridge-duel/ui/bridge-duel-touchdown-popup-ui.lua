-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex

local function v1(p1) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), TeamColorHex (copy)
    local lightBlue, orange = TeamColorHex.lightBlue, TeamColorHex.orange
    local v2 = p1.scores[1]
    local v3 = p1.scores[2]

    if p1.scoringTeam.id == "1" then
        v2 -= 1
    else
        v3 -= 1
    end

    return src.createFragment({
        BridgeDuelTouchdownPopupGui = src.createElement("ScreenGui", {
            DisplayOrder = 20,
            IgnoreGuiInset = true,
            ResetOnSpawn = false
        }, {
            BridgeDuelTouchdownPopup = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                AutomaticSize = Enum.AutomaticSize.X,
                Position = UDim2.new(0.5, 0, 0.35, 0)
            }, {
                TouchdownPlayerText = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    RichText = true,
                    Font = "LuckiestGuy",
                    TextStrokeTransparency = 1,
                    TextTransparency = 1,
                    Text = "<font color=\"" .. ColorUtil.richTextColor(p1.teamColor) .. "\">" .. p1.scoringPlayer.Name .. "</font> scored a touchdown",
                    Size = UDim2.fromScale(1, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    TextColor3 = Color3.fromRGB(245, 245, 220),
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                })
            }),
            BridgeDuelTouchdownScoresPopup = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                AutomaticSize = Enum.AutomaticSize.X,
                Position = UDim2.new(0.5, 0, 0.45, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 0.125)
                }),
                TouchdownScoresTextOne = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    RichText = true,
                    Font = "LuckiestGuy",
                    TextStrokeTransparency = 1,
                    TextTransparency = 1,
                    LayoutOrder = 1,
                    Text = "<font color=\"" .. ColorUtil.richTextColor(ColorUtil.hexColor(lightBlue)) .. "\">" .. tostring(v2) .. "</font>",
                    Size = UDim2.fromScale(0.05, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    TextColor3 = Color3.fromRGB(245, 245, 220),
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }),
                TouchdownScoresTextDash = src.createElement("TextLabel", {
                    Text = "-",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    RichText = true,
                    Font = "LuckiestGuy",
                    TextStrokeTransparency = 1,
                    TextTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0.05, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    TextColor3 = Color3.fromRGB(245, 245, 220),
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }),
                TouchdownScoresTextTwo = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    RichText = true,
                    Font = "LuckiestGuy",
                    TextStrokeTransparency = 1,
                    TextTransparency = 1,
                    LayoutOrder = 3,
                    Text = "<font color=\"" .. ColorUtil.richTextColor(ColorUtil.hexColor(orange)) .. "\">" .. tostring(v3) .. "</font>",
                    Size = UDim2.fromScale(0.05, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    TextColor3 = Color3.fromRGB(245, 245, 220),
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                })
            })
        })
    })
end

local v4 = src2.new(src)(v1)

return {
    BridgeDuelTouchdownPopupGui = src3.connect(function(_, p3) -- line: 116
        local t6 = {}

        for v5, v6 in p3 do
            t6[v5] = v6
        end

        return t6
    end)(v4)
}
