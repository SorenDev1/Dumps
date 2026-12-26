-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchEndScreenController = RuntimeLib.import(script, script.Parent.Parent.Parent, "match-end-screen-controller").MatchEndScreenController
local LobbyControlsWrapper = RuntimeLib.import(script, script.Parent, "ui", "lobby-controls").LobbyControlsWrapper
local MatchEndBackgroundWrapper = RuntimeLib.import(script, script.Parent, "ui", "match-end-background").MatchEndBackgroundWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "LobbyControlsScreenController"
    end,
    __index = MatchEndScreenController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: MatchEndScreenController (copy)
    MatchEndScreenController.constructor(p1, 0)
    p1.Name = "LobbyControlsScreenController"
    p1.disableViewSummary = false
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitClient2 (copy), getQueueMeta (copy), default (copy), MatchEndScreenController (copy)
    MatchEndScreenController.KnitStart(p2)

    local v3, v4 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()

    if v3 then
        local disabledMatchEndScreens = getQueueMeta(v4).disabledMatchEndScreens

        if disabledMatchEndScreens ~= nil then
            disabledMatchEndScreens = table.find(disabledMatchEndScreens, 7) ~= nil
        end

        if disabledMatchEndScreens then
            p2.disableViewSummary = true
        end
    end

    default.Client:OnEvent("MatchEndEvent", function(p3) -- line: 45
        -- upvalues: p2 (copy)
        if p3.cancelled then
            p2.disableViewSummary = true
        end
    end)
end

function self.renderScreen(p4) -- line: 51
    -- upvalues: CreateRoduxApp (copy), LobbyControlsWrapper (copy), MatchEndBackgroundWrapper (copy)
    p4.tree = CreateRoduxApp("MatchEndControls", LobbyControlsWrapper, {
        DisableViewSummary = p4.disableViewSummary
    })
    p4.backgroundTree = CreateRoduxApp("MatchEndBackground", MatchEndBackgroundWrapper, {})
end

function self.unmountScreen(p5) -- line: 57
    -- upvalues: src2 (copy)
    if p5.tree then
        src2.unmount(p5.tree)
    end

    if p5.backgroundTree then
        src2.unmount(p5.backgroundTree)
    end
end

KnitClient.CreateController(self.new())

return nil
