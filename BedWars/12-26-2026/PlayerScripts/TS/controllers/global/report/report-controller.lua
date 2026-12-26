-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out")
local Reflect, Flamework = out.Reflect, out.Flamework
local ExpireList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ExpireList
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TeleportService = services.Players, services.TeleportService
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "ReportController"
    end
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: ExpireList (copy), signal (copy)
    p1.currentTicketSignal = signal.new()
    p1.currentTicketResolved = false
    p1.reportRateLimit = ExpireList.new(1)
    p1.reportedPlayers = {}
end

function self.onStart(p2) -- line: 31
    -- upvalues: TeleportService (copy), default (copy)
    local LocalPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()

    if type(LocalPlayerTeleportData) ~= "table" then
        return nil
    end

    local reportTicketId = LocalPlayerTeleportData.reportTicketId

    if reportTicketId == "" or not reportTicketId then
        return nil
    end

    p2.currentTicket = default.Client:Get("GetTicket"):CallServer(reportTicketId)

    if p2.currentTicket then
        p2.currentTicketSignal:Fire(p2.currentTicket)
    elseif not p2.currentTicket then
        print("[OW] No ticket retrieved. Attempted to retrieve id: " .. reportTicketId)
    end
end

function self.resolveCurrentTicket(p3, p4) -- line: 50
    -- upvalues: default (copy)
    local currentTicket = p3.currentTicket

    if currentTicket ~= nil then
        currentTicket = currentTicket._id
    end

    if currentTicket == "" or not currentTicket then
        return nil
    end

    p3.currentTicketResolved = true
    default.Client:Get("SubmitTicketResult"):SendToServer(p3.currentTicket._id, p4)
end

function self.getNextTicket(_) -- line: 61
    -- upvalues: default (copy)
    default.Client:Get("RequestNextReport"):SendToServer()
end

function self.reportPlayer(p6, p7) -- line: 64
    -- upvalues: Flamework (copy), Players (copy), default (copy)
    if p6.reportRateLimit:has(Players.LocalPlayer.UserId) then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "You're reporting too fast! Try again later"
        })
    else
        if p6.reportedPlayers[p7] == nil then
            p6.reportRateLimit:add(Players.LocalPlayer.UserId)
            p6.reportedPlayers[p7] = true
            default.Client:Get("ReportPlayer"):SendToServer(p7)

            return true
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "You have already reported this player"
        })
    end

    return false
end

function self.getCurrentTicket(p8) -- line: 86
    return p8.currentTicket
end

Reflect.defineMetadata(self, "identifier", "client/controllers/global/report/report-controller@ReportController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    default = self
}
