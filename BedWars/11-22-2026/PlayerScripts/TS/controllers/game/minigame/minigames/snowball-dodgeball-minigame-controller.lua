-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MinigameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta").MinigameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "SnowballDodgeballMinigameController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SnowballDodgeballMinigameController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy), MinigameType (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("MinigameStarted"):expect():Connect(function(p3) -- line: 28
        -- upvalues: p2 (copy), MinigameType (copy)
        if p3.minigame.type == MinigameType.SNOWBALL_DODGEBALL then
            p2:onMinigameStart()
        end
    end)
    default.Client:WaitFor("MinigameEnded"):expect():Connect(function(p4) -- line: 34
        -- upvalues: p2 (copy), MinigameType (copy)
        if p4.minigame.type == MinigameType.SNOWBALL_DODGEBALL then
            p2:onMinigameEnded()
        end
    end)
end

function self.onMinigameStart(_) -- line: 40
end

function self.onMinigameEnded(_) -- line: 42
end

KnitClient.CreateController(self.new())

return nil
