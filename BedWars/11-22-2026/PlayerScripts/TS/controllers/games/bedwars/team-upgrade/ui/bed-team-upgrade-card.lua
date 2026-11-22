-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Countdown, DeviceUtil = out.Button, out.ColorUtil, out.Countdown, out.DeviceUtil
local Empty, AudioManager = out.Empty, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local BedTeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-team-upgrade", "bed-team-upgrade-type").BedTeamUpgrade
local getBedTeamUpgradeDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-team-upgrade", "bed-team-upgrade-util").getBedTeamUpgradeDefinition
local TeamUpgradeTheme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-theme").TeamUpgradeTheme
local TeamUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-util").TeamUpgradeUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 22
    -- upvalues: Button (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), BedPlatingUtil (copy), BedTeamUpgrade (copy), getBedTeamUpgradeDefinition (copy), TeamUpgradeTheme (copy), TeamUpgradeUtil (copy), getItemMeta (copy), GameSound (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = getBedTeamUpgradeDefinition(p1.BedTeamUpgrade)

    if not v3 then
        return src.createFragment()
    end

    local v4, v5 = useState(nil)
    local cost = v3.cost
    local Purchased = p1.Purchased
    local v6 = p1.BedStatus == BedPlatingUtil.BedStatus.BED_BROKEN
    local v7 = not TeamUpgradeUtil.hasEnoughForBedTeamUpgrade(p1.ObservedInventory, p1.BedTeamUpgrade, p1.IsHomeBase)
    local v8 = true
    local success = TeamUpgradeTheme.success
    local v9 = ""

    if Purchased then
        local v10 = true

        v9 = ""
        success = TeamUpgradeTheme.disabled
    elseif v6 then
        success = TeamUpgradeTheme.disabled
        v8 = false
        v9 = "Cannot Purchase"
    elseif v7 then
        v9 = "Not Enough - " .. tostring(cost)
        success = TeamUpgradeTheme.error
        v8 = false
    end

    useEffect(function() -- line: 51
        -- upvalues: p1 (copy), v5 (copy), DeviceUtil (copy), KnitClient (copy), BedTeamUpgrade (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        if p1.BedTeamUpgrade == BedTeamUpgrade.BED_SHIELD then
            v5((KnitClient.Controllers.BedShieldUpgradeController:getLocalBedShieldTimer()))
        end
    end, { p1.Purchased })
    useEffect(function() -- line: 60
    end, { v4 })

    local t1 = {
        [src.Ref] = v2,
        BorderSizePixel = 0,
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v12, v13 in FrameProps do
            t1[v12] = v13
        end
    end

    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.08, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        }),
        ["Upgrade Info"] = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.65),
            Position = UDim2.fromScale(0, 0.05)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.015, 0),
                PaddingBottom = UDim.new(0.025, 0),
                PaddingLeft = UDim.new(0.05, 0),
                PaddingRight = UDim.new(0.05, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.08, 0)
            }),
            UpgradeIcon = src.createElement("ImageLabel", {
                LayoutOrder = 1,
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Selectable = true,
                Size = UDim2.fromScale(0.8, 1),
                Position = UDim2.fromScale(0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0),
                Image = v3.icon,
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            ["Text Content"] = src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.75, 0.9)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Left",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 0)
                }),
                src.createElement("TextLabel", {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    RichText = true,
                    TextScaled = true,
                    Text = "<b>" .. v3.name .. "</b>",
                    Size = UDim2.fromScale(1, 0.4),
                    BackgroundColor3 = Theme.backgroundTertiary,
                    Font = Enum.Font.Roboto,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                Description = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    RichText = true,
                    TextScaled = true,
                    TextWrapped = true,
                    TextTransparency = 0.22,
                    LayoutOrder = 2,
                    Text = v3.description,
                    Size = UDim2.fromScale(1, 0.6),
                    Font = Enum.Font.Roboto,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextXAlignment = Enum.TextXAlignment.Left
                })
            })
        })
    }
    local _ = #t2
    local t7 = {
        LayoutOrder = 2,
        Selectable = true,
        Size = UDim2.fromScale(1, 0.35),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = success,
        BackgroundTransparency = Purchased and 0.1 or 0,
        CornerRadius = UDim.new(0.15),
        OnClick = function() -- OnClick | line: 168
            -- upvalues: p1 (copy), Purchased (copy), v8 (ref), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            if v8 and not Purchased then
                p1.AttemptPurchase(p1.BedTeamUpgrade)
            end
        end
    }
    local t8 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.2, 0)
        })
    }
    local v14 = #t8
    local v15 = not Purchased

    if v15 then
        local v16 = v8

        v15 = v7 or v16
    end

    if v15 then
        local t9 = {
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }
        local image = getItemMeta(TeamUpgradeUtil.TEAM_UPGRADE_RESOURCE).image

        t9.Image = if image == nil then "" else image
        t9.BackgroundTransparency = 1
        t9.LayoutOrder = 2
        v15 = src.createElement("ImageLabel", t9, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    end

    local t10 = {
        Size = UDim2.fromScale(1, 1)
    }
    local v17 = src.createElement("UIListLayout", {
        FillDirection = "Horizontal",
        HorizontalAlignment = "Center",
        VerticalAlignment = "Center",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0, 0)
    })
    local v18 = if not v8 then src.createElement("TextLabel", {
        AutomaticSize = "X",
        RichText = true,
        TextScaled = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextWrapped = true,
        TextTransparency = 0.15,
        LayoutOrder = 1,
        Text = string.upper(v9),
        Size = UDim2.fromScale(0.5, 0.7),
        AnchorPoint = Vector2.new(0, 0),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = ColorUtil.WHITE,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextSize = DeviceUtil.isSmallScreen() and 12 or 20
    })
        elseif not Purchased then src.createElement("TextLabel", {
            AutomaticSize = "X",
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextWrapped = true,
            LayoutOrder = 1,
            Text = tostring(cost),
            Size = UDim2.fromScale(0.2, 1),
            AnchorPoint = Vector2.new(0, 0),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextSize = DeviceUtil.isSmallScreen() and 12 or 20
        })
        elseif v4 ~= 0 and v4 == v4 and v4 then src.createElement(Countdown, {
            UseOsClock = true,
            OnCompleteText = "Bed Shield Expiring...",
            DisableHideOnComplete = true,
            EndTime = v4,
            CountdownConfig = {
                days = false,
                hours = false,
                minutes = true,
                seconds = true,
                disablePadding = false,
                seperator = ":"
            },
            PreText = v4 - os.clock() > 0 and "Remaining Time: " or "",
            TextLabel = {
                TextTransparency = 0.22,
                Size = UDim2.fromScale(0.8, 0.7),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextXAlignment = Enum.TextXAlignment.Center,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                TextColor3 = ColorUtil.WHITE
            }
        })
        else src.createElement("TextLabel", {
            Text = "Bed Alarm Active",
            AutomaticSize = "X",
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextWrapped = true,
            TextTransparency = 0.3,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.8, 0.7),
            AnchorPoint = Vector2.new(0, 0),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextSize = DeviceUtil.isSmallScreen() and 12 or 20
        })
    local t11 = {
        v17,
        v18
    }
    local v19 = #t11

    if v15 then
        t11[v19 + 1] = v15
    end

    t8[v14 + 1] = src.createElement(Empty, t10, t11)
    t2["Cost Bar"] = src.createElement(Button, t7, t8)

    return src.createFragment({
        [p1.BedTeamUpgrade .. "_Card"] = src.createElement("Frame", t1, t2)
    })
end

local v20 = src2.new(src)(v1)

return {
    BedTeamUpgradeCard = src3.connect(function(_, p4) -- line: 293
        local t16 = {}

        for v21, v22 in p4 do
            t16[v21] = v22
        end

        return t16
    end)(v20)
}
