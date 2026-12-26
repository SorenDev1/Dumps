-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameHudWidget = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game-hud", "game-hud-widget").GameHudWidget
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent, "top-bar-theme").TopBarTheme
local HudAlivePlayerCounts = RuntimeLib.import(script, script.Parent, "hud-alive-player-counts").HudAlivePlayerCounts
local HudBedHealth = RuntimeLib.import(script, script.Parent, "hud-bed-health").HudBedHealth
local HudEventTimer = RuntimeLib.import(script, script.Parent, "hud-event-timer").HudEventTimer
local HudLocalKills = RuntimeLib.import(script, script.Parent, "hud-local-kills").HudLocalKills
local HudLuckyBlockLuckHud = RuntimeLib.import(script, script.Parent, "hud-lucky-block-luck").HudLuckyBlockLuckHud
local HudMatchTimer = RuntimeLib.import(script, script.Parent, "hud-match-timer").HudMatchTimer
local HudTeamBridgeDuelScores = RuntimeLib.import(script, script.Parent, "hud-team-bridge-duel-scores", "hud-team-bridge-duel-scores").HudTeamBridgeDuelScores
local HudTeamScores = RuntimeLib.import(script, script.Parent, "hud-team-scores", "hud-team-scores").HudTeamScores
local HudTeamBeds = RuntimeLib.import(script, script.Parent, "hud-teams", "hud-beds").HudTeamBeds

local function isBedHudEnabled(p1) -- line: 28
    -- upvalues: GameHudWidget (copy), GameType (copy)
    local v1 = p1.game == GameType.BEDWARS

    if v1 then
        return v1
    end

    local hudWidgets = p1.hudWidgets

    if hudWidgets ~= nil then
        local BEDS = GameHudWidget.BEDS

        hudWidgets = table.find(hudWidgets, BEDS) ~= nil
    end

    return hudWidgets == true
end

