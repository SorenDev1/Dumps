-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Workspace = services.CollectionService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getCurrentStatefulEntitySkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-skin-theme-meta").getCurrentStatefulEntitySkinMeta
local StatefulEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-type").StatefulEntityType
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local GolemBossClient = RuntimeLib.import(script, script.Parent, "golem-boss-client").GolemBossClient
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "SpiritGolemBossClient"
    end,
    __index = GolemBossClient
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 28
    -- upvalues: GolemBossClient (copy)
    GolemBossClient.constructor(p1, p2, p3, p4)
end

function self.handleActionRequest(p5, p6, p7) -- line: 31
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy), GolemBossClient (copy)
    GolemBossClient.handleActionRequest(p5, p6, p7)

    if p6 == "summon_heal_totems" then
        AnimationUtil:playAnimation(p5.gameEntity, GameAnimationUtil:getAssetId(AnimationType.GOLEM_BOSS_IDLE), {
            looped = false
        })
    end
end

function self.createGameEntity(p8, p9) -- line: 39
    -- upvalues: default (copy), CollectionService (copy), Workspace (copy), getCurrentStatefulEntitySkinMeta (copy), StatefulEntityType (copy), StatefulEntityUtil (copy)
    local clone = getCurrentStatefulEntitySkinMeta(StatefulEntityType.SPIRIT_GOLEM_BOSS).model:Clone()
    local v3 = clone:WaitForChild("RootPart", 5)

    if not v3 then
        default.Warn("Timed out waiting for " .. clone:GetFullName() .. ".RootPart")

        return nil
    end

    v3.Anchored = true
    StatefulEntityUtil:setEntityIgnoreQuery(clone)
    StatefulEntityUtil:setClientEntityNotCollidable(clone)
    clone:PivotTo(p9)
    p8.gameEntity = clone
    StatefulEntityUtil:hideStatefulEntity(p8.gameEntity)
    clone.Parent = Workspace
    CollectionService:AddTag(clone, "spiritGolem")
    p8:registerClientGameEntity(clone)
end

return {
    SpiritGolemBossClient = self
}
