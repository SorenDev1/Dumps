-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, DeviceUtil, TooltipContainer = out.AutoSizedText, out.DeviceUtil, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local LabelledText = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "labelled-text", "labelled-text").LabelledText
local StudioQueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "studio-config-override").StudioQueueType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local TeamUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-util").TeamUpgradeUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 20
    -- upvalues: AutoSizedText (copy), DeviceUtil (copy), TooltipContainer (copy), KnitClient (copy), src (copy), Players (copy), RunService (copy), LabelledText (copy), StudioQueueType (copy), QueueType (copy), TeamUpgradeUtil (copy), BedwarsImageId (copy), getItemMeta (copy), Theme (copy)
    local _ = p2.useState
    local v2 = TeamUpgradeUtil.getPlayerResourceAmount(p1.ObservedInventory)
    local v3 = TeamUpgradeUtil.getTeamResourceAmount(p1.ObservedInventory)
    local v4 = if RunService:IsStudio() then StudioQueueType else KnitClient.Controllers.MatchController:getQueueType()
    local v5 = p1.IsHomeBase and v4 ~= QueueType.BEDWARS_OG_TO4
    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v6, v7 in FrameProps do
            t1[v6] = v7
        end
    end

    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local v8 = #t2
    local t3 = {
        FillDirection = "Horizontal",
        HorizontalAlignment = "Left",
        VerticalAlignment = "Center",
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0.05, 0)
    }
    local ListProps = p1.ListProps

    if ListProps then
        for v9, v10 in ListProps do
            t3[v9] = v10
        end
    end

    t2[v8 + 1] = src.createElement("UIListLayout", t3)
    t2.InventoryCount = src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.45, 1),
        BackgroundColor3 = Theme.backgroundTertiary
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 4
        }),
        src.createElement("ImageLabel", {
            ScaleType = "Fit",
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1.3, 1.3),
            Position = UDim2.fromScale(-0.1, 0.45),
            AnchorPoint = Vector2.new(0, 0.5),
            Image = if DeviceUtil.isHoarceKat() then BedwarsImageId.CLOSED_CHEST_RENDER else "rbxthumb://type=AvatarHeadShot&id=" .. tostring(Players.LocalPlayer.UserId) .. "&w=150&h=150"
        }, {
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Inventory",
                    TextSize = 16,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                })
            })
        }),
        src.createElement(LabelledText, {
            TextScale = 0.7,
            Text = "<b>" .. tostring(v2) .. "</b>",
            Image = getItemMeta(p1.Currency).image,
            FrameProps = {
                LayoutOrder = 31,
                Size = UDim2.fromScale(0.75, 1),
                Position = UDim2.fromScale(1, 0),
                AnchorPoint = Vector2.new(1, 0)
            },
            ImageProps = {
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeXY
            },
            HorizontalAlignment = Enum.HorizontalAlignment.Right
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    })
    v5 = v5 and src.createFragment({
        TeamCrateCount = src.createElement("Frame", {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.45, 1),
            BackgroundColor3 = Theme.backgroundTertiary
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 4
            }),
            src.createElement("ImageLabel", {
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1.7, 1.7),
                Position = UDim2.fromScale(-0.1, 0.5),
                AnchorPoint = Vector2.new(0, 0.5),
                Image = BedwarsImageId.TEAM_CRATE_RENDER
            }, {
                src.createElement(TooltipContainer, {}, {
                    src.createElement(AutoSizedText, {
                        Text = "Team Crate",
                        TextSize = 16,
                        Font = Enum.Font.SourceSansBold,
                        Limits = Vector2.new(300, 60)
                    })
                })
            }),
            if p1.IsHomeBase then src.createElement(LabelledText, {
                TextScale = 0.7,
                Text = "<b>" .. tostring(v3) .. "</b>",
                Image = getItemMeta(p1.Currency).image,
                FrameProps = {
                    LayoutOrder = 31,
                    Size = UDim2.fromScale(0.75, 1),
                    Position = UDim2.fromScale(1, 0),
                    AnchorPoint = Vector2.new(1, 0)
                },
                TextProps = {
                    TextXAlignment = Enum.TextXAlignment.Right
                },
                ImageProps = {
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = Enum.SizeConstraint.RelativeXY
                },
                HorizontalAlignment = Enum.HorizontalAlignment.Right
            }) else src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 31,
                Size = UDim2.fromScale(0.75, 1),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0)
            }, {
                src.createElement(TooltipContainer, {}, {
                    src.createElement(AutoSizedText, {
                        Text = "Enemy Base",
                        TextSize = 16,
                        Font = Enum.Font.SourceSansBold,
                        Limits = Vector2.new(300, 60),
                        TextColor3 = Color3.fromRGB(252, 97, 97)
                    }),
                    src.createElement(AutoSizedText, {
                        Text = "Can't use team crate here",
                        TextSize = 14,
                        Font = Enum.Font.SourceSans,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Limits = Vector2.new(300, 60),
                        TextColor3 = Color3.fromRGB(191, 191, 191)
                    })
                }),
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(0.7, 0.7),
                    Position = UDim2.fromScale(0.4, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = BedwarsImageId.NOT_HOME_ICON
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        })
    })

    if v5 then
        t2[v8 + 2] = v5
    end

    return src.createFragment({
        TeamUpgradeCurrencyCount = src.createElement("Frame", t1, t2)
    })
end

return {
    TeamUpgradeCurrencyCount = src2.new(src)(v1)
}
