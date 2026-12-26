-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getCheckInSystemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "checkin-system", "checkin-system-meta").getCheckInSystemMeta
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "EventAutoCheckinController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EventAutoCheckinController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), KnitController (copy), MatchState (copy)
    KnitController.KnitStart(p2)

    if KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
        p2:logAutoCheckIn()
    else
        ClientSyncEvents.MatchStateChange:connect(function(p3) -- line: 34
            -- upvalues: p2 (copy), MatchState (copy)
            if p3.matchState ~= MatchState.RUNNING then
                return nil
            end

            p2:logAutoCheckIn()
        end)
    end
end

function self.logAutoCheckIn(_) -- line: 42
    -- upvalues: KnitClient (copy), getCheckInSystemMeta (copy), EventMeta (copy), EventUtil (copy)
    local v3 = EventUtil.getActiveEvents()

    local function v4(p5) -- line: 44
        -- upvalues: KnitClient (copy), getCheckInSystemMeta (copy), EventMeta (copy)
        local checkInSystem = EventMeta[p5].checkInSystem

        if not checkInSystem then
            return nil
        end

        local v5 = getCheckInSystemMeta(checkInSystem)

        if v5 ~= nil then
            v5 = v5.autoCheckinOnMatchStart
        end

        if not v5 then
            return nil
        end

        KnitClient.Controllers.CheckinController:recordCheckIn(checkInSystem)
    end

    for v6, v7 in v3 do
        local _ = v6 - 1
        local checkInSystem = EventMeta[v7].checkInSystem

        if checkInSystem then
            local v8 = getCheckInSystemMeta(checkInSystem)

            if v8 ~= nil then
                v8 = v8.autoCheckinOnMatchStart
            end

            if v8 then
                KnitClient.Controllers.CheckinController:recordCheckIn(checkInSystem)
            end
        end
    end
end

KnitClient.CreateController(self.new())

return nil
