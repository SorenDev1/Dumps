-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local HalloweenAbilityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-type").HalloweenAbilityType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "HalloweenAbilityKaidaTreeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HalloweenAbilityKaidaTreeController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: KnitClient (copy), Players (copy), KnitController (copy), HalloweenAbilityType (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:GetNamespace("Halloween2024Remotes"):Get("GiveSkillUpgrade"):Connect(function(p3) -- line: 28
        -- upvalues: KnitClient (copy), Players (copy), HalloweenAbilityType (copy)
        if p3.halloweenAbilityType == HalloweenAbilityType.KAIDA_STARTER and p3.player == Players.LocalPlayer then
            KnitClient.Controllers.SummonerKitController:initializePlayer()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
