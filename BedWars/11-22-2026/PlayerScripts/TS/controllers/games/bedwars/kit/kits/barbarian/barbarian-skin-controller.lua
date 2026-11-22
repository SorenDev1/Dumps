-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BarbarianKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "barbarian", "barbarian-kit").BarbarianKit
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "BarbarianSkinController"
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
    p1.Name = "BarbarianSkinController"
end

function self.KnitStart(_) -- line: 25
    -- upvalues: WatchCharacter (copy), BarbarianKit (copy)
    WatchCharacter(function(p3, p4, p5) -- line: 26
        -- upvalues: BarbarianKit (copy)
        p5:GiveTask(p3:GetAttributeChangedSignal("BarbarianRageLevel"):Connect(function() -- line: 27
            -- upvalues: p3 (copy), p4 (copy), BarbarianKit (copy)
            BarbarianKit.updateAppearance(p4, p3:GetAttribute("BarbarianRageLevel"))
        end))

        local BarbarianRageLevel = p3:GetAttribute("BarbarianRageLevel")

        if BarbarianRageLevel ~= nil then
            BarbarianKit.updateAppearance(p4, BarbarianRageLevel)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
