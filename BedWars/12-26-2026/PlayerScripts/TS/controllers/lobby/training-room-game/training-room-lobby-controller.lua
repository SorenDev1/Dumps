-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local TrainingRoomQueueHud = RuntimeLib.import(script, script.Parent, "ui", "training-room-queue-hud").TrainingRoomQueueHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "TrainingRoomLobbyController"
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
    p1.Name = "TrainingRoomLobbyController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: WatchCollectionTag (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("TrainingAreaPortal", function(p3) -- line: 33
        -- upvalues: p2 (copy)
        p2:hookTeleporter(p3)
    end)
    default2.Client:Get("TrainingRoomShowQueuePopupOnClient"):Connect(function(p4) -- line: 36
        -- upvalues: p2 (copy)
        p2:showQueuePopup(p4.message)
    end)
end

function self.hookTeleporter(p5, p6) -- line: 40
    -- upvalues: Players (copy)
    if p6 then
        p6.Touched:Connect(function(p7) -- line: 42
            -- upvalues: p5 (copy), Players (copy)
            if Players.LocalPlayer.Character and p7.Parent == Players.LocalPlayer.Character then
                p5:clickQueue()
            end
        end)
    end
end

function self.showKitSelection(_) -- line: 51
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.TRAINING_ROOM_KIT_SELECTION_APP, {
        IsInLobby = true
    })
end

function self.showQueuePopup(p9, p10) -- line: 56
    -- upvalues: default (copy), src (copy), Players (copy), TrainingRoomQueueHud (copy)
    if p9.trainingRoomHudTree then
        src.unmount(p9.trainingRoomHudTree)
    end

    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v3 then
        default.Warn("[TrainingRoomLobbyController] Timed out waiting for LocalPlayer.PlayerGui")

        return nil
    end

    p9.trainingRoomHudTree = src.mount(src.createElement(TrainingRoomQueueHud, {
        message = p10
    }), v3)
end

function self.clickQueue(_) -- line: 69
    -- upvalues: default2 (copy)
    default2.Client:Get("TrainingRoomQueue"):SendToServer({})
end

KnitClient.CreateController(self.new())

return nil
