-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local PlacementScoreCard = RuntimeLib.import(script, script.Parent, "placement-score-card").PlacementScoreCard

local function v1(p1, p2) -- line: 16
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), Players (copy), ClientSyncEvents (copy), MatchState (copy), GamePlayerUtil (copy), PlacementScoreCard (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2

    for v3, v4 in p1.teamScores do
        local _ = v3 - 1
        local teamId = v4.teamId
        local localTeam = p1.localTeam

        if localTeam ~= nil then
            localTeam = localTeam.id
        end

        if teamId == localTeam == true then
            v2 = v4
            break
        end

        v2 = nil
    end

    if v2 ~= nil then
        v2 = v2.score
    end

    local n1 = -1

    for v5, v6 in p1.teamScores do
        local _ = v5 - 1
        local teamId = v6.teamId
        local localTeam = p1.localTeam

        if localTeam ~= nil then
            localTeam = localTeam.id
        end

        if teamId == localTeam == true then
            n1 = v5 - 1
            break
        end
    end

    local v7 = n1 + 1
    local v8 = src.createRef()

    useEffect(function() -- line: 62
        -- upvalues: v8 (copy), ClientSyncEvents (copy), MatchState (copy)
        ClientSyncEvents.MatchStateChange:connect(function(p3) -- line: 63
            -- upvalues: v8 (copy), MatchState (copy)
            if p3.matchState ~= MatchState.POST then
                return nil
            end

            local v9 = v8:getValue()

            if v9 then
                v9.Position = UDim2.fromScale(0.5, 0.05)
            end
        end)
    end, {})

    local teamScores = p1.teamScores

    local function v10(p4, p5) -- line: 74
        -- upvalues: p1 (copy), src (copy), Players (copy), GamePlayerUtil (copy), PlacementScoreCard (copy)
        local teamId, score = p4.teamId, p4.score

        if p5 + 1 > 3 then
            return nil
        end

        local v11

        for v12, v13 in p1.teams do
            local _ = v12 - 1

            if v13.id == tostring(teamId) == true then
                v11 = v13
                break
            end

            v11 = nil
        end

        if not v11 then
            return nil
        end

        local localTeam = p1.localTeam

        if localTeam ~= nil then
            localTeam = localTeam.id
        end

        local v14 = localTeam == tostring(teamId)
        local name = v11.name
        local n2 = 0

        for _ in v11.members do
            n2 += 1
        end

        local PlayerByUserId

        if n2 == 1 then
            local t1 = {}
            local v15 = #t1

            for v16, v17 in v11.members do
                v15 += 1
                t1[v15] = { v16, v17 }
            end

            local v18 = t1[1]
            local v19 = v18[1]
            local v20 = v18[2]

            PlayerByUserId = Players:GetPlayerByUserId(v19)
            name = if PlayerByUserId then GamePlayerUtil.getGamePlayer(PlayerByUserId):getDisplayName() else v20.displayName
        end

        return src.createElement(PlacementScoreCard, {
            Name = name,
            TeamColor = v11.color,
            Score = score,
            Placement = p5 + 1,
            MainPlayer = PlayerByUserId,
            IsLocalTeam = v14,
            ShowMaxScore = p1.showMaxScore
        })
    end

    local t2 = {}
    local n3 = 0

    for v21, v22 in teamScores do
        local v23 = v10(v22, v21 - 1, teamScores)

        if v23 ~= nil then
            n3 += 1
            t2[n3] = v23
        end
    end

    local t3 = {
        Size = p1.Size or UDim2.fromScale(1, 0.79),
        AutomaticSize = "Y",
        LayoutOrder = 1,
        [src.Ref] = v8
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        })
    }
    local v24 = #t4

    for v25, v26 in t2 do
        t4[v24 + v25] = v26
    end

    local v27 = #t4
    local v28 = v7 > 3

    if v28 then
        local t5 = {
            Name = if DeviceUtil.isHoarceKat() then "Me" else GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getDisplayName()
        }
        local localTeam = p1.localTeam

        if localTeam ~= nil then
            localTeam = localTeam.color
        end

        t5.TeamColor = if localTeam == nil then ColorUtil.WHITE else localTeam

        if v2 == nil then
            v2 = 0
        end

        t5.Score = v2
        t5.Placement = v7
        t5.MainPlayer = if DeviceUtil.isHoarceKat() then nil else Players.LocalPlayer
        t5.IsLocalTeam = true
        t5.ShowMaxScore = p1.showMaxScore
        v28 = src.createElement(PlacementScoreCard, t5)
    end

    if v28 then
        t4[v27 + 1] = v28
    end

    return src.createFragment({
        PlacementScores = src.createElement(Empty, t3, t4)
    })
end

local v29 = src2.new(src)(v1)

return {
    PlacementScores = src3.connect(function(p6, p7) -- line: 199
        local t6 = {}

        for v30, v31 in p7 do
            t6[v30] = v31
        end

        local teamScores = p6.Game.teamScores

        local function v32(p8, p9) -- line: 206
            return p8.teamId < p9.teamId
        end

        table.sort(teamScores, v32)

        local function v33(p10, p11) -- line: 210
            if not p10 then
                return false
            end

            if not p11 then
                return true
            end

            local score = p10.score

            if score == nil then
                score = 0
            end

            local score2 = p11.score

            if score2 == nil then
                score2 = 0
            end

            return score2 < score
        end

        table.sort(teamScores, v33)
        t6.teamScores = teamScores
        t6.teams = p6.Game.teams
        t6.localTeam = p6.Game.myTeam

        return t6
    end)(v29)
}
