-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local t1 = {
    Color3.fromRGB(255, 181, 38),
    Color3.fromRGB(194, 194, 194),
    Color3.fromRGB(171, 102, 28),
    Color3.fromRGB(56, 186, 0),
    Color3.fromRGB(18, 145, 237),
    Color3.fromRGB(0, 0, 0)
}

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), KnitClient (copy), src (copy), Players (copy), t1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.data.score)
    local v4

    if p1.data.keyType == "player" then
        local PlayerByUserId = Players:GetPlayerByUserId(p1.data.keyValue)

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId.DisplayName
        end

        v4 = PlayerByUserId
    elseif p1.data.keyType == "team" then
        local v5 = KnitClient.Controllers.TeamController:getTeamById(p1.data.keyValue)

        if v5 ~= nil then
            v5 = v5.name
        end

        v4 = v5
    end

    if v4 == "" or not v4 then
        v4 = p1.data.keyValue
    end

    local v8 = t1[math.min(p1.data.place - 1, #t1 - 1) + 1]

    useEffect(function() -- line: 32
        -- upvalues: p1 (copy), v3 (copy)
        v3(p1.data.score)
    end, {})

    return src.createFragment({
        ["ScriptLeaderboard_" .. tostring(p1.data.place)] = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 0.4,
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.fromScale(0, (p1.data.place - 1) * 0.12),
            Size = UDim2.fromScale(1, 0.12),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }, {
            ["ScriptLeaderboardPlace_" .. tostring(p1.data.place)] = src.createElement("TextLabel", {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                TextScaled = true,
                AutoLocalize = false,
                Text = tostring(p1.data.place),
                Font = Enum.Font.ArialBold,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(0.12, 1),
                BackgroundColor3 = v8
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = ColorUtil.darken(v8, 0.5)
                })
            }),
            ["ScriptLeaderboardName_" .. tostring(p1.data.place)] = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                AutoLocalize = false,
                Text = v4,
                Font = Enum.Font.Arial,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.fromScale(0.12, 0.1),
                Size = UDim2.fromScale(0.68, 0.8),
                TextXAlignment = Enum.TextXAlignment.Left
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0.05, 0)
                }),
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = Color3.fromRGB(0, 0, 0)
                })
            }),
            ["ScriptLeaderboardScore_" .. tostring(p1.data.place)] = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                AutoLocalize = false,
                Text = tostring(v2),
                Font = Enum.Font.Arial,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.fromScale(0.8, 0.1),
                Size = UDim2.fromScale(0.2, 0.8),
                TextXAlignment = Enum.TextXAlignment.Right
            }, {
                src.createElement("UIPadding", {
                    PaddingRight = UDim.new(0.075, 0)
                }),
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = Color3.fromRGB(0, 0, 0)
                })
            })
        })
    })
end

return {
    ScriptLeaderboardRow = src2.new(src)(v1)
}
