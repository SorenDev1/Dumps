-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BreakBlockDamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BreakBlockDamageType
local BlockFootstepSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "footstep-sounds").BlockFootstepSound
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local createAudioPlayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "create-audio-players").createAudioPlayers
local t1 = {}

function t1.wool(p1) -- line: 16
    -- upvalues: BreakBlockDamageType (copy), BlockFootstepSound (copy), GameSound (copy), createAudioPlayers (copy)
    local v1 = if p1 == nil then p1 else p1.displayName

    if v1 == nil then
        v1 = "Wool"
    end

    local t2 = {
        displayName = v1
    }

    t2.footstepSound = BlockFootstepSound.WOOL

    local t3 = {
        health = 8,
        blastResistance = 0.65,
        wool = true,
        breakType = BreakBlockDamageType.WOOL,
        createHitAudioPlayers = function() -- createHitAudioPlayers | line: 32
            -- upvalues: GameSound (copy), createAudioPlayers (copy)
            return createAudioPlayers(GameSound.WOOL_BREAK)
        end,
        createPlaceAudioPlayers = function() -- createPlaceAudioPlayers | line: 35
            -- upvalues: GameSound (copy), createAudioPlayers (copy)
            return createAudioPlayers(GameSound.GENERIC_BLOCK_PLACE)
        end,
        greedyMesh = {
            textures = {}
        },
        minecraftConversions = if p1 == nil then p1 else p1.minecraftConversions
    }

    t3.flammable = true
    t3.regenSpeed = 0.05
    t2.block = t3

    local v2 = if p1 == nil then p1 else p1.image

    if v2 ~= "" and v2 then
        t2.image = p1.image
    end

    local v3 = if p1 == nil then p1 else p1.description

    if v3 ~= "" and v3 then
        t2.description = p1.description
    end

    return t2
end

return {
    BaseItems = t1
}
