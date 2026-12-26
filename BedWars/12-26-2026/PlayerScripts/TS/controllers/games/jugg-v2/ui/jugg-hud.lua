-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, OfflinePlayerUtil, PlayerRender = out.ColorUtil, out.Empty, out.OfflinePlayerUtil, out.PlayerRender
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players

local function v2(p1, _) -- line: 13
    -- upvalues: ColorUtil (copy), Empty (copy), PlayerRender (copy), src (copy)
    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false
    }
    local t2 = {}
    local _ = #t2
    local killLeaders = p1.killLeaders

    local function v3(p3, p4) -- line: 21
        -- upvalues: ColorUtil (copy), Empty (copy), PlayerRender (copy), src (copy)
        return src.createFragment({
            KillLeaderCard = src.createElement(Empty, {
                Size = UDim2.fromScale(0.33, 1),
                LayoutOrder = p4
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                GradientOverlay = src.createElement("Frame", {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    ZIndex = 50,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UIGradient", {
                        Rotation = -90,
                        Color = ColorSequence.new(ColorUtil.BLACK),
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.2),
                            NumberSequenceKeypoint.new(0.4, 1),
                            NumberSequenceKeypoint.new(1, 1)
                        })
                    }),
                    Kills = src.createElement("TextLabel", {
                        TextScaled = true,
                        RichText = true,
                        TextXAlignment = "Right",
                        BackgroundTransparency = 1,
                        ZIndex = 52,
                        Position = UDim2.fromScale(0.95, 0.95),
                        AnchorPoint = Vector2.new(1, 1),
                        Size = UDim2.fromScale(1, 0.4),
                        Text = "<b>" .. tostring(p3.kills) .. "</b>",
                        TextColor3 = ColorUtil.WHITE,
                        Font = Enum.Font.Roboto
                    })
                }),
                PlayerRender = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = Color3.fromRGB(54, 150, 255)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        HorizontalAlignment = "Center",
                        VerticalAlignment = "Center",
                        SortOrder = "LayoutOrder"
                    }),
                    src.createElement(PlayerRender, {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 1),
                        PlayerUserId = p3.player.userId
                    })
                })
            })
        })
    end

    local v5 = table.create(#killLeaders)

    for v6, v7 in killLeaders do
        v5[v6] = v3(v7, v6 - 1, killLeaders)
    end

    local t9 = {
        Size = UDim2.fromScale(0.5, 0.1),
        Position = UDim2.fromScale(0.5, 0.05),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        })
    }
    local v8 = #t10

    for v9, v10 in v5 do
        t10[v8 + v9] = v10
    end

    t2.JuggHudContainer = src.createElement(Empty, t9, t10)

    return src.createFragment({
        JuggHudGUI = src.createElement("ScreenGui", t1, t2)
    })
end

local v11 = src2.new(src)(v2)

return {
    JuggHud = src3.connect(function(p5, p6) -- line: 111
        -- upvalues: OfflinePlayerUtil (copy), v1 (copy), Players (copy)
        local v12 = v1.entries(p5.Bedwars.kills)

        local function v13(p7, p8) -- line: 113
            local _ = p7[1]
            local v14 = p7[2]
            local _ = p8[1]

            return p8[2] < v14
        end

        table.sort(v12, v13)

        local t11 = {}
        local n1 = 0
        local v15 = false

        while true do
            if v15 then
                n1 += 1
            else
                v15 = true
            end

            if not (n1 < 3) then
                break
            end

            if v12[n1 + 1] then
                local v16 = v12[n1 + 1]
                local v17 = v16[1]
                local v18 = v16[2]

                if v17 ~= nil and type(v17) ~= "string" then
                    local PlayerByUserId = Players:GetPlayerByUserId(v17)

                    if PlayerByUserId then
                        table.insert(t11, {
                            player = OfflinePlayerUtil.getOfflinePlayer(PlayerByUserId),
                            kills = v18
                        })
                    end
                end
            end
        end

        local t13 = {}

        for v19, v20 in p6 do
            t13[v19] = v20
        end

        t13.killLeaders = t11

        return t13
    end)(v11)
}
