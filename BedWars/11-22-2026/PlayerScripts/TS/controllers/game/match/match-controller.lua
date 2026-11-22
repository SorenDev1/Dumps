-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "MatchController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: signal (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), default (copy), PlaceUtil (copy)
    KnitController.constructor(p1)
    p1.Name = "MatchController"
    p1.customMatchSignal = signal.new()
    p1.queueTypeSignal = signal.new()
    p1.parties = {}
    default.Client:WaitFor("MatchStateEvent"):expect():Connect(function(p2, p3, p4) -- line: 32
        -- upvalues: p1 (copy), ClientSyncEvents (copy), ClientStore (copy), PlaceUtil (copy)
        if PlaceUtil.isGameServer() then
            ClientStore:dispatch({
                type = "GameSetMatchState",
                matchState = p2
            })

            if p4 ~= nil then
                ClientStore:dispatch({
                    type = "GameSetStartTime",
                    startTime = p4
                })
            end

            if p3 ~= nil then
                ClientStore:dispatch({
                    type = "SetCustomMatchData",
                    customMatch = p3
                })
            end
        end

        task.spawn(function() -- line: 51
            -- upvalues: p2 (copy), p3 (copy), p4 (copy), p1 (copy), ClientSyncEvents (copy)
            p1.matchState = p2
            p1.customMatch = p3
            ClientSyncEvents.MatchStateChange:fire(p2, p4, p3)
            p1.customMatchSignal:Fire()
        end)
    end)
    default.Client:WaitFor("QueueTypeEvent"):expect():Connect(function(p5) -- line: 58
        -- upvalues: p1 (copy), ClientStore (copy)
        p1.queueType = p5
        ClientStore:dispatch({
            type = "GameSetQueueType",
            queueType = p5
        })
        p1.queueTypeSignal:Fire()
    end)
end

function self.KnitStart(p6) -- line: 67
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p6)
    default.Client:WaitFor("MatchPartiesUpdate"):expect():Connect(function(p7) -- line: 69
        -- upvalues: p6 (copy)
        if p7 then
            p6.parties = p7
        end
    end)
end

self.getQueueTypeAsync = RuntimeLib.async(function(p8) -- line: 75
    if not p8.queueType then
        p8.queueTypeSignal:Wait()
    end

    return p8.queueType
end)

function self.getQueueType(p9) -- line: 82
    return p9.queueType
end

function self.getMatchState(p10) -- line: 85
    return p10.matchState
end

self.getCustomMatchConfigAsync = RuntimeLib.async(function(p11) -- line: 88
    if not p11.customMatch then
        p11.customMatchSignal:Wait()
    end

    return p11.customMatch
end)

function self.getCustomMatchConfig(p12) -- line: 95
    return p12.customMatch
end

function self.getParties(p13) -- line: 98
    return p13.parties
end

function self.getPlayerParty(p14, p15) -- line: 101
    local parties = p14.parties

    local function v5(p16) -- line: 103
        -- upvalues: p15 (copy)
        local v6

        for v7, v8 in p16.members do
            local _ = v7 - 1

            if v8 == p15.UserId == true then
                v6 = v8
                break
            end

            v6 = nil
        end

        return v6 ~= nil
    end

    for v9, v10 in parties do
        if v5(v10, v9 - 1, parties) == true then
            return v10
        end
    end

    return nil
end

function self.getQueueMeta(p17) -- line: 130
    -- upvalues: getQueueMeta (copy)
    return if p17.queueType then getQueueMeta(p17.queueType) else nil
end

function self.getGameType(_) -- line: 137
    -- upvalues: Workspace (copy)
    return Workspace:GetAttribute("GameType")
end

KnitClient.CreateController(self.new())

return nil
