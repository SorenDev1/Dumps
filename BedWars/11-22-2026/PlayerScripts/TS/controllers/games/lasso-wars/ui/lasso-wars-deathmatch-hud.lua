-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(_, p2) -- line: 11
    -- upvalues: ColorUtil (copy), KnitClient (copy), src (copy), Players (copy), default (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = KnitClient.Controllers.TeamController:getTeams()
    local v3 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)
    local v4

    for v5, v6 in v2 do
        local _ = v5 - 1

        if v6.id ~= v3.id == true then
            v4 = v6
            break
        end

        v4 = nil
    end

    local color = v3.color
    local color2 = v4.color
    local v7 = Color3.fromHex("#BA9B6C")
    local v8, v9 = useState(0)
    local v10, v11 = useState(0)

    useEffect(function() -- line: 35
        -- upvalues: v3 (copy), v4 (ref), v9 (copy), v11 (copy), KnitClient (copy), Players (copy), default (copy)
        default.Client:Get("LassoWars_RefreshScore"):Connect(function(p3) -- line: 36
            -- upvalues: v3 (copy), v4 (ref), v9 (copy), v11 (copy), KnitClient (copy), Players (copy)
            local v12 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

            if v12 ~= nil then
                v12 = v12.id
            end

            local v13, scoreMap, id, v14

            if v12 == "" then
                v14 = true
            elseif v12 then
                v13 = p3.scoreMap[v12]
                scoreMap = p3.scoreMap
                id = if v12 == v3.id then v4.id else v3.id
                v14 = false
            else
                v14 = true
            end

            if v14 then
                return nil
            end

            local v15 = scoreMap[id]

            if v13 ~= 0 and v13 == v13 and v13 then
                v9(v13)
            end

            if v15 ~= 0 and v15 == v15 and v15 then
                v11(v15)
            end
        end)
    end, { v8, v10 })

    return src.createFragment({
        LasssoWarsDeathmatchHud = src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            HudContainer = src.createElement("Frame", {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(0.07, 0.05),
                Position = UDim2.fromScale(0.5, 0.02)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Color = ColorUtil.brighten(v7, 0.1)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                }),
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new(v7, ColorUtil.darken(v7, 0.8))
                }),
                LassoIcon = src.createElement("ImageLabel", {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Image = images.weapons.lasso.lasso_image,
                    Size = UDim2.fromScale(0.6, 2),
                    SizeConstraint = Enum.SizeConstraint.RelativeXY,
                    ScaleType = Enum.ScaleType.Fit,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.35)
                }),
                ScoreContainer = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.5)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0.3, 0)
                    }),
                    src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        TextStrokeTransparency = 0.7,
                        LayoutOrder = 1,
                        TextScaled = true,
                        Text = tostring(v8),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromScale(0.3, 1),
                        FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
                        AutomaticSize = Enum.AutomaticSize.X,
                        TextColor3 = color
                    }),
                    src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        TextStrokeTransparency = 0.7,
                        LayoutOrder = 3,
                        TextScaled = true,
                        Text = tostring(v10),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromScale(0.3, 1),
                        FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
                        AutomaticSize = Enum.AutomaticSize.X,
                        TextColor3 = color2
                    })
                })
            })
        })
    })
end

local v16 = src2.new(src)(v1)

return {
    LassoWarsDeathmatchHud = src3.connect(function(_, p5) -- line: 136
        local t6 = {}

        for v17, v18 in p5 do
            t6[v17] = v18
        end

        return t6
    end)(v16)
}
