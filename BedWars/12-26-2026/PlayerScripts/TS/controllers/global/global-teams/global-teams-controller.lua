-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GlobalTeamEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-event-meta").GlobalTeamEvents
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "GlobalTeamsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GlobalTeamsController"
    p1.localEventDataMap = {}
    p1.collectedPointsDuringMatch = 0
    p1.timedGoalPointsCollectedDuringMatch = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("GlobalTeamScoresUpdatedServerToClient"):Connect(function(p3) -- line: 33
        -- upvalues: p2 (copy), ClientStore (copy)
        p2.localEventDataMap[p3.globalTeamEventKey] = p3.globalTeamEventData
        ClientStore:dispatch({
            type = "SetEventGlobalTeamDataSingle",
            key = p3.globalTeamEventKey,
            data = p3.globalTeamEventData
        })
    end)
    default.Client:Get("GlobalTeamAddPointsToPlayerProfile"):Connect(function(p4) -- line: 45
        -- upvalues: p2 (copy)
        task.delay(1.2, function() -- line: 46
            -- upvalues: p4 (copy), p2 (copy)
            p2.collectedPointsDuringMatch += p4.points
        end)
    end)
    default.Client:Get("GlobalTeamAddTimedGoalPointsToPlayerProfile"):Connect(function(p5) -- line: 50
        -- upvalues: p2 (copy)
        task.delay(1.2, function() -- line: 51
            -- upvalues: p5 (copy), p2 (copy)
            p2.timedGoalPointsCollectedDuringMatch[p5.timedGoalKey] = p5.newPoints
        end)
    end)
    default.Client:Get("SendGlobalTeamKey"):Connect(function(p6) -- line: 58
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "SetEventGlobalTeamKeySingle",
            key = p6.globalTeamEventKey,
            data = p6.globalTeamKey
        })
    end)
end

function self.getLocalGlobalEventData(p7, p8) -- line: 67
    return p7.localEventDataMap[p8]
end

function self.getLocalGlobalTeamScore(p9, p10, p11) -- line: 72
    -- upvalues: GlobalTeamEvents (copy)
    local v3 = GlobalTeamEvents[p10]

    if not v3 then
        return nil
    end

    local v4 = p9:getLocalGlobalEventData(p10)

    if not v4 then
        return nil
    end

    if v3.useCombinedTeamScoresForRewards then
        local n1 = 0

        for _, v5 in v4.globalTeams do
            n1 += v5.score
        end

        return n1
    end

    local v6 = v4.globalTeams[p11]

    if v6 ~= nil then
        v6 = v6.score
    end

    return v6
end

function self.getLocalGlobalTeamTimedGoalScore(p12, p13, p14, p15) -- line: 101
    -- upvalues: GlobalTeamEvents (copy)
    if not GlobalTeamEvents[p13] then
        return nil
    end

    local v7 = p12:getLocalGlobalEventData(p13)

    if not v7 then
        return nil
    end

    local v8 = v7.globalTeams[p14]

    return if v8 and v8.timedGoalsData then v8.timedGoalsData[p15] else nil
end

function self.getCollectedPointsDuringMatch(p16) -- line: 120
    return p16.collectedPointsDuringMatch
end

KnitClient.CreateController(self.new())

return nil
