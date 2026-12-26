-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ActionButton = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ActionButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, RunService = services.ContextActionService, services.Players, services.RunService
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local _ = CooldownId.MASS_HAMMER
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "MassHammerController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "MassHammerController"
    p1.maid = Maid.new()
    p1.cooldownHasEnded = true
    p1.hasWeapon = false
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: Flamework (copy), ActionButton (copy), Maid (copy), src2 (copy), ContextActionService (copy), Players (copy), RunService (copy), HandKnitController (copy), default2 (copy)
    HandKnitController.KnitStart(p2)
    RunService.Heartbeat:Connect(function() -- line: 44
        -- upvalues: p2 (copy), Flamework (copy), ActionButton (copy), Maid (copy), src2 (copy), ContextActionService (copy)
        if p2.cooldownHasEnded ~= true or p2.hasWeapon ~= true then
            if p2.useAbilityMaid then
                p2.useAbilityMaid:DoCleaning()
                p2.useAbilityMaid = nil
            end
        else
            if p2.useAbilityMaid ~= nil then
                return nil
            end

            p2.useAbilityMaid = Maid.new()

            local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(ActionButton, {
                actionName = "use-mass_hammer",
                text = "Mass Hammer",
                interactionKey = Enum.KeyCode.F,
                onActivated = function() -- onActivated | line: 54
                    -- upvalues: p2 (copy)
                    p2:activateAbility()
                end
            }))

            p2.useAbilityMaid:GiveTask(v3)
            p2.useAbilityMaid:GiveTask(function() -- line: 60
                -- upvalues: ContextActionService (copy)
                ContextActionService:UnbindAction("use-mass_hammer")
            end)
        end
    end)
    default2.Client:OnEvent("MassHammerSpeedMod", function(p3) -- line: 68
        -- upvalues: p2 (copy), Players (copy)
        if not Players.LocalPlayer.Character then
            return nil
        end

        p2:speedScale(Players.LocalPlayer.Character, p3.speed)
    end)
    default2.Client:OnEvent("EndMassHammerCooldown", function() -- line: 75
        -- upvalues: p2 (copy)
        p2.cooldownHasEnded = true
    end)
    default2.Client:OnEvent("MassHammerCleanUp", function() -- line: 78
        -- upvalues: p2 (copy)
        p2:cleanUpDuty()
        p2.cooldownHasEnded = false
    end)
end

function self.activateAbility(p4) -- line: 84
    -- upvalues: default2 (copy)
    p4.cooldownHasEnded = false
    default2.Client:Get("UseMassHammer"):SendToServer()
end

function self.isRelevantItem(_, p6) -- line: 88
    -- upvalues: ItemType (copy)
    return p6.itemType == ItemType.MASS_HAMMER
end

function self.onEnable(p7, _, _) -- line: 91
    p7.hasWeapon = true
end

function self.onDisable(p10) -- line: 94
    p10.hasWeapon = false
    p10.maid:DoCleaning()
    p10:cleanUpDuty()
end

function self.speedScale(p11, p12, p13) -- line: 99
    -- upvalues: default (copy), KnitClient2 (copy)
    local v4 = p12:WaitForChild("Humanoid", 5)

    p11.maid:DoCleaning()

    if not v4 then
        default.Warn("MassHammerController: \"Humanoid\" did not appear under " .. p12:GetFullName())

        return nil
    end

    p11.maid:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = p13
    }))
end

function self.cleanUpDuty(p14) -- line: 111
    if p14.useAbilityMaid then
        p14.useAbilityMaid:DoCleaning()
        p14.useAbilityMaid = nil
    end
end

KnitClient.CreateController(self.new())

return nil
