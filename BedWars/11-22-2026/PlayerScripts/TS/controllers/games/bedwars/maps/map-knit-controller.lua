-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "MapKnitController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 18
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.maps = p2
    p1.Name = "MapKnitControler"
end

function self.KnitStart(p3) -- line: 23
    -- upvalues: KnitClient (copy), v1 (copy), ClientSyncEvents (copy), KnitController (copy), MatchState (copy)
    KnitController.KnitStart(p3)
    task.spawn(function() -- line: 25
        -- upvalues: p3 (copy), KnitClient (copy), v1 (copy), ClientSyncEvents (copy), MatchState (copy)
        local v3 = KnitClient.Controllers.MapController:waitForMapName()
        local v4

        for v5, v6 in p3.maps do
            local _ = v5 - 1

            if v1.includes(string.lower(v3), string.lower(v6)) == true then
                v4 = v6
                break
            end

            v4 = nil
        end

        if v4 == "" or not v4 then
            return nil
        end

        p3:onMapInit()
        ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 45
            -- upvalues: p3 (copy), MatchState (copy)
            if p4.matchState == MatchState.RUNNING then
                p3:onMatchStart()
            end
        end)
    end)
end

return {
    MapKnitController = self
}
