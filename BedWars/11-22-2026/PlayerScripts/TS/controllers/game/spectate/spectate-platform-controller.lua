-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "SpectatePlatformController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpectatePlatformController"
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.getSpectatorPlatform(_) -- line: 27
    -- upvalues: Workspace (copy)
    return Workspace:FindFirstChild("SpectatorPlatform")
end

function self.getCreditsFolder(p4) -- line: 30
    local v3 = p4:getSpectatorPlatform()

    return if v3 then v3.Credits else nil
end

KnitClient.CreateController(self.new())

return nil
