-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, TopBarCard = out.ColorUtil, out.TopBarCard
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), TopBarCard (copy), src (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState
    local t1 = {
        DisplayOrder = 20,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }
    local t2 = {}
    local _ = #t2
    local TeamScores = p1.TeamScores

    local function v2(p3, p4) -- line: 23
        -- upvalues: p1 (copy), ColorUtil (copy), TopBarCard (copy), src (copy), BedwarsImageId (copy), Theme (copy)
        local v3

        for v4, v5 in p1.Teams do
            local _ = v4 - 1

            if v5.id == p3.teamId == true then
                v3 = v5
                break
            end

            v3 = nil
        end

        local v6 = if v3 == nil then v3 else v3.color

        if v6 == nil then
            v6 = ColorUtil.WHITE
        end

        local MyTeam = p1.MyTeam

        if MyTeam ~= nil then
            MyTeam = MyTeam.id
        end

        local v7 = MyTeam == (if v3 == nil then v3 else v3.id)
        local t3 = {}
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

            local t4 = {
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsImageId.CIRCLE_SOLID
            }

            t4.ImageColor3 = if not (n1 <= p3.score) then ColorUtil.WHITE elseif v3 == nil then v3 else v3.color
            t4.ImageTransparency = 0.4
            t4.BackgroundTransparency = 1
            table.insert(t3, (src.createFragment({
                [n1] = src.createElement("ImageLabel", t4)
            })))
        end

        local v10 = if p4 % 2 == 0 then 0.4 else 0.6
        local t5 = {
            BackgroundTransparency = 0.4,
            Size = UDim2.new(0, 0, 0, 24),
            BackgroundColor3 = ColorUtil.BLACK,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(v10, 0, 0, Theme.topBarGuiSpacing)
        }
        local t6 = {}
        local _ = #t6
        local t7 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
            AnchorPoint = Vector2.new(0.5, 0.5)
        }
        local t8 = {}
        local v11 = #t8
        local t9 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(12, 12)
        }
        local t11 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = if v7 then ColorUtil.WHITE else ColorUtil.darken(v6, 0.7)
            })
        }
        local v13 = #t11
        local t12 = {
            Size = UDim2.fromScale(1, 1)
        }

        t12.BackgroundColor3 = if v3 == nil then v3 else v3.color
        t12.BackgroundTransparency = 0
        t12.BorderSizePixel = 0
        t12.ZIndex = 99

        local t13 = {}
        local v14 = #t13
        local t14 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }

        if v3 ~= nil then
            v3 = string.split(v3.name, "")[1]
        end

        t14.Text = "<b>" .. tostring(v3) .. "</b>"
        t14.Font = "Roboto"
        t14.TextSize = 12
        t14.RichText = true
        t14.TextColor3 = Color3.fromRGB(255, 255, 255)
        t14.TextStrokeColor3 = ColorUtil.BLACK
        t14.TextStrokeTransparency = 0
        t14.ZIndex = 100
        t13.NumTeamMembers = src.createElement("TextLabel", t14)
        t13[v14 + 1] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })
        t11[v13 + 1] = src.createElement("Frame", t12, t13)
        t11[v13 + 2] = src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        })

        for v15, v16 in t3 do
            t11[v13 + 2 + v15] = v16
        end

        t8[v11 + 1] = src.createElement("Frame", t9, t11)
        t6.BridgeDuelScoreWrapper = src.createElement("Frame", t7, t8)

        return src.createElement(TopBarCard, t5, t6)
    end

    local v17 = table.create(#TeamScores)

    for v18, v19 in TeamScores do
        v17[v18] = v2(v19, v18 - 1, TeamScores)
    end

    local t15 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.1),
        AnchorPoint = Vector2.new(0.5, 0),
        AutomaticSize = Enum.AutomaticSize.X,
        Position = UDim2.new(0.5, 0, 0, Theme.topBarTopOffset * 11)
    }
    local t16 = {}
    local v20 = #t16

    for v21, v22 in v17 do
        t16[v20 + v21] = v22
    end

    t2.BridgeDuelScores = src.createElement("Frame", t15, t16)

    return src.createFragment({
        BridgeDuelScoresGui = src.createElement("ScreenGui", t1, t2)
    })
end

local v23 = src2.new(src)(v1)

return {
    BridgeDuelScoresGui = src3.connect(function(p5, p6) -- line: 203
        local t17 = {}

        for v24, v25 in p6 do
            t17[v24] = v25
        end

        t17.Teams = p5.Game.teams
        t17.TeamScores = p5.Game.teamScores
        t17.MyTeam = p5.Game.myTeam

        return t17
    end)(v23)
}
