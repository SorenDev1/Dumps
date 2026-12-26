-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "BalloonSkin"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 17
end

self.BALLOON_SKIN_MODELS = {
    "InflatedBalloon",
    "InflatedBalloonGhost1",
    "InflatedBalloonDino",
    "InflatedBalloonGoose",
    "InflatedBalloonPenguin",
    "InflatedBalloonDodo"
}
self.BALLOON_POP_SOUNDS = {
    GameSound.BALLOON_POP_GHOSTLY
}
self.BALLOON_SKIN_MODELS_LOBBY = {
    "InflatedBalloonDodo",
    "InflatedBalloonDino",
    "InflatedBalloonGoose",
    "InflatedBalloonPenguin"
}
self.BALLOON_FLOAT_AWAY_SKIN_MODELS = {
    "InflatedBalloonDodo",
    "InflatedBalloonDino",
    "InflatedBalloonGoose",
    "InflatedBalloonPenguin"
}
self.BALLOON_SKIN_MODELS_COLORS = {
    InflatedBalloonDodo = Color3.fromHex("#e67c05"),
    InflatedBalloonDino = Color3.fromHex("#3a9c47"),
    InflatedBalloonGoose = Color3.fromHex("#e3b707"),
    InflatedBalloonPenguin = ColorUtil.WHITE
}

return {
    BalloonSkin = self
}
