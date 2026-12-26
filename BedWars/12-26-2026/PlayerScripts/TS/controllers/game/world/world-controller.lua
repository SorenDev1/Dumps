-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local WorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "world-util").WorldUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "WorldController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WorldController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: RunService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), getQueueMeta (copy), WorldUtil (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if not PlaceUtil.isGameServer() then
        return nil
    end

    ClientStore.changed:connect(function(p3, p4) -- line: 37
        -- upvalues: RunService (copy), Workspace (copy), ClientSyncEvents (copy), getQueueMeta (copy), WorldUtil (copy)
        local queueType = p3.Game.queueType

        if queueType and queueType ~= p4.Game.queueType and getQueueMeta(queueType).scene == nil then
            local v3

            RunService.Heartbeat:Connect(function() -- line: 43
                -- upvalues: v3 (ref), Workspace (copy), ClientSyncEvents (copy), WorldUtil (copy)
                local CurrentCamera = Workspace.CurrentCamera

                if CurrentCamera ~= nil then
                    CurrentCamera = CurrentCamera.CFrame.Position
                end

                if not CurrentCamera then
                    return nil
                end

                local v4 = WorldUtil:getWorldFromPosition(CurrentCamera)

                if v4 ~= nil then
                    v4 = v4.Name
                end

                if v4 == v3 then
                    return
                end

                ClientSyncEvents.ChangeWorld:fire(v4, v3)
                v3 = v4
            end)
        end
    end)
end

function self.watchLocalWorld(_, p6) -- line: 66
    -- upvalues: default (copy), Workspace (copy), ClientSyncEvents (copy), WorldUtil (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.Position
    end

    local v6 = if CurrentCamera then WorldUtil:getWorldFromPosition(CurrentCamera) else nil

    task.spawn(function() -- line: 73
        -- upvalues: p6 (copy), v6 (copy)
        p6(v6)
    end)

    return ClientSyncEvents.ChangeWorld:connect(function(p7) -- line: 76
        -- upvalues: p6 (copy), default (copy), Workspace (copy)
        local v7
        local toWorldId = p7.toWorldId

        if toWorldId ~= "" and toWorldId then
            local v8 = Workspace:WaitForChild("Map", 10)

            if not v8 then
                default.Warn("WorldController: \"Map\" did not appear under " .. Workspace:GetFullName())
                task.spawn(function() -- line: 83
                    -- upvalues: p6 (copy)
                    return p6(nil)
                end)

                return nil
            end

            local v9 = v8:WaitForChild("Worlds", 5)

            if not v9 then
                default.Warn("WorldController: \"Worlds\" did not appear under " .. v8:GetFullName())
                task.spawn(function() -- line: 91
                    -- upvalues: p6 (copy)
                    return p6(nil)
                end)

                return nil
            end

            v7 = v9:FindFirstChild(p7.toWorldId)
        end

        task.spawn(function() -- line: 98
            -- upvalues: v7 (ref), p6 (copy)
            p6(v7)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
