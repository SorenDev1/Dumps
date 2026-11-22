-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local LegacyKitKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "legacy-kit-controller").LegacyKitKnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "IceQueenProgressController"
    end,
    __index = LegacyKitKnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: Maid (copy), BedwarsKit (copy), LegacyKitKnitController (copy)
    LegacyKitKnitController.constructor(p1, { BedwarsKit.ICE_QUEEN })
    p1.Name = "IceQueenProgressController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: LegacyKitKnitController (copy)
    LegacyKitKnitController.KnitStart(p2)
end

function self.onKitEnabled(_) -- line: 29
end

function self.onKitDisabled(_) -- line: 31
end

KnitClient.CreateController(self.new())

return nil
