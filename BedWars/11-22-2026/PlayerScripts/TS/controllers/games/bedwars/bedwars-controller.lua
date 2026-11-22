-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContentProvider, Players = services.CollectionService, services.ContentProvider, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local KitsUpdateEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").KitsUpdateEventZap
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "BedwarsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedwarsController"
end

function self.KnitStart(_) -- line: 46
    -- upvalues: RuntimeLib (copy), Flamework (copy), KnitClient (copy), KnitClient2 (copy), make (copy), ContentProvider (copy), Players (copy), ClientSyncEvents (copy), KitsUpdateEventZap (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), getQueueMeta (copy), QueueType (copy), BedPlatingUtil (copy), BedwarsImageId (copy), getItemMeta (copy), ItemType (copy), ItemUtil (copy), GamePlayerUtil (copy), default (copy)
    RuntimeLib.Promise.defer(function() -- line: 47
        -- upvalues: make (copy), ContentProvider (copy), getItemMeta (copy), ItemType (copy), ItemUtil (copy)
        local t4 = {
            ItemType.WOOL_BLUE,
            ItemType.WOOL_RED,
            ItemType.WOOL_GREEN,
            ItemType.WOOL_YELLOW,
            ItemType.WOOD_PLANK_OAK,
            ItemType.STONE_BRICK,
            ItemType.TNT
        }
        local t5 = {}

        local function v3(p3) -- line: 50
            -- upvalues: t5 (copy), make (copy), getItemMeta (copy), ItemUtil (copy)
            local v4 = getItemMeta(p3)

            table.insert(t5, (ItemUtil.createItemInstance(p3)))
            table.insert(t5, (make("ImageLabel", {
                Image = v4.image
            })))
        end

        for v7, v8 in t4 do
            v3(v8, v7 - 1, t4)
        end

        ContentProvider:PreloadAsync(t5)
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 65
        -- upvalues: RuntimeLib (copy), KnitClient2 (copy), Players (copy), ClientStore (copy), QueueType (copy)
        RuntimeLib.Promise.defer(function() -- line: 66
            -- upvalues: p4 (copy), KnitClient2 (copy), Players (copy), ClientStore (copy), QueueType (copy)
            if KnitClient2.Controllers.MatchController:getQueueType() == QueueType.JUGGERNAUT_V2 then
                local PlayerFromCharacter = Players:GetPlayerFromCharacter(p4.fromEntity)

                if PlayerFromCharacter then
                    local v9 = KnitClient2.Controllers.TeamController:getPlayerTeam(PlayerFromCharacter)

                    if v9 and v9.id == "1" then
                        return nil
                    end
                end
            end

            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p4.fromEntity)
            local PlayerFromCharacter2 = Players:GetPlayerFromCharacter(p4.entityInstance)

            if PlayerFromCharacter then
                local v10 = PlayerFromCharacter2 or p4.entityInstance:GetAttribute("CountAsPlayer")

                if v10 ~= 0 and v10 == v10 and v10 ~= "" and v10 then
                    ClientStore:dispatch({
                        type = "BedwarsIncrementKills",
                        userId = PlayerFromCharacter.UserId
                    })
                elseif KnitClient2.Controllers.MatchController:getQueueType() == QueueType.SURVIVAL then
                    if p4.entityInstance.Name == "SurvivalCrateEntity" then
                        return nil
                    end

                    ClientStore:dispatch({
                        type = "BedwarsIncrementKills",
                        userId = PlayerFromCharacter.UserId
                    })
                end
            end

            if not PlayerFromCharacter2 then
                return nil
            end

            if p4.finalKill then
                ClientStore:dispatch({
                    type = "BedwarsSetFinalDeaths",
                    dead = true,
                    userId = PlayerFromCharacter2.UserId
                })
            end
        end)
    end)
    KitsUpdateEventZap.On(function(p5, p6) -- line: 109
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "BedwarsSetKits",
            userId = p5,
            kit = p6
        })
    end)
    default.Client:WaitFor("BedwarsBedBreak"):andThen(function(p7) -- line: 118
        -- upvalues: RuntimeLib (copy), Flamework (copy), KnitClient2 (copy), Players (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), BedPlatingUtil (copy), BedwarsImageId (copy), GamePlayerUtil (copy)
        p7:Connect(function(p8) -- line: 119
            -- upvalues: RuntimeLib (copy), Flamework (copy), KnitClient2 (copy), Players (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), BedPlatingUtil (copy), BedwarsImageId (copy), GamePlayerUtil (copy)
            ClientStore:dispatch({
                type = "BedwarsSetBedStatus",
                teamId = p8.brokenBedTeam.id,
                bedStatus = BedPlatingUtil.BedStatus.BED_BROKEN
            })

            local t6 = {
                type = "BedwarsSetBedBreaks"
            }
            local player = p8.player

            t6.userId = if player ~= nil then player.UserId else player
            ClientStore:dispatch(t6)

            if p8.player then
                local v11 = EntityUtil:getEntity(p8.player)

                KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

                local v12 = Flamework.resolveDependency("client/controllers/game/kill-feed/kill-feed-controller@KillFeedController")
                local t7 = {}
                local t8 = {
                    name = GamePlayerUtil.getGamePlayer(p8.player):getDisplayName(),
                    userId = p8.player.UserId
                }
                local v13

                if RuntimeLib.instanceof(v11, PlayerEntity) then
                    v13 = KnitClient2.Controllers.TeamController:getPlayerTeam(v11:getPlayer())

                    if v13 ~= nil then
                        v13 = v13.id
                    end
                end

                t8.teamId = v13
                t7.killer = t8
                t7.victim = {
                    name = p8.brokenBedTeam.displayName .. " Bed",
                    teamId = p8.brokenBedTeam.id,
                    icon = BedwarsImageId.BED_BROKEN_ICON
                }
                t7.killIcons = { BedwarsImageId.STAT_UPGRADE_DESTRUCTION }
                v12:addToKillFeed(t7)
            end
        end)
    end)
    default.Client:WaitFor("BedwarsSuddenDeath"):andThen(function(p9) -- line: 171
        -- upvalues: ClientStore (copy)
        p9:Connect(function(_) -- line: 172
            -- upvalues: ClientStore (copy)
            ClientStore:dispatch({
                type = "BedwarsSetBedAliveSuddenDeath"
            })
        end)
    end)
    ClientSyncEvents.PlaceBlock:connect(function(p11) -- line: 179
        -- upvalues: ClientStore (copy), getQueueMeta (copy)
        local queueType = ClientStore:getState().Game.queueType

        if not queueType then
            return nil
        end

        local v14 = getQueueMeta(queueType)

        if v14 and v14.disableBlockPlace then
            p11:setCancelled(true)
        end
    end)
end

function self.getTeamBed(_, p13) -- line: 190
    -- upvalues: CollectionService (copy)
    local Tagged = CollectionService:GetTagged("bed:" .. p13)

    if Tagged ~= nil then
        Tagged = Tagged[1]
    end

    return Tagged
end

function self.getAllBeds(_) -- line: 197
    -- upvalues: CollectionService (copy)
    return CollectionService:GetTagged("bed")
end

return {
    BedwarsController = KnitClient.CreateController(self.new())
}
