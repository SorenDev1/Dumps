-- https://lua.expert

local BLOCK_SIZE = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HEAD_BOUNCE = 0
t1[0] = "HEAD_BOUNCE"
self.RANDOM_WALK = 1
t1[1] = "RANDOM_WALK"
self.GAS_CLOUD_CURSE = 2
t1[2] = "GAS_CLOUD_CURSE"
self.BONE_THROW = 3
t1[3] = "BONE_THROW"
self.BONE_OBSTACLE = 4
t1[4] = "BONE_OBSTACLE"
self.GRASPING_HANDS = 5
t1[5] = "GRASPING_HANDS"
self.SKULL_TOSS = 6
t1[6] = "SKULL_TOSS"

local t4 = {
    RandomWalkAction = {
        SPEED = 20
    },
    HeadBounceAction = {
        LAUNCH_HEIGHT = 100,
        DISSASSEMBLE_DURATION = 0.5,
        LAUNCH_DURATION = 3.25,
        REASSEMBLE_DELAY = 2,
        REASSEMBLE_DURATION = 2,
        LANDING_DAMAGE = 50,
        LANDING_KNOCKBACK_VERTICAL = {
            vertical = 2,
            horizontal = 3
        },
        LANDING_DAMAGE_RADIUS = BLOCK_SIZE * 20
    },
    HeadBounceAllAction = {
        LAUNCH_HEIGHT = 70,
        DISSASSEMBLE_DURATION = 0.5,
        LAUNCH_DURATION = 2,
        REASSEMBLE_DELAY = 2,
        REASSEMBLE_DURATION = 2,
        LANDING_DAMAGE = 35,
        LANDING_KNOCKBACK_VERTICAL = {
            vertical = 2,
            horizontal = 3
        },
        LANDING_DAMAGE_RADIUS = BLOCK_SIZE * 10,
        HOP_BEAT = 0.8,
        MIN_HOPS = 3
    },
    GraspingHandsAction = {
        TELEGRAPH_DURATION = 1,
        RADIUS = 9,
        DAMAGE = 10,
        HOLD_DURATION = 1.25,
        HOLD_SPEED_MULTIPLIER = 0.1
    },
    SkullTossAction = {
        SPEED = 38,
        BOUNCE_DURATION = 6,
        RETURN_DURATION = 0.8,
        HOP_HEIGHT = 7,
        HOP_LENGTH = 18,
        SIZE = 6,
        DAMAGE = 15,
        DAMAGE_RADIUS = 5.5,
        HEALTH_THRESHOLD = 0.75
    }
}

return {
    buildSkullTossPath = function(p1, p2, p3, p4) -- buildSkullTossPath | line: 137
        -- upvalues: t4 (copy)
        local v2 = math.min(p3.X, p4.X)
        local v3 = math.max(p3.X, p4.X)
        local v4 = math.min(p3.Z, p4.Z)
        local v5 = math.max(p3.Z, p4.Z)
        local t10 = {
            p1
        }
        local v8 = Vector3.new(math.clamp(p1.X, v2, v3), p1.Y, (math.clamp(p1.Z, v4, v5)))
        local v9, v10 = p2.X, p2.Z
        local v11 = t4.SkullTossAction.SPEED * t4.SkullTossAction.BOUNCE_DURATION

        while v11 > 0 do
            local v12 = if v9 > 0 then (v3 - v8.X) / v9 elseif v9 < 0 then (v2 - v8.X) / v9 else 1e999
            local v13 = if v10 > 0 then (v5 - v8.Z) / v10 elseif v10 < 0 then (v4 - v8.Z) / v10 else 1e999
            local v14 = math.min(v12, v13, v11)

            v8 += Vector3.new(v9 * v14, 0, v10 * v14)
            table.insert(t10, v8)
            v11 -= v14

            if v12 <= v14 then
                v9 = -v9
            end

            if v13 <= v14 then
                v10 = -v10
            end
        end

        return t10
    end,
    getSkullTossPosition = function(p5, p6) -- getSkullTossPosition | line: 168
        -- upvalues: t4 (copy)
        local SkullTossAction = t4.SkullTossAction
        local v17 = p6 * SkullTossAction.SPEED
        local v20 = math.abs((math.sin(v17 / SkullTossAction.HOP_LENGTH * 3.141592653589793))) * SkullTossAction.HOP_HEIGHT
        local n1 = 1
        local v21 = false
        local v22

        while true do
            if v21 then
                n1 += 1
            else
                v21 = true
            end

            if not (n1 < #p5) then
                return p5[#p5 - 1 + 1]
            end

            v22 = p5[n1 + 1] - p5[n1 - 1 + 1]

            local v23

            if v22.Magnitude == 0 then
                v23 = v17
            elseif v17 <= v22.Magnitude then
                break
            else
                v23 = v17 - v22.Magnitude
            end

            v17 = v23
        end

        local v24 = p5[n1 - 1 + 1]
        local Unit = v22.Unit
        local v25 = Vector3.new(0, v20, 0)

        return v24 + Unit * v17 + v25
    end,
    SkeletonBossAction = self,
    SkeletonBossConfigs = t4
}
