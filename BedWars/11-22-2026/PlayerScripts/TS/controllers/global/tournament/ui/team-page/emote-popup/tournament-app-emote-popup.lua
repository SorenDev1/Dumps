-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, GameTheme = out.ColorUtil, out.GameTheme
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TournamentAppEmoteGrid = RuntimeLib.import(script, script.Parent, "tournament-app-emote-grid").TournamentAppEmoteGrid

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), GameTheme (copy), src (copy), TournamentAppEmoteGrid (copy)
    local _, _ = p2.useState, p2.useEffect

    return src.createFragment({
        EmotePopup = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.55),
            Size = UDim2.fromScale(0.9, 1),
            BackgroundColor3 = Color3.fromHex("#6467A7")
        }, {
            EmotePopupHeader = src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 4,
                Size = UDim2.fromScale(1, 0.1),
                BackgroundColor3 = Color3.fromHex("#403E74")
            }, {
                EmotePopupTitle = src.createElement("TextLabel", {
                    Text = "<b>Select a Team Icon</b>",
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    ZIndex = 4,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0.03, 0.5),
                    Size = UDim2.fromScale(0.9, 0.7),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                src.createElement("TextButton", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -15, 0.5, 0),
                    Size = UDim2.fromOffset(28, 28),
                    BackgroundColor3 = GameTheme.backgroundPrimary,
                    Text = "",
                    [src.Event.Activated] = function() -- line: 47
                        -- upvalues: p1 (copy)
                        return p1.onClose()
                    end,
                    ZIndex = 4
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    }),
                    src.createElement("TextLabel", {
                        Text = "<b>X</b>",
                        Font = "Arial",
                        TextScaled = true,
                        RichText = true,
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        ZIndex = 4,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromScale(0.7, 0.7),
                        TextColor3 = ColorUtil.WHITE
                    })
                })
            }),
            EmotePopupContent = src.createElement("Frame", {
                BackgroundTransparency = 1,
                ZIndex = 4,
                Size = UDim2.fromScale(1, 0.9),
                Position = UDim2.fromScale(0, 0.1)
            }, {
                src.createElement(TournamentAppEmoteGrid, {
                    onClose = function() -- onClose | line: 77
                        -- upvalues: p1 (copy)
                        return p1.onClose()
                    end,
                    onSetIcon = p1.onSetIcon
                })
            })
        })
    })
end

return {
    TournamentAppEmotePopup = src2.new(src)(v1)
}
