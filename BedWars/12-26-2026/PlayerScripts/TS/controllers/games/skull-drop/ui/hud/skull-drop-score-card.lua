-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, PlayerRender = out.ColorUtil, out.DeviceUtil, out.Empty, out.PlayerRender
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1) -- line: 13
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

local function v2(p2, p3) -- line: 25
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), PlayerRender (copy), src (copy), BalanceFile (copy), BedwarsImageId (copy), Theme (copy)
    local _, _ = p3.useState, p3.useEffect
    local t1 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.darken(p2.TeamColor, 0.8),
        BackgroundTransparency = p2.Eliminated and 0.6 or 0
    }
    local LayoutOrder = p2.LayoutOrder

    t1.LayoutOrder = if LayoutOrder == nil then p2.Placement else LayoutOrder

    local v3 = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 2.24
    })
    local v4 = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.25, 0)
    })
    local v5 = src.createElement("UIStroke", {
        Color = if p2.IsLocalTeam then ColorUtil.WHITE else ColorUtil.brighten(p2.TeamColor, 0.2),
        Thickness = if DeviceUtil.isSmallScreen() then 1.5 elseif p2.IsLocalTeam then 3 else 2,
        Transparency = p2.Eliminated and 0.6 or 0
    })
    local createElement2 = src.createElement
    local t4 = {
        AutomaticSize = "XY",
        BackgroundTransparency = 1,
        TextStrokeTransparency = 0,
        Position = UDim2.fromScale(p2.Eliminated and 0.5 or 0, 0),
        AnchorPoint = Vector2.new(p2.Eliminated and 0.5 or 0.25, 0.7),
        FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size12 else Enum.FontSize.Size18,
        TextColor3 = if p2.Placement == 1 then Theme.mcYellow else Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        TextTransparency = p2.Eliminated and 0.6 or 0,
        Font = Enum.Font.GothamBlack
    }

    if p2.Eliminated then
        t4.Text = "Eliminated"
    else
        local Placement = p2.Placement

        t4.Text = if Placement == 1 then "1st"
            elseif Placement == 2 then "2nd"
            elseif Placement == 3 then "3rd"
            else "" .. tostring(Placement) .. "th"
    end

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
        ImageColor3 = Theme.mcYellow,
        ImageTransparency = p2.Eliminated and 0.6 or 0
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
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.6, 0.6) else UDim2.fromScale(0.5, 0.5),
        ImageTransparency = p2.Eliminated and 0.6 or 0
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
    local t7 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t8 = {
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
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            RichText = true,
            TextScaled = true,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.3),
            TextColor3 = Color3.fromRGB(0, 0, 0),
            Text = "<b>" .. p2.Name .. "</b>",
            TextTransparency = p2.Eliminated and 0.6 or 0.3,
            Font = Enum.Font.GothamBold
        })
    }
    local _ = #t8
    local t10 = {
        Size = UDim2.fromScale(1, 0.65),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }
    local Score, MaxScore = p2.Score, p2.MaxScore

    if MaxScore == nil then
        MaxScore = BalanceFile.HUNTER_WIN_SKULL_COUNT
    end

    t10.Text = "<b>" .. tostring(Score) .. "<font size=\"16\" transparency=\".3\">/" .. tostring(MaxScore) .. "</font></b>"
    t10.TextSize = 24
    t10.TextYAlignment = "Center"
    t10.Font = Enum.Font.Roboto
    t10.BackgroundTransparency = 1
    t10.TextTransparency = p2.Eliminated and 0.6 or 0
    t10.RichText = true
    t10.TextScaled = true
    t10.LayoutOrder = 2
    t8.Score = src.createElement("TextLabel", t10)
    t2.UserInfo = src.createElement(Empty, t7, t8)

    return src.createFragment({
        ["ScoreEntry_" .. p2.Name] = src.createElement("Frame", t1, t2)
    })
end

return {
    SkullDropScoreCard = src2.new(src)(v2)
}
