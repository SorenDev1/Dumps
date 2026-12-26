-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, SlideIn = out.DarkBackground, out.DeviceUtil, out.SlideIn
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local TournamentDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-types").TournamentDivision
local TournamentAppBracketPage = RuntimeLib.import(script, script.Parent, "bracket-page", "tournament-app-bracket-page").TournamentAppBracketPage
local TournamentAppIncomingInvitesPage = RuntimeLib.import(script, script.Parent, "incoming-invites-page", "tournament-app-incoming-invites-page").TournamentAppIncomingInvitesPage
local TournamentAppInfoPage = RuntimeLib.import(script, script.Parent, "info-page", "tournament-app-info-page").TournamentAppInfoPage
local TournamentAppOutboundInvitePage = RuntimeLib.import(script, script.Parent, "outbound-invites-page", "tournament-app-outbound-invites-page").TournamentAppOutboundInvitePage
local TournamentAppTeamPage = RuntimeLib.import(script, script.Parent, "team-page", "tournament-app-team-page").TournamentAppTeamPage
local TournamentCreateTeamPage = RuntimeLib.import(script, script.Parent, "team-page", "tournament-create-team-page").TournamentCreateTeamPage
local TournamentAppHeader = RuntimeLib.import(script, script.Parent, "tournament-app-header").TournamentAppHeader
local TournamentAppTab = RuntimeLib.import(script, script.Parent, "tournament-app-types").TournamentAppTab

local function v2(p1, p2) -- line: 24
    -- upvalues: DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), v1 (copy), src (copy), RunService (copy), EmoteType (copy), TournamentDivision (copy), TournamentAppBracketPage (copy), TournamentAppIncomingInvitesPage (copy), TournamentAppInfoPage (copy), TournamentAppOutboundInvitePage (copy), TournamentAppTeamPage (copy), TournamentCreateTeamPage (copy), TournamentAppHeader (copy), TournamentAppTab (copy)
    local useState, _ = p2.useState, p2.useEffect
    local TeamData = if RunService:IsStudio() then nil else p1.TeamData
    local v3, v4 = useState(TournamentAppTab.TEAM)

    local function v5(p3) -- line: 31
        -- upvalues: v4 (copy)
        v4(p3)
    end

    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 20,
        IgnoreGuiInset = not DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local v6 = #t2
    local t3 = {}
    local _ = #t3
    local t4 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Modal = true,
        AutoButtonColor = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.7, 0.8),
        BackgroundColor3 = Color3.fromHex("403E74")
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(TournamentAppHeader, {
            AppId = p1.AppId,
            SelectedTab = v3,
            SelectTabButton = v5
        })
    }
    local v7 = #t5
    local v8 = v3 == TournamentAppTab.INFO and src.createElement(TournamentAppInfoPage)

    if v8 then
        t5[v7 + 1] = v8
    end

    local v9 = #t5
    local v10 = v3 == TournamentAppTab.TEAM and (if TeamData then src.createElement(TournamentAppTeamPage, {
        TeamName = TeamData.TeamName,
        TeamIcon = TeamData.TeamIcon,
        TeamId = TeamData.TeamId,
        TeamLeader = TeamData.TeamLeader,
        TeamMembers = TeamData.TeamMembers,
        Region = TeamData.Region,
        Division = TeamData.Division,
        Emotes = p1.Emotes
    }) else src.createElement(TournamentCreateTeamPage))

    if v10 then
        t5[v9 + 1] = v10
    end

    local v11 = #t5
    local v12 = v3 == TournamentAppTab.BRACKET and src.createElement(TournamentAppBracketPage, {
        inATeam = not not TeamData
    })

    if v12 then
        t5[v11 + 1] = v12
    end

    local v13 = #t5
    local v14 = v3 == TournamentAppTab.INVITES and src.createElement(TournamentAppIncomingInvitesPage, {
        Invites = if RunService:IsStudio() then {
            {
                teamId = "10240120401240124",
                teamName = "Aery Gamers",
                teamTag = "AG",
                invitingPlayer = 14124124,
                weekId = "3",
                teamIcon = EmoteType.ACADEMY_AERY_GL,
                division = TournamentDivision.Division_I
            }
        } else v1.values(p1.incomingTournamentInvites)
    })

    if v14 then
        t5[v13 + 1] = v14
    end

    local v15 = #t5
    local v16 = v3 == TournamentAppTab.OUTBOUND_INVITES

    if v16 then
        local TeamData = p1.TeamData

        if TeamData ~= nil then
            TeamData = TeamData.OutboundInvites
        end

        if TeamData == nil then
            TeamData = {}
        end

        local t8 = {
            OutboundInvites = TeamData
        }

        v16 = src.createElement(TournamentAppOutboundInvitePage, t8)
    end

    if v16 then
        t5[v15 + 1] = v16
    end

    t3.AppBackground = src.createElement("ImageButton", t4, t5)
    t2[v6 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createFragment({
        TournamentTeamApp = src.createElement("ScreenGui", t1, t2)
    })
end

local v17 = src2.new(src)(v2)

return {
    TournamentApp = src3.connect(function(p4, p5) -- line: 134
        -- upvalues: Players (copy)
        local myTeamId = p4.Tournament.myTeamId
        local myTeamRegion
        local v18 = myTeamId

        if myTeamId == "" then
        elseif myTeamId then
            local myTeamName = p4.Tournament.myTeamName

            v18 = myTeamName

            if myTeamName == "" then
            elseif myTeamName then
                local myTeamIcon = p4.Tournament.myTeamIcon

                if myTeamIcon then
                    local myTeamLeader = p4.Tournament.myTeamLeader

                    v18 = myTeamLeader

                    if myTeamLeader == 0 then
                    elseif myTeamLeader == myTeamLeader and myTeamLeader then
                        myTeamRegion = p4.Tournament.myTeamRegion and p4.Tournament.myTeamDivision and p4.Tournament.outboundTournamentInvites
                        v18 = myTeamRegion
                    end
                else
                    v18 = myTeamIcon
                end
            end
        end

        if v18 ~= 0 and v18 == v18 and v18 ~= "" and v18 then
            local t9 = {}

            for v19, v20 in p5 do
                t9[v19] = v20
            end

            t9.Emotes = if p4.Tournament.myTeamLeader == Players.LocalPlayer.UserId then p4.Locker.emotes else nil
            t9.TeamData = {
                TeamId = p4.Tournament.myTeamId,
                TeamName = p4.Tournament.myTeamName,
                TeamIcon = p4.Tournament.myTeamIcon,
                TeamLeader = p4.Tournament.myTeamLeader,
                TeamMembers = p4.Tournament.myTeamMembers or {},
                Region = p4.Tournament.myTeamRegion,
                Division = p4.Tournament.myTeamDivision,
                OutboundInvites = p4.Tournament.outboundTournamentInvites
            }
            t9.incomingTournamentInvites = p4.Tournament.incomingTournamentInvites

            return t9
        end

        local t11 = {}

        for v21, v22 in p5 do
            t11[v21] = v22
        end

        t11.Emotes = nil
        t11.TeamData = nil
        t11.incomingTournamentInvites = p4.Tournament.incomingTournamentInvites
        t11.outboundTournamentInvites = p4.Tournament.outboundTournamentInvites

        return t11
    end)(v17)
}
