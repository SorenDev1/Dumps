-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Countdown, DeviceUtil = out.AutoSizedText, out.ColorUtil, out.Countdown, out.DeviceUtil
local Empty = out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "KnitClient")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta")
local getMinigameMeta, MinigameType = v2.getMinigameMeta, v2.MinigameType
local MinigameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-util").MinigameUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

local function v3(_, p2) -- line: 19
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), getMinigameMeta (copy), MinigameType (copy), MinigameUtil (copy), default (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v4 = if DeviceUtil.isHoarceKat() then nil else MinigameUtil:getMinigameTeamIdByPlayer(Players.LocalPlayer)
    local v5, v6 = useState({})
    local v7 = os.time()
    local duration = getMinigameMeta(MinigameType.ICE_FISHING).duration

    if duration == nil then
        duration = 90
    end

    local v8 = useState(v7 + duration)

    useEffect(function() -- line: 30
        -- upvalues: v6 (copy), DeviceUtil (copy), default (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local connection = default.Client:Get("IceFishingScoreUpdated"):Connect(function(p3) -- line: 35
            -- upvalues: v6 (copy)
            v6(p3.scoreUpdate)
        end)

        return function() -- line: 38
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 99
    }
    local t2 = {}
    local v9 = #t2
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
        src.createElement(Countdown, {
            EndTime = v8,
            TextLabel = {
                Size = UDim2.fromScale(0.4, 0.4),
                AnchorPoint = Vector2.new(0.5, 0.5)
            },
            CountdownConfig = {
                minutes = true,
                hours = false,
                days = false
            }
        }),
        HudTitleWrapper = src.createElement("Frame", {
            AutomaticSize = "XY",
            BackgroundTransparency = 0.4,
            BorderSizePixel = 0,
            LayoutOrder = 2,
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
    local v13 = v1.entries(v5)

    local function v14(p4, p5) -- line: 107
        -- upvalues: v4 (copy)
        local v15 = p4[1]
        local _ = p4[2]
        local _ = p5[1]
        local _ = p5[2]

        return v15 == v4
    end

    table.sort(v13, v14)

    local function v16(p6) -- line: 118
        -- upvalues: v4 (copy), KnitClient (copy), src (copy)
        local v17 = p6[1]
        local v18 = p6[2]
        local v19 = KnitClient.Controllers.MinigameTeamController:getTeam(v17)

        if not v19 then
            return nil
        end

        local t7 = {
            SizeConstraint = "RelativeYY",
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = v19.color
        }
        local t8 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            })
        }
        local v20 = #t8
        local v21 = v17 == v4 and src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(255, 255, 255)
        })

        if v21 then
            t8[v20 + 1] = v21
        end

        local _ = #t8

        t8.PlayersRemaining = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.8, 0.7),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = "<b>" .. tostring(v18) .. "</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.Roboto
        })

        return src.createFragment({
            TeamBox = src.createElement("Frame", t7, t8)
        })
    end

    local t9 = {}
    local n1 = 0

    for v22, v23 in v13 do
        local v24 = v16(v23, v22 - 1, v13)

        if v24 ~= nil then
            n1 += 1
            t9[n1] = v24
        end
    end

    local t10 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.65)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 6)
        })
    }
    local v25 = #t11

    for v26, v27 in t9 do
        t11[v25 + v26] = v27
    end

    t4.TeamScores = src.createElement(Empty, t10, t11)
    t2[v9 + 1] = src.createElement(Empty, t3, t4)

    return src.createFragment({
        IceFishingHud = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    IceFishingHUD = src2.new(src)(v3)
}
