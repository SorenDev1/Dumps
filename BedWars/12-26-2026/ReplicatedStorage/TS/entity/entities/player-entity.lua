-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService = services.CollectionService, services.Players, services.RunService
local FriendlyFireAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").FriendlyFireAttr
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "PlayerEntity"
    end,
    __index = InventoryEntity
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 30
    -- upvalues: InventoryEntity (copy)
    InventoryEntity.constructor(p1, p3)
    p1.player = p2
end

function self.onServerSetup(p4) -- line: 34
    -- upvalues: InventoryEntity (copy)
    InventoryEntity.onServerSetup(p4)
end

function self.getPlayer(p5) -- line: 37
    return p5.player
end

function self.canAttack(p6, p7, p8) -- line: 40
    -- upvalues: RuntimeLib (copy), KnitClient (copy), KnitServer (copy), CollectionService (copy), Players (copy), RunService (copy), FriendlyFireAttr (copy), getQueueMeta (copy), GamePlayerUtil (copy), PlaceUtil (copy), GetAttribute (copy), InventoryEntity (copy), self (copy)
    if not InventoryEntity.canAttack(p6, p7) then
        return false
    end

    if not (PlaceUtil.isLobbyServer() and CollectionService:HasTag(p7:getInstance(), "Monster")) then
        local v3 = PlaceUtil.isLobbyServer() and p6.player:GetAttribute("LobbyFriendlyFire") == true

        if v3 then
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p7:getInstance())

            if PlayerFromCharacter ~= nil then
                PlayerFromCharacter = PlayerFromCharacter:GetAttribute("LobbyFriendlyFire")
            end

            v3 = PlayerFromCharacter == true
        end

        if v3 then
            print("Friendly fire enabled, returning true")
        elseif not (if p8 == nil then p8 else p8.friendlyFire) and GetAttribute(p6:getInstance(), FriendlyFireAttr) ~= true then
            if RunService:IsClient() then
                local MatchController = KnitClient.Controllers.MatchController

                if MatchController then
                    local v4 = MatchController:getQueueType()

                    if v4 and getQueueMeta(v4).enableFriendlyFire then
                        return true
                    end
                end
            elseif RunService:IsServer() then
                local MatchService = KnitServer.Services.MatchService
                local v5

                if MatchService then
                    v5 = MatchService:getMatchConfig()

                    if v5 ~= nil then
                        v5 = v5.queueType
                    end

                    if v5 and getQueueMeta(v5).enableFriendlyFire then
                        return true
                    end
                end
            end

            local v6 = GamePlayerUtil.getGamePlayer(p6:getPlayer())

            if RuntimeLib.instanceof(p7, self) then
                if GamePlayerUtil.getGamePlayer(p7:getPlayer()):getTeamId() == v6:getTeamId() then
                    return false
                end
            else
                local Team = p7:getInstance():GetAttribute("Team")

                if v6:getTeamId() == Team then
                    return false
                end

                local PlacedByUserId = p7:getInstance():GetAttribute("PlacedByUserId")

                if PlacedByUserId == nil then
                    PlacedByUserId = p7:getInstance():GetAttribute("PlayerUserId")
                end

                if PlacedByUserId ~= 0 and PlacedByUserId == PlacedByUserId and PlacedByUserId then
                    local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

                    if PlayerByUserId then
                        local v7 = GamePlayerUtil.getGamePlayer(PlayerByUserId)

                        if v6:getTeamId() == v7:getTeamId() then
                            return false
                        end
                    end
                end
            end
        end
    end

    return true
end

function self.getGamePlayer(p9) -- line: 135
    -- upvalues: GamePlayerUtil (copy)
    return GamePlayerUtil.getGamePlayer(p9.player)
end

return {
    PlayerEntity = self
}
