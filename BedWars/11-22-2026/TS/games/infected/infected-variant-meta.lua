-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local InfectedVariantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-variant-type").InfectedVariantType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function getRandomInfectedVariant() -- line: 8
    -- upvalues: RandomUtil (copy), v1 (copy), InfectedVariantType (copy)
    return RandomUtil.fromList(unpack(v1.values(InfectedVariantType)))
end

local t1 = {
    [InfectedVariantType.DISRUPTOR] = {
        shortDesc = "DISABLE ENEMIES AND GENERATORS",
        image = images.kits.disruptor.disruptor_image
    },
    [InfectedVariantType.RUSH] = {
        shortDesc = "FAST MOVESPEED",
        image = images.match_mechanics.status_effects.rush_image
    },
    [InfectedVariantType.TANK] = {
        shortDesc = "HIGH HP",
        image = images.game_modes.infected.tank_render
    },
    [InfectedVariantType.PROWLER] = {
        shortDesc = "SNEAK AND TRACK",
        image = images.match_mechanics.status_effects.prowler_image
    }
}

return {
    getRandomInfectedVariant = getRandomInfectedVariant,
    InfectedVariantMeta = t1,
    getInfectedVariantMetadata = function(p1) -- line: 29
        -- upvalues: t1 (copy)
        return t1[p1]
    end
}
