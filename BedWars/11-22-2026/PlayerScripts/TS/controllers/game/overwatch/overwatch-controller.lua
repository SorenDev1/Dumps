-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SpectateMode = RuntimeLib.import(script, script.Parent.Parent, "spectate", "spectate-controller").SpectateMode
local OverwatchHud = RuntimeLib.import(script, script.Parent, "ui", "overwatch-hud").OverwatchHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "OverwatchController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "OverwatchController"
    p1.hudEnabled = false
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: Flamework (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController").currentTicketSignal:Connect(function(p3) -- line: 30
        -- upvalues: p2 (copy)
        p2:enableHud(p3)
    end)

    local v3 = Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):getCurrentTicket()

    if v3 ~= nil then
        p2:enableHud(v3)
    end
end

function self.enableHud(p4, p5) -- line: 38
    -- upvalues: Flamework (copy), KnitClient (copy), default (copy), SpectateMode (copy), OverwatchHud (copy)
    if p4.hudEnabled then
        return nil
    end

    p4.hudEnabled = true
    KnitClient.Controllers.SpectateController:setSpectateMode(SpectateMode.PLAYER)

    local v4 = default.Client:Get("GetSuspectInfo"):CallServer(p5.reported)

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "OverwatchHud",
        app = OverwatchHud
    }, {
        ReportTicket = p5,
        SuspectInfo = v4
    })
end

KnitClient.CreateController(self.new())

return nil
