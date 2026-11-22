-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local getProjectileTypeByEncoding = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "encoding", "projectile-type-encoding").getProjectileTypeByEncoding
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "FrostedSnowballController"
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
    p1.Name = "FrostedSnowballController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), KnitController (copy), EntityDamageEventZap (copy), getProjectileTypeByEncoding (copy)
    KnitController.KnitStart(p2)
    EntityDamageEventZap.On(function(p3, _, _, _, _, _, _, p10, _, _, _, _, _, _) -- line: 29
        -- upvalues: KnitClient (copy), Maid (copy), Players (copy), getProjectileTypeByEncoding (copy)
        local projectileData

        if p10 ~= nil then
            projectileData = p10.projectileData

            if projectileData ~= nil then
                projectileData = projectileData.projectileType
            end
        else
            projectileData = p10
        end

        if projectileData ~= 0 and projectileData == projectileData and projectileData and getProjectileTypeByEncoding(p10.projectileData.projectileType) == "frosted_snowball" and p3 == Players.LocalPlayer.Character then
            local v3 = Maid.new()

            v3:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = 0.6
            }))
            task.delay(1, function() -- line: 45
                -- upvalues: v3 (copy)
                v3:DoCleaning()
            end)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
