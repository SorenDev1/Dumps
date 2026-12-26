-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "InvisibleCloakSpeedBoostController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "InvisibleCloakSpeedBoostController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: WatchCharacter (copy), KnitClient (copy), Maid (copy), Players (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4, p5) -- line: 29
        -- upvalues: KnitClient (copy), Maid (copy), Players (copy)
        if p3 ~= Players.LocalPlayer then
            return nil
        end

        local v3 = Maid.new()

        local function v4() -- line: 34
            -- upvalues: p4 (copy), v3 (copy), KnitClient (copy)
            v3:DoCleaning()

            local CloakUpgradeSpeedBoost = p4:GetAttribute("CloakUpgradeSpeedBoost")

            if CloakUpgradeSpeedBoost == nil then
                return nil
            end

            v3:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = false,
                moveSpeedMultiplier = CloakUpgradeSpeedBoost
            }))
        end

        p5:GiveTask(p4:GetAttributeChangedSignal("CloakUpgradeSpeedBoost"):Connect(v4))
        p5:GiveTask(v3)
        v4()
    end)
end

KnitClient.CreateController(self.new())

return nil
