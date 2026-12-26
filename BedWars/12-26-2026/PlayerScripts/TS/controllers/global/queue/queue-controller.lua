-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local QueueState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").QueueState
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local QueueAppWrapper = RuntimeLib.import(script, script.Parent, "ui", "queue-app").QueueAppWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "QueueController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "QueueController"
    p1.joiningMatch = false
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: AudioManager (copy), QueueState (copy), CreateRoduxApp (copy), ClientStore (copy), GameSound (copy), QueueAppWrapper (copy)
    ClientStore.changed:connect(function(p3, p4) -- line: 36
        -- upvalues: p2 (copy), AudioManager (copy), QueueState (copy), CreateRoduxApp (copy), GameSound (copy), QueueAppWrapper (copy)
        if p3.Party.queueState == p4.Party.queueState then
            return
        end

        if p3.Party.queueState == QueueState.MATCH_FOUND then
            p2.joiningMatch = true
            AudioManager:playAudio(GameSound.QUEUE_MATCH_FOUND)
        elseif p3.Party.queueState == QueueState.IN_QUEUE then
            p2.joiningMatch = false
            p2:cleanUpQueueBar()
            p2.queueBarTree = CreateRoduxApp("queue-status", QueueAppWrapper, {}, {}, {
                IgnoreGuiInset = true
            })
        elseif p3.Party.queueState == QueueState.NONE and p2.joiningMatch ~= true then
            p2:cleanUpQueueBar()
        end
    end)
end

function self.cleanUpQueueBar(p5) -- line: 55
    -- upvalues: AudioManager (copy), src (copy), GameSound (copy)
    if p5.queueBarTree then
        src.unmount(p5.queueBarTree)
        p5.queueBarTree = nil
        AudioManager:playAudio(GameSound.UI_CLOSE_2)
    end
end

function self.joinQueue(_, p7) -- line: 62
    -- upvalues: Flamework (copy), KnitClient (copy), Players (copy), ClientStore (copy), QueueType (copy)
    if p7 == QueueType.CUSTOM_KIT_CREATION then
        KnitClient.Controllers.CustomKitCreationLobbyController:clickQueue()
    else
        if p7 ~= QueueType.CUSTOM_KIT or KnitClient.Controllers.CustomKitLobbyController:checkIfCanJoinQueue() then
            if ClientStore:getState().Party.leader.userId == Players.LocalPlayer.UserId then
                Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-queue-controller@LobbyQueueController"):joinQueue(p7)
            end

            return
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "You do not have any custom kits set up yet. Click the Custom Kit Creator game card to create one."
        })
    end

    return nil
end

function self.leaveQueue(_) -- line: 81
    -- upvalues: Flamework (copy)
    Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-queue-controller@LobbyQueueController"):leaveQueue()
end

return {
    QueueController = KnitClient.CreateController(self.new())
}
