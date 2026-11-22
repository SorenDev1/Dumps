-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, PlayerRender = out.ColorUtil, out.DeviceUtil, out.Empty, out.PlayerRender
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1) -- line: 12
    if p1 == 1 then
        return "1st"
    end

    if p1 == 2 then
        return "2nd"
    end

    if p1 == 3 then
        return "3rd"
    end

    return "" .. tostring(p1) .. "th"
end

local function v2(p2, p3) -- line: 24
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), PlayerRender (copy), src (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p3.useState
    local t1 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.darken(p2.TeamColor, 0.8),
        LayoutOrder = p2.Placement
    }
    local v3 = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 2.24
    })
    local v4 = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.25, 0)
    })
    local v5 = src.createElement("UIStroke", {
        Color = if p2.IsLocalTeam then ColorUtil.WHITE else ColorUtil.brighten(p2.TeamColor, 0.2),
        Thickness = if DeviceUtil.isSmallScreen() then 1.5 elseif p2.IsLocalTeam then 3 else 2
    })
    local createElement2 = src.createElement
    local t4 = {
        AutomaticSize = "XY",
        BackgroundTransparency = 1,
        TextStrokeTransparency = 0,
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0.25, 0.7),
        FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size12 else Enum.FontSize.Size18,
        TextColor3 = if p2.Placement == 1 then Theme.mcYellow else Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        Font = Enum.Font.GothamBlack
    }
    local Placement = p2.Placement

    t4.Text = if Placement == 1 then "1st"
        elseif Placement == 2 then "2nd"
        elseif Placement == 3 then "3rd"
        else "" .. tostring(Placement) .. "th"

    local t2 = {
        v3,
        v4,
        v5,
        Placement = createElement2("TextLabel", t4)
    }
    local v6 = #t2
    local v7 = p2.Placement == 1 and src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        ZIndex = -1,
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromScale(0.45, 0.45),
        Image = BedwarsImageId.CROWN_SOLID,
        ImageColor3 = Theme.mcYellow
    })

    if v7 then
        t2[v6 + 1] = v7
    end

    local v8 = #t2
    local v9 = p2.MainPlayer ~= nil and src.createElement(PlayerRender, {
        BackgroundTransparency = 1,
        Rotation = -5,
        Position = UDim2.fromScale(0, 0.8),
        AnchorPoint = Vector2.new(0.25, 0.5),
        PlayerUserId = p2.MainPlayer.UserId,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.6, 0.6) else UDim2.fromScale(0.5, 0.5)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v9 then
        t2[v8 + 1] = v9
    end

    local _ = #t2
    local t6 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t7 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0),
            PaddingLeft = UDim.new(0.1, 0),
            PaddingRight = UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        }),
        Name = src.createElement("TextLabel", {
            TextSize = 10,
            TextYAlignment = "Center",
            TextTransparency = 0,
            BackgroundTransparency = 1,
            TextStrokeTransparency = 0,
            TextScaled = true,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.4),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
            Text = p2.Name,
            Font = Enum.Font.GothamBlack
        })
    }
    local _ = #t7
    local t8 = {
        Size = UDim2.fromScale(1, 0.6),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    }
    local ShowMaxScore = p2.ShowMaxScore

    t8.Text = if ShowMaxScore ~= 0 and ShowMaxScore == ShowMaxScore and ShowMaxScore then tostring(p2.Score) .. "/" .. tostring(p2.ShowMaxScore) else tostring(p2.Score)
    t8.TextSize = 10
    t8.TextYAlignment = "Center"
    t8.Font = Enum.Font.GothamBlack
    t8.BackgroundTransparency = 1
    t8.TextStrokeTransparency = 0
    t8.TextScaled = true
    t8.LayoutOrder = 2
    t7.Score = src.createElement("TextLabel", t8)
    t2.UserInfo = src.createElement(Empty, t6, t7)

    return src.createFragment({
        ["ScoreEntry_" .. p2.Name] = src.createElement("Frame", t1, t2)
    })
end

return {
    PlacementScoreCard = src2.new(src)(v2)
}
