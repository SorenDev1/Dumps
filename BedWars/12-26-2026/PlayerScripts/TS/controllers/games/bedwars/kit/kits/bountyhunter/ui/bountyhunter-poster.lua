-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, CornerFiller, DeviceUtil, Empty = out.ColorUtil, out.CornerFiller, out.DeviceUtil, out.Empty
local SlideIn = out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AvatarUpper = RuntimeLib.import(script, script.Parent, "avatar-upper").AvatarUpper
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local _ = images.ui.common.billboard
local iron_image, emerald_image = images.items.resources.iron_image, images.items.resources.emerald_image
local BountyHunterPoster = src.Component:extend("BountyHunterPoster")

function BountyHunterPoster.init(_) -- line: 22
end

function BountyHunterPoster.render(p2) -- line: 24
    -- upvalues: ColorUtil (copy), CornerFiller (copy), DeviceUtil (copy), Empty (copy), SlideIn (copy), src (copy), GamePlayerUtil (copy), Theme (copy), AvatarUpper (copy), iron_image (copy), emerald_image (copy)
    local bountyHunterTarget = p2.props.store.Kit.bountyHunterTarget

    if bountyHunterTarget == nil then
        return nil
    end

    local v1

    for v2, v3 in p2.props.store.Game.teams do
        local _ = v2 - 1
        local v4

        if bountyHunterTarget:IsA("Player") then
            local name = v3.name
            local Team = bountyHunterTarget.Team

            if Team ~= nil then
                Team = Team.Name
            end

            v4 = name == Team
        else
            v4 = v3.id == bountyHunterTarget:GetAttribute("Team")
        end

        if v4 == true then
            v1 = v3
            break
        end

        v1 = nil
    end

    if v1 ~= nil then
        v1 = v1.color
    end

    if v1 == nil then
        v1 = Color3.fromRGB(255, 255, 255)
    end

    local v5 = ColorUtil.richTextColor(v1)
    local v6 = if bountyHunterTarget:IsA("Player") then GamePlayerUtil.getGamePlayer(bountyHunterTarget):getDisplayName() else bountyHunterTarget.Name
    local bountyHunterReward = p2.props.store.Kit.bountyHunterReward
    local v7 = if bountyHunterReward == nil then bountyHunterReward else bountyHunterReward.iron

    if v7 == nil then
        v7 = 10
    end

    if bountyHunterReward ~= nil then
        bountyHunterReward = bountyHunterReward.emerald
    end

    if bountyHunterReward == nil then
        bountyHunterReward = 0
    end

    local t1 = {}
    local _ = #t1
    local t2 = {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 16, DeviceUtil.isSmallScreen() and 0.4 or 0.5, 0),
        Size = UDim2.fromScale(0.35, 0.35),
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t3 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 0.8432601880877743
        }),
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(269, 319)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder"
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        }),
        Header = src.createElement("Frame", {
            ZIndex = 2,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0.15, 0),
            BackgroundColor3 = Theme.backgroundPrimary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            }),
            src.createElement(CornerFiller, {
                BottomLeft = true,
                BottomRight = true
            }),
            src.createElement("TextLabel", {
                ZIndex = 3,
                BackgroundTransparency = 1,
                Font = "Roboto",
                TextScaled = true,
                RichText = true,
                AutoLocalize = false,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromScale(1, 0.6),
                Text = "<b>Target:</b> <b><font face=\"RobotoMono\" color=\"" .. v5 .. "\">" .. v6 .. "</font></b>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    }
    local _ = #t3
    local t4 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0.86, 0)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        Avatar = src.createElement(AvatarUpper, {
            LayoutOrder = 0,
            store = p2.props.store,
            player = bountyHunterTarget,
            AnchorPoint = Vector2.new(0.5, 0),
            Size = UDim2.fromScale(0.8, 0.6),
            BackgroundColor3 = Theme.backgroundTertiary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        }),
        RewardText = src.createElement("Frame", {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0),
            Size = UDim2.fromScale(1, 0.1),
            BackgroundColor3 = Theme.backgroundTertiary
        }, {
            src.createElement("TextLabel", {
                ZIndex = 3,
                BackgroundTransparency = 1,
                Font = "Roboto",
                Text = "Reward",
                TextScaled = true,
                RichText = true,
                AutoLocalize = false,
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    }
    local _ = #t5
    local t6 = {
        LayoutOrder = 2,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromScale(0.9, 0.2),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local _ = #t7
    local t8 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0)
    }
    local t9 = {
        IronAccumulated = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.5, 0.9)
        }, {
            IronIcon = src.createElement("ImageLabel", {
                BackgroundTransparency = 0.75,
                BorderSizePixel = 0,
                Image = iron_image,
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.4, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeXY,
                ScaleType = Enum.ScaleType.Fit,
                Position = UDim2.fromScale(0, 0.05)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Transparency = 0.75
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 4)
                })
            }),
            IronCounter = src.createElement("TextLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                RichText = true,
                TextScaled = true,
                Text = "x<b>" .. tostring(v7) .. "</b>",
                Position = UDim2.fromScale(0.4, 0.15),
                Size = UDim2.fromScale(0.6, 0.8),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            })
        })
    }
    local v8 = #t9
    local v9 = bountyHunterReward > 0 and src.createFragment({
        EmeraldsAccumulated = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.5, 0.9),
            Position = UDim2.fromScale(0.5, 0)
        }, {
            EmeraldIcon = src.createElement("ImageLabel", {
                BackgroundTransparency = 0.75,
                BorderSizePixel = 0,
                Image = emerald_image,
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.4, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeXY,
                ScaleType = Enum.ScaleType.Fit,
                Position = UDim2.fromScale(0, 0.05)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Transparency = 0.75
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 4)
                })
            }),
            EmeraldCounter = src.createElement("TextLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                RichText = true,
                TextScaled = true,
                Text = "x<b>" .. tostring(bountyHunterReward) .. "</b>",
                Position = UDim2.fromScale(0.4, 0.15),
                Size = UDim2.fromScale(0.6, 0.8),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            })
        })
    })

    if v9 then
        t9[v8 + 1] = v9
    end

    t7.Container = src.createElement("Frame", t8, t9)
    t5.TextSection = src.createElement("Frame", t6, t7)
    t3.Background = src.createElement(Empty, t4, t5)
    t1.BountyHunterPoster = src.createElement("Frame", t2, t3)

    return src.createElement(SlideIn, {}, t1)
end

function BountyHunterPoster.shouldUpdate(p3, p4) -- line: 287
    if p3.props.store.Kit.bountyHunterTarget == p4.store.Kit.bountyHunterTarget then
        return p3.props.store.Kit.bountyHunterReward ~= p4.store.Kit.bountyHunterReward
    end

    return true
end

return {
    BountyHunterPosterWrapper = function(p5) -- BountyHunterPosterWrapper | line: 291
        -- upvalues: src (copy), BountyHunterPoster (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement(BountyHunterPoster, {
                store = p5.store
            })
        })
    end,
    BountyHunterPoster = BountyHunterPoster
}
