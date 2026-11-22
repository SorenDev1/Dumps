-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local getDamageTypeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type-meta").getDamageTypeMeta
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local MonsterIconUtil = RuntimeLib.import(script, script.Parent, "monster-icons").MonsterIconUtil
local KillFeedWrapper = RuntimeLib.import(script, script.Parent, "ui", "kill-feed-app").KillFeedWrapper
local KillFeedCard = RuntimeLib.import(script, script.Parent, "ui", "kill-feed-card", "kill-feed-card").KillFeedCard
local t1 = {
    StatefulEntityTag.DIAMOND_GUARDIAN,
    StatefulEntityTag.GOLEM_BOSS,
    StatefulEntityTag.GOOSE_BOSS,
    StatefulEntityTag.VOID_CRATE,
    StatefulEntityTag.TARGET_DUMMY,
    StatefulEntityTag.BHAA,
    MonsterType.PLAYER_DUMMY,
    "Drone"
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "KillFeedController"
    end
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 42
end

function self.onStart(p2) -- line: 44
    -- upvalues: RuntimeLib (copy), KnitClient (copy), v1 (copy), DamageType (copy), PlayerEntity (copy), EntityUtil (copy), getQueueMeta (copy), BedwarsImageId (copy), GamePlayerUtil (copy), default2 (copy), PlaceUtil (copy), MonsterIconUtil (copy)
    if PlaceUtil.isLobbyServer() or getQueueMeta((KnitClient.Controllers.MatchController:getQueueTypeAsync():expect())).disableKillFeed then
        return nil
    end

    p2:setupKillFeedContainer()
    KnitClient.Controllers.CombatController:onEntityDeath(function(p3) -- line: 54
        -- upvalues: p2 (copy), RuntimeLib (copy), KnitClient (copy), v1 (copy), DamageType (copy), PlayerEntity (copy), EntityUtil (copy), BedwarsImageId (copy), GamePlayerUtil (copy), MonsterIconUtil (copy)
        local v5 = EntityUtil:getEntity(p3.entityInstance)

        if not v5 or not p2:shouldShowKillfeed(v5) then
            return nil
        end

        local v6 = if p3.fromEntity then EntityUtil:getEntity(p3.fromEntity) else nil
        local t5 = {}
        local t6 = {}
        local v7

        if RuntimeLib.instanceof(v6, PlayerEntity) then
            local v8 = GamePlayerUtil.getGamePlayer(v6:getPlayer()):getDisplayName()

            if v8 == nil then
                v8 = v6:getPlayer().DisplayName
            end

            v7 = v8
        elseif v6 then
            v7 = if v6 ~= nil then v6:getInstance().Name else v6
        else
            local v9 = p2:getKillerNameFromDamageType(p3.damageType)

            if v9 == nil then
                v9 = string.gsub(DamageType[p3.damageType], "_", " ")
            end

            v7 = v9
        end

        for v10, v11 in (p2:getDamageIconsFromDamageEvent(p3.damageType, p3.itemUsed)) do
            local _ = v10 - 1

            table.insert(t5, v11)

            local _ = #t5
        end

        if p3.finalKill and RuntimeLib.instanceof(v5, PlayerEntity) then
            table.insert(t5, BedwarsImageId.SKULL_LINE_ICON)
        end

        local v12

        if RuntimeLib.instanceof(v5, PlayerEntity) then
            local v13 = GamePlayerUtil.getGamePlayer(v5:getPlayer()):getDisplayName()

            if v13 == nil then
                v13 = v5:getPlayer().DisplayName
            end

            v12 = v13
        else
            v12 = v5:getInstance().Name
        end

        if p3.deathPayout then
            for v14, v15 in (v1.entries(p3.deathPayout)) do
                local _ = v14 - 1
                local v17 = tonumber(v15[1])

                if v17 ~= 0 and v17 == v17 and v17 then
                    t6[v17] = v15[2]
                end
            end
        end

        task.spawn(function() -- line: 134
            -- upvalues: p3 (copy), v5 (copy), t5 (copy), t6 (copy), v6 (copy), v7 (ref), v12 (ref), p2 (copy), RuntimeLib (copy), KnitClient (copy), PlayerEntity (copy), MonsterIconUtil (copy)
            local t7 = {}
            local t8 = {
                name = v7,
                userId = if RuntimeLib.instanceof(v6, PlayerEntity) then v6:getPlayer().UserId else nil
            }
            local v18

            if RuntimeLib.instanceof(v6, PlayerEntity) then
                v18 = KnitClient.Controllers.TeamController:getPlayerTeam(v6:getPlayer())

                if v18 ~= nil then
                    v18 = v18.id
                end
            end

            t8.teamId = v18
            t7.killer = t8

            local t9 = {
                name = v12,
                userId = if RuntimeLib.instanceof(v5, PlayerEntity) then v5:getPlayer().UserId else nil
            }
            local v19

            if RuntimeLib.instanceof(v5, PlayerEntity) then
                v19 = KnitClient.Controllers.TeamController:getPlayerTeam(v5:getPlayer())

                if v19 ~= nil then
                    v19 = v19.id
                end
            end

            t9.teamId = v19
            t9.icon = if RuntimeLib.instanceof(v5, PlayerEntity) then nil else MonsterIconUtil.getIconFromName(v5:getInstance().Name)
            t7.victim = t9
            t7.killIcons = t5
            t7.killPayout = if RuntimeLib.instanceof(v6, PlayerEntity) then t6[v6:getPlayer().UserId] else nil
            t7.multiKillCount = p3.multiKillCount
            p2:addToKillFeed(t7)
        end)
    end)
    default2.Client:Get("AddPlayerToKillFeed"):Connect(function(p4) -- line: 188
        -- upvalues: p2 (copy)
        p2:addToKillFeed(p4)
    end)
end

function self.setupKillFeedContainer(p5) -- line: 192
    -- upvalues: default (copy), src (copy), Players (copy), KillFeedWrapper (copy)
    local v20 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v20 then
        default.Warn("KillFeedController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    p5.killFeedContainer = src.mount(src.createElement(KillFeedWrapper), v20)
end

function self.addToKillFeed(p6, p7) -- line: 201
    -- upvalues: default (copy), src (copy), Players (copy), ItemType (copy), KillFeedCard (copy)
    if not p6.killFeedContainer then
        return nil
    end

    if p7.killPayout then
        local v21 = false

        for v22, v23 in {
                {
                    minAmount = 2,
                    itemType = ItemType.EMERALD
                },
                {
                    minAmount = 2,
                    itemType = ItemType.DIAMOND
                },
                {
                    minAmount = 2,
                    itemType = ItemType.GOLD
                },
                {
                    minAmount = 2,
                    itemType = ItemType.VOID_CRYSTAL
                }
            } do
            local _ = v22 - 1
            local killPayout = p7.killPayout

            if killPayout ~= nil then
                killPayout = killPayout[v23.itemType]

                if killPayout ~= nil then
                    killPayout = killPayout.amount
                end
            end

            if killPayout == nil then
                killPayout = 0
            end

            if v23.minAmount <= killPayout then
                v21 = true
                break
            end
        end

        if not v21 then
            p7.killPayout = nil
        end
    end

    local v24 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v24 then
        default.Warn("KillFeedController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local v25 = v24:WaitForChild("KillFeedGui", 5)

    if not v25 then
        default.Warn("KillFeedController: \"KillFeedGui\" did not appear under " .. v24:GetFullName())

        return nil
    end

    local v26 = v25:WaitForChild("KillFeedContainer", 5)

    if v26 then
        src.mount(src.createElement(KillFeedCard, {
            KillFeedData = p7
        }), v26)

        return
    end

    default.Warn("KillFeedController: \"KillFeedContainer\" did not appear under " .. v25:GetFullName())

    return nil
end

function self.getKillerNameFromDamageType(_, p9) -- line: 269
    -- upvalues: DamageType (copy), getDamageTypeMeta (copy)
    if p9 == DamageType.VOID then
        return "VOID"
    end

    if p9 == DamageType.FALL then
        return "FALL DAMAGE"
    end

    if p9 == DamageType.MINIGAME_DAMAGE then
        return "STORM"
    end

    if p9 == DamageType.WINTER_BOSS_DAMAGE then
        return "Adetunde"
    end

    if p9 == DamageType.SPIDER_QUEEN_BOSS then
        return "Spider Queen"
    end

    if p9 == DamageType.BOMBER_PENGUIN then
        return "Bomber Penguin"
    end

    if p9 == DamageType.SKELETON_KIT_POISON then
        return "Marrow's Poison"
    end

    local v27 = getDamageTypeMeta(p9)

    if v27 ~= nil then
        v27 = v27.name
    end

    return v27
end

function self.getDamageIconsFromDamageEvent(_, p11, p12) -- line: 301
    -- upvalues: DamageType (copy), getDamageTypeMeta (copy), BedwarsImageId (copy), getItemMeta (copy)
    local t10 = {}
    local v28 = if p12 then getItemMeta(p12) else nil

    if (p11 == DamageType.SWORD or (if v28 == nil then v28 else v28.sword)) and p12 or (p11 == DamageType.PROJECTILE or (if v28 == nil then v28 else v28.projectileSource)) and p12 then
        local image = getItemMeta(p12).image

        if image ~= "" and image then
            table.insert(t10, image)
        end
    end

    local v29 = getDamageTypeMeta(p11)

    if v29 ~= nil then
        v29 = v29.killFeedIcon
    end

    if v29 ~= "" and v29 then
        table.insert(t10, v29)

        return t10
    end

    table.insert(t10, BedwarsImageId.killfeed.sword)

    return t10
end

function self.shouldShowKillfeed(_, p14) -- line: 356
    -- upvalues: RuntimeLib (copy), CollectionService (copy), PlayerEntity (copy), t1 (copy)
    if RuntimeLib.instanceof(p14, PlayerEntity) then
        return true
    end

    local v30 = p14:getInstance()

    for v31, v32 in t1 do
        local _ = v31 - 1

        if CollectionService:HasTag(v30, v32) then
            return true
        end
    end

    return false
end

Reflect.defineMetadata(self, "identifier", "client/controllers/game/kill-feed/kill-feed-controller@KillFeedController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    KillFeedController = self
}