local function v2(p2, p3) -- line: 40
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), src (copy), ClientSyncEvents (copy), GameHudWidget (copy), GameType (copy), QueueMeta (copy), QueueType (copy), MatchState (copy), TopBarCard (copy), TopBarTheme (copy), HudAlivePlayerCounts (copy), HudBedHealth (copy), HudEventTimer (copy), HudLocalKills (copy), HudLuckyBlockLuckHud (copy), HudMatchTimer (copy), HudTeamBridgeDuelScores (copy), HudTeamScores (copy), HudTeamBeds (copy)
    local _, useState, useEffect = p3.useMemo, p3.useState, p3.useEffect
    local v3 = if DeviceUtil.isHoarceKat() then QueueType.SKYWARS_TO2 else p2.QueueType or QueueType.BEDWARS_TEST
    local v4 = if DeviceUtil.isHoarceKat() then QueueMeta[v3] else Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-client-controller@LobbyClientController"):getQueueMeta(v3)
    local teams = v4.teams
    local v5 = DeviceUtil.isMobileControls()
    local v6 = v4.game == GameType.BEDWARS

    if not v6 then
        local hudWidgets = v4.hudWidgets

        if hudWidgets ~= nil then
            local BEDS = GameHudWidget.BEDS

            hudWidgets = table.find(hudWidgets, BEDS) ~= nil
        end

        v6 = hudWidgets == true
    end

    local v7, v8 = useState(not DeviceUtil.isHoarceKat() and KnitClient.Controllers.MatchController:getMatchState() == MatchState.POST)

    useEffect(function() -- line: 50
        -- upvalues: v8 (copy), ClientSyncEvents (copy), MatchState (copy)
        ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 51
            -- upvalues: v8 (copy), MatchState (copy)
            if p4.matchState == MatchState.POST then
                v8(true)
            end
        end)
    end, {})

    local t1 = {}
    local v9 = #t1
    local v10 = v4.winConInfoHud ~= nil and not v7 and src.createElement(TopBarCard, {
        LayoutOrder = 0,
        BackgroundColor3 = ColorUtil.hexColor(16755200)
    }, {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextSize = 16,
            Text = v4.winConInfoHud,
            AutomaticSize = Enum.AutomaticSize.X,
            FontFace = TopBarTheme.fontFace,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE
        })
    })

    if v10 then
        t1[v9 + 1] = v10
    end

    local v11 = #t1
    local luckyBlock = v4.luckyBlock

    if luckyBlock ~= nil then
        luckyBlock = luckyBlock.luckSystem
    end

    local v12 = luckyBlock and not v7 and src.createElement(HudLuckyBlockLuckHud, {
        LayoutOrder = 0
    })

    if v12 then
        t1[v11 + 1] = v12
    end

    local v13 = #t1
    local v14 = not v7 and src.createElement(HudEventTimer, {
        LayoutOrder = 1
    })

    if v14 then
        t1[v13 + 1] = v14
    end

    local v15 = #t1
    local v16 = not v7

    if v16 then
        local t2 = {
            LayoutOrder = 2,
            Gap = v5 and 6 or 12
        }
        local t3 = {}
        local v17 = #t3
        local v18 = v6 and src.createElement(HudBedHealth, {
            AppId = "HudBedHealth",
            Inline = true
        })

        if v18 then
            t3[v17 + 1] = v18
        end

        local v19 = #t3

        t3[v19 + 1] = src.createElement(HudMatchTimer, {
            LayoutOrder = 2,
            Inline = true
        })
        t3[v19 + 2] = src.createElement(HudLocalKills, {
            AppId = "HudKillsApp",
            LayoutOrder = 3,
            Inline = true,
            LocalPlayerId = p2.LocalPlayerId
        })

        local v20 = v6 and src.createElement(HudTeamBeds, {
            LayoutOrder = 4,
            Inline = true,
            Teams = teams,
            TwoRows = p2.TwoTeamRows
        })

        if v20 then
            t3[v19 + 3] = v20
        end

        v16 = src.createFragment({
            MatchStats = src.createElement(TopBarCard, t2, t3)
        })
    end

    if v16 then
        t1[v15 + 1] = v16
    end

    local v21 = #t1
    local hudWidgets = v4.hudWidgets

    if hudWidgets ~= nil then
        local ALIVE_PLAYERS = GameHudWidget.ALIVE_PLAYERS

        hudWidgets = table.find(hudWidgets, ALIVE_PLAYERS) ~= nil
    end

    local v22 = hudWidgets and not v7 and src.createElement(HudAlivePlayerCounts, {
        LayoutOrder = 4
    })

    if v22 then
        t1[v21 + 1] = v22
    end

    local v23 = #t1
    local hudWidgets2 = v4.hudWidgets

    if hudWidgets2 ~= nil then
        local SCORE = GameHudWidget.SCORE

        hudWidgets2 = table.find(hudWidgets2, SCORE) ~= nil
    end

    local v24 = hudWidgets2 and src.createElement(HudTeamScores, {
        LayoutOrder = 4
    })

    if v24 then
        t1[v23 + 1] = v24
    end

    local v25 = #t1
    local hudWidgets3 = v4.hudWidgets

    if hudWidgets3 ~= nil then
        local BRIDGE_DUEL_SCORE = GameHudWidget.BRIDGE_DUEL_SCORE

        hudWidgets3 = table.find(hudWidgets3, BRIDGE_DUEL_SCORE) ~= nil
    end

    local v26 = hudWidgets3 and not v5 and src.createElement(HudTeamBridgeDuelScores, {
        LayoutOrder = 4
    })

    if v26 then
        t1[v25 + 1] = v26
    end

    local _ = #t1

    return src.createFragment(t1)
end

local v27 = src2.new(src)(v2)

return {
    isBedHudEnabled = isBedHudEnabled,
    TopBarGameApp = src3.connect(function(p5, p6) -- line: 190
        local t4 = {}

        for v28, v29 in p6 do
            t4[v28] = v29
        end

        t4.QueueType = p5.Game.queueType
        t4.CustomMatchMapSaveInfoDto = p5.CustomMatch.mapSaveData
        t4.IsCustom = p5.Game.customMatch ~= nil

        return t4
    end)(v27)
}
