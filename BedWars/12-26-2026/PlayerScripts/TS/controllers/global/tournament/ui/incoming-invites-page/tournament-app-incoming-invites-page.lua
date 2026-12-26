-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AutoCanvasScrollingFrame = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AutoCanvasScrollingFrame
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local TournamentAppIncomingInviteRow = RuntimeLib.import(script, script.Parent, "tournament-app-incoming-invite-row").TournamentAppIncomingInviteRow

local function v1(p1, p2) -- line: 8
    -- upvalues: AutoCanvasScrollingFrame (copy), src (copy), BedwarsImageId (copy), TournamentAppIncomingInviteRow (copy)
    local _ = p2.useState
    local t1 = {
        LayoutOrder = 2,
        BackgroundTransparency = 0,
        BorderSizePixel = 1,
        Size = UDim2.fromScale(1, 0.9),
        BackgroundColor3 = Color3.fromHex("403E74")
    }
    local t2 = {
        Gradient = src.createElement("UIGradient", {
            Rotation = 60,
            Transparency = NumberSequence.new(0.6, 1),
            Color = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromHex("585497"))
        }),
        DecorativeBackgroundImage = src.createElement("ImageLabel", {
            ImageTransparency = 0.8,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
            Image = BedwarsImageId.TALIYAH_INVITE,
            Size = UDim2.fromScale(0.4, 0.7),
            ScaleType = Enum.ScaleType.Fit,
            Position = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(1, 1)
        })
    }
    local _ = #t2
    local t3 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.95, 0.95),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t4 = {}
    local _ = #t4
    local Invites = p1.Invites

    local function v2(p3, p4) -- line: 47
        -- upvalues: src (copy), TournamentAppIncomingInviteRow (copy)
        return src.createElement(TournamentAppIncomingInviteRow, {
            Invite = p3,
            Index = p4
        })
    end

    local v4 = table.create(#Invites)

    for v5, v6 in Invites do
        local v7 = v5 - 1

        v4[v5] = src.createElement(TournamentAppIncomingInviteRow, {
            Invite = v6,
            Index = v7
        })
    end

    local t5 = {
        ScrollingFrameProps = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7, 0.9),
            CanvasSize = UDim2.fromScale(1, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y
        }
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0.03, 0)
        })
    }
    local v8 = #t6

    for v9, v10 in v4 do
        t6[v8 + v9] = v10
    end

    t4.InvitesList = src.createElement(AutoCanvasScrollingFrame, t5, t6)
    t2.Background = src.createElement("Frame", t3, t4)

    return src.createFragment({
        ["App Content - Invites"] = src.createElement("Frame", t1, t2)
    })
end

return {
    TournamentAppIncomingInvitesPage = src2.new(src)(v1)
}
