-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, IconButton, SlideIn = out.DeviceUtil, out.Empty, out.IconButton, out.SlideIn
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = UDim2.fromScale(0.22, 0.2)
local v2 = UDim2.fromScale(0.8, 0.46)
local v3 = Vector2.new(0.5, 0.5)

local function v4(_, p2) -- line: 18
    -- upvalues: DeviceUtil (copy), Empty (copy), IconButton (copy), SlideIn (copy), AudioManager (copy), KnitClient (copy), src (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy), v1 (copy), v2 (copy), v3 (copy)
    local _, _ = p2.useState, p2.useEffect

    return src.createElement("ScreenGui", {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }, {
        src.createElement(SlideIn, {}, {
            src.createElement("Frame", {
                LayoutOrder = 1,
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                Size = v1,
                Position = v2,
                AnchorPoint = v3,
                BackgroundColor3 = Theme.backgroundSecondary
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                }),
                src.createElement(Empty, {
                    Size = UDim2.fromScale(0.99, 0.99),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0, 0),
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center
                    }),
                    Header = src.createElement(Empty, {
                        LayoutOrder = 0,
                        Size = UDim2.new(1, 0, 0.12, 0)
                    }, {
                        src.createElement(IconButton, {
                            Size = UDim2.fromScale(1, 1),
                            Image = BedwarsImageId.X,
                            SizeConstraint = Enum.SizeConstraint.RelativeYY,
                            Position = UDim2.fromScale(0.925, 0.9),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            OnClick = function() -- OnClick | line: 60
                                -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
                                KnitClient.Controllers.FinalKillPopupController:hidePopup()
                                AudioManager:playAudio(GameSound.UI_CLOSE_2)
                            end
                        })
                    }),
                    src.createElement(Empty, {
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(1, 0.89)
                    }, {
                        Textbox = src.createElement("Frame", {
                            Size = UDim2.fromScale(0.95, 0.75),
                            BackgroundColor3 = Theme.backgroundPrimary,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5)
                        }, {
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0.1, 0)
                            }),
                            TextWrapper = src.createElement("Frame", {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                Size = UDim2.fromScale(0.9, 0.9),
                                Position = UDim2.fromScale(0.5, 0.5),
                                AnchorPoint = Vector2.new(0.5, 0.5)
                            }, {
                                src.createElement("TextLabel", {
                                    Text = "You have been eliminated but your team is still alive!\n\nYou can click <b>Play Again</b> now or wait for your team to finish the game to see what rewards you’ve earned.\n\nYou won’t lose any rewards by leaving the game early.",
                                    RichText = true,
                                    LineHeight = 1.05,
                                    TextScaled = true,
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 1,
                                    Size = UDim2.fromScale(1, 1),
                                    TextColor3 = Color3.fromRGB(255, 255, 255),
                                    Font = Enum.Font.Arial,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    TextYAlignment = Enum.TextYAlignment.Center
                                })
                            })
                        })
                    })
                })
            })
        })
    })
end

return {
    FinalKillPopup = src2.new(src)(v4)
}
