-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent.Parent, "top-bar-theme").TopBarTheme

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), src (copy), BedwarsImageId (copy), TopBarCard (copy), TopBarTheme (copy)
    local _ = p2.useState
    local TeamScores = p1.TeamScores

    local function v2(p3, _) -- line: 15
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy), BedwarsImageId (copy), TopBarCard (copy), TopBarTheme (copy)
        local v3

        for v4, v5 in p1.Teams do
            local _ = v4 - 1

            if v5.id == p3.teamId == true then
                v3 = v5
                break
            end

            v3 = nil
        end

        local MyTeam = p1.MyTeam

        if MyTeam ~= nil then
            MyTeam = MyTeam.id
        end

        local v6 = MyTeam == (if v3 == nil then v3 else v3.id)
        local v7 = if v3 == nil then v3 else v3.color

        if v7 == nil then
            v7 = ColorUtil.WHITE
        end

        local t1 = {}
        local n1 = 1
        local v8 = false

        while true do
            if v8 then
                n1 += 1
            else
                v8 = true
            end

            if not (n1 <= 5) then
                break
            end

            local t2 = {
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsImageId.CIRCLE_SOLID
            }

            t2.ImageColor3 = if not (n1 <= p3.score) then ColorUtil.WHITE elseif v3 == nil then v3 else v3.color
            t2.ImageTransparency = 0.4
            t2.BackgroundTransparency = 1
            table.insert(t1, (src.createFragment({
                [n1] = src.createElement("ImageLabel", t2)
            })))
        end

        local t3 = {
            LayoutOrder = p1.LayoutOrder
        }
        local t4 = {}
        local _ = #t4
        local t5 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X
        }
        local t6 = {}
        local v10 = #t6
        local t7 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(18, 18),
            LayoutOrder = p1.LayoutOrder
        }
        local t9 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = if v6 then ColorUtil.WHITE else ColorUtil.darken(v7, 0.7)
            })
        }
        local v12 = #t9
        local t10 = {
            Size = UDim2.fromScale(1, 1)
        }

        t10.BackgroundColor3 = if v3 == nil then v3 else v3.color
        t10.BackgroundTransparency = 0
        t10.BorderSizePixel = 0
        t10.ZIndex = 99

        local t11 = {}
        local v13 = #t11
        local t12 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }

        if v3 ~= nil then
            v3 = string.split(v3.name, "")[1]
        end

        t12.Text = tostring(v3)
        t12.FontFace = TopBarTheme.fontFace
        t12.TextSize = 16
        t12.TextColor3 = Color3.fromRGB(255, 255, 255)
        t12.TextStrokeColor3 = ColorUtil.BLACK
        t12.TextStrokeTransparency = 0
        t12.ZIndex = 100
        t11.NumTeamMembers = src.createElement("TextLabel", t12)
        t11[v13 + 1] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })
        t9[v12 + 1] = src.createElement("Frame", t10, t11)
        t9[v12 + 2] = src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })

        for v14, v15 in t1 do
            t9[v12 + 2 + v14] = v15
        end

        t6[v10 + 1] = src.createElement("Frame", t7, t9)
        t4.HudTeaScoreWrapper = src.createElement("Frame", t5, t6)

        return src.createElement(TopBarCard, t3, t4)
    end

    local v17 = table.create(#TeamScores)

    for v18, v19 in TeamScores do
        v17[v18] = v2(v19, v18 - 1, TeamScores)
    end

    local t13 = {}
    local v20 = #t13

    for v21, v22 in v17 do
        t13[v20 + v21] = v22
    end

    return src.createFragment(t13)
end

local v23 = src2.new(src)(v1)

return {
    HudTeamBridgeDuelScores = src3.connect(function(p5, p6) -- line: 178
        local t14 = {}

        for v24, v25 in p6 do
            t14[v24] = v25
        end

        t14.Teams = p5.Game.teams
        t14.TeamScores = p5.Game.teamScores
        t14.MyTeam = p5.Game.myTeam

        return t14
    end)(v23)
}
