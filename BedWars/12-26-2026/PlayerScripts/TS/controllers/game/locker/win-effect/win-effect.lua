-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "WinEffect"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 15
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.winEffectType = p2
    p1.Name = "WinEffect"
    p1.Client = {}
end

function self.KnitStart(p3) -- line: 21
    -- upvalues: default (copy)
    default.Client:Get("WinEffectTriggered"):Connect(function(p4) -- line: 22
        -- upvalues: p3 (copy)
        if p4.winEffectType ~= p3.winEffectType then
            return nil
        end

        p3:onWin(p4.winningPlayer)
    end)
end

return {
    WinEffect = self
}
