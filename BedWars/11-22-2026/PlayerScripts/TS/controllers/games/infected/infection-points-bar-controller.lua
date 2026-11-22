-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local InfectionPointsBar = RuntimeLib.import(script, script.Parent, "infection-points-bar").InfectionPointsBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "InfectionPointsBarController"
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
    p1.Name = "InfectionPointsBarController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: src (copy), default (copy), Players (copy), KnitController (copy), InfectionPointsBar (copy)
    KnitController.KnitStart(p2)
    Players.LocalPlayer:GetAttributeChangedSignal("InfectedVariantType"):Once(function() -- line: 29
        -- upvalues: src (copy), default (copy), Players (copy), InfectionPointsBar (copy)
        local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v3 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return nil
        end

        src.mount(src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, { src.createElement(InfectionPointsBar) }), v3, "InfectionPointsBar")
    end)
end

KnitClient.CreateController(self.new())

return nil
