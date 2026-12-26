-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BaconBladeBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "bacon-blade-balance").BaconBladeBalance
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "GreasedController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GreasedController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitClient2 (copy), Players (copy), KnitController (copy), BaconBladeBalance (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("GreaseStatusApplied", function(p3) -- line: 30
        -- upvalues: KnitClient2 (copy), Players (copy), BaconBladeBalance (copy)
        if p3.player ~= Players.LocalPlayer then
            return nil
        end

        if p3.player.Character.Humanoid:GetState() ~= Enum.HumanoidStateType.Physics then
            KnitClient2.Controllers.TaserController:taseSelf(BaconBladeBalance.MIN_GET_UP_TIME + math.random() * (BaconBladeBalance.MAX_GET_UP_TIME - BaconBladeBalance.MIN_GET_UP_TIME))
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
