-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ResetTime = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ResetTime
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.PVP = "pvp"
t1.pvp = "PVP"
self.ARCADE = "arcade"
t1.arcade = "ARCADE"

local _ = {
    rotateInterval = 7200,
    resetTime = 1683324000,
    name = ""
}
local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "QueuePlaylistHandler"
    end
})

self2.__index = self2

function self2.new(...) -- line: 31
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1, p2, p3, p4) -- line: 35
    -- upvalues: ResetTime (copy)
    p1.id = p2
    p1.queues = p3
    p1.config = p4

    local v5 = if p4 == nil then p4 else p4.resetTime

    if v5 == nil then
        v5 = 1683324000
    end

    p1.resetTime = ResetTime.new(v5)
end

function self2.getCurrQueue(p5) -- line: 49
    local resetTime, config = p5.resetTime, p5.config

    if config ~= nil then
        config = config.rotateInterval
    end

    if config == nil then
        config = 7200
    end

    local v6 = tonumber(resetTime:getResetId(config))

    return p5.queues[v6 % #p5.queues + 1]
end

function self2.getNextQueue(p6) -- line: 62
    local resetTime, config = p6.resetTime, p6.config

    if config ~= nil then
        config = config.rotateInterval
    end

    if config == nil then
        config = 7200
    end

    local v7 = tonumber(resetTime:getResetId(config)) + 1

    return p6.queues[v7 % #p6.queues + 1]
end

function self2.getNextRotationTime(p7) -- line: 75
    local resetTime, config = p7.resetTime, p7.config

    if config ~= nil then
        config = config.rotateInterval
    end

    if config == nil then
        config = 7200
    end

    return resetTime:getNextResetTime(config)
end

function self2.getQueues(p8) -- line: 87
    return p8.queues
end

function self2.getResetData(p9) -- line: 90
    return p9.resetTime
end

function self2.getId(p10) -- line: 93
    return p10.id
end

function self2.getConfig(p11) -- line: 96
    return p11.config
end

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 103
        return "QueuePlaylistHandlerManager"
    end
})

self3.__index = self3

function self3.new(...) -- line: 108
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(p12, p13) -- line: 112
    p12.playlists = {}

    for v10, v11 in p13 do
        local _ = v10 - 1

        p12.playlists[v11:getId()] = v11
    end
end

function self3.getPlaylist(p14, p15) -- line: 125
    return p14.playlists[p15]
end

function self3.getPlaylists(p16) -- line: 130
    return p16.playlists
end

function self3.registerHandler(p17, p18) -- line: 133
    p17.playlists[p18:getId()] = p18
end

function self3.getPlaylistFromQueue(p19, p20) -- line: 139
    -- upvalues: v1 (copy)
    for v12, v13 in (v1.values(p19.playlists)) do
        local _ = v12 - 1
        local v14 = v13:getQueues()

        if table.find(v14, p20) ~= nil == true then
            return v13
        end
    end

    return nil
end

local v15 = self2.new(self.PVP, {
    QueueType.PVP_ARENA,
    QueueType.BRIDGE_DUEL,
    QueueType.GUN_GAME
}, {
    name = "PVP"
})
local v16 = self2.new(self.ARCADE, {
    QueueType.LASSO_WARS,
    QueueType.HYPER_GEN_TO4,
    QueueType.HOT_POTATO
}, {
    name = "ARCADE"
})

return {
    PLAYLIST_QUEUES_ENABLED = true,
    QueuePlaylistId = self,
    queuePlaylistManager = self3.new({ v15, v16 })
}
