-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local RewardShowcase = RuntimeLib.import(script, script.Parent, "reward-showcase").RewardShowcase

local function StoryCard(p1) -- line: 10
    -- upvalues: src (copy), RewardShowcase (copy)
    local label, reward, compact = p1.label, p1.reward, p1.compact
    local v1 = if compact ~= nil and compact then Vector2.new(104, 96) else Vector2.new(236, 150)

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }, {
        src.createElement("TextLabel", {
            TextSize = 14,
            TextWrapped = true,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 24),
            Text = label,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(224, 224, 224)
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(v1.X, v1.Y),
            Position = UDim2.new(0.5, 0, 0, 30),
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(37, 40, 48)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 7)
            }),
            src.createElement("UIStroke", {
                Thickness = 1,
                Color = Color3.fromRGB(77, 81, 92)
            }),
            src.createElement(RewardShowcase, {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Reward = reward,
                Size = UDim2.fromScale(1, 1)
            })
        })
    })
end

return function(p2) -- line: 54
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), BedwarsKit (copy), KillEffectType (copy), StoryCard (copy)
    local v2 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v3 = src.mount(src.createElement(StoreProvider, {
        store = v2
    }, {
        src.createElement("ScrollingFrame", {
            BorderSizePixel = 0,
            ScrollBarThickness = 6,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(18, 20, 25),
            CanvasSize = UDim2.fromOffset(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 18),
                PaddingBottom = UDim.new(0, 18),
                PaddingLeft = UDim.new(0, 18),
                PaddingRight = UDim.new(0, 18)
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, 8)
            }),
            src.createElement("TextLabel", {
                LayoutOrder = 1,
                Text = "Reward Obtainability",
                TextSize = 24,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 32),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            src.createElement("TextLabel", {
                LayoutOrder = 2,
                Text = "Historical rewards are flagged only when no active or uncertain acquisition path remains.",
                TextSize = 14,
                TextWrapped = true,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 34),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                TextColor3 = Color3.fromRGB(170, 174, 184),
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            src.createElement("TextLabel", {
                LayoutOrder = 3,
                Text = "Large (badge with hover reason)",
                TextSize = 16,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 24),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(201, 204, 211),
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            src.createElement("Frame", {
                LayoutOrder = 4,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 188)
            }, {
                src.createElement("UIGridLayout", {
                    FillDirectionMaxCells = 2,
                    CellSize = UDim2.fromOffset(252, 184),
                    CellPadding = UDim2.fromOffset(12, 0),
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left
                }),
                src.createElement(StoryCard, {
                    label = "Aery — ended Battle Pass",
                    reward = {
                        kit = BedwarsKit.AERY
                    }
                }),
                src.createElement(StoryCard, {
                    label = "Jade — active bundle overrides history",
                    reward = {
                        kit = BedwarsKit.JADE
                    }
                })
            }),
            src.createElement("TextLabel", {
                LayoutOrder = 5,
                Text = "Compact (hover Aery's badge for the reason)",
                TextSize = 16,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 24),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(201, 204, 211),
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            src.createElement("Frame", {
                LayoutOrder = 6,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 132)
            }, {
                src.createElement("UIGridLayout", {
                    FillDirectionMaxCells = 3,
                    CellSize = UDim2.fromOffset(132, 126),
                    CellPadding = UDim2.fromOffset(12, 0),
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left
                }),
                src.createElement(StoryCard, {
                    compact = true,
                    label = "Aery — ended",
                    reward = {
                        kit = BedwarsKit.AERY
                    }
                }),
                src.createElement(StoryCard, {
                    compact = true,
                    label = "Snowball — Daily Store",
                    reward = {
                        killEffect = KillEffectType.SNOWBALL
                    }
                }),
                src.createElement(StoryCard, {
                    compact = true,
                    label = "Future/unknown",
                    reward = {
                        comingSoonReward = {
                            text = "Future Reward"
                        }
                    }
                })
            })
        })
    }), p2)

    return function() -- line: 184
        -- upvalues: v3 (copy), src (copy)
        return src.unmount(v3)
    end
end
