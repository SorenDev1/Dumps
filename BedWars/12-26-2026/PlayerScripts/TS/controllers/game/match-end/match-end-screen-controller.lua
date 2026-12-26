-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchEndScreensMeta = RuntimeLib.import(script, script.Parent, "match-end-screen-meta").MatchEndScreensMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "MatchEndScreenController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 18
    -- upvalues: KnitController (copy), MatchEndScreensMeta (copy)
    KnitController.constructor(p1)
    p1.matchEndScreenType = p2
    p1.Name = "MatchEndScreenController"
    p1.Client = {}
    p1.displaying = false
    p1.matchEndScreenMeta = MatchEndScreensMeta[p2]
end

function self.KnitStart(p3) -- line: 26
    -- upvalues: default (copy)
    default.Client:OnEvent("MatchEndEvent", function(p4) -- line: 27
        -- upvalues: p3 (copy)
        p3.matchEndEvent = p4
        p3:initializeMatchEndScreen(p3.matchEndScreenType)
    end)
end

function self.initializeMatchEndScreen(p5, p6) -- line: 32
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy)
    task.spawn(function() -- line: 33
        -- upvalues: p5 (copy), p6 (copy), KnitClient (copy), ClientSyncEvents (copy)
        if KnitClient.Controllers.MatchEndController:waitUntilDisplay(p6) then
            p5.displaying = true
            p5:renderScreen()
        end

        ClientSyncEvents.MatchEndScreenEnd:connect(function(p7) -- line: 38
            -- upvalues: p5 (copy), p6 (copy)
            if p7.matchEndScreenType ~= p6 or not p5.displaying then
                return nil
            end

            p5:unmountScreen()
            p5.displaying = false
        end)
        ClientSyncEvents.MatchEndScreenStart:connect(function(p8) -- line: 48
            -- upvalues: p5 (copy), p6 (copy)
            if p8.matchEndScreenType ~= p6 or p5.displaying then
                return nil
            end

            p5:renderScreen()
            p5.displaying = true
        end)
    end)
end

return {
    MatchEndScreenController = self
}
