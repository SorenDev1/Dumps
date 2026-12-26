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
    }):andThen(function(p5) -- line: 38
        return p5 ~= nil and p5
    end)

    v3:andThen(function(p6) -- line: 46
        -- upvalues: p4 (copy), ClientStore (copy)
        print("[HONOR] " .. (p6 and "Succesfully " or "Failed to ") .. " honored " .. tostring(p4))

        if p6 then
            ClientStore:dispatch({
                type = "GameAddHonoredPlayer",
                userId = p4
            })
        end
    end)

    return v3
end

function self.hasHonoredPlayer(_, p8) -- line: 58
    -- upvalues: ClientStore (copy)
    local honoredPlayers = ClientStore:getState().Game.honoredPlayers

    return table.find(honoredPlayers, p8) ~= nil
end

function self.toggleGui(p9, p10) -- line: 63
    if p9.waitingForOpen then
        return nil
    end

    if p9:isGuiOpen() then
        p9:closeGui()
    else
        p9:showGui(p10)
    end
end

function self.showGui(p11, p12) -- line: 73
    -- upvalues: Flamework (copy), default (copy), HonorGUI (copy)
    if p11:isGuiOpen() or p11.waitingForOpen then
        return nil
    end

    p11:closeGui()
    p11.waitingForOpen = true

    local v4 = default.Client:Get("RequestMatchPlayerPerformanceHonorData"):CallServer()

    if v4 then
        p11.playerDatas = v4
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = p11.appId,
            app = HonorGUI
        }, {
            PadBottom = p12,
            PlayerDatas = p11.playerDatas
        })
        task.wait(0.1)
        p11.waitingForOpen = false

        return
    end

    p11.waitingForOpen = false

    return nil
end

function self.closeGui(p13) -- line: 98
    -- upvalues: Flamework (copy), Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    if PlayerGui then
        for _, child in PlayerGui:GetChildren() do
            if child.Name == "HonorMatchEnd" then
                child:Destroy()
            end
        end
    end

    if not p13:isGuiOpen() then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p13.appId)
end

function self.isGuiOpen(p14) -- line: 112
    -- upvalues: Flamework (copy)
    return Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(p14.appId)
end

KnitClient.CreateController(self.new())

return nil
