-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "FireworkArrowController"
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
    p1.Name = "FireworkArrowController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitClient (copy), KnitController (copy), default (copy), FireworkType (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("FireworkArrowExplode", function(p3) -- line: 27
        -- upvalues: KnitClient (copy), FireworkType (copy)
        KnitClient.Controllers.FireworkController:playFireworkEffect(p3.position, FireworkType.NORMAL)
    end)
end

KnitClient.CreateController(self.new())

return nil
