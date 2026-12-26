-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BreakBlockDamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BreakBlockDamageType
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

return {
    SetupItemMetaHitSounds = function(p1) -- SetupItemMetaHitSounds | line: 7
        -- upvalues: BreakBlockDamageType (copy), AudioManager (copy), v1 (copy), GameSound (copy)
        for _, v2 in v1.values(p1) do
            if v2.block then
                local breakType = v2.block.breakType

                if breakType == BreakBlockDamageType.STONE then
                    local block = v2.block

                    if block.createPlaceAudioPlayers == nil then
                        block.createPlaceAudioPlayers = function() -- line: 15
                            -- upvalues: AudioManager (copy), GameSound (copy)
                            return { AudioManager:createAudioPlayer(GameSound.STONE_BREAK) }
                        end
                    end

                    local block2 = v2.block

                    if block2.createHitAudioPlayers == nil then
                        block2.createHitAudioPlayers = function() -- line: 21
                            -- upvalues: AudioManager (copy), GameSound (copy)
                            return { AudioManager:createAudioPlayer(GameSound.STONE_BREAK) }
                        end
                    end
                elseif breakType == BreakBlockDamageType.WOOD then
                    local block = v2.block

                    if block.createPlaceAudioPlayers == nil then
                        block.createPlaceAudioPlayers = function() -- line: 30
                            -- upvalues: AudioManager (copy), GameSound (copy)
                            return { AudioManager:createAudioPlayer(GameSound.WOOD_BREAK) }
                        end
                    end

                    local block2 = v2.block

                    if block2.createHitAudioPlayers == nil then
                        block2.createHitAudioPlayers = function() -- line: 36
                            -- upvalues: AudioManager (copy), GameSound (copy)
                            return { AudioManager:createAudioPlayer(GameSound.WOOD_BREAK) }
                        end
                    end
                elseif breakType == BreakBlockDamageType.DIRT then
                    local block = v2.block

                    if block.createPlaceAudioPlayers == nil then
                        block.createPlaceAudioPlayers = function() -- line: 45
                            -- upvalues: AudioManager (copy), GameSound (copy)
                            return { AudioManager:createAudioPlayer(GameSound.GENERIC_BLOCK_PLACE) }
                        end
                    end

                    local block2 = v2.block

                    if block2.createHitAudioPlayers == nil then
                        block2.createHitAudioPlayers = function() -- line: 51
                            -- upvalues: AudioManager (copy), GameSound (copy)
                            return { AudioManager:createAudioPlayer(GameSound.GENERIC_BLOCK_HIT) }
                        end
                    end
                elseif breakType == BreakBlockDamageType.WOOL then
                    local block = v2.block

                    if block.createPlaceAudioPlayers == nil then
                        block.createPlaceAudioPlayers = function() -- line: 60
                            -- upvalues: AudioManager (copy), GameSound (copy)
                            return { AudioManager:createAudioPlayer(GameSound.WOOL_BREAK) }
                        end
                    end

                    local block2 = v2.block

                    if block2.createHitAudioPlayers == nil then
                        block2.createHitAudioPlayers = function() -- line: 66
                            -- upvalues: AudioManager (copy), GameSound (copy)
                            return { AudioManager:createAudioPlayer(GameSound.WOOL_BREAK) }
                        end
                    end
                end
            end
        end
    end
}
