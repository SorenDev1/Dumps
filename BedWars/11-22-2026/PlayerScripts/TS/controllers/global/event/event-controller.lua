-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local EventApp = RuntimeLib.import(script, script.Parent.Parent.Parent, "lobby", "game-event", "event-app").EventApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "EventController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy), LoggerProvider (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "EventController"
    p1.eventRemotes = default.Client:GetNamespace("Event")
    p1.eventProfileCreatedRemote = default.Client:Get("EventProfileCreated")
    p1.logger = LoggerProvider.getLogger("EventController")
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: KnitClient (copy), inspect (copy), Players (copy), KnitController (copy), ClientStore (copy), EventApp (copy)
    KnitController.KnitStart(p2)
    p2.eventRemotes:Get("SendAllEventData"):Connect(function(p3) -- line: 39
        -- upvalues: p2 (copy), ClientStore (copy)
        p2.logger:Debug("[EventController] SendAllEventData", p3)
        ClientStore:dispatch({
            type = "SetEventDataAll",
            eventData = p3
        })
    end)
    p2.eventRemotes:Get("SendEventDataUpdate"):Connect(function(p4, p5) -- line: 46
        -- upvalues: p2 (copy), inspect (copy), ClientStore (copy)
        p2.logger:Debug("[EventController] Received event data: " .. inspect(p5), p4)
        ClientStore:dispatch({
            type = "SetSpecificEventData",
            eventType = p4,
            data = p5
        })
    end)
    p2.eventRemotes:Get("SendEventCurrencyUpdate"):Connect(function(p6, p7) -- line: 54
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "SetSpecificEventCurrency",
            currencyType = p6,
            data = p7
        })
    end)
    p2.eventProfileCreatedRemote:Connect(function(p8) -- line: 61
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), EventApp (copy)
        if not p2:isEventActive(p8.event) then
            return nil
        end

        if Players.LocalPlayer:GetAttribute("FirstTimePlayer") == nil then
            Players.LocalPlayer:GetAttributeChangedSignal("FirstTimePlayer"):Wait()
        end

        if Players.LocalPlayer:GetAttribute("HideOtherPopupsForRental") == nil then
            Players.LocalPlayer:GetAttributeChangedSignal("HideOtherPopupsForRental"):Wait()
        end

        if Players.LocalPlayer:GetAttribute("FirstTimePlayer") ~= true and Players.LocalPlayer:GetAttribute("HideOtherPopupsForRental") ~= true then
            KnitClient.Controllers.UiQueueManagerController:queueApp({
                priority = 2,
                app = {
                    appId = "EventApp",
                    app = EventApp
                },
                props = {
                    event = p8.event
                }
            })
        end
    end)
end

function self.waitForEventData(_, p10) -- line: 85
    -- upvalues: Signal (copy), Maid (copy), ClientStore (copy)
    local v3 = Maid.new()
    local v4 = Signal.new()
    local v5 = ClientStore.changed:connect(function(p11, _) -- line: 88
        -- upvalues: p10 (copy), v4 (copy)
        local v6 = p11.Event.profileData.events[p10]

        if v6 then
            v4:Fire(v6)
        end
    end)

    v3:GiveTask(function() -- line: 94
        -- upvalues: v4 (copy)
        v4:DisconnectAll()
    end)
    v3:GiveTask(v4)
    v3:GiveTask(function() -- line: 98
        -- upvalues: v5 (copy)
        v5:disconnect()
    end)

    local v7 = ClientStore:getState().Event.profileData.events[p10]

    if v7 then
        v3:DoCleaning()

        return v7
    end

    local v8 = v4:Wait()

    v3:DoCleaning()

    return v8
end

function self.waitForEventDataAsync(_, p14) -- line: 110
    -- upvalues: RuntimeLib (copy), Signal (copy), Maid (copy), ClientStore (copy)
    local v9 = Maid.new()
    local v10 = Signal.new()
    local v11 = ClientStore.changed:connect(function(p15, _) -- line: 113
        -- upvalues: p14 (copy), v10 (copy)
        local v12 = p15.Event.profileData.events[p14]

        if v12 then
            v10:Fire(v12)
        end
    end)

    v9:GiveTask(function() -- line: 119
        -- upvalues: v10 (copy)
        v10:DisconnectAll()
    end)
    v9:GiveTask(v10)
    v9:GiveTask(function() -- line: 123
        -- upvalues: v11 (copy)
        v11:disconnect()
    end)

    local v13 = ClientStore:getState().Event.profileData.events[p14]

    if v13 then
        v9:DoCleaning()

        return RuntimeLib.Promise.new(function(p17) -- line: 129
            -- upvalues: v13 (copy)
            return p17(v13)
        end)
    end

    local v14 = v10:WaitPromise()

    v14:andThen(function() -- line: 134
        -- upvalues: v9 (copy)
        v9:DoCleaning()
    end)

    return v14
end

function self.getAllEventData(_) -- line: 140
    -- upvalues: ClientStore (copy)
    return ClientStore:getState().Event.profileData
end

function self.getEventData(_, p20) -- line: 143
    -- upvalues: ClientStore (copy)
    return ClientStore:getState().Event.profileData.events[p20]
end

function self.isEventActive(_, p22) -- line: 146
    -- upvalues: EventMeta (copy)
    local v15 = EventMeta[p22]

    return EventMeta[p22].active and os.time() >= v15.startDate and os.time() <= v15.endDate
end

KnitClient.CreateController(self.new())

return nil
