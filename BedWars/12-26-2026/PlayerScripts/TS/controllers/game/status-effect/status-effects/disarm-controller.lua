-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "DisarmController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Workspace (copy), ClientSyncEvents (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DisarmController"
    p1.endTime = -1
    ClientSyncEvents.NewHandItem:connect(function(p2) -- line: 30
        -- upvalues: p1 (copy), Workspace (copy)
        if p1.endTime > Workspace:GetServerTimeNow() then
            p2:setCancelled(true)
        end
    end)
end

function self.KnitStart(p3) -- line: 36
    -- upvalues: Players (copy), KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p3)
    default.Client:Get("Disarm"):Connect(function(p4) -- line: 38
        -- upvalues: p3 (copy), Players (copy), ClientStore (copy)
        p3:removeHandItem(p4.player)

        if p4.player ~= Players.LocalPlayer then
            return nil
        end

        p3.endTime = p4.endTime
        ClientStore:dispatch({
            type = "UnequipItemInHand",
            equip = false
        })
    end)
end

function self.removeHandItem(_, p6) -- line: 50
    -- upvalues: InventoryUtil (copy)
    local v3 = InventoryUtil.getHandItem(p6)

    if v3 ~= nil then
        v3 = v3.itemType
    end

    if v3 then
        local Character = p6.Character

        if Character ~= nil then
            local v4 = Character:WaitForChild(v3, 3)

            if v4 ~= nil then
                v4:Destroy()
            end
        end
    end
end

KnitClient.CreateController(self.new())

return nil
