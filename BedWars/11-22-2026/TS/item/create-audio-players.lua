-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager

return {
    createAudioPlayers = function(...) -- createAudioPlayers | line: 6
        -- upvalues: AudioCategory (copy), AudioManager (copy)
        local t1 = { ... }

        local function v1(p1) -- line: 9
            -- upvalues: AudioCategory (copy), AudioManager (copy)
            return AudioManager:createAudioPlayer(p1, {
                category = AudioCategory.GAMEPLAY
            })
        end

        local v2 = table.create(#t1)

        for v3, v4 in t1 do
            local _ = v3 - 1

            v2[v3] = AudioManager:createAudioPlayer(v4, {
                category = AudioCategory.GAMEPLAY
            })
        end

        return v2
    end
}
