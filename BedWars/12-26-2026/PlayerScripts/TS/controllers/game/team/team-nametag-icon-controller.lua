-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient

RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")

local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, _ = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local _ = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil

RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "TeamNametagIconController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TeamNametagIconController"
end

function self.KnitStart(_) -- line: 33
    -- upvalues: WatchCharacter (copy), Players (copy)
    WatchCharacter(function(p3, _) -- line: 34
        -- upvalues: Players (copy)
        if p3 == Players.LocalPlayer then
        end

        return nil
    end)
end

return {
    TeamNametagIconController = KnitClient.CreateController(self.new())
}
