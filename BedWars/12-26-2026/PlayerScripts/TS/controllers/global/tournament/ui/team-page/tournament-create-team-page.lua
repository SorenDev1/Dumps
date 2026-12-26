-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, ImageId = out.ColorUtil, out.Empty, out.ImageId
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType

local function v1(_, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Empty (copy), ImageId (copy), KnitClient (copy), src (copy), TweenService (copy), AfkPlaceUtils (copy), EmoteMeta (copy), EmoteType (copy)
    local v2, v3 = p2.useState(false)
    local v4 = src.createRef()
    local v5 = src.createRef()

    local function v6(p3) -- line: 19
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p3 then
            return nil
        end

        TweenService:Create(p3, TweenInfo.new(AfkPlaceUtils.Tween.textFadeInTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            ImageTransparency = 0
        }):Play()
    end

    local function v7(p4) -- line: 28
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p4 then
            return nil
        end

        TweenService:Create(p4, TweenInfo.new(AfkPlaceUtils.Tween.textFadeInTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextTransparency = 0
        }):Play()
    end

    local function v8(p5) -- line: 37
        -- upvalues: TweenService (copy)
        if not p5 then
            return nil
        end

        TweenService:Create(p5, TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {
            Rotation = 360
        }):Play()
    end

    return src.createFragment({
        ["App Content - Create Team Page"] = src.createElement("Frame", {
            LayoutOrder = 2,
            BackgroundTransparency = 0,
            BorderSizePixel = 1,
            Size = UDim2.fromScale(1, 0.9),
            BackgroundColor3 = Color3.fromHex("403E74")
        }, {
            Gradient = src.createElement("UIGradient", {
                Rotation = 60,
                Transparency = NumberSequence.new(0.6, 1),
                Color = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromHex("585497"))
            }),
            CreateTeamHeader = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                Text = "You aren’t in a team right now. Create a team or accept an invitation on the INVITES page.",
                Size = UDim2.fromScale(0.7, 0.1),
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0.08),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            CreateTeamButton = src.createElement("TextButton", {
                Text = "Create Team",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Font = Enum.Font.ArialBold,
                BackgroundColor3 = Color3.fromHex("30CE5C"),
                Position = UDim2.fromScale(0.5, 0.35),
                Size = UDim2.fromScale(0.3, 0.2),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 26,
                [src.Event.Activated] = function(_) -- line: 78
                    -- upvalues: v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), KnitClient (copy)
                    v3(true)
                    task.spawn(function() -- line: 80
                        -- upvalues: v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy)
                        v6(v4:getValue())
                        v8(v4:getValue())
                        v7(v5:getValue())
                    end)

                    if not KnitClient.Controllers.TournamentTeamController:createTournamentTeam() then
                        v3(false)
                    end
                end,
                ZIndex = 4
            }, {
                src.createElement("UIGradient", {
                    Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255))
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                })
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.3, 0.3),
                Position = UDim2.fromScale(0.5, 0.65),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Center",
                    Padding = UDim.new(0.03, 0),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                src.createElement("TextLabel", {
                    [src.Ref] = v5,
                    Text = "<i>Creating a new team...</i>",
                    AnchorPoint = Vector2.new(0.5, 0),
                    Size = UDim2.fromScale(1, 0.12),
                    TextColor3 = ColorUtil.WHITE,
                    RichText = true,
                    TextScaled = true,
                    TextStrokeTransparency = 1,
                    TextTransparency = v2 and 0 or 1,
                    TextYAlignment = "Center",
                    Font = Enum.Font.Roboto,
                    BackgroundTransparency = 1,
                    ZIndex = 5,
                    LayoutOrder = 2
                }),
                LoadingSpinner = src.createElement("ImageLabel", {
                    [src.Ref] = v4,
                    Image = ImageId.LOADING_SPINNER,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(0.35, 0.35),
                    ImageTransparency = v2 and 0 or 1,
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    ZIndex = 5,
                    LayoutOrder = 1
                })
            }),
            DecorativeBackgroundImage = src.createElement("ImageLabel", {
                ImageTransparency = 0.8,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Image = EmoteMeta[EmoteType.PENGUIN_SLEEP].image,
                Size = UDim2.fromScale(0.5, 0.7),
                ScaleType = Enum.ScaleType.Fit,
                Position = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(1, 1)
            })
        })
    })
end

return {
    TournamentCreateTeamPage = src2.new(src)(v1)
}
