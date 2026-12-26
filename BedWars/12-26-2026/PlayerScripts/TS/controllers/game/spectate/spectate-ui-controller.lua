-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local SpectateSelectorWrapper = RuntimeLib.import(script, script.Parent, "ui", "spectate-selector").SpectateSelectorWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SpectateUIController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: Signal (copy), Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpectateUIController"
    p1.maid = Maid.new()
    p1.lobbyButtonVisible = true
    p1.buttonVisibilityUpdate = Signal.new()
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: RuntimeLib (copy), src2 (copy), CreateRoduxApp (copy), ClientStore (copy), SpectateSelectorWrapper (copy)
    ClientStore.changed:connect(function(p3, p4) -- line: 35
        -- upvalues: p2 (copy), RuntimeLib (copy), src2 (copy), CreateRoduxApp (copy), SpectateSelectorWrapper (copy)
        if p3.Game.spectating ~= p4.Game.spectating then
            if p3.Game.spectating then
                RuntimeLib.Promise.defer(function() -- line: 38
                    -- upvalues: p2 (copy), src2 (copy), CreateRoduxApp (copy), SpectateSelectorWrapper (copy)
                    local v3 = CreateRoduxApp("spectate-selector", SpectateSelectorWrapper)

                    p2.maid:GiveTask(function() -- line: 40
                        -- upvalues: v3 (copy), src2 (copy)
                        src2.unmount(v3)
                    end)
                end)
            else
                RuntimeLib.Promise.defer(function() -- line: 45
                    -- upvalues: p2 (copy)
                    p2.maid:DoCleaning()
                end)
            end
        end
    end)
end

function self.setLobbyButtonsVisiblity(p5, p6) -- line: 52
    p5.lobbyButtonVisible = p6
    p5.buttonVisibilityUpdate:Fire(p6)
end

function self.getButtonsVisibility(p7) -- line: 56
    return p7.lobbyButtonVisible
end

KnitClient.CreateController(self.new())

return nil
