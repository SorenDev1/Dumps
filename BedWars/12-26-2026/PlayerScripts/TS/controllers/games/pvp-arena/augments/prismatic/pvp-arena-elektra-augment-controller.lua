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
        return "PvpArenaElektraAugmentController"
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
    PvPArenaBaseAugmentController.constructor(p1, PvPArenaAugmentType.ELEKTRA_DASH)
    p1.Name = "PvpArenaElektraAugmentController"
end

function self.onActivated(_) -- line: 28
    -- upvalues: Flamework (copy), KnitClient (copy), Players (copy), AbilityId (copy), BedwarsImageId (copy)
    KnitClient.Controllers.PvpArenaAugmentAbilityController:registerAbilities({
        AbilityId.ELECTRIC_DASH
    })

    local v3 = KnitClient.Controllers.PvpArenaAugmentAbilityController:getAbilityType(AbilityId.ELECTRIC_DASH)

    if not v3 then
        return nil
    end

    KnitClient.Controllers.ElektraController:add(Players.LocalPlayer)
    KnitClient.Controllers.ElektraController:initKit(Players.LocalPlayer)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.ELECTRIC_DASH)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ELECTRIC_DASH, {
        abilityType = v3,
        abilityButton = {
            icon = BedwarsImageId.ELECTRIC_DASH_ICON
        }
    })
end

KnitClient.CreateController(self.new())

return nil
