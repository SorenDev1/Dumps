-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PvPArenaBaseAugmentController = RuntimeLib.import(script, script.Parent.Parent.Parent, "pvp-arena-base-augment-controller").PvPArenaBaseAugmentController
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "PvPArenaMartinAugmentController"
    end,
    __index = PvPArenaBaseAugmentController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: PvPArenaAugmentType (copy), PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.constructor(p1, PvPArenaAugmentType.MARTIN)
    p1.Name = "PvPArenaMartinAugmentController"
end

function self.onActivated(_) -- line: 28
    -- upvalues: Flamework (copy), KnitClient (copy), AbilityId (copy), BedwarsImageId (copy), Players (copy)
    KnitClient.Controllers.PvpArenaAugmentAbilityController:registerAbilities({
        AbilityId.CACTUS_FIRE
    })

    local v3 = KnitClient.Controllers.PvpArenaAugmentAbilityController:getAbilityType(AbilityId.CACTUS_FIRE)

    if not v3 then
        return nil
    end

    KnitClient.Controllers.CactusController:initKit(Players.LocalPlayer)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.CACTUS_FIRE)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CACTUS_FIRE, {
        abilityType = v3,
        abilityButton = {
            icon = BedwarsImageId.CACTUS_BALL
        }
    })
end

KnitClient.CreateController(self.new())

return nil
