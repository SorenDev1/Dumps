-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "MagmaBlockComponent"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_, p2) -- line: 19
    -- upvalues: KnitClient (copy), Players (copy), DamageType (copy), EntityUtil (copy)
    p2.Touched:Connect(function(p3) -- line: 20
        -- upvalues: KnitClient (copy), Players (copy), DamageType (copy), EntityUtil (copy)
        if not p3.Parent then
            return nil
        end

        local v3 = EntityUtil:getEntity(p3.Parent)

        if (if v3 == nil then v3 else v3:getInstance()) == Players.LocalPlayer.Character and (if v3 == nil then v3 else v3:isAlive()) then
            KnitClient.Controllers.DamageController:requestSelfDeath(DamageType.MAGMA_BLOCK)
        end
    end)
end

function self.Destroy(_) -- line: 40
end

self.Tag = "MagmaBlock"

return self
