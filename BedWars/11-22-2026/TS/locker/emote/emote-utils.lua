-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local t1 = {
    emoteDuration = 4,
    emoteCooldown = 1
}

function t1.getIconResult(p1) -- line: 12
    -- upvalues: RandomUtil (copy), EmoteMeta (copy)
    local v1 = EmoteMeta[p1]

    return if v1.randomIcons and #v1.randomIcons ~= 0 then RandomUtil.randomArraySelectN(RandomUtil.shuffleArray(v1.randomIcons), 1)[1] else nil
end

return {
    EmoteUtils = t1
}
