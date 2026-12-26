-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local AfkPlaceCurrentTimer = RuntimeLib.import(script, script.Parent, "afk-place-current-timer").AfkPlaceCurrentTimer
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), AfkPlaceUtils (copy), AfkPlaceCurrentTimer (copy), images (copy)
    local _, _ = p2.useState, p2.useEffect

    return src.createFragment({
        Header = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            LayoutOrder = 1,
            Size = p1.Size or UDim2.fromScale(1, 0.25),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UIGradient", {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(58, 54, 112)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(23, 23, 32))
                })
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 20)
            }),
            TitlesWrapper = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.125, 0),
                    PaddingBottom = UDim.new(0.125, 0),
                    PaddingLeft = UDim.new(0.05, 0),
                    PaddingRight = UDim.new(0.05, 0)
                }),
                src.createElement("UIListLayout", {
                    VerticalAlignment = "Center",
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0.05, 0)
                }),
                src.createElement("TextLabel", {
                    Text = "AFK AREA",
                    TextScaled = true,
                    TextStrokeTransparency = 1,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.4, 0.45),
                    FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Heavy),
                    Font = AfkPlaceUtils.Theme.font,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Bottom,
                    TextColor3 = ColorUtil.WHITE
                }),
                src.createElement(AfkPlaceCurrentTimer, {
                    AppId = "AfkPlaceTimer",
                    LayoutOrder = 2,
                    AfkStartTime = p1.AfkStartTime,
                    ReturnButtonPressed = p1.ReturnButtonPressed,
                    MountedStartTime = p1.MountedStartTime,
                    size = Vector2.new(0.3, 0.3)
                })
            }),
            ImageContainer = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.5, 0.9),
                Position = UDim2.fromScale(0.75, 0.5),
                AnchorPoint = Vector2.new(0, 0.5),
                AutomaticSize = Enum.AutomaticSize.None,
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeXY",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.8, 1.7),
                    ScaleType = Enum.ScaleType.Crop,
                    Image = images.locker.emotes.afk_emote_image,
                    Position = UDim2.fromScale(0, -0.45)
                })
            })
        })
    })
end

local v2 = src2.new(src)(v1)

return {
    AFKHeader = src3.connect(function(_, p4) -- line: 89
        local t4 = {}

        for v3, v4 in p4 do
            t4[v3] = v4
        end

        return t4
    end)(v2)
}
