-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "QueueEnvironmentController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "QueueEnvironmentController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitClient (copy), KnitController (copy), getQueueMeta (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if PlaceUtil.isGameServer() then
        KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 30
            -- upvalues: KnitClient (copy), getQueueMeta (copy)
            local environment = getQueueMeta(p3).environment

            if not environment then
                return nil
            end

            KnitClient.Controllers.EnvironmentController:setupEnvironment(environment)
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
