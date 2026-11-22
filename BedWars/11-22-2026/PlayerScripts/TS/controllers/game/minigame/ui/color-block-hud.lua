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
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

local function v2(_, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), MinigameUtil (copy), default (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v3 = if DeviceUtil.isHoarceKat() then nil else MinigameUtil:getMinigameTeamIdByPlayer(Players.LocalPlayer)
    local v4, v5 = useState({})

    useEffect(function() -- line: 20
        -- upvalues: v5 (copy), DeviceUtil (copy), default (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local connection = default.Client:Get("ColorBlockScoreUpdated"):Connect(function(p3) -- line: 25
            -- upvalues: v5 (copy)
            v5(p3.scoreUpdate)
        end)

        return function() -- line: 28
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
        Size = UDim2.fromScale(0.8, 0.1),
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
        }),
        HudTitleWrapper = src.createElement("Frame", {
            AutomaticSize = "XY",
            BackgroundTransparency = 0.4,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 0.3),
            BackgroundColor3 = Color3.fromRGB(33, 235, 255)
        }, {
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
            }),
            src.createElement(AutoSizedText, {
                Text = "TEAM POINTS",
                TextSize = DeviceUtil.isSmallScreen() and 16 or 20,
                TextColor3 = ColorUtil.WHITE,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                Font = Enum.Font.GothamBold
            })
        })
    }
    local _ = #t4
    local v10 = v1.entries(v4)

    local function v11(p4, p5) -- line: 85
        -- upvalues: v3 (copy)
        local v12 = p4[1]
        local _ = p4[2]
        local _ = p5[1]
        local _ = p5[2]

        return v12 == v3
    end

    table.sort(v10, v11)

    local function v13(p6) -- line: 96
        -- upvalues: v3 (copy), KnitClient (copy), src (copy)
        local v14 = p6[1]
        local v15 = p6[2]
        local v16 = KnitClient.Controllers.MinigameTeamController:getTeam(v14)

        if not v16 then
            return nil
        end

        local t7 = {
            SizeConstraint = "RelativeYY",
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = v16.color
        }
        local t8 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            })
        }
        local v17 = #t8
        local v18 = v3 == v14 and src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(255, 255, 255)
        })

        if v18 then
            t8[v17 + 1] = v18
        end

        local _ = #t8

        t8.PlayersRemaining = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.8, 0.7),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = "<b>" .. tostring(v15) .. "</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.Roboto
        })

        return src.createFragment({
            TeamBox = src.createElement("Frame", t7, t8)
        })
    end

    local t9 = {}
    local n1 = 0

    for v19, v20 in v10 do
        local v21 = v13(v20, v19 - 1, v10)

        if v21 ~= nil then
            n1 += 1
            t9[n1] = v21
        end
    end

    local t10 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.65)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 6)
        })
    }
    local v22 = #t11

    for v23, v24 in t9 do
        t11[v22 + v23] = v24
    end

    t4.TeamScores = src.createElement(Empty, t10, t11)
    t2[v6 + 1] = src.createElement(Empty, t3, t4)

    return src.createFragment({
        ColorBlockHud = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    ColorBlockHUD = src2.new(src)(v2)
}
