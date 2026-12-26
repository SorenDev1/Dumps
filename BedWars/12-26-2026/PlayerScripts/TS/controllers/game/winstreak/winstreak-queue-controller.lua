-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local VersusHud = RuntimeLib.import(script, script.Parent, "ui", "versus-hud").VersusHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "WinstreakQueueController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WinstreakQueueController"
    p1.tree = nil
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: KnitClient2 (copy), src2 (copy), ClientSyncEvents (copy), KnitController (copy), QueueType (copy), MatchState (copy), default2 (copy)
    KnitController.KnitStart(p2)
    KnitClient2.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 39
        -- upvalues: p2 (copy), KnitClient2 (copy), QueueType (copy), MatchState (copy), default2 (copy)
        if p3 ~= QueueType.WINSTREAK_1v1 and p3 ~= QueueType.BRIDGE_DUEL then
            return nil
        end

        default2.Client:Get("TeamsUpdateEvent"):Connect(function(_) -- line: 43
            -- upvalues: p3 (copy), p2 (copy), KnitClient2 (copy), QueueType (copy), MatchState (copy), default2 (copy)
            if KnitClient2.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
                return nil
            end

            default2.Client:Get("RequestWinstreakQueueVersusBoard"):CallServerAsync():andThen(function(p5) -- line: 48
                -- upvalues: p3 (copy), p2 (copy), QueueType (copy)
                if not p5 then
                    return nil
                end

                if p3 == QueueType.BRIDGE_DUEL then
                    p2:displayVersusHudFromTeams(p5.teamA, p5.teamB, true)
                else
                    p2:displayVersusHudFromTeams(p5.teamA, p5.teamB)
                end
            end)
        end)
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p6) -- line: 62
        -- upvalues: p2 (copy), src2 (copy), MatchState (copy)
        if p6.matchState == MatchState.RUNNING and p2.tree then
            src2.unmount(p2.tree)
        end
    end)
end

function self.displayVersusHudFromTeams(p7, p8, p9, p10) -- line: 70
    -- upvalues: OfflinePlayerUtil (copy), GamePlayerUtil (copy)
    local t4

    if p8 then
        local v3

        if p8.offlinePlayer then
            local v4 = OfflinePlayerUtil.getPlayer(p8.offlinePlayer)

            v3 = if v4 then GamePlayerUtil.getGamePlayer(v4):getDisplayName() else p8.offlinePlayer.displayName
        else
            v3 = ""
        end

        t4 = {
            Name = v3,
            offlinePlayer = p8.offlinePlayer,
            teamColor = p8.teamColor
        }

        if p10 then
            t4.stat = nil
        else
            t4.stat = p8.stat
        end
    end

    local t5

    if p9 then
        local v5

        if p9.offlinePlayer then
            local v6 = OfflinePlayerUtil.getPlayer(p9.offlinePlayer)

            v5 = if v6 then GamePlayerUtil.getGamePlayer(v6):getDisplayName() else p9.offlinePlayer.displayName
        else
            v5 = ""
        end

        t5 = {
            Name = v5,
            offlinePlayer = p9.offlinePlayer,
            teamColor = p9.teamColor
        }

        if p10 then
            t5.stat = nil
        else
            t5.stat = p9.stat
        end
    end

    p7:displayVersusHud(t4, t5)
end

function self.displayVersusHud(p11, p12, p13) -- line: 101
    -- upvalues: default (copy), src2 (copy), Players (copy), VersusHud (copy)
    if p11.tree then
        src2.update(p11.tree, src2.createElement(VersusHud, {
            TeamA = p12,
            TeamB = p13
        }))
    else
        local v7 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v7 then
            default.Warn("WinstreakQueueController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return nil
        end

        p11.tree = src2.mount(src2.createElement(VersusHud, {
            TeamA = p12,
            TeamB = p13
        }), v7)
    end
end

KnitClient.CreateController(self.new())

return nil
