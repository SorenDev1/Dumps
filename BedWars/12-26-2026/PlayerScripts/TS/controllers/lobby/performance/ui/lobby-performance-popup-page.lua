-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: Empty (copy), src (copy), BattlePassUtils (copy), QueueMeta (copy), BedwarsKit (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), Theme (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = if p1.MatchInfo.Kit == BedwarsKit.NONE then "" else " while playing as " .. BedwarsKitMeta[p1.MatchInfo.Kit].name

    local function v3(p3, p4, p5, p6) -- line: 16
        -- upvalues: src (copy), Theme (copy)
        local v4 = p6 % 2
        local v5 = if v4 ~= 0 and v4 == v4 and v4 then Theme.backgroundSecondary else Theme.backgroundTertiary

        return src.createFragment({
            [p4 .. "_Row"] = src.createElement("Frame", {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 0.19),
                BackgroundColor3 = v5,
                LayoutOrder = p6
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    SortOrder = "LayoutOrder",
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0.05, 0.05)
                }),
                [p4 .. "_Icon"] = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 0,
                    Size = UDim2.fromScale(0.95, 0.95),
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    Image = p3,
                    ScaleType = Enum.ScaleType.Fit
                }),
                [p4 .. "_Label"] = src.createElement("TextLabel", {
                    RichText = true,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.5, 0.6),
                    Text = p4,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.ArialBold,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                }),
                [p4 .. "_Earned"] = src.createElement("TextLabel", {
                    RichText = true,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0.25, 0.6),
                    Text = p5,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.Arial,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        })
    end

    return src.createElement(Empty, {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.9)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.015, 0),
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        }),
        ImageWrapper = src.createElement("Frame", {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.38, 0.3)
        }, {
            Image = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsKitMeta[p1.MatchInfo.Kit].renderImage,
                ScaleType = Enum.ScaleType.Fit
            })
        }),
        Textbox = src.createElement("Frame", {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.95, 0.65),
            BackgroundColor3 = Theme.backgroundPrimary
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
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    SortOrder = "LayoutOrder",
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center
                }),
                src.createElement("TextLabel", {
                    RichText = true,
                    LineHeight = 1.05,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.15),
                    Text = "Your performance was finalized from a " .. QueueMeta[p1.MatchInfo.QueueType].title .. " match you left" .. v2 .. ".",
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.Arial,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                }),
                src.createElement(Empty, {
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0.9, 0.05)
                }),
                src.createElement(Empty, {
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(1, 0.8)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        SortOrder = "LayoutOrder",
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center
                    }),
                    v3(BedwarsImageId.BED_COIN_ICON, "BedCoins", tostring(p1.Earned.BedCoins), 1),
                    v3(BattlePassUtils.BATTLE_PASS_SEASON_ICON, "Battlepass XP", tostring(p1.Earned.BattlepassXp), 2),
                    v3(BedwarsImageId.STAR_SOLID, "Player Level XP", tostring(p1.Earned.PlayerLevelXp), 3),
                    v3(BedwarsImageId.CLAN_CP_COIN, "Clan Contribution", tostring(p1.Earned.ClanContribution), 4),
                    v3(BedwarsImageId.STAR_SOLID, "Armor Trim XP", tostring(p1.Earned.ArmorTrimXp), 5)
                })
            })
        })
    })
end

return {
    LobbyPerformancePopupPage = src2.new(src)(v1)
}
