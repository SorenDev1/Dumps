-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ConsumeNetworkController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ConsumeNetworkController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("ItemConsumed", function(p3, p4) -- line: 28
        -- upvalues: ClientSyncEvents (copy), EntityUtil (copy)
        local v3 = EntityUtil:getEntity(p3)

        if not v3 then
            return nil
        end

        ClientSyncEvents.ItemConsumed:fire(v3, p4)
    end)
end

KnitClient.CreateController(self.new())

return nil
