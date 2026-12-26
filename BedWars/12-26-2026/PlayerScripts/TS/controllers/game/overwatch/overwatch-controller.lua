-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SpectateMode = RuntimeLib.import(script, script.Parent.Parent, "spectate", "spectate-controller").SpectateMode
local OverwatchHud = RuntimeLib.import(script, script.Parent, "ui", "overwatch-hud").OverwatchHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "OverwatchController"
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
    p1.Name = "OverwatchController"
    p1.hudRequested = false
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Flamework (copy), KnitClient (copy), Players (copy), KnitController (copy), default (copy), SpectateMode (copy)
    KnitController.KnitStart(p2)

    local v3 = Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController")
    local LocalPlayer = Players.LocalPlayer

    local function v4() -- line: 34
        -- upvalues: p2 (copy)
        return p2:updateHud()
    end

    local function v5() -- line: 37
        -- upvalues: p2 (copy), Flamework (copy), KnitClient (copy), SpectateMode (copy)
        p2.hudRequested = true
        KnitClient.Controllers.SpectateController:setSpectateMode(SpectateMode.PLAYER)

        local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

        if v6:isAppOpen("OverwatchHud") then
            v6:closeApp("OverwatchHud")
        end

        p2:updateHud()
    end

    default.Client:Get("ToggleOverwatchHud"):Connect(function() -- line: 46
        -- upvalues: p2 (copy)
        if not p2:canObserve() then
            return nil
        end

        p2.hudRequested = not p2.hudRequested
        p2:updateHud()
    end)
    LocalPlayer:GetAttributeChangedSignal("Spectator"):Connect(v4)
    LocalPlayer:GetAttributeChangedSignal("IsObserver"):Connect(v4)
    KnitClient.Controllers.PermissionController.onPlayerReady:Connect(v4)
    v3.currentTicketSignal:Connect(v5)

    if not v3:getCurrentTicket() then
        return
    end

    p2.hudRequested = true
    KnitClient.Controllers.SpectateController:setSpectateMode(SpectateMode.PLAYER)

    local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

    if v7:isAppOpen("OverwatchHud") then
        v7:closeApp("OverwatchHud")
    end

    p2:updateHud()
end

function self.canObserve(_) -- line: 61
    -- upvalues: KnitClient (copy), Players (copy)
    local LocalPlayer = Players.LocalPlayer

    return KnitClient.Controllers.SpectateController:isObserver(LocalPlayer) and LocalPlayer:GetAttribute("Spectator") == true and KnitClient.Controllers.PermissionController:hasAnyPermissions({ "anticheat_mod", "admin" })
end

function self.updateHud(p4) -- line: 65
    -- upvalues: Flamework (copy), KnitClient (copy), OverwatchHud (copy)
    local v8 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

    if not (p4.hudRequested and p4:canObserve()) then
        if v8:isAppOpen("OverwatchHud") then
            p4.hudRequested = false
            v8:closeApp("OverwatchHud")
        end

        return nil
    end

    if v8:isAppOpen("OverwatchHud") then
        return nil
    end

    local v9 = Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController")

    v8:openApp({
        appId = "OverwatchHud",
        app = OverwatchHud
    }, {
        ReportTicket = v9:getCurrentTicket(),
        Resolved = v9.currentTicketResolved,
        SpectateMode = KnitClient.Controllers.SpectateController:getSpectateMode()
    })
end

KnitClient.CreateController(self.new())

return nil
