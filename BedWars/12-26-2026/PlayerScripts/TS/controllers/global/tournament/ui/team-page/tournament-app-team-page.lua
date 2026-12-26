-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local TournamentAppEmotePopup = RuntimeLib.import(script, script.Parent, "emote-popup", "tournament-app-emote-popup").TournamentAppEmotePopup
local TournamentTeamHeader = RuntimeLib.import(script, script.Parent, "tournament-team-header").TournamentTeamHeader
local TournamentTeamMembers = RuntimeLib.import(script, script.Parent, "tournament-team-members").TournamentTeamMembers
local TournamentTeamSchedule = RuntimeLib.import(script, script.Parent, "tournament-team-schedule").TournamentTeamSchedule

local function v1(p1, p2) -- line: 15
    -- upvalues: RuntimeLib (copy), Empty (copy), KnitClient (copy), src (copy), Players (copy), RunService (copy), EmoteMeta (copy), TournamentAppEmotePopup (copy), TournamentTeamHeader (copy), TournamentTeamMembers (copy), TournamentTeamSchedule (copy)
    local v2, v3 = p2.useState(false)
    local v4 = RuntimeLib.async(function(p3) -- line: 18
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.TournamentTeamController:updateTournamentTeamIcon(p3)
    end)
    local t1 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.9)
    }
    local t2 = {}
    local v5 = #t2

    v2 = v2 and src.createElement(TournamentAppEmotePopup, {
        onClose = function() -- onClose | line: 28
            -- upvalues: v3 (copy)
            return v3(false)
        end,
        onSetIcon = v4
    })

    if v2 then
        t2[v5 + 1] = v2
    end

    local _ = #t2
    local createElement = src.createElement
    local t4 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        (src.createElement(TournamentTeamSchedule, {
            region = p1.Region
        }))
    }
    local createElement2 = src.createElement
    local t6 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, 1),
        BackgroundColor3 = Color3.fromHex("403E74")
    }
    local v6 = src.createElement("UIGradient", {
        Rotation = 60,
        Transparency = NumberSequence.new(0.6, 1),
        Color = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromHex("585497"))
    })
    local v7 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ImageTransparency = 0.96,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 1),
        Image = EmoteMeta[p1.TeamIcon].image,
        ScaleType = Enum.ScaleType.Fit
    })
    local createElement3 = src.createElement
    local t7 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local v8 = src.createElement("UIListLayout", {
        FillDirection = "Vertical",
        HorizontalAlignment = "Center",
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0.01, 0)
    })
    local createElement4 = src.createElement
    local t8 = {
        TeamId = p1.TeamId,
        TeamName = p1.TeamName,
        TeamIcon = p1.TeamIcon,
        Region = p1.Region,
        Division = p1.Division
    }
    local v9 = not not (RunService:IsStudio() or Players.LocalPlayer.UserId == p1.TeamLeader)
    local t9 = {}

    t8.IsLocalLeader = v9
    t8.Emotes = p1.Emotes

    function t8.SetOpenEmoteSelectionScreen() -- line: 86
        -- upvalues: v3 (copy)
        v3(true)
    end

    local v10 = createElement4(TournamentTeamHeader, t8)

    t9[1] = v8
    t9[2] = v10

    local v11 = src.createElement("Frame", {
        BackgroundTransparency = 0.75,
        BorderSizePixel = 0,
        LayoutOrder = 3,
        ZIndex = 3,
        Size = UDim2.fromScale(0.95, 0.003),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    })

    t9.Line = v11

    local createElement5 = src.createElement
    local t10 = {
        TeamId = p1.TeamId,
        TeamLeader = p1.TeamLeader,
        TeamMembers = p1.TeamMembers
    }

    t5["Left Side - Team Info"] = createElement2("Frame", t6, {
        Gradient = v6,
        TeamIconBackground = v7,
        createElement3(Empty, t7, {
            [1] = v8,
            [2] = v10,
            Line = v11,
            t9[1],
            t9[2],
            createElement5(TournamentTeamMembers, t10)
        })
    })
    t2.TeamContentHolder = createElement(Empty, t4, t5)

    return src.createFragment({
        ["App Content - Team"] = src.createElement(Empty, t1, t2)
    })
end

return {
    TournamentAppTeamPage = src2.new(src)(v1)
}
