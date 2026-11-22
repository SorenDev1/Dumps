-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "TeamBuffKnitController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1) -- line: 20
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GameKnitController"
    p1.disabled = true
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitClient (copy), getQueueMeta (copy)
    local v2, v3 = KnitClient.Controllers.MatchController:getQueueTypeAsync():await()

    if not v2 then
        return
    end

    local disabledFeatures = getQueueMeta(v3).disabledFeatures

    if disabledFeatures ~= nil then
        disabledFeatures = disabledFeatures.disableTeamBuff
    end

    if not disabledFeatures and not p2.disabled then
        p2:onGameInit()
    end
end

function self.onGameInit(_) -- line: 42
end

return {
    TeamBuffKnitController = self
}
