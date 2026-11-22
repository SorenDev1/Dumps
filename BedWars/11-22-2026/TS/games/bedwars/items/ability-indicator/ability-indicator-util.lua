-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "AbilityIndicatorUtil"
    end
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 22
end

function self.calculateBlockTargetPoint(_, p3, p4, p5, p6, p7) -- line: 24
    -- upvalues: BlockEngine (copy), CollectionService (copy)
    local v3 = if p5 == nil then 400 else p5
    local v4 = RaycastParams.new()

    v4.FilterType = Enum.RaycastFilterType.Include

    local t4 = {}
    local v5 = #t4
    local block = CollectionService:GetTagged("block")
    local v6 = #block

    table.move(block, 1, v6, v5 + 1, t4)

    local v7 = v5 + v6
    local ArenaBarrier = CollectionService:GetTagged("ArenaBarrier")

    table.move(ArenaBarrier, 1, #ArenaBarrier, v7 + 1, t4)
    v4.FilterDescendantsInstances = t4

    local v8 = BlockEngine:serverRaycast(p3, p4 * v3, v4)

    if v8 then
        if (if p7 == nil then p7 else p7.allowArenaBarrierTarget) == false then
            local v9 = v8.Instance

            while v9 do
                if CollectionService:HasTag(v9, "ArenaBarrier") then
                    return nil
                end

                v9 = v9.Parent
            end
        end

        local Position = v8.Position

        if not (p6 and v3 < (p6 - Position).Magnitude) then
            return Position
        end
    end

    return nil
end

function self.calculatePlayerTargetPoint(p8, p9, p10, p11, p12) -- line: 68
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), Players (copy), PlayerEntity (copy), EntityUtil (copy)
    local v10 = if p12 == nil then 400 else p12
    local v11 = EntityUtil:getEntity(p9)
    local v12 = RaycastParams.new()

    v12.FilterType = Enum.RaycastFilterType.Exclude

    local Players2 = Players:GetPlayers()

    local function v13(p13) -- line: 78
        -- upvalues: v11 (copy), RuntimeLib (copy), PlayerEntity (copy), EntityUtil (copy)
        local v14 = EntityUtil:getEntity(p13)

        return if v14 and not (v11 and v11:canAttack(v14)) and (v14:getInstance().Name == "archer" or RuntimeLib.instanceof(v14, PlayerEntity)) then p13.Character else nil
    end

    local t5 = {}
    local n1 = 0

    for v15, player in Players2 do
        local v16 = v13(player, v15 - 1, Players2)

        if v16 ~= nil then
            n1 += 1
            t5[n1] = v16
        end
    end

    v12.FilterDescendantsInstances = t5

    local v17 = GameQueryUtil:raycast(p10, p11 * v10, v12)

    if if v17 == nil then v17 else v17.Instance then
        local v18 = EntityUtil:getEntityFromDescendant(v17.Instance)
        local v19 = if v18 == nil then v18 else v18:getInstance().PrimaryPart

        if v18 and v19 then
            local Position = v19.Position
            local v20 = v18:getHumanoid()

            if v20 ~= nil then
                v20 = v20.HipHeight
            end

            if v20 == nil then
                v20 = 2
            end

            local v22 = Position + Vector3.new(0, -v20 - v19.Size.Y / 2, 0)

            if v22 then
                return v22
            end
        end
    end

    return p8:calculateBlockTargetPoint(p10, p11, v10)
end

return {
    AbilityIndicatorUtil = self
}
