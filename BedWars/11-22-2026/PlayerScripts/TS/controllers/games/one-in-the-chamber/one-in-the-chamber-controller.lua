-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local OfflinePlayerUtil, WatchCharacter, WatchPlayerCharacter = out.OfflinePlayerUtil, out.WatchCharacter, out.WatchPlayerCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local PlacementHud = RuntimeLib.import(script, script.Parent, "ui", "placement-hud").PlacementHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "OneInTheChamberController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.ONE_IN_THE_CHAMBER })
    p1.Name = "OneInTheChamberController"
    p1.playerModifierMaid = Maid.new()
    p1.winningTeamsMaidMap = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 45
    -- upvalues: Flamework (copy), OfflinePlayerUtil (copy), WatchCharacter (copy), WatchPlayerCharacter (copy), KnitClient2 (copy), v1 (copy), Maid (copy), make (copy), ClientSyncEvents (copy), ClientStore (copy), EntityUtil (copy), QueueType (copy), MatchState (copy), PlacementHud (copy)
    WatchCharacter(function(p4, _) -- line: 46
        -- upvalues: EntityUtil (copy)
        local v4 = EntityUtil:getEntity(p4)

        if v4 ~= nil then
            v4:hideNametag()
        end
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p6) -- line: 53
        -- upvalues: Flamework (copy), ClientStore (copy), QueueType (copy), MatchState (copy), PlacementHud (copy)
        local queueType = ClientStore:getState().Game.queueType

        if p6.matchState == MatchState.RUNNING and (queueType == QueueType.ONE_IN_THE_CHAMBER or queueType == QueueType.BLITZ_RANKED_ONE_IN_THE_CHAMBER) then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "PlacementHud",
                app = PlacementHud
            }, {
                queueType = queueType
            })
        end
    end)
    ClientSyncEvents.TeamScoreChange:connect(function() -- line: 64
        -- upvalues: p3 (copy), OfflinePlayerUtil (copy), WatchPlayerCharacter (copy), KnitClient2 (copy), v1 (copy), Maid (copy), make (copy)
        local v5 = KnitClient2.Controllers.TeamScoreController:getHighestTeamScore()

        if not v5 then
            return nil
        end

        local function v6(p7) -- line: 70
            return p7.Name
        end

        local v7 = table.create(#v5)

        for v8, v9 in v5 do
            local _ = v8 - 1

            v7[v8] = v9.Name
        end

        for v10, v11 in (v1.keys(p3.winningTeamsMaidMap)) do
            local _ = v10 - 1

            if table.find(v7, v11) == nil then
                local v12 = p3.winningTeamsMaidMap[v11]

                if v12 ~= nil then
                    v12:DoCleaning()
                end

                p3.winningTeamsMaidMap[v11] = nil
            end
        end

        local function v13(p8) -- line: 99
            -- upvalues: p3 (copy), OfflinePlayerUtil (copy), WatchPlayerCharacter (copy), KnitClient2 (copy), Maid (copy), make (copy)
            local Name = p8.Name

            if p3.winningTeamsMaidMap[Name] ~= nil then
                return nil
            end

            local v14 = KnitClient2.Controllers.TeamController:getTeamById(Name)

            if v14 == nil then
                return
            end

            local members = v14.members

            local function v15(p9) -- line: 109
                -- upvalues: Name (copy), p3 (copy), OfflinePlayerUtil (copy), WatchPlayerCharacter (copy), Maid (copy), make (copy)
                local v16 = OfflinePlayerUtil.getPlayer(p9)

                if not v16 or v16:FindFirstChild("PlayerHighlight") then
                    return nil
                end

                local v17 = Maid.new()

                local function v18(p10) -- line: 118
                    -- upvalues: v17 (copy), make (copy)
                    v17:GiveTask((make("Highlight", {
                        Name = "PlayerHighlight",
                        OutlineTransparency = 0.3,
                        Parent = p10,
                        OutlineColor = Color3.fromRGB(255, 0, 0),
                        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    })))
                end

                if v16.Character then
                    v18(v16.Character)
                end

                v17:GiveTask(WatchPlayerCharacter(v16, function(p11) -- line: 131
                    -- upvalues: v18 (copy)
                    v18(p11)
                end))
                p3.winningTeamsMaidMap[Name] = v17
            end

            for v20, v21 in members do
                v15(v21, v20, members)
            end
        end

        for v22, v23 in v5 do
            v13(v23, v22 - 1, v5)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
