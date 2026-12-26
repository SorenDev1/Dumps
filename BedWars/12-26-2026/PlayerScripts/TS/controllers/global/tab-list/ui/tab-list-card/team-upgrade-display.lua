-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-meta")
local getSortedTeamUpgrades, getTeamUpgradeDefinition = v1.getSortedTeamUpgrades, v1.getTeamUpgradeDefinition

local function v2(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), getSortedTeamUpgrades (copy), getTeamUpgradeDefinition (copy)
    local _, _ = p2.useState, p2.useEffect
    local v3 = getSortedTeamUpgrades()

    local function v4(p3) -- line: 16
        -- upvalues: p1 (copy), getTeamUpgradeDefinition (copy)
        local v5 = 0

        if p1.TeamUpgrades and p1.TeamUpgrades[p3] ~= nil then
            local v6 = p1.TeamUpgrades[p3]

            if v6 == nil then
                v6 = 0
            end

            v5 = v6
        end

        local t1 = {
            stat = p3
        }
        local v7 = getTeamUpgradeDefinition(p3)

        t1.icon = if v7 ~= nil then v7.icon else v7
        t1.level = v5

        return t1
    end

    local v9 = table.create(#v3)

    for v10, v11 in v3 do
        v9[v10] = v4(v11, v10 - 1, v3)
    end

    local t2 = {
        ZIndex = 5
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v12, v13 in FrameProps do
            t2[v12] = v13
        end
    end

    local function v14(p4, p5) -- line: 61
        -- upvalues: p1 (copy), v9 (copy), ColorUtil (copy), Empty (copy), src (copy)
        return src.createFragment({
            StatUpgradeTabDisplay = src.createElement(Empty, {
                Size = UDim2.fromScale(1 / #v9 - 0.03, 0.9)
            }, {
                StatUpgradeTabIcon = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 61,
                    Size = UDim2.fromScale(0.75, 0.75),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Image = p4.icon,
                    ImageColor3 = ColorUtil.WHITE,
                    ImageTransparency = p1.Eliminated == true and 0.75 or 0.15,
                    LayoutOrder = p5
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("UIGradient", {
                        Rotation = 45,
                        Color = ColorSequence.new(Color3.fromRGB(213, 217, 229), Color3.fromRGB(189, 191, 201)),
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0),
                            NumberSequenceKeypoint.new(0.5, 0),
                            NumberSequenceKeypoint.new(1, 1)
                        })
                    }),
                    StatUpgradeTabLevel = src.createElement("TextLabel", {
                        RichText = true,
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 62,
                        Size = UDim2.fromScale(0.5, 1),
                        AnchorPoint = Vector2.new(1, 1),
                        Position = UDim2.fromScale(1, 1.2),
                        Text = "<b>" .. tostring(p4.level) .. "</b>",
                        Font = Enum.Font.SourceSans,
                        TextColor3 = ColorUtil.WHITE,
                        TextTransparency = p1.Eliminated == true and 0.6 or 0,
                        TextXAlignment = Enum.TextXAlignment.Right,
                        TextYAlignment = Enum.TextYAlignment.Bottom
                    })
                })
            })
        })
    end

    local v16 = table.create(#v9)

    for v17, v18 in v9 do
        v16[v17] = v14(v18, v17 - 1, v9)
    end

    local t9 = {
        src.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.03, 0)
        })
    }
    local v19 = #t9

    for v20, v21 in v16 do
        t9[v19 + v20] = v21
    end

    return src.createElement(Empty, t2, t9)
end

local v22 = src2.new(src)(v2)

return {
    TeamUpgradeDisplay = src3.connect(function(p6, p7) -- line: 132
        local t10 = {}

        for v23, v24 in p7 do
            t10[v23] = v24
        end

        t10.TeamUpgrades = p6.Bedwars.teamUpgrades[p7.Team.id]

        return t10
    end)(v22)
}
