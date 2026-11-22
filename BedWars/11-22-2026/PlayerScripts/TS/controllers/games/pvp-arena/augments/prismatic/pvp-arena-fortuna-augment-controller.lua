-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PvPArenaBaseAugmentController = RuntimeLib.import(script, script.Parent.Parent.Parent, "pvp-arena-base-augment-controller").PvPArenaBaseAugmentController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "PvpArenaFortunaAugmentController"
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
    PvPArenaBaseAugmentController.constructor(p1, PvPArenaAugmentType.FORTUNA)
    p1.Name = "PvpArenaFortunaAugmentController"
end

function self.onActivated(_) -- line: 28
    -- upvalues: Flamework (copy), KnitClient (copy), Players (copy), AbilityId (copy), BedwarsImageId (copy)
    KnitClient.Controllers.PvpArenaAugmentAbilityController:registerAbilities({
        AbilityId.CARD_THROW,
        AbilityId.CARD_UPGRADES
    })

    local v3 = KnitClient.Controllers.PvpArenaAugmentAbilityController:getAbilityType(AbilityId.CARD_THROW)
    local v4 = KnitClient.Controllers.PvpArenaAugmentAbilityController:getAbilityType(AbilityId.CARD_UPGRADES)

    if not v3 or not v4 then
        return nil
    end

    KnitClient.Controllers.FortunaController:add(Players.LocalPlayer)
    KnitClient.Controllers.FortunaController:initKit(Players.LocalPlayer)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.CARD_THROW)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.CARD_UPGRADES)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CARD_THROW, {
        abilityButton = {
            icon = BedwarsImageId.CARD_THROW
        },
        abilityType = v3
    }):andThen(function() -- line: 45
        -- upvalues: v4 (copy), Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CARD_UPGRADES, {
            abilityButton = {
                icon = BedwarsImageId.CARD_UPGRADE
            },
            abilityType = v4
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
