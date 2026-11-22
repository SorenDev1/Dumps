-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getPvPArenaAugmentMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-meta").getPvPArenaAugmentMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "PvPArenaBaseAugmentController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 17
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.PVP_ARENA })
    p1.Name = "PvPArenaBaseAugmentController"
    p1.augmentType = p2
    p1.config = p1:getAugmentConfig()
end

function self.onGameInit(p3) -- line: 23
    -- upvalues: ClientSyncEvents (copy)
    ClientSyncEvents.PvPArenaAugmentClientSelected:connect(function(p4) -- line: 24
        -- upvalues: p3 (copy)
        if p3.augmentType == p4.augmentType then
            p3:onActivated()
        end
    end)
end

function self.getAugmentConfig(p5) -- line: 30
    -- upvalues: getPvPArenaAugmentMeta (copy)
    return getPvPArenaAugmentMeta(p5.augmentType).config()
end

return {
    PvPArenaBaseAugmentController = self
}
