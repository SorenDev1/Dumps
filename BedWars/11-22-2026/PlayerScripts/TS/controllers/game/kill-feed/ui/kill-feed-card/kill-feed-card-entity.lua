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

local function v2(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), Players (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy)
    local _ = p2.useState
    local teamId = p1.Entity.teamId
    local v3 = if teamId == "" or not teamId then nil else KnitClient.Controllers.TeamController:getTeamById(p1.Entity.teamId)
    local v4 = not DeviceUtil.isHoarceKat() and Players.LocalPlayer.UserId == p1.Entity.userId
    local t1 = {
        Color3.fromRGB(62, 174, 255),
        Color3.fromRGB(42, 113, 165)
    }

    if v4 then
        t1 = {
            Color3.fromRGB(255, 213, 62),
            Color3.fromRGB(165, 131, 42)
        }
    else
        local teamId = p1.Entity.teamId
        local v5 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v5 ~= nil then
            v5 = v5.id
        end

        if teamId ~= v5 then
            t1 = {
                Color3.fromRGB(255, 62, 62),
                Color3.fromRGB(164, 39, 39)
            }
        end
    end

    local t2 = {
        AutomaticSize = "X",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = ColorUtil.WHITE,
        LayoutOrder = p1.Position == "left" and 1 or 3
    }
    local t4 = {
        src.createElement("UIGradient", {
            Rotation = p1.Position == "left" and 180 or 0,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, t1[1]),
                ColorSequenceKeypoint.new(1, t1[2])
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
    local v6 = #t4

    v3 = v3 and src.createFragment({
        TeamIndicator = src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.new(0, 4, 1, 0),
            BackgroundColor3 = v3.color,
            LayoutOrder = p1.Position == "left" and 1 or 5
        })
    })

    if v3 then
        t4[v6 + 1] = v3
    end

    local v7 = #t4
    local v8 = p1.Entity.userId ~= nil and src.createFragment({
        EntityImage = src.createElement(BWPlayerRender, {
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            FallbackMode = PlayerRenderFallbackMode.KIT,
            PlayerUserId = p1.Entity.userId,
            Size = UDim2.fromScale(1, 1),
            LayoutOrder = p1.Position == "left" and 2 or 4
        })
    })

    if v8 then
        t4[v7 + 1] = v8
    end

    local v9 = #t4
    local v10 = p1.Entity.icon ~= nil and src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = p1.Entity.icon,
        LayoutOrder = p1.Position == "left" and 2 or 4
    })

    if v10 then
        t4[v9 + 1] = v10
    end

    t4[#t4 + 1] = src.createElement(Empty, {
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

    return src.createFragment({
        KillerSection = src.createElement("Frame", t2, t4)
    })
end

return {
    KillFeedCardEntity = src2.new(src)(v2)
}
