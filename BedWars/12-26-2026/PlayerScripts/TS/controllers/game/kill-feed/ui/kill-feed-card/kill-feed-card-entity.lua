-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "bw-player-render")
local BWPlayerRender, PlayerRenderFallbackMode = v1.BWPlayerRender, v1.PlayerRenderFallbackMode
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local WINTER_CROWN_THEME_COLOR = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WINTER_CROWN_THEME_COLOR
local CROWN_SOLID = BedwarsImageId.CROWN_SOLID
local v2 = if DeviceUtil.isSmallScreen() then 4 else 6
local t1 = {
    Color3.fromRGB(110, 135, 155),
    Color3.fromRGB(64, 80, 94)
}

local function v3(p1, p2) -- line: 20
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), Players (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy), WINTER_CROWN_THEME_COLOR (copy), CROWN_SOLID (copy), t1 (copy), v2 (copy)
    local _ = p2.useState
    local teamId = p1.Entity.teamId
    local v4 = if teamId == "" or not teamId then nil else KnitClient.Controllers.TeamController:getTeamById(p1.Entity.teamId)
    local v5 = p1.Entity.winterCrown == "king" and p1.Entity.userId ~= nil
    local v6 = p1.Entity.winterCrown == "crown"
    local v7 = not DeviceUtil.isHoarceKat() and Players.LocalPlayer.UserId == p1.Entity.userId
    local t2 = {
        Color3.fromRGB(62, 174, 255),
        Color3.fromRGB(42, 113, 165)
    }

    if v6 then
        t2 = t1
    elseif v7 then
        t2 = {
            Color3.fromRGB(255, 213, 62),
            Color3.fromRGB(165, 131, 42)
        }
    else
        local teamId = p1.Entity.teamId
        local v8 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v8 ~= nil then
            v8 = v8.id
        end

        if teamId ~= v8 then
            t2 = {
                Color3.fromRGB(255, 62, 62),
                Color3.fromRGB(164, 39, 39)
            }
        end
    end

    local t3 = {
        AutomaticSize = "X",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = ColorUtil.WHITE,
        LayoutOrder = p1.Position == "left" and 1 or 3
    }
    local t5 = {
        src.createElement("UIGradient", {
            Rotation = p1.Position == "left" and 180 or 0,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, t2[1]),
                ColorSequenceKeypoint.new(1, t2[2])
            })
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 0)
        })
    }
    local v9 = #t5

    v4 = v4 and src.createFragment({
        TeamIndicator = src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.new(0, 4, 1, 0),
            BackgroundColor3 = v4.color,
            LayoutOrder = p1.Position == "left" and 1 or 5
        })
    })

    if v4 then
        t5[v9 + 1] = v4
    end

    local v10 = #t5
    local v11 = p1.Entity.userId ~= nil and src.createFragment({
        EntityImage = src.createElement(BWPlayerRender, {
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            FallbackMode = PlayerRenderFallbackMode.KIT,
            PlayerUserId = p1.Entity.userId,
            Size = UDim2.fromScale(1, 1),
            LayoutOrder = p1.Position == "left" and 2 or 4
        })
    })

    if v11 then
        t5[v10 + 1] = v11
    end

    local v12 = #t5
    local v13 = p1.Entity.icon ~= nil and src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = p1.Entity.icon,
        LayoutOrder = p1.Position == "left" and 2 or 4
    })

    if v13 then
        t5[v12 + 1] = v13
    end

    local v14 = #t5

    t5[v14 + 1] = src.createElement(Empty, {
        AutomaticSize = "X",
        BorderSizePixel = 0,
        LayoutOrder = 3,
        Size = UDim2.fromScale(0, 0.9)
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, DeviceUtil.isSmallScreen() and 2 or 6),
            PaddingBottom = UDim.new(0, DeviceUtil.isSmallScreen() and 2 or 6),
            PaddingLeft = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 8),
            PaddingRight = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 8)
        }),
        EntityName = src.createElement("TextLabel", {
            TextScaled = true,
            AutomaticSize = "X",
            AutoLocalize = false,
            SizeConstraint = "RelativeYY",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            TextTransparency = 1,
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.fromScale(0, 1),
            Text = p1.Entity.name,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.GothamBold,
            TextXAlignment = if p1.Position == "left" then Enum.TextXAlignment.Left else Enum.TextXAlignment.Right
        })
    })
    v5 = v5 and src.createFragment({
        CrownBadge = src.createElement(Empty, {
            AutomaticSize = "X",
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0, 1),
            LayoutOrder = p1.Position == "left" and 4 or 2
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, if p1.Position == "left" then 0 else v2),
                PaddingRight = UDim.new(0, if p1.Position == "left" then v2 else 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder"
            }),
            CrownBadgeIcon = src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                ScaleType = "Fit",
                ImageTransparency = 1,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.6, 0.6),
                Image = CROWN_SOLID,
                ImageColor3 = WINTER_CROWN_THEME_COLOR
            })
        })
    })

    if v5 then
        t5[v14 + 2] = v5
    end

    return src.createFragment({
        KillerSection = src.createElement("Frame", t3, t5)
    })
end

return {
    KillFeedCardEntity = src2.new(src)(v3)
}
