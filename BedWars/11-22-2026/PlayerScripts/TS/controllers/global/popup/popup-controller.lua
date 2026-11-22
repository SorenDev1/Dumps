-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Popup = RuntimeLib.import(script, script.Parent, "ui", "popup").Popup
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "PopupController"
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
    p1.Name = "PopupController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitClient2 (copy), KnitController (copy), default (copy), Popup (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("ShowPopup"):Connect(function(p3) -- line: 30
        -- upvalues: KnitClient2 (copy), Popup (copy)
        local UiQueueManagerController = KnitClient2.Controllers.UiQueueManagerController
        local t4 = {
            app = {
                appId = "Popup",
                app = Popup
            }
        }
        local t5 = {}

        for v3, v4 in p3 do
            t5[v3] = v4
        end

        t4.props = t5
        t4.priority = p3.priority
        UiQueueManagerController:queueApp(t4)
    end)
end

KnitClient.CreateController(self.new())

return nil
