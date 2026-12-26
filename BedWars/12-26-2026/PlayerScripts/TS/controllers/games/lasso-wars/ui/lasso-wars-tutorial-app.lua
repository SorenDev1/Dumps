-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, SlideIn = out.ColorUtil, out.DarkBackground, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local LassoWarsTutorialBulletText = RuntimeLib.import(script, script.Parent, "lasso-wars-tutorial-bullet-text").LassoWarsTutorialBulletText

local function v1(p1, p2) -- line: 13
    -- upvalues: Flamework (copy), ColorUtil (copy), DarkBackground (copy), SlideIn (copy), src (copy), BedwarsAppIds (copy), LassoWarsTutorialBulletText (copy)
    local _, _ = p2.useState, p2.useEffect

    return src.createFragment({
        LassoWarsTutorialApp = src.createElement("ScreenGui", {
            DisplayOrder = 11
        }, {
            src.createElement(DarkBackground, {
                AppId = p1.AppId,
                ImageButtonProps = {
                    ZIndex = -99
                },
                OnClick = function() -- OnClick | line: 25
                    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.LASSO_WARS_TUTORIAL_APP)

                    return false
                end
            }),
            src.createElement(SlideIn, {}, {
                src.createElement("ImageButton", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.5, 0.7),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }, {
                    OuterBackground = src.createElement("Frame", {
                        BackgroundTransparency = 0,
                        LayoutOrder = 1,
                        BorderSizePixel = 0,
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundColor3 = Color3.fromHex("#AC714A"),
                        Size = UDim2.fromScale(1, 1)
                    }, {
                        src.createElement("UIStroke", {
                            Thickness = 3,
                            Color = Color3.fromHex("#3A160E")
                        }),
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0, 10)
                        }),
                        InnerBackground = src.createElement("Frame", {
                            LayoutOrder = 1,
                            BorderSizePixel = 0,
                            BackgroundTransparency = 0,
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            BackgroundColor3 = Color3.fromHex("#C3976A"),
                            Size = UDim2.fromScale(0.95, 0.95)
                        }, {
                            src.createElement("UIStroke", {
                                Thickness = 3,
                                Color = Color3.fromHex("#924A36")
                            }),
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0, 10)
                            }),
                            src.createElement("UIListLayout", {
                                FillDirection = Enum.FillDirection.Vertical,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                SortOrder = Enum.SortOrder.LayoutOrder
                            }),
                            src.createElement("TextLabel", {
                                BackgroundTransparency = 1,
                                Text = "Lasso Wars Info",
                                TextScaled = true,
                                TextStrokeTransparency = 0.2,
                                LayoutOrder = 0,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.1),
                                Size = UDim2.fromScale(1, 0.2),
                                TextColor3 = ColorUtil.WHITE,
                                Font = Enum.Font.SourceSansBold,
                                TextXAlignment = Enum.TextXAlignment.Center,
                                TextYAlignment = Enum.TextYAlignment.Center
                            }),
                            src.createElement(LassoWarsTutorialBulletText, {
                                text = "First team to 30 kills wins"
                            }),
                            src.createElement(LassoWarsTutorialBulletText, {
                                text = "You can lasso your teammates"
                            }),
                            src.createElement(LassoWarsTutorialBulletText, {
                                text = "Grapple to hooks with your lasso"
                            }),
                            src.createElement(LassoWarsTutorialBulletText, {
                                text = "If you and a teammate pull an enemy from opposite sides simultaneously something cool will happen"
                            })
                        })
                    })
                })
            })
        })
    })
end

local v3 = src2.new(src)(v1)

return {
    LassoWarsTutorialApp = src3.connect(function(_, p4) -- line: 109
        local t8 = {}

        for v4, v5 in p4 do
            t8[v4] = v5
        end

        return t8
    end)(v3)
}
