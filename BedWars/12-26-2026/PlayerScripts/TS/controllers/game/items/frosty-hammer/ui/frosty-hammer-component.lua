-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, LineFrame = out.ColorUtil, out.LineFrame
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local FrostyHammerUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "frosty-hammer", "frosty-hammer-upgrades").FrostyHammerUpgrade
local FrostyHammerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "frosty-hammer", "frosty-hammer-util").FrostyHammerUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local FrostyHammerTierCard = RuntimeLib.import(script, script.Parent, "frosty-hammer-tier-card").FrostyHammerTierCard
local close_icon = images.ui.interaction_prompts.close_icon
local FrostyHammerComponent = src.Component:extend("FrostyHammerComponent")

function FrostyHammerComponent.init(p1, p2) -- line: 21
    -- upvalues: KnitClient (copy), Players (copy), FrostyHammerUtil (copy), BedwarsImageId (copy)
    p1:setState({
        upgrades = if p2.tool then FrostyHammerUtil.getUpgradesFromHammer(Players.LocalPlayer) else {}
    })

    local v1 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

    if v1 ~= nil then
        v1 = v1.adetunde

        if v1 ~= nil then
            v1 = v1.hammerRender
        end
    end

    if v1 == nil then
        v1 = BedwarsImageId.ADETUNDE_HAMMER_RENDER
    end

    p1:setState({
        hammerBackgroundImage = v1
    })
end

function FrostyHammerComponent.onClose(_) -- line: 43
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.FROSTY_HAMMER_UPGRADES)
end

function FrostyHammerComponent.render(p4) -- line: 46
    -- upvalues: MapUtil (copy), ColorUtil (copy), LineFrame (copy), src (copy), FrostyHammerUpgrade (copy), FrostyHammerTierCard (copy), close_icon (copy)
    local function v2(p5) -- line: 47
        -- upvalues: p4 (copy)
        p4:setState({
            upgrades = p5
        })
    end

    local v3 = MapUtil.values(p4.state.upgrades)

    local function v4(p6) -- line: 53
        return p6 >= 3
    end

    local v5

    for v6, v7 in v3 do
        local _ = v6 - 1

        if v7 >= 3 == true then
            v5 = v7
            break
        end

        v5 = nil
    end

    local v8 = v5 ~= nil

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.6, 0.6)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder"
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.0729559748427673)
        }, {
            src.createElement("TextLabel", {
                Font = "RobotoCondensed",
                Text = "Frosty Hammer Upgrades",
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Bottom",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.4, 0.9),
                Position = UDim2.fromScale(0, 0),
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -15, 0.5, -2),
                Size = UDim2.fromOffset(28, 28),
                BackgroundTransparency = 0.7,
                BackgroundColor3 = ColorUtil.BLACK,
                Text = "",
                [src.Event.Activated] = function() -- line: 100
                    -- upvalues: p4 (copy)
                    return p4:onClose()
                end
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(10, 10),
                    Image = close_icon
                })
            })
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 0.4,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.9270440251572327),
            BackgroundColor3 = ColorUtil.hexColor(0)
        }, {
            src.createElement(LineFrame, {
                BorderWidthPixels = 2,
                Size = UDim2.fromScale(1, 1),
                BorderColor3 = ColorUtil.WHITE
            }, {
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ScaleType = "Fit",
                    Image = p4.state.hammerBackgroundImage,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.4),
                    AnchorPoint = Vector2.new(0.5, 0.4)
                }),
                src.createElement(FrostyHammerTierCard, {
                    Size = UDim2.fromScale(0.24301075268817204, 0.20081411126187246),
                    Position = UDim2.fromScale(0.5953405017921147, 0.27137042062415195),
                    Upgrade = FrostyHammerUpgrade.STRENGTH,
                    SetUpgrades = v2,
                    Locked = v8,
                    UpgradeMap = p4.state.upgrades
                }),
                src.createElement(FrostyHammerTierCard, {
                    Size = UDim2.fromScale(0.24301075268817204, 0.20081411126187246),
                    Position = UDim2.fromScale(0.22258064516129034, 0.7055630936227951),
                    Upgrade = FrostyHammerUpgrade.SPEED,
                    SetUpgrades = v2,
                    Locked = v8,
                    UpgradeMap = p4.state.upgrades
                }),
                src.createElement(FrostyHammerTierCard, {
                    Size = UDim2.fromScale(0.24301075268817204, 0.20081411126187246),
                    Position = UDim2.fromScale(0.3093189964157706, 0.04748982360922659),
                    Upgrade = FrostyHammerUpgrade.SHIELD,
                    SetUpgrades = v2,
                    Locked = v8,
                    UpgradeMap = p4.state.upgrades
                }),
                src.createElement("TextLabel", {
                    Font = "RobotoCondensed",
                    Text = "*You can only upgrade one component to Tier 3.",
                    TextScaled = true,
                    TextXAlignment = "Right",
                    TextYAlignment = "Bottom",
                    BackgroundTransparency = 1,
                    Position = UDim2.fromScale(0.6702508960573477, 0.9430122116689281),
                    Size = UDim2.fromScale(0.3154121863799283, 0.037991858887381276),
                    TextColor3 = ColorUtil.WHITE
                })
            })
        })
    })
end

return {
    FrostyHammerComponent = FrostyHammerComponent
}
