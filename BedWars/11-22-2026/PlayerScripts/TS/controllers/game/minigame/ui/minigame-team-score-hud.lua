-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local MinigameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-util").MinigameUtil

local function v2(p1, p2) -- line: 14
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), MinigameUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3 = if DeviceUtil.isHoarceKat() then nil else MinigameUtil:getMinigameTeamIdByPlayer(Players.LocalPlayer)
    local v4, v5 = useState(nil)

    useEffect(function() -- line: 19
        -- upvalues: v5 (copy), DeviceUtil (copy), KnitClient (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local MinigameController = KnitClient.Controllers.MinigameController

        if MinigameController.scoreSnapshot then
            v5(MinigameController.scoreSnapshot)
        end

        local connection = MinigameController.scoreUpdateSignal:Connect(function(p3) -- line: 27
            -- upvalues: v5 (copy)
            v5(p3)
        end)

        return function() -- line: 30
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 99
    }
    local t2 = {}
    local v6 = #t2
    local t3 = {
        Size = UDim2.fromScale(0.8, 0.125),
        Position = UDim2.fromScale(0.5, 0.02),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local _ = #t4
    local t5 = {
        AutomaticSize = "XY",
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0, 0.3),
        BackgroundColor3 = Color3.fromRGB(33, 235, 255)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            HorizontalAlignment = "Center"
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.2, 0)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, 6),
            PaddingTop = UDim.new(0, 6),
            PaddingBottom = UDim.new(0, 6)
        })
    }
    local v7 = #t6
    local teamScoresHud = p1.Minigame.teamScoresHud

    if teamScoresHud ~= nil then
        teamScoresHud = string.upper(teamScoresHud.title)
    end

    if teamScoresHud == nil then
        teamScoresHud = "TEAM POINTS"
    end

    local t7 = {
        Text = teamScoresHud,
        TextSize = DeviceUtil.isSmallScreen() and 16 or 20,
        TextColor3 = ColorUtil.WHITE,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Font = Enum.Font.GothamBold
    }

    t6[v7 + 1] = src.createElement(AutoSizedText, t7)
    t4.HudTitleWrapper = src.createElement("Frame", t5, t6)

    if v4 then
        local v8 = v1.entries(v4)

        local function v9(p4, p5) -- line: 100
            -- upvalues: v3 (copy)
            local v10 = p4[1]
            local _ = p4[2]
            local _ = p5[1]
            local _ = p5[2]

            return v10 == v3
        end

        table.sort(v8, v9)

        local function v11(p6) -- line: 111
            -- upvalues: v3 (copy), KnitClient (copy), src (copy)
            local v12 = p6[1]
            local v13 = p6[2]
            local v14 = KnitClient.Controllers.MinigameTeamController:getTeam(v12)

            if not v14 then
                return nil
            end

            local t8 = {
                SizeConstraint = "RelativeYY",
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = v14.color
            }
            local t9 = {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                })
            }
            local v15 = #t9
            local v16 = v3 == v12 and src.createElement("UIStroke", {
                Thickness = 2,
                Color = Color3.fromRGB(255, 255, 255)
            })

            if v16 then
                t9[v15 + 1] = v16
            end

            local _ = #t9

            t9.TeamScore = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.7),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = "<b>" .. tostring(v13) .. "</b>",
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Font = Enum.Font.Roboto
            })

            return src.createFragment({
                TeamBox = src.createElement("Frame", t8, t9)
            })
        end

        v4 = {}

        local n1 = 0

        for v17, v18 in v8 do
            local v19 = v11(v18, v17 - 1, v8)

            if v19 ~= nil then
                n1 += 1
                v4[n1] = v19
            end
        end
    end

    local t10 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.65)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 6 or 10)
        })
    }
    local v20 = #t12

    if v4 then
        for v21, v22 in v4 do
            t12[v20 + v21] = v22
        end
    end

    t4.TeamScores = src.createElement(Empty, t10, t12)
    t2[v6 + 1] = src.createElement(Empty, t3, t4)

    return src.createFragment({
        SnowballDodgeballHud = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    MinigameTeamScoreHud = src2.new(src)(v2)
}
