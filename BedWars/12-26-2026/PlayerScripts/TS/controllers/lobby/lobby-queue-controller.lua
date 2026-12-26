-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local QueueState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").QueueState
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "store").ClientStore
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "LobbyQueueController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyQueueController"
end

function self.KnitStart(_) -- line: 31
    -- upvalues: Flamework (copy), KnitClient2 (copy), QueueState (copy), ClientStore (copy), CollectionTagAdded (copy), Theme (copy)
    CollectionTagAdded("lobby-queue-npc", function(p3) -- line: 32
        -- upvalues: Flamework (copy), KnitClient2 (copy), QueueState (copy), ClientStore (copy), Theme (copy)
        local Name = p3.Name
        local QueueTitle = p3:GetAttribute("QueueTitle")
        local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
        local t4 = {
            ObjectText = "Join Queue"
        }

        t4.ActionText = if QueueTitle == nil then "Missing Title" else QueueTitle
        t4.MaxActivationDistance = 20
        t4.HoldDuration = Theme.promptHoldDuration
        t4.RequiresLineOfSight = false
        t4.Parent = p3
        ProximityPromptController:createProximityPrompt(t4).Triggered:Connect(function(_) -- line: 50
            -- upvalues: Name (copy), QueueTitle (copy), Flamework (copy), KnitClient2 (copy), QueueState (copy), ClientStore (copy)
            if ClientStore:getState().Party.queueState ~= QueueState.NONE then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "You are already in another queue. Leave to join " .. tostring(QueueTitle) .. "."
                })

                return nil
            end

            KnitClient2.Controllers.QueueController:joinQueue(Name)
        end)
    end)
end

return {
    LobbyQueueController = KnitClient.CreateController(self.new())
}
