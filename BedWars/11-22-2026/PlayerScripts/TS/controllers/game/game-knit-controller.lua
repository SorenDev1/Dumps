-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "GameKnitController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.gameTypes = p2
    p1.Name = "GameKnitController"
end

function self.KnitStart(p3) -- line: 26
    -- upvalues: KnitClient (copy), getQueueMeta (copy), PlaceUtil (copy)
    if not PlaceUtil.isGameServer() then
        return nil
    end

    local v2, v3 = KnitClient.Controllers.MatchController:getQueueTypeAsync():await()

    if not v2 then
        return
    end

    local v4 = getQueueMeta(v3)
    local gameTypes = p3.gameTypes
    local game = v4.game

    if table.find(gameTypes, game) ~= nil then
        p3:onGameInit()
    end
end

function self.onGameInit(_) -- line: 40
end

return {
    GameKnitController = self
}
