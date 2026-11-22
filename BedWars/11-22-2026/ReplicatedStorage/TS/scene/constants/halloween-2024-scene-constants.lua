-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.WEB_PULL = 0
t1[0] = "WEB_PULL"
self.WEB_RELEASE = 1
t1[1] = "WEB_RELEASE"
self.WEB_DEPLOY = 2
t1[2] = "WEB_DEPLOY"
self.WEB_SHOOT = 3
t1[3] = "WEB_SHOOT"
self.SLASH = 4
t1[4] = "SLASH"
self.LEG_SPIKE = 5
t1[5] = "LEG_SPIKE"
self.RELOCATE = 6
t1[6] = "RELOCATE"
self.SLICE = 7
t1[7] = "SLICE"
self.VOID_GAME = 8
t1[8] = "VOID_GAME"
self.CEILING_AMBUSH = 9
t1[9] = "CEILING_AMBUSH"
self.VENOM_SPIT = 10
t1[10] = "VENOM_SPIT"
self.BROOD_FRENZY = 11
t1[11] = "BROOD_FRENZY"
self.CEILING_HANG = 12
t1[12] = "CEILING_HANG"
self.STALACTITE_DROP = 13
t1[13] = "STALACTITE_DROP"
self.ROOF_STALACTITE = 14
t1[14] = "ROOF_STALACTITE"
self.WEB_STORM = 15
t1[15] = "WEB_STORM"

local t4 = {}

function t4.getRandomNumberOfSegments() -- line: 57
    return math.random(3, 5)
end

function t4.getWebPullDistance() -- line: 62
    return math.random(135, 240)
end

