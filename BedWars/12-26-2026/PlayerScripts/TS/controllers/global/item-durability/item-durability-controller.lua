-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ItemDurabilityController"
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
    p1.Name = "ItemDurabilityController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("ItemDurabilityBroken"):Connect(function(p3) -- line: 28
        -- upvalues: ClientSyncEvents (copy)
        if p3.itemOwner then
            local Position = p3.itemOwner:GetPivot().Position

            ClientSyncEvents.ItemDurabilityBroken:fire(Position)
        end
    end)
    ClientSyncEvents.HandItemRendered:connect(function(p4) -- line: 34
        -- upvalues: ClientSyncEvents (copy), EntityUtil (copy)
        local tool = p4.tool

        if tool ~= nil then
            tool = tool:GetAttribute("Durability")
        end

        if tool == 0 or tool ~= tool or tool == "" or not tool or not p4.tool then
            return nil
        end

        p4.tool:GetAttributeChangedSignal("Durability"):Connect(function() -- line: 43
            -- upvalues: p4 (copy), ClientSyncEvents (copy), EntityUtil (copy)
            if p4.tool then
                local Durability = p4.tool:GetAttribute("Durability")
                local v3 = EntityUtil:getPlayerFromEntityInstance(p4.entity)

                ClientSyncEvents.ItemDurabilityChanged:fire(p4.tool, Durability, v3)
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
