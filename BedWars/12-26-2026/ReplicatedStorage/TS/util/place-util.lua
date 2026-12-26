-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "place-id")
local GameId, PlaceId = v1.GameId, v1.PlaceId
local isLobbyServer, isAfkServer
local t1 = {}

function t1.isGameServer() -- line: 13
    -- upvalues: isLobbyServer (ref), isAfkServer (ref)
    return not isLobbyServer() and not isAfkServer()
end

function isLobbyServer() -- line: 17
    -- upvalues: ConfigType (copy), getConfig (copy), PlaceId (copy)
    if getConfig(ConfigType.ForceLobbyServer) then
        return true
    end

    if getConfig(ConfigType.ForceGameServer) then
        return false
    end

    return game.PlaceId == PlaceId.LOBBY
end

t1.isLobbyServer = isLobbyServer

function isAfkServer() -- line: 27
    -- upvalues: ConfigType (copy), getConfig (copy), PlaceId (copy)
    if getConfig(ConfigType.ForceAfkServer) then
        return true
    end

    return game.PlaceId == PlaceId.AFK
end

t1.isAfkServer = isAfkServer

function t1.isProduction() -- line: 34
    -- upvalues: GameId (copy)
    return game.GameId == GameId.PRODUCTION
end

local isDevTesting

function t1.isStaging(p1) -- line: 39
    -- upvalues: RunService (copy), GameId (copy), isDevTesting (ref)
    if p1 ~= nil and p1 then
        if game.GameId == GameId.STAGING then
            return true
        end

        return isDevTesting() or RunService:IsStudio()
    end

    if game.GameId == GameId.STAGING then
        return true
    end

    return (isDevTesting())
end

function isDevTesting() -- line: 50
    -- upvalues: GameId (copy)
    if game.GameId == GameId.DEV_TESTING_1 or game.GameId == GameId.DEV_TESTING_2 then
        return true
    end

    return game.GameId == GameId.DEV_TESTING_3
end

t1.isDevTesting = isDevTesting

return {
    PlaceUtil = t1
}
