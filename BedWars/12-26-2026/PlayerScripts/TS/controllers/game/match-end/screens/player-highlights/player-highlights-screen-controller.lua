-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchEndScreenController = RuntimeLib.import(script, script.Parent.Parent.Parent, "match-end-screen-controller").MatchEndScreenController
local PlayerHighlightsWrapper = RuntimeLib.import(script, script.Parent, "ui", "player-highlights").PlayerHighlightsWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "PlayerHighlightsScreenController"
    end,
    __index = MatchEndScreenController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: MatchEndScreenController (copy)
    MatchEndScreenController.constructor(p1, 2)
    p1.Name = "PlayerHighlightsScreenController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: default (copy), MatchEndScreenController (copy)
    MatchEndScreenController.KnitStart(p2)
    default.Client:OnEvent("PostGameStatCardsGenerated", function(p3) -- line: 29
        -- upvalues: p2 (copy)
        p2.statCardsEvent = p3
    end)
end

function self.renderScreen(p4) -- line: 33
    -- upvalues: CreateRoduxApp (copy), PlayerHighlightsWrapper (copy)
    if not p4.statCardsEvent then
        return nil
    end

    p4.tree = CreateRoduxApp("MatchEndControls", PlayerHighlightsWrapper, {
        cards = p4.statCardsEvent.cards
    })
end

function self.unmountScreen(p5) -- line: 41
    -- upvalues: src (copy)
    if not p5.tree then
        return nil
    end

    src.unmount(p5.tree)
end

KnitClient.CreateController(self.new())

return nil
