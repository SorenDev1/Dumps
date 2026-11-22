-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local HonorGUI = RuntimeLib.import(script, script.Parent, "ui", "honor-gui").HonorGUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "HonorController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HonorController"
    p1.appId = "HonorGUI"
    p1.waitingForOpen = false
    p1.playerDatas = {}
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.honorPlayer(_, p4) -- line: 34
    -- upvalues: ClientStore (copy), default (copy)
    local v3 = default.Client:Get("TryGiveMatchHonorPoints"):CallServerAsync({
        toPlayerId = p4
    })

    v3:andThen(function(p5) -- line: 38
        -- upvalues: p4 (copy), ClientStore (copy)
        print("[HONOR] " .. (p5 and "Succesfully " or "Failed to ") .. " honored " .. tostring(p4))

        if p5 then
            ClientStore:dispatch({
                type = "GameAddHonoredPlayer",
                userId = p4
            })
        end
    end)

    return v3
end

function self.hasHonoredPlayer(_, p7) -- line: 50
    -- upvalues: ClientStore (copy)
    local honoredPlayers = ClientStore:getState().Game.honoredPlayers

    return table.find(honoredPlayers, p7) ~= nil
end

function self.toggleGui(p8, p9) -- line: 55
    if p8.waitingForOpen then
        return nil
    end

    if p8:isGuiOpen() then
        p8:closeGui()
    else
        p8:showGui(p9)
    end
end

function self.showGui(p10, p11) -- line: 65
    -- upvalues: Flamework (copy), default (copy), HonorGUI (copy)
    if p10:isGuiOpen() or p10.waitingForOpen then
        return nil
    end

    p10:closeGui()
    p10.waitingForOpen = true
    p10.playerDatas = default.Client:Get("RequestMatchPlayerPerformanceHonorData"):CallServer()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = p10.appId,
        app = HonorGUI
    }, {
        PadBottom = p11,
        PlayerDatas = p10.playerDatas
    })
    task.wait(0.1)
    p10.waitingForOpen = false
end

function self.closeGui(p12) -- line: 85
    -- upvalues: Flamework (copy), Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    if PlayerGui then
        for _, child in PlayerGui:GetChildren() do
            if child.Name == "HonorMatchEnd" then
                child:Destroy()
            end
        end
    end

    if not p12:isGuiOpen() then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p12.appId)
end

function self.isGuiOpen(p13) -- line: 99
    -- upvalues: Flamework (copy)
    return Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(p13.appId)
end

KnitClient.CreateController(self.new())

return nil
