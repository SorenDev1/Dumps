-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Players, RunService, TeleportService = services.HttpService, services.Players, services.RunService, services.TeleportService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local StudioQueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "studio-config-override").StudioQueueType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "ConnectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: Signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ConnectController"
    p1.myConnectedParty = nil
    p1.connected = false
    p1.connectSignal = Signal.new()
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: RuntimeLib (copy), HttpService (copy), Players (copy), RunService (copy), TeleportService (copy), ConfigType (copy), getConfig (copy), StudioQueueType (copy), QueueType (copy), default (copy), PlaceUtil (copy)
    RuntimeLib.Promise.retry(RuntimeLib.async(function() -- line: 41
        -- upvalues: RuntimeLib (copy), default (copy)
        return RuntimeLib.await(default.Client:WaitFor("PlayerConnect"))
    end), 50):andThen(function(p3) -- line: 44
        -- upvalues: p2 (copy), HttpService (copy), Players (copy), RunService (copy), TeleportService (copy), ConfigType (copy), getConfig (copy), StudioQueueType (copy), QueueType (copy), PlaceUtil (copy)
        p2.connected = true
        p2.connectSignal:Fire()

        local LocalPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()

        if type(LocalPlayerTeleportData) == "table" then
            p3:SendToServer(LocalPlayerTeleportData)
            p2.myConnectedParty = LocalPlayerTeleportData.party
        elseif (RunService:IsStudio() or getConfig(ConfigType.ForceGameServer)) and PlaceUtil.isGameServer() then
            if getConfig(ConfigType.ForceCustomMatch) then
                local v3 = StudioQueueType or QueueType.BEDWARS_TO2
                local v4 = getConfig(ConfigType.LoadMap)

                if v4 == nil then
                    v4 = "to4_Aztec"
                end

                p3:SendToServer({
                    customMatchHash = "a",
                    customMatch = {
                        joinCode = "ABCD",
                        accessCode = "",
                        selectedMap = v4,
                        queueType = v3,
                        hostUserId = Players.LocalPlayer.UserId
                    }
                })
            else
                if getConfig(ConfigType.SimulateLateJoin) and Players.LocalPlayer.Name == "Player2" then
                    task.wait(5)
                end

                p3:SendToServer({
                    match = {
                        accessCodeHash = "",
                        matchId = HttpService:GenerateGUID(false),
                        queueType = StudioQueueType,
                        teamLeaderUserId = Players.LocalPlayer.UserId
                    }
                })
            end
        end
    end)
    RuntimeLib.Promise.retry(RuntimeLib.async(function() -- line: 89
        -- upvalues: RuntimeLib (copy), default (copy)
        return RuntimeLib.await(default.Client:WaitFor("PlayerReady"))
    end), 50):andThen(function(p4) -- line: 92
        p4:SendToServer()
    end)
end

function self.waitForConnected(p5) -- line: 97
    if p5.connected then
        return nil
    end

    p5.connectSignal:Wait()
end

function self.getMyConnectedParty(p6) -- line: 103
    return p6.myConnectedParty
end

return {
    ConnectController = KnitClient.CreateController(self.new())
}
