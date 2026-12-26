-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local TargetDummyClient = RuntimeLib.import(script, script.Parent, "target-dummy-client").TargetDummyClient
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "TargetDummyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TargetDummyController"
    p1.targetDummyClientMap = {}
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("SpawnTargetDummy", function(p3) -- line: 30
        -- upvalues: p2 (copy)
        p2:spawnTargetDummy(p3.targetDummyEntity, p3.currentEraTier, p3.targetDummyPosition, p3.teamId)
    end)
    default.Client:OnEvent("CleanupTargetDummy", function(p4) -- line: 33
        -- upvalues: p2 (copy)
        local position = p4.position
        local v3 = p2.targetDummyClientMap[position]

        if v3 == nil then
            return
        end

        local v4 = v3:getGameEntity()

        if v4 ~= nil then
            v4:Destroy()
        end

        p2.targetDummyClientMap[position] = nil
    end)
end

function self.spawnTargetDummy(p5, p6, p7, p8, p9) -- line: 45
    -- upvalues: StatefulEntityUtil (copy), TargetDummyClient (copy)
    local v5 = StatefulEntityUtil:getGameEntityCFrame(p6)
    local EntityUUID = p6:GetAttribute("EntityUUID")
    local v6 = TargetDummyClient.new(v5, EntityUUID, p6, p7, p9)

    p5.targetDummyClientMap[p8] = v6
end

KnitClient.CreateController(self.new())

return nil
