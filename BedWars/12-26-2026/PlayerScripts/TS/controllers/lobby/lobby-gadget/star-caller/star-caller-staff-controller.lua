-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "StarCallerStaffController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "StarCallerStaffController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: AnimationUtil (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 36
        -- upvalues: AnimationUtil (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p3.userCharacter == Players.LocalPlayer.Character and p3.ability == AbilityId.METEOR_SUMMON then
            local v3 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HALLOWEEN_BOSS_CAST))

            if v3 ~= nil then
                v3:AdjustSpeed(0.5)
            end
        end
    end)
end

function self.isRelevantItem(_, p5) -- line: 46
    -- upvalues: ItemType (copy)
    return p5.itemType == ItemType.METEOR_CALLER
end

function self.onEnable(p6, _, _) -- line: 49
    -- upvalues: Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
    p6:setupYield(function() -- line: 50
        -- upvalues: p6 (copy), Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
        p6.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.METEOR_SUMMON, {
            abilityType = "ItemPrimary",
            abilityButton = {
                icon = BedwarsImageId.METEOR
            }
        }):expect())

        return function() -- line: 57
            -- upvalues: p6 (copy)
            p6.maid:DoCleaning()
        end
    end)
end

function self.onDisable(p9) -- line: 62
    p9.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
