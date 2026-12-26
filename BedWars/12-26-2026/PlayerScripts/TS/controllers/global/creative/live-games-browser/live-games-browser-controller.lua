-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "LiveGamesBrowserController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "LiveGamesBrowserController"
    p1.remotes = default.Client:GetNamespace("LiveCreativeServers")
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.joinServer(p3, p4) -- line: 28
    return p3.remotes:Get("LiveServersRequestJoin"):CallServerAsync(p4):andThen(function(p5) -- line: 30
        return p5 ~= nil and p5
    end)
end

function self.searchServers(p6, p7) -- line: 39
    return p6.remotes:Get("LiveServersSeach"):CallServerAsync(p7)
end

KnitClient.CreateController(self.new())

return nil
