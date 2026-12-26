-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, IconButton, Padding = out.ColorUtil, out.Empty, out.IconButton, out.Padding
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AfkShopUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-utils").AfkShopUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AfkShopAppCurrencyPill = RuntimeLib.import(script, script.Parent, "afk-shop-app-currency-pill").AfkShopAppCurrencyPill
local AfkShopAppNavlink = RuntimeLib.import(script, script.Parent, "afk-shop-app-navlink").AfkShopAppNavlink

local function v1(p1, p2) -- line: 19
    -- upvalues: Flamework (copy), ColorUtil (copy), Empty (copy), IconButton (copy), Padding (copy), AudioManager (copy), src (copy), BedwarsAppIds (copy), AfkShopUtils (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy), AfkShopAppCurrencyPill (copy), AfkShopAppNavlink (copy)
    local _, _ = p2.useState, p2.useEffect

    return src.createFragment({
        NavBar = src.createElement("ImageLabel", {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.1),
            Image = AfkShopUtils.navbarImage,
            ScaleType = Enum.ScaleType.Crop,
            BackgroundColor3 = Theme.backgroundTertiary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            }),
            Wrapper = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIGradient", {
                    Rotation = 45,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromHex("#5659A4")),
                        ColorSequenceKeypoint.new(1, Color3.fromHex("#5659A4"))
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.1),
                        NumberSequenceKeypoint.new(1, 0.4)
                    })
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 0)
                }),
                TitleContainer = src.createElement(Empty, {
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.33, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        VerticalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0, 2)
                    }),
                    src.createElement(Padding, {
                        Padding = {
                            Left = 14,
                            Top = 8,
                            Bottom = 8
                        }
                    }),
                    Title = src.createElement("TextLabel", {
                        Text = "<b>AFK Shop</b>",
                        TextScaled = true,
                        RichText = true,
                        Font = "GothamBlack",
                        BackgroundTransparency = 1,
                        TextXAlignment = "Left",
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(1, 0.65),
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    })
                }),
                NavLinks = src.createElement(Empty, {
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0.33, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        HorizontalAlignment = "Center",
                        VerticalAlignment = "Bottom"
                    }),
                    src.createElement(AfkShopAppNavlink, {
                        Text = "Shop",
                        Page = "shop",
                        Icon = BedwarsImageId.SHOPPING_CART_SOLID,
                        ActivePage = p1.Page,
                        OnClick = function() -- OnClick | line: 100
                            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                            AudioManager:playAudio(GameSound.UI_CLICK)

                            if p1.Page ~= "shop" then
                                p1.SetPage("shop")
                            end
                        end,
                        ThemeColor = Color3.fromRGB(255, 214, 36)
                    })
                }),
                HeaderRightSide = src.createElement(Empty, {
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(0.33, 1)
                }, {
                    src.createElement(Padding, {
                        Padding = {
                            Right = 14,
                            Top = 10,
                            Bottom = 10
                        }
                    }),
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        HorizontalAlignment = "Right",
                        VerticalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0, 6)
                    }),
                    CurrencyList = src.createElement(Empty, {
                        LayoutOrder = 2,
                        Size = UDim2.new(0.85, -6, 0.9, 0)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = "Horizontal",
                            HorizontalAlignment = "Right",
                            Padding = UDim.new(0.03, 0)
                        }),
                        src.createElement(AfkShopAppCurrencyPill, {
                            CurrAmount = p1.AfkDataProfile.afkCurrency.currAmount
                        })
                    }),
                    CloseAppButton = src.createElement(IconButton, {
                        LayoutOrder = 3,
                        Size = UDim2.fromScale(0.15, 1),
                        Image = BedwarsImageId.X,
                        OnClick = function() -- OnClick | line: 140
                            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.AFK_APP)
                        end
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        })
                    })
                })
            })
        })
    })
end

return {
    AfkShopAppNavbar = src2.new(src)(v1)
}
