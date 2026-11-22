-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local StatsBoardUIWrapper = RuntimeLib.import(script, script.Parent, "ui", "stats-board-app").StatsBoardUIWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "StatsBoardController"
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
    p1.Name = "StatsBoardController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: WatchCollectionTag (copy), CreateRoduxApp (copy), StatsBoardUIWrapper (copy)
    WatchCollectionTag("StatsBoard", function(p3) -- line: 28
        -- upvalues: p2 (copy), CreateRoduxApp (copy), StatsBoardUIWrapper (copy)
        p2.roactTree = CreateRoduxApp("StatsBoard", StatsBoardUIWrapper, {}, {}, {
            Parent = p3
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
