-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "MapSaveUtil"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 20
end

function self.canBypassCopylock(_, p3, p4) -- line: 22
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    return (if RunService:IsClient() then KnitClient.Controllers.PermissionController:hasAnyPermissions({ "artist", "admin" }) elseif RunService:IsServer() then KnitServer.Services.BedwarsPermissionService:playerHasAnyPermissions(p3, { "artist", "admin" }) else false) or p3.UserId == p4
end

self.MAX_MAP_SAVES = 5
self.MAX_SERIALIZED_MAP_BYTES = 4E+06
self.MAP_DESCRIPTION_MAX_CHARS = 160
self.MAP_NAME_MAX_CHARS = 36
self.MAP_MAX_TAGS = 3
self.OFFICIAL_THUMBNAILS = {
    EmoteType.STAR_COLLECTOR_FUN,
    EmoteType.ARSON,
    EmoteType.LUCKY_GIFT,
    EmoteType.DUCK_CELEBRATION,
    EmoteType.LASSY_CELEBRATION
}

return {
    MapSaveUtil = self
}
