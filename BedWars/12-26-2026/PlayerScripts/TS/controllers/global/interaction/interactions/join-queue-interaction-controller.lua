-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2, Signal = src.KnitClient, src.KnitClient, src.Signal
local QueueState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").QueueState
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local QueueGroupMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-group-meta").QueueGroupMeta
local InteractionCategory = RuntimeLib.import(script, script.Parent.Parent, "interaction-registry-controller").InteractionCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "JoinQueueInteraction"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "JoinQueueInteraction"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), Signal (copy), QueueState (copy), ClientStore (copy), QueueGroupMeta (copy), InteractionCategory (copy)
    local v3 = Signal.new()
    local v4 = KnitClient2.Controllers.PlayerLevelController:isBeginner()

    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        maxActivationDistance = 17,
        interactionLabel = "Join Queue",
        instantActivation = true,
        interactionTag = "InteractionJoinQueue",
        category = InteractionCategory.OTHER,
        interactionObjectText = function(p3) -- interactionObjectText | line: 42
            -- upvalues: Flamework (copy), QueueGroupMeta (copy)
            local QueueSelectionMenu = p3:GetAttribute("QueueSelectionMenu")

            if QueueSelectionMenu ~= 0 and QueueSelectionMenu == QueueSelectionMenu and QueueSelectionMenu ~= "" and QueueSelectionMenu then
                return QueueGroupMeta[p3.Name].title
            end

            local Name = p3.Name

            return Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-client-controller@LobbyClientController"):getQueueMeta(Name).title
        end,
        onInteracted = function(_, p5) -- onInteracted | line: 55
            -- upvalues: p2 (copy)
            if p5:GetAttribute("QueueSelectionMenu") == true then
                p2:openQueueSelectionMenu(p5.Name)
            else
                print("[Queue Client]: Attempting to join queue: " .. p5.Name)
                p2:joinQueue(p5.Name)
            end
        end,
        shouldMakeInteraction = function(p6) -- shouldMakeInteraction | line: 65
            -- upvalues: v4 (copy), Flamework (copy)
            local QueueSelectionMenu = p6:GetAttribute("QueueSelectionMenu")

            if QueueSelectionMenu ~= 0 and QueueSelectionMenu == QueueSelectionMenu and QueueSelectionMenu ~= "" and QueueSelectionMenu then
                return true
            end

            local Name = p6.Name
            local v5 = Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-client-controller@LobbyClientController"):getQueueMeta(Name)

            if not v5 or v5.beginnerQueue ~= true and v4 then
                return false
            end

            if v5.disabled == nil then
                return true
            end

            return not v5.disabled
        end,
        onVisibilityStateChanged = v3
    })
    ClientStore.changed:connect(function(p7, p8) -- line: 84
        -- upvalues: v3 (copy), QueueState (copy)
        local queueState = p7.Party.queueState

        if queueState == p8.Party.queueState then
            return nil
        end

        print("[Queue Client]: Queue state updated, updating interactions")
        v3:Fire(not (queueState ~= QueueState.NONE))
    end)
end

function self.joinQueue(_, p10) -- line: 95
    -- upvalues: Flamework (copy)
    Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-queue-controller@LobbyQueueController"):joinQueue(p10)
end

function self.openQueueSelectionMenu(_, p12) -- line: 98
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.QUEUE_SELECTION, {
        QueueSelectionType = p12
    })
end

return {
    JoinQueueInteraction = KnitClient.CreateController(self.new())
}
