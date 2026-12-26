-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, LineFrame = out.ColorUtil, out.LineFrame
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local FlamethrowerUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "pyro", "flamethrower-upgrade").FlamethrowerUpgrade
local PyroUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "pyro", "pyro-util").PyroUtil
local FlamethrowerTierCard = RuntimeLib.import(script, script.Parent, "flamethrower-tier-card").FlamethrowerTierCard
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local close_icon = images.ui.interaction_prompts.close_icon
local FlamethrowerComponent = src.Component:extend("FlamethrowerComponent")

function FlamethrowerComponent.init(p1, p2) -- line: 18
    -- upvalues: PyroUtil (copy)
    p1:setState({
        upgrades = if p2.tool then PyroUtil.getUpgradesFromFlamethrower(p2.tool) else {}
    })
end

function FlamethrowerComponent.onClose(_) -- line: 23
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.FLAMETHROWER_UPGRADES)
end

function FlamethrowerComponent.render(p4) -- line: 26
    -- upvalues: MapUtil (copy), ColorUtil (copy), LineFrame (copy), src (copy), FlamethrowerUpgrade (copy), FlamethrowerTierCard (copy), images (copy), close_icon (copy)
    local function v1(p5) -- line: 27
        -- upvalues: p4 (copy)
        p4:setState({
            upgrades = p5
        })
    end

    local v2 = MapUtil.values(p4.state.upgrades)

    local function v3(p6) -- line: 33
        return p6 >= 3
    end

    local v4

    for v5, v6 in v2 do
        local _ = v5 - 1

        if v6 >= 3 == true then
            v4 = v6
            break
        end

        v4 = nil
    end

    local v7 = v4 ~= nil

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
                Text = "Flamethrower Upgrades",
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
                [src.Event.Activated] = function() -- line: 80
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
                    Image = images.kits.pyro.pyro_flamethrower_background,
                    Size = UDim2.fromScale(1.85, 1.85),
                    Position = UDim2.fromScale(0.5, 0.4),
                    AnchorPoint = Vector2.new(0.5, 0.4)
                }),
                src.createElement(FlamethrowerTierCard, {
                    Size = UDim2.fromScale(0.24301075268817204, 0.20081411126187246),
                    Position = UDim2.fromScale(0.5953405017921147, 0.04748982360922659),
                    Upgrade = FlamethrowerUpgrade.HEAT,
                    SetUpgrades = v1,
                    Locked = v7,
                    UpgradeMap = p4.state.upgrades
                }),
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ScaleType = "Fit",
                    Image = images.kits.pyro.pyro_flamethrower_heat_icon,
                    Position = UDim2.fromScale(0.7168458781362007, 0.29850746268656714),
                    Size = UDim2.fromScale(0.06164874551971326, 0.10990502035278155)
                }),
                src.createElement(FlamethrowerTierCard, {
                    Size = UDim2.fromScale(0.24301075268817204, 0.20081411126187246),
                    Position = UDim2.fromScale(0.1867383512544803, 0.7055630936227951),
                    Upgrade = FlamethrowerUpgrade.RANGE,
                    SetUpgrades = v1,
                    Locked = v7,
                    UpgradeMap = p4.state.upgrades
                }),
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ScaleType = "Fit",
                    Image = images.kits.pyro.pyro_flamethrower_range_icon,
                    Position = UDim2.fromScale(0.30824372759856633, 0.6241519674355496),
                    Size = UDim2.fromScale(0.08028673835125448, 0.09905020352781546)
                }),
                src.createElement(FlamethrowerTierCard, {
                    Size = UDim2.fromScale(0.24301075268817204, 0.20081411126187246),
                    Position = UDim2.fromScale(0.13010752688172045, 0.04748982360922659),
                    Upgrade = FlamethrowerUpgrade.POWER,
                    SetUpgrades = v1,
                    Locked = v7,
                    UpgradeMap = p4.state.upgrades
                }),
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ScaleType = "Fit",
                    Image = images.kits.pyro.pyro_flamethrower_power_icon,
                    Position = UDim2.fromScale(0.21505376344086022, 0.29850746268656714),
                    Size = UDim2.fromScale(0.03655913978494624, 0.07462686567164178)
                }),
                src.createElement("TextLabel", {
                    Font = "RobotoCondensed",
                    Text = "*You can only upgrade one component to Tier 4.",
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
    FlamethrowerComponent = FlamethrowerComponent
}