t4.WEB_PULL_DELAY = 3
t4.WEB_PULL_DURATION = 5
t4.WEB_PULL_TICK_DAMAGE_INTERVAL = 1
t4.WEB_PULL_TICK_DAMAGE = 10
t4.WEB_PULL_PLAYER_HITBOX_SIZE_MULTIPLIER = 1.25
t4.WEB_ESCAPE_PRESSES = 12
t4.WEB_ESCAPE_MIN_TIME = 1
t4.BASE_LEG_SPIKE_DELAY = 1.25
t4.COBWEB_TAG = "spider-queen-web-block"
t4.COBWEB_MAX_SPIDERS = 8
t4.COBWEB_LIFETIME = 15
t4.BOSS_SPAWN_DELAY = 1.6
t4.RELOCATE_ASCEND_DURATION = 1
t4.RELOCATE_Y_HEIGHT_OFFSET = 100
t4.RELOCATE_STOMP_DELAY = 2.5
t4.RELOCATE_DESCEND_DURATION = 1
t4.RELOCATE_STOMP_DAMAGE_RADIUS = 50
t4.RELOCATE_STOMP_DAMAGE = 30
t4.RELOCATE_STOMP_KNOCKBACK = 4
t4.SLICE_DAMAGE = 35
t4.SLICE_RANGE_INITIATE = 28
t4.FOG_RAISE_DURATION = 7.5
t4.FOG_RAISED_HOLD_DURATION = 1.35
t4.FOG_LOWER_DURATION = 2.5
t4.FOG_PEAK_ABOVE_FLOOR = 10.5
t4.FOG_KILL_ABOVE_SURFACE = 3.5
t4.FOG_REFUGE_HEIGHT = 3
t4.VoidGame = {
    CLUSTERS = 3,
    CLUSTER_STEPS = 5,
    CLUSTER_STEP_SPACING = 9.5,
    MIN_SPACING = 11,
    PLACEMENT_TRIES = 10,
    FALL_WINDOW = 4,
    STAIRCASE_SPOTS = {
        Vector2.new(0.25, 0.25),
        Vector2.new(0.75, 0.25),
        Vector2.new(0.5, 0.8)
    },
    STAIRCASE_TOP_STEP_EXTRA_HEIGHT = 1.5,
    STAIRCASE_GAS_PEAK_ABOVE_FLOOR = 12.5
}
t4.WEB_SHOOT_WINDUP = 0.45
t4.SLICE_WINDUP = 0.5
t4.PHASE_TRANSITION_DURATION = 2
t4.ROAR_LIFT = 7
t4.EggSacs = {
    MIN_SACS = 3,
    MAX_SACS = 5,
    HATCH_TIME = 10,
    HEALTH = 30,
    SPIDERS_PER_SAC = 2,
    MAX_ALIVE_SPIDERS = 8,
    HATCH_TIME_ATTRIBUTE = "HatchTime"
}
t4.CeilingAmbush = {
    TRACK_DURATION = 3,
    DROP_DELAY = 1.4,
    DAMAGE = 20,
    RADIUS = 18,
    KNOCKBACK = 1.5,
    ARENA_EDGE_MARGIN = 10,
    clampToArena = function(p1, p2, p3) -- clampToArena | line: 230
        return (Vector3.new(math.clamp(p1.X, p2.X, p3.X), p1.Y, (math.clamp(p1.Z, p2.Z, p3.Z))))
    end
}
t4.CeilingHang = {
    HANG_HEIGHT = 22,
    RISE_DURATION = 0.6,
    DROP_DURATION = 0.5,
    VENOM_WAVES = 3,
    VENOM_LINES_PER_WAVE = 6,
    VENOM_TIERS = 8,
    VENOM_TIER_INTERVAL = 0.15,
    VENOM_FLIGHT_TIME = 0.6,
    VENOM_WAVE_GAP = 0.3,
    VENOM_LINE_LENGTH = 70,
    VENOM_LINE_OVERSHOOT = 1.3,
    VENOM_RADIUS = 8,
    VENOM_DAMAGE = 15,
    BARRAGE_VOLLEYS = 8,
    BARRAGE_INTERVAL = 0.5,
    BARRAGE_WINDUP = 0.5,
    BARRAGE_SPEED = 120,
    BARRAGE_SCATTER = 10,
    BARRAGE_MARK_RADIUS = 3,
    BARRAGE_DAMAGE = 10
}
t4.Stalactites = {
    RUMBLE_TIME = 1.5,
    FALL_TIME = 0.4,
    CRUSH_RADIUS = 5,
    CRUSH_DAMAGE = 20,
    SINK = 6,
    STALACTITE_MESH_ID = "rbxassetid://11319007926",
    STALACTITE_SIZE = Vector3.new(10, 27, 11)
}
t4.WebStorm = {
    CLIMB_TIME = 1.5,
    SPRAYS = 8,
    SPRAY_INTERVAL = 2.5,
    WINDUP = 2.5,
    HINT_TIME = 3.5,
    CONE_ANGLE = 45,
    PULL_DURATION = 4,
    PULL_OVERSHOOT = 8
}
t4.RoofStalactites = {
    HITS = 2,
    LIFETIME = 25,
    MAX_STANDING_HEIGHT = 21,
    GROW_TIME = 1
}
t4.VenomPools = {
    GLOBS = 3,
    FLIGHT_TIME = 0.8,
    RADIUS = 7,
    DURATION = 12,
    TICK_DAMAGE = 4,
    TICK_INTERVAL = 0.5,
    POISON_LINGER = 1.5,
    SLOW_MULTIPLIER = 0.6
}
t4.BroodFrenzy = {
    COOLDOWN_MULTIPLIER = 0.6,
    ATTRIBUTE = "BroodFrenzy"
}

return {
    getArachneCooldown = function(p4, p5) -- getArachneCooldown | line: 409
        -- upvalues: t4 (copy)
        if p4:GetAttribute(t4.BroodFrenzy.ATTRIBUTE) == true then
            return p5 * t4.BroodFrenzy.COOLDOWN_MULTIPLIER
        end

        return p5
    end,
    Halloween2024BossAction = self,
    Halloween2024BossConfigs = t4
}
