-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "UiAlertController"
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
    p1.Name = "UiAlertController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: v1 (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SendPlayerUIAlerts"):Connect(function(p3) -- line: 29
        -- upvalues: v1 (copy), ClientSyncEvents (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "AddUIAlerts",
            uiAlerts = p3
        })

        local v4 = v1.entries(p3)

        local function v5(p4) -- line: 35
            -- upvalues: ClientSyncEvents (copy)
            local v6 = p4[1]
            local v7 = p4[2]

            ClientSyncEvents.NewUIAlert:fire(v6, v7)
        end

        for v8, v9 in v4 do
            local _ = v8 - 1
            local v10 = v9[1]
            local v11 = v9[2]

            ClientSyncEvents.NewUIAlert:fire(v10, v11)
        end
    end)
end

function self.confirmUIAlert(_, p6, p7) -- line: 45
    -- upvalues: ClientStore (copy), default (copy)
    ClientStore:dispatch({
        type = "ConfirmUIAlert",
        uiAlert = p6,
        amount = p7
    })
    default.Client:Get("ConfirmUIAlert"):SendToServer(p6, p7)
end

KnitClient.CreateController(self.new())

return nil
