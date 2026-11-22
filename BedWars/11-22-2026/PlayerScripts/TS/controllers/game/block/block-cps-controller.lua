-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Workspace = services.HttpService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CpsConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-constants").CpsConstants
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "BlockCpsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BlockCpsController"
    p1.lastPlaceTimestamp = 0
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: BlockEngineClientEvents (copy), SyncEventPriority (copy), HttpService (copy), Workspace (copy), KnitController (copy), CpsConstants (copy)
    KnitController.KnitStart(p2)
    BlockEngineClientEvents.PlaceBlock:setPriority(SyncEventPriority.HIGHEST):connect(function(p3) -- line: 34
        -- upvalues: p2 (copy), HttpService (copy), Workspace (copy), CpsConstants (copy)
        if p3:isCancelled() then
            return nil
        end

        local v3 = 1 / CpsConstants.BLOCK_PLACE_CPS
        local v4 = v3 - (Workspace:GetServerTimeNow() - p2.lastPlaceTimestamp)
        local v5 = v4 < v3 * 0.5

        if v4 <= 0 then
            return nil
        end

        if not v5 then
            return p3:setCancelled(true)
        end

        p3.id = HttpService:GenerateGUID()
        p2.pendingPlacement = p3.id
        task.wait(v4)
    end)
    BlockEngineClientEvents.PlaceBlock:setPriority(SyncEventPriority.LOWEST):connect(function(p4) -- line: 60
        -- upvalues: p2 (copy), Workspace (copy)
        if p4:isCancelled() then
            return nil
        end

        local id = p4.id

        if id ~= "" then
            id = id and p2.pendingPlacement ~= p4.id
        end

        if id ~= "" and id then
            return p4:setCancelled(true)
        end

        p2.lastPlaceTimestamp = Workspace:GetServerTimeNow()
        p2.pendingPlacement = nil
    end)
end

KnitClient.CreateController(self.new())

return nil
