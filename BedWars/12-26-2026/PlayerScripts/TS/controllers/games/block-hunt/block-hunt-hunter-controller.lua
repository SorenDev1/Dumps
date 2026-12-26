-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchPlayer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchPlayer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BlockHuntTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-team-id").BlockHuntTeamId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "BlockHuntHunterController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.BLOCK_HUNT })
    p1.Name = "BlockHuntHunterController"
end

function self.onGameInit(_) -- line: 28
    -- upvalues: WatchPlayer (copy), KnitClient (copy), EntityUtil (copy), BlockHuntTeamId (copy), default (copy)
    default.Client:Get("BHSetHunter"):Connect(function(p3) -- line: 30
        -- upvalues: WatchPlayer (copy), KnitClient (copy), EntityUtil (copy), BlockHuntTeamId (copy)
        local v3 = KnitClient.Controllers.TeamController:getPlayerTeam(p3.player)

        if v3 ~= nil then
            v3 = v3.id
        end

        if v3 ~= BlockHuntTeamId.HUNTERS then
            return nil
        end

        WatchPlayer(function(p4) -- line: 39
            -- upvalues: p3 (copy), EntityUtil (copy)
            if p4 == p3.player or p4.Team == p3.player.Team then
                return nil
            end

            local v4 = EntityUtil:getEntity(p4)

            if not v4 then
                return nil
            end

            v4:hideNametag()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
