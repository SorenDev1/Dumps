-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GolemBossUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-util").GolemBossUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local GooseBossClient = RuntimeLib.import(script, script.Parent, "goose-boss-client").GooseBossClient
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "GooseBossController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GooseBossController"
    p1.positionToDangerIndicator = {}
    p1.despawned = false
    p1.isPreloaded = false
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), KnitController (copy), AnimationType (copy), default (copy), GameSound (copy), StatefulEntityTag (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("GooseDespawn"):Connect(function() -- line: 39
        -- upvalues: p2 (copy)
        p2.despawned = true
    end)
    default.Client:Get("GooseScheduled"):Connect(function() -- line: 42
        -- upvalues: p2 (copy), KnitClient (copy), AnimationType (copy), GameSound (copy)
        if p2.isPreloaded then
            return
        end

        KnitClient.Controllers.PreloadController:runPreload({
            animations = { AnimationType.CRAB_BOSS_SPAWN },
            sounds = {
                GameSound.CRAB_BOSS_SPAWN_GLOBAL,
                GameSound.CRAB_BOSS_SPAWN_LOCAL
            }
        })
        KnitClient.Controllers.PreloadController:runPreload({
            animations = {
                AnimationType.CRAB_BOSS_BARRAGE_ATTACK,
                AnimationType.CRAB_BOSS_CLAW_ATTACK,
                AnimationType.CRAB_BOSS_DEATH,
                AnimationType.CRAB_BOSS_DIG_DOWN,
                AnimationType.CRAB_BOSS_DIG_UP,
                AnimationType.CRAB_BOSS_FLIP_GROUND,
                AnimationType.CRAB_BOSS_IDLE,
                AnimationType.CRAB_BOSS_WALK,
                AnimationType.CRAB_BOSS_STAB_50,
                AnimationType.CRAB_BOSS_STAB_90,
                AnimationType.CRAB_BOSS_STAB_130,
                AnimationType.CRAB_BOSS_STAB_230,
                AnimationType.CRAB_BOSS_STAB_270,
                AnimationType.CRAB_BOSS_STAB_310
            },
            sounds = {
                GameSound.CRAB_BOSS_BURROW_IN,
                GameSound.CRAB_BOSS_BURROW_LOOP,
                GameSound.CRAB_BOSS_BURROW_OUT,
                GameSound.CRAB_BOSS_CLAW_ATTACK,
                GameSound.CRAB_BOSS_DEATH,
                GameSound.CRAB_BOSS_FLIP,
                GameSound.CRAB_BOSS_FLIP_BUILDUP,
                GameSound.CRAB_BOSS_FOOTSTEP_1,
                GameSound.CRAB_BOSS_FOOTSTEP_2,
                GameSound.CRAB_BOSS_FOOTSTEP_3,
                GameSound.CRAB_BOSS_IMPACT_1,
                GameSound.CRAB_BOSS_IMPACT_2,
                GameSound.CRAB_BOSS_IMPACT_3,
                GameSound.CRAB_BOSS_IMPACT_4,
                GameSound.CRAB_BOSS_LAUNCH_1,
                GameSound.CRAB_BOSS_LAUNCH_2,
                GameSound.CRAB_BOSS_LAUNCH_3,
                GameSound.CRAB_BOSS_LAUNCH_4,
                GameSound.CRAB_BOSS_POISON_LOOP,
                GameSound.CRAB_BOSS_STAB_ATTACK
            }
        })
        p2.isPreloaded = true
    end)
    WatchCollectionTag(StatefulEntityTag.GOOSE_BOSS, function(p3) -- line: 56
        -- upvalues: p2 (copy)
        p2:spawnBoss(p3)
    end)
end

function self.spawnBoss(_, p5) -- line: 60
    -- upvalues: StatefulEntityUtil (copy), GooseBossClient (copy)
    local v3 = StatefulEntityUtil:getEntityFloorCFrame(p5)
    local EntityUUID = p5:GetAttribute("EntityUUID")

    GooseBossClient.new(v3, EntityUUID, p5)

    return v3
end

function self.showDangerIndicators(p6, p7) -- line: 66
    -- upvalues: GolemBossUtil (copy)
    task.spawn(function() -- line: 67
        -- upvalues: p6 (copy), p7 (copy), GolemBossUtil (copy)
        local function v4(p8) -- line: 69
            -- upvalues: p6 (copy), GolemBossUtil (copy)
            for v5 in p8 do
                local v6 = p6.positionToDangerIndicator[v5]

                if v6 then
                    GolemBossUtil:toggleBlockDangerIndicatorVisibility(v6, true)
                end
            end
        end

        for v7, v8 in p7 do
            v4(v8, v7 - 1, p7)
        end
    end)
end

function self.vectorToRemoteFormat(_, p10) -- line: 88
    return "<Vector3> (" .. tostring(p10.X) .. ", " .. tostring(p10.Y) .. ", " .. tostring(p10.Z) .. ")"
end

function self.isGooseDespawned(p11) -- line: 91
    return p11.despawned
end

KnitClient.CreateController(self.new())

return nil
