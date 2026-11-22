-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "BedCoinController"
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
    -- upvalues: signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedCoinController"
    p1.bedCoins = nil
    p1.bedCoinsUpdateSignal = signal.new()
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: Players (copy), KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("BedCoinsUpdate"):Connect(function(p3, p4) -- line: 31
        -- upvalues: p2 (copy), Players (copy), ClientStore (copy)
        if Players.LocalPlayer ~= p3 then
            return
        end

        ClientStore:dispatch({
            type = "BedwarsSetSome",
            data = {
                bedCoins = p4
            }
        })
        p2.bedCoinsUpdateSignal:Fire(p4)
        p2.bedCoins = p4
    end)
end

function self.getBedCoins(p5) -- line: 44
    return p5.bedCoins
end

function self.waitForBedCoins(p6) -- line: 47
    local bedCoins = p6.bedCoins

    if bedCoins ~= 0 and bedCoins == bedCoins and bedCoins then
        return p6.bedCoins
    end

    return (p6.bedCoinsUpdateSignal:Wait())
end

KnitClient.CreateController(self.new())

return nil
