-- https://lua.expert

local GamePlayer = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "player", "game-player").GamePlayer
local t1 = {}

function t1.getGamePlayer(p1) -- line: 7
    -- upvalues: GamePlayer (copy)
    return GamePlayer.new(p1)
end

t1.UserId = {
    SnickTrix = 22641473,
    spleenhook = 225721992,
    grilme99 = 75380482,
    vorlias = 4308133
}

return {
    GamePlayerUtil = t1
}
