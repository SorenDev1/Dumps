-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local WinterCrownClaim, WinterCrownCoronation = v1.WinterCrownClaim, v1.WinterCrownCoronation
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WinterCrownAttribute, WinterCrownEffectType, WinterCrownState = v2.WinterCrownAttribute, v2.WinterCrownEffectType, v2.WinterCrownState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WinterCrownAnchorWatch = RuntimeLib.import(script, script.Parent, "winter-crown-anchor-watch").WinterCrownAnchorWatch
local WinterCrownWorldAnchor = RuntimeLib.import(script, script.Parent, "winter-crown-world-anchor").WinterCrownWorldAnchor
local WinterCrownWorldCage = RuntimeLib.import(script, script.Parent, "winter-crown-world-cage").WinterCrownWorldCage
local WinterCrownWorldCrown = RuntimeLib.import(script, script.Parent, "winter-crown-world-crown").WinterCrownWorldCrown
local WinterCrownWorldFrost = RuntimeLib.import(script, script.Parent, "winter-crown-world-frost").WinterCrownWorldFrost
local WinterCrownWorldScreenFrost = RuntimeLib.import(script, script.Parent, "winter-crown-world-screen-frost").WinterCrownWorldScreenFrost
local v3 = RuntimeLib.import(script, script.Parent, "winter-crown-world-fx")
local WinterCrownWorldSoundPriority, WinterCrownWorldTransients, getWinterCrownSounds, isWinterCrownLowVfx = v3.WinterCrownWorldSoundPriority, v3.WinterCrownWorldTransients, v3.getWinterCrownSounds, v3.isWinterCrownLowVfx
local playFrostShockwave, playWorldBurst = v3.playFrostShockwave, v3.playWorldBurst
local WinterCrownWorldIncoming = RuntimeLib.import(script, script.Parent, "winter-crown-world-incoming").WinterCrownWorldIncoming
local WinterCrownWorldClaimRing = RuntimeLib.import(script, script.Parent, "winter-crown-world-ring").WinterCrownWorldClaimRing
local WinterCrownWorldStorm = RuntimeLib.import(script, script.Parent, "winter-crown-world-storm").WinterCrownWorldStorm
local t1 = {
    STALE_BURST_WINDOW = 3,
    LOW_VFX_BURST_MULTIPLIER = 0.5,
    BURST_LIFETIME = 1.5,
    ICE_COLOR = Color3.fromRGB(205, 240, 255),
    ICE_GLOW_COLOR = Color3.fromRGB(110, 210, 255),
    CONTESTED_COLOR = Color3.fromRGB(150, 155, 165),
    NEUTRAL_RING_COLOR = Color3.fromRGB(220, 245, 255),
    VOLUME = {
        LANDING_BOOM = 1.5,
        CAGE_CRACK = 1.3,
        CAGE_HIT = 0.5,
        CAGE_SHATTER = 2,
        CAGE_SHATTER_BREAK = 1.5,
        BRITTLE = 1.3,
        CRACKLE = 0.6,
        COMET_WHOOSH = 2
    },
    BURST = {
        CRACK_SCALE = 1.5,
        CRACK_PARTICLES = 0.6,
        RISE_SCALE = 1.2,
        BRITTLE_PARTICLES = 0.6,
        SHATTER_SCALE = 1.4,
        DROP_PARTICLES = 0.5,
        RETURN_PARTICLES = 0.6,
        WARD_PARTICLES = 0.5
    },
    INCOMING = {
        COLUMN_HEIGHT = 45,
        COLUMN_RADIUS = 6,
        COLUMN_SNOW_RATE = 30,
        COLUMN_FLAKE_RATE = 8,
        COLUMN_GLOW_TRANSPARENCY = 0.75,
        COLUMN_GLOW_FADE_TIME = 0.6,
        SHADOW_SIZE = 16.5,
        SHADOW_PULSE_SPEED = 6,
        TICK_ROLLOFF = 200,
        TICK_VOLUME_RAMP = 1,
        WHISTLE_LEAD = 2.5,
        WHOOSH_LEAD = 1,
        WHISTLE_ROLLOFF = 450,
        COMET_HEIGHT = 110,
        COMET_SLANT_OFFSET = 60,
        COMET_SLANT_HEADING = 45,
        COMET_EASE_POWER = 1.4,
        COMET_TRAIL_WIDTH = 4,
        COMET_TRAIL_LIFETIME = 0.6,
        COMET_TRAIL_TRANSPARENCY = 0.2,
        COMET_TRAIL_LIGHT_EMISSION = 0.5,
        COMET_SNOW_RATE = 40,
        COMET_SNOW_ACCELERATION = Vector3.new(0, -4, 0),
        COMET_SNOW_SIZE = 1.5,
        COMET_SIZE = 5,
        COMET_LIGHT_RANGE = 16,
        COMET_LIGHT_BRIGHTNESS = 2,
        COLUMN_SPEED = NumberRange.new(7, 11),
        COMET_SNOW_LIFETIME = NumberRange.new(0.8, 1.4),
        COMET_SNOW_SPEED = NumberRange.new(1, 4)
    },
    LANDING = {
        BOOM_ROLLOFF = 600,
        BURST_SCALE = 1.8,
        FREEZE_UP_TIME = 0.9,
        FREEZE_UP_BLOCK_FADE = 0.2,
        FREEZE_UP_START_SCALE = 0.08
    },
    CAGE = {
        BAR_HEIGHT = 22,
        SCREEN_BAR_RANGE = 25,
        SCREEN_BAR_HYSTERESIS = 4,
        SCREEN_BAR_SIZE = Vector2.new(200, 30),
        SCREEN_BAR_SIZE_SMALL = Vector2.new(160, 26),
        SCREEN_BAR_POSITION = UDim2.fromScale(0.5, 0.24),
        ICE_TRANSPARENCY = 0.55,
        BAR_STUD_SIZE = Vector2.new(8, 1.6),
        BAR_MAX_DISTANCE = 120,
        BAR_COLOR = Color3.fromRGB(150, 230, 255),
        BAR_EDGE_COLOR = Color3.fromRGB(70, 160, 235),
        CENTER_HEIGHT = 4.5,
        CRACK_ROLLOFF = 160,
        SHATTER_ROLLOFF = 400,
        SHATTER_BURST_SCALE = 3,
        SHATTER_BAR_HOLD = 2,
        SHARD_SPEED = 26,
        SHARD_LIFT = 20,
        SHARD_SPIN = 4,
        SHARD_GRAVITY = 60,
        SHARD_TIME = 1.1,
        SHARD_LAND_FADE = 0.3,
        SHARD_GROUND_RAY_UP = 6,
        SHARD_GROUND_RAY_DEPTH = 20,
        HEART_FADE_TIME = 0.2,
        HEART_SHRINK = 0.6,
        HEART_SHARDS = 10,
        HEART_SHARDS_LOW_VFX = 4,
        HEART_SHARD_SIZE = NumberRange.new(1.2, 2.6),
        HEART_SHARD_HEIGHT = NumberRange.new(2, 15),
        HEART_SHARD_SURFACE = 0.7,
        HIT_BURST_SCALE = 0.5,
        HIT_BURST_PARTICLES = 0.3,
        HIT_CHIPS = 2,
        HIT_ONLOOKER_CHIPS = 1,
        HIT_CHIP_SIZE = NumberRange.new(0.45, 0.85),
        HIT_CHIP_SPEED_SCALE = 0.5,
        HIT_ROLLOFF = 80,
        HIT_ONLOOKER_INTERVAL = 0.15,
        HIT_OWN_HOLD = 0.3,
        HIT_TICK_INTERVAL = 0.4
    },
    CRYSTAL = {
        HEART_TRANSPARENCY = 0.42,
        OUTER_TRANSPARENCY = 0.2,
        SHARD_TRANSPARENCY = 0.15,
        CAST_SHADOW = true,
        HEART_COLOR = Color3.fromRGB(150, 202, 240),
        OUTER_COLOR = Color3.fromRGB(130, 192, 232),
        PIECES = {
            { "HEART", 0, 0, 4, 24, 1.9, 0, 0 },
            { "HEART", 0, 0, 4, 21, 1.9, 90, 0 },
            { "MIDDLE", 45, 3.4, 3, 17, 1.25, 15, 9 },
            { "PURPLE", 135, 3.4, 3, 15.5, 1.25, 132, 11 },
            { "LIGHT", 225, 3.4, 3, 16.5, 1.25, 249, 10 },
            { "MIDDLE", 315, 3.4, 3, 15, 1.25, 6, 12 },
            { "PURPLE", 0, 4.6, 2.5, 11.5, 1.25, 0, 16 },
            { "LIGHT", 90, 4.6, 2.5, 11.5, 1.25, 70, 16 },
            { "PURPLE", 180, 4.6, 2.5, 11.5, 1.25, 140, 16 },
            { "LIGHT", 270, 4.6, 2.5, 11.5, 1.25, 210, 16 },
            { "SHARD", 22, 7.6, 0.3, 2.6, 1, 0, 35 },
            { "SHARD", 67, 8.8, 0.3, 3.5, 1, 53, 43 },
            { "SHARD", 112, 7.6, 0.3, 4.4, 1, 106, 51 },
            { "SHARD", 157, 8.8, 0.3, 2.6, 1, 159, 35 },
            { "SHARD", 202, 7.6, 0.3, 3.5, 1, 212, 43 },
            { "SHARD", 247, 8.8, 0.3, 4.4, 1, 265, 51 },
            { "SHARD", 292, 7.6, 0.3, 2.6, 1, 318, 35 },
            { "SHARD", 337, 8.8, 0.3, 3.5, 1, 11, 43 }
        },
        CRACK_SPLIT = { 0.3, 0.6, 1 },
        CRACKED_COLOR = Color3.fromRGB(160, 205, 238)
    },
    CRACKS = {
        SPOTS = 16,
        SPOTS_LOW_VFX = 6,
        FIRST = 0.04,
        LAST = 0.85,
        LINE_STEP = 0.012,
        SPOT_ANGLE_STEP = 137.5,
        HEART_SPOT_SHARE = 3,
        SPOT_HEIGHT = NumberRange.new(1.5, 10),
        SPOT_TRIES = 8,
        SPOT_SIDE_SPREAD = 40,
        SPOT_ELEVATION = NumberRange.new(0, 12),
        SPOT_MAX_BURY = 0.5,
        RAYS = NumberRange.new(3, 5),
        RAY_LINES = NumberRange.new(2, 4),
        LINE_LENGTH = NumberRange.new(0.7, 1.4),
        TURN = 28,
        BRANCH_CHANCE = 0.4,
        BRANCH_ANGLE = NumberRange.new(35, 60),
        WIDTH = NumberRange.new(0.18, 0.24),
        WIDTH_FALLOFF = 0.8,
        BRANCH_WIDTH = 0.65,
        THICKNESS = 0.05,
        LIFT = 0.05,
        COLOR = Color3.fromRGB(225, 243, 255),
        TRANSPARENCY = 0,
        MAX_LINES = 200,
        MAX_LINES_LOW_VFX = 70,
        MAX_THRESHOLD = 0.97,
        MAX_LINE_STRETCH = 1.3,
        MAX_SURFACE_JUMP = 0.8,
        FALLBACK_BURST_DISTANCE = 6,
        FALLBACK_BURST_HEIGHT = 5,
        BURST_INTERVAL = 0.25,
        BURST_SCALE = 0.6,
        BURST_PARTICLES = 0.35,
        STAGE_TWEEN_TIME = 0.2,
        STAGE_KICK = 0.2,
        STAGE_FLASH = 0.35,
        STAGE_CHIPS = 3,
        STAGE_CHIP_SIZE = NumberRange.new(1, 1.8),
        CHIP_SPEED = 14,
        CHIP_LIFT = 9,
        CHIP_SPREAD = 0.6,
        CHIP_SPIN = 9,
        CHIP_GRAVITY = 60,
        CHIP_TIME = 0.6,
        CHIP_CLOSE_RANGE = 6
    },
    CROWN = {
        SCALE = 1.4,
        SPIN_SPEED = 1.2,
        CAGE_SPIN_SPEED = 0.4,
        FLIGHT_SPIN_SPEED = 8,
        POP_SPIN_SPEED = 14,
        BOB_HEIGHT = 0.35,
        BOB_SPEED = 2,
        BOB_RAMP_TIME = 0.4,
        RISE_FALLBACK_HEIGHT = 4,
        FLIGHT_ARC_FRACTION = 0.25,
        FLIGHT_ARC_MAX = 25,
        POP_TIME = 0.75,
        POP_HEIGHT = 4,
        DROP_POP_HEIGHT = 1.5,
        HEAD_HEIGHT = 2.5,
        SMOOTHING = 14,
        SNAP_DISTANCE = 20,
        LIGHT_RANGE = 12,
        LIGHT_BRIGHTNESS = 1.5,
        CAGED_SCALE = 2.6,
        CAGED_LIGHT_RANGE = 10,
        CAGED_LIGHT_BRIGHTNESS = 2
    },
    RING = {
        FILL_TRANSPARENCY = 0.5,
        CONTESTED_FLICKER_RATE = 7,
        CONTESTED_FLICKER_TRANSPARENCY = 0.3,
        FILL_EASE_RATE = 10,
        GROW_TIME = 0.25,
        PAYOFF_TIME = 0.3,
        PAYOFF_FILL_SHARE = 0.4,
        BAR_EDGE_DARKEN = 0.35,
        LABEL_HEIGHT = 6,
        LABEL_ABOVE_CROWN = 2.5,
        LABEL_MAX_DISTANCE = 200,
        CRACKLE_INTERVAL = 0.7,
        CRACKLE_ROLLOFF = 60,
        CHIME_ROLLOFF = 120,
        MARKER_OFFSET = 4.6,
        MARKER_SIZE = 34,
        PAYOFF_FLASH_COLOR = Color3.fromRGB(255, 255, 255),
        BAR_SIZE = Vector2.new(160, 22),
        LOCK_COLOR = Color3.fromRGB(255, 120, 120),
        LABEL_SIZE = Vector2.new(200, 34)
    },
    STORM = {
        SPIN_SPEED = 0.6,
        RATE_SCALE = 1.25,
        SELF_RATE_SCALE = 0.5,
        SPEED_SCALE = 0.25,
        EDGE_TRANSPARENCY = 0.35,
        PULSE_TRANSPARENCY = 0.05,
        PULSE_TIME = 0.3,
        PULSE_MIN_GAP = 0.4,
        FLOOR_RAY_DEPTH = 14,
        ROOT_HEIGHT = 3,
        FADE_TIME = 0.6,
        EDGE_GROW_TIME = 0.3,
        EDGE_COLOR = Color3.fromRGB(205, 240, 255)
    },
    FREEZE = {
        PIP_OFFSET = 3.6,
        PIP_SIZE = 16,
        PIP_MAX_DISTANCE = 100,
        PIP_EMPTY_TRANSPARENCY = 0.7,
        PIP_POP_SCALE = 1.5,
        PIP_POP_TIME = 0.2,
        TICK_ROLLOFF = 45,
        TICK_PITCH_STEP = 0.1
    },
    BRITTLE = {
        SHELL_HEIGHT = 6.4,
        SHELL_Y_OFFSET = -0.4,
        SHELL_TRANSPARENCY = 0.55,
        LOCAL_SHELL_TRANSPARENCY = 0.85,
        FLICKER_PERIOD = 0.1,
        FLICKER_TRANSPARENCY = 0.92,
        LOCAL_FLICKER_TRANSPARENCY = 0.97,
        FADE_TIME = 0.25,
        SHATTER_GRACE = 0.25,
        FREEZE_ROLLOFF = 90
    },
    SCREEN_FROST = {
        IMAGE_TRANSPARENCY = 0.6,
        FROSTBITE_MAX_STRENGTH = 0.8,
        FADE_IN_SPEED = 4,
        FADE_OUT_SPEED = 3,
        PARTICLES_FROM = 0.3,
        PARTICLES_OFF_BELOW = 0.25,
        PARTICLE_FAINT_MULTIPLIER = 1.5,
        PARTICLE_MAX_RATE = 3,
        LOOP_VOLUME = 0.25,
        LOOP_FROM = 0.02,
        CORNER_FROSTBITE_MAX_STRENGTH = 0.667,
        CORNER_SIZE_BASE = 0.3,
        CORNER_SIZE_GROWTH = 0.35,
        CORNER_OPACITY_BASE = 0.35,
        CORNER_OPACITY_GROWTH = 0.6,
        CORNER_FULL_FROM = 0.333
    },
    SHATTER = {
        PITCH_STEP = 0.12,
        MAX_PITCH = 1.6,
        ROLLOFF = 160,
        VOLUME = 1.5,
        TEXT_MAX_SIZE = 40,
        TEXT_TIME = 0.9,
        TEXT_RISE = 3,
        TEXT_HEIGHT = 2.5,
        SHARD_SPEED = 22,
        SHARD_LIFT = 8,
        SHARD_SPIN = 7,
        SHARD_GRAVITY = 40,
        POSITION_MEMORY = 1.5,
        TEXT_COLOR = Color3.fromRGB(120, 220, 255),
        TEXT_STUDS = Vector2.new(7.2, 2)
    },
    SHOCKWAVE = {
        DURATION = 0.55
    },
    CORONATION = {
        BEAT = 0.7,
        ROLLOFF = 200,
        PUFF_SCALE = 1.6
    },
    SHAKE = {
        LANDING = 0.3,
        LANDING_REACH = 120,
        CAGE_SHATTER = 0.25,
        CAGE_SHATTER_REACH = 60,
        CORONATION = 0.2,
        CORONATION_REACH = 1.5
    },
    DETHRONE = {
        VOLUME = 0.9,
        POP_RANGE = 40
    },
    DROP = {
        ROLLOFF = 90
    },
    RETURN = {
        ROLLOFF = 160
    },
    ICE_WALL = {
        ROLLOFF = 120,
        VOLUME = 1
    },
    WARD = {
        BUBBLE_SIZE = 7.5,
        TRANSPARENCY = 0.2,
        POP_ROLLOFF = 60
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 364
        return "WinterCrownWorldSession"
    end
})

self.__index = self

function self.new(...) -- line: 369
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 373
    -- upvalues: KnitClient (copy), Maid (copy), RunService (copy), Workspace (copy), GameSound (copy), WinterCrownWorldAnchor (copy), WinterCrownWorldCage (copy), WinterCrownWorldCrown (copy), WinterCrownWorldFrost (copy), WinterCrownWorldScreenFrost (copy), WinterCrownWorldTransients (copy), getWinterCrownSounds (copy), isWinterCrownLowVfx (copy), WinterCrownWorldIncoming (copy), WinterCrownWorldClaimRing (copy), WinterCrownWorldStorm (copy)
    p1.anchorPart = p2
    p1.maid = Maid.new()
    p1.warned = {}

    local Folder = Instance.new("Folder")

    Folder.Name = "WinterCrownWorld"
    Folder.Parent = Workspace
    p1.maid:GiveTask(Folder)

    local v6 = WinterCrownWorldAnchor.new(p2)

    p1.maid:GiveTask(p2.AttributeChanged:Connect(function(p4) -- line: 382
        -- upvalues: v6 (copy)
        return v6:invalidate(p4)
    end))

    local v7 = getWinterCrownSounds()

    KnitClient.Controllers.PreloadController:runPreload({
        sounds = { GameSound.SPIKE_ERUPT }
    })
    p1.context = {
        anchor = v6,
        folder = Folder,
        sounds = v7,
        transients = WinterCrownWorldTransients.new(),
        tuning = p3,
        lowVfx = isWinterCrownLowVfx()
    }
    p1.lastState = v6:getState()
    p1.incoming = WinterCrownWorldIncoming.new(p1.context)
    p1.cage = WinterCrownWorldCage.new(p1.context)
    p1.crown = WinterCrownWorldCrown.new(p1.context)
    p1.ring = WinterCrownWorldClaimRing.new(p1.context)
    p1.storm = WinterCrownWorldStorm.new(p1.context)
    p1.frost = WinterCrownWorldFrost.new(p1.context)
    p1.screenFrost = WinterCrownWorldScreenFrost.new(p1.context)
    p1.maid:GiveTask(RunService.Heartbeat:Connect(function(p5) -- line: 407
        -- upvalues: p1 (copy)
        return p1:update(p5)
    end))
end

function self.onEffect(p6, p7) -- line: 411
    if type(p7) ~= "table" then
        return nil
    end

    p6:step("effect " .. p7.effect, function() -- line: 416
        -- upvalues: p6 (copy), p7 (copy)
        return p6:playEffect(p7)
    end)
end

function self.playEffect(p8, p9) -- line: 420
    -- upvalues: WinterCrownEffectType (copy)
    local effect = p9.effect
    local tuning = p8.context.tuning

    if effect == WinterCrownEffectType.LANDING then
        p8.incoming:onLanding(p9.position)
        p8:shake(p9.position or p8.context.anchor:getFloor(), tuning.SHAKE.LANDING, tuning.SHAKE.LANDING_REACH)
    elseif effect == WinterCrownEffectType.CAGE_CRACK then
        p8.cage:onCrack(p9.value)
    elseif effect == WinterCrownEffectType.CAGE_SHATTER then
        p8.cage:onShatter(p9.position)
        p8:shake(p9.position or p8.context.anchor:getFloor(), tuning.SHAKE.CAGE_SHATTER, tuning.SHAKE.CAGE_SHATTER_REACH)
    elseif effect == WinterCrownEffectType.CORONATION then
        p8:onCoronation(p9.player, p9.value == 1)
    elseif effect == WinterCrownEffectType.FREEZING_STACK then
        p8.frost:onFreezingStack(p9.player, p9.value, p9.entity)
        p8.storm:onStackEffect()
    elseif effect == WinterCrownEffectType.BRITTLE then
        p8.frost:onBrittle(p9.player, p9.entity)
        p8.storm:onStackEffect()
    elseif effect == WinterCrownEffectType.SHATTER then
        p8.frost:onShatter(p9.player, p9.position, p9.value, p9.entity)
    elseif effect == WinterCrownEffectType.DETHRONED then
        p8:onDethroned(p9.position)
    elseif effect == WinterCrownEffectType.CROWN_DROPPED then
        p8:onDropped(p9.position)
    elseif effect == WinterCrownEffectType.CROWN_RETURNED then
        p8:onReturned(p9.position)
    elseif effect == WinterCrownEffectType.ICE_WALL then
        p8:onIceWall(p9.player, p9.position)
    end
end

function self.destroy(p10) -- line: 451
    p10.incoming:destroy()
    p10.cage:destroy()
    p10.crown:destroy()
    p10.ring:destroy()
    p10.storm:destroy()
    p10.frost:destroy()
    p10.screenFrost:destroy()
    p10.context.transients:destroy()
    p10.context.sounds:destroy()
    p10.maid:DoCleaning()
end

function self.update(p11, p12) -- line: 463
    -- upvalues: Players (copy), Workspace (copy), WinterCrownState (copy)
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local anchor = p11.context.anchor
    local v9 = anchor:getState()

    if v9 ~= p11.lastState then
        local lastState = p11.lastState

        p11.lastState = v9
        p11:onStateEntered(v9, lastState, ServerTimeNow)
    end

    if v9 == WinterCrownState.HELD then
        local v10 = anchor:getHolderUserId()
        local PlayerByUserId

        if v10 ~= 0 then
            PlayerByUserId = Players:GetPlayerByUserId(v10)

            if PlayerByUserId ~= nil then
                PlayerByUserId = PlayerByUserId.Character

                if PlayerByUserId ~= nil then
                    PlayerByUserId = PlayerByUserId.PrimaryPart
                end
            end
        end

        if PlayerByUserId then
            p11.lastKingRoot = PlayerByUserId.Position
        end
    end

    p11:step("incoming", function() -- line: 492
        -- upvalues: p11 (copy), ServerTimeNow (copy)
        return p11.incoming:update(ServerTimeNow)
    end)
    p11:step("cage", function() -- line: 495
        -- upvalues: p11 (copy), ServerTimeNow (copy)
        return p11.cage:update(ServerTimeNow)
    end)
    p11:step("crown", function() -- line: 498
        -- upvalues: p11 (copy), p12 (copy), ServerTimeNow (copy)
        return p11.crown:update(ServerTimeNow, p12)
    end)
    p11:step("ring", function() -- line: 501
        -- upvalues: p11 (copy), ServerTimeNow (copy)
        return p11.ring:update(ServerTimeNow)
    end)
    p11:step("storm", function() -- line: 504
        -- upvalues: p11 (copy), p12 (copy), ServerTimeNow (copy)
        return p11.storm:update(ServerTimeNow, p12)
    end)
    p11:step("frost", function() -- line: 507
        -- upvalues: p11 (copy), p12 (copy), ServerTimeNow (copy)
        return p11.frost:update(ServerTimeNow, p12)
    end)
    p11:step("screen frost", function() -- line: 510
        -- upvalues: p11 (copy), p12 (copy), ServerTimeNow (copy)
        return p11.screenFrost:update(p12, p11.frost:getLocalBrittleFrost(ServerTimeNow))
    end)
    p11:step("transients", function() -- line: 513
        -- upvalues: p11 (copy)
        return p11.context.transients:update()
    end)
end

function self.step(p13, p14, p15) -- line: 517
    -- upvalues: RuntimeLib (copy), default (copy)
    local v11, v12 = RuntimeLib.try(function() -- line: 518
        -- upvalues: p15 (copy)
        p15()
    end, function(p16) -- line: 520
        -- upvalues: p13 (copy), p14 (copy), RuntimeLib (copy), default (copy)
        if p13.warned[p14] ~= nil then
            return RuntimeLib.TRY_RETURN, {}
        end

        p13.warned[p14] = true
        default.Warn("[WinterCrown] World visuals failed in " .. p14 .. ": " .. tostring(p16))
    end)

    if v11 then
        return unpack(v12)
    end
end

function self.onStateEntered(p17, p18, p19, p20) -- line: 535
    -- upvalues: ReplicatedStorage (copy), WinterCrownAttribute (copy), WinterCrownState (copy), playWorldBurst (copy)
    local anchor = p17.context.anchor

    if not anchor:isStateFresh(p20, p17.context.tuning.STALE_BURST_WINDOW) then
        return nil
    end

    if p18 == WinterCrownState.RISING and p19 == WinterCrownState.CAGED then
        local v13 = anchor:getVector(WinterCrownAttribute.WINTER_CROWN_POSITION) or anchor:getFloor()

        if v13 then
            playWorldBurst(p17.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, v13, {
                scale = p17.context.tuning.BURST.RISE_SCALE
            })
        end
    end
end

function self.onCoronation(p21, p22, p23) -- line: 549
    -- upvalues: ReplicatedStorage (copy), WinterCrownClaim (copy), WinterCrownCoronation (copy), WinterCrownAttribute (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playFrostShockwave (copy), playWorldBurst (copy)
    local tuning = p21.context.tuning
    local v14 = if p23 then p21.context.anchor:getVector(WinterCrownAttribute.WINTER_CROWN_RING_CENTER) or p21.context.anchor:getFloor() else nil

    if v14 ~= nil then
        playWorldBurst(p21.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, v14 + Vector3.new(0, 1, 0), {
            scale = tuning.CORONATION.PUFF_SCALE
        })
    end

    p21.context.transients:add({
        duration = tuning.CORONATION.BEAT,
        finish = function(p24) -- finish | line: 562
            -- upvalues: p21 (copy), p22 (copy), p23 (copy), tuning (copy), v14 (copy), ReplicatedStorage (copy), WinterCrownClaim (copy), WinterCrownCoronation (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playFrostShockwave (copy), playWorldBurst (copy)
            if p24 then
                return nil
            end

            local v15 = p22

            if p22 ~= nil then
                v15 = p22.Character

                if v15 ~= nil then
                    v15 = v15.PrimaryPart
                end
            end

            local v16 = v14

            if not v14 then
                v16 = if v15 ~= nil then Vector3.new(v15.Position.X, v15.Position.Y - tuning.STORM.ROOT_HEIGHT, v15.Position.Z) else nil
            end

            if v16 == nil then
                return nil
            end

            local v18 = if p23 then WinterCrownCoronation.BURST_RADIUS else WinterCrownClaim.GROUND_RING_RADIUS

            playFrostShockwave(p21.context, v16, v18)
            p21.context.sounds:play(GameSound.FROST_ARMOR_ICY_BLAST, WinterCrownWorldSoundPriority.NORMAL, {
                position = v16,
                rollOffMaxDistance = tuning.CORONATION.ROLLOFF
            })

            if p23 then
                playWorldBurst(p21.context, ReplicatedStorage.Assets.Effects.IceBreakEffect, v16 + Vector3.new(0, 1, 0))
            end

            p21:shake(v16, tuning.SHAKE.CORONATION, v18 * tuning.SHAKE.CORONATION_REACH)
        end
    })
end

function self.shake(_, p26, p27, p28) -- line: 594
    -- upvalues: KnitClient (copy), Players (copy)
    if p26 == nil then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v19 = Character.Position - p26
    local Magnitude = v19.Magnitude

    if p28 <= Magnitude then
        return nil
    end

    local v20 = if Magnitude > 0.01 then v19.Unit else Vector3.new(0, -1, 0)

    KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), v20, {
        magnitude = p27 * (1 - Magnitude / p28)
    })
end

function self.onDethroned(p29, p30) -- line: 618
    -- upvalues: ReplicatedStorage (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playWorldBurst (copy)
    local tuning = p29.context.tuning

    p30 = p30 or p29.lastKingRoot

    local lastKingRoot = p29.lastKingRoot

    if lastKingRoot ~= nil then
        lastKingRoot += Vector3.new(0, tuning.CROWN.HEAD_HEIGHT, 0)
    end

    if p30 ~= nil then
        local v22 = if lastKingRoot == nil then p30 + Vector3.new(0, tuning.CROWN.HEAD_HEIGHT, 0) elseif (lastKingRoot - p30).Magnitude <= tuning.DETHRONE.POP_RANGE then lastKingRoot else p30 + Vector3.new(0, tuning.CROWN.HEAD_HEIGHT, 0)

        p29.crown:pop(v22, tuning.CROWN.POP_HEIGHT)
        playWorldBurst(p29.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, v22)
    end

    p29.context.sounds:play(GameSound.WINTER_MINER_ICE_BREAK, WinterCrownWorldSoundPriority.MAP_WIDE, {
        volumeMultiplier = tuning.DETHRONE.VOLUME
    })
end

function self.onDropped(p31, p32) -- line: 644
    -- upvalues: ReplicatedStorage (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playWorldBurst (copy)
    local tuning = p31.context.tuning

    if p32 == nil then
        return nil
    end

    p31.crown:pop(p32 + Vector3.new(0, tuning.CROWN.HEAD_HEIGHT, 0), tuning.CROWN.DROP_POP_HEIGHT)
    p31.context.sounds:play(GameSound.ICICLE_IMPACT_1, WinterCrownWorldSoundPriority.NORMAL, {
        position = p32,
        rollOffMaxDistance = tuning.DROP.ROLLOFF
    })
    playWorldBurst(p31.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, p32, {
        particleMultiplier = tuning.BURST.DROP_PARTICLES
    })
end

function self.onReturned(p33, p34) -- line: 661
    -- upvalues: ReplicatedStorage (copy), WinterCrownAttribute (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playWorldBurst (copy)
    p34 = p34 or p33.context.anchor:getVector(WinterCrownAttribute.WINTER_CROWN_POSITION)

    if p34 == nil then
        return nil
    end

    p33.context.sounds:play(GameSound.WINTER_EVENT_LIGHT_SHINE, WinterCrownWorldSoundPriority.NORMAL, {
        position = p34,
        rollOffMaxDistance = p33.context.tuning.RETURN.ROLLOFF
    })
    playWorldBurst(p33.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, p34, {
        particleMultiplier = p33.context.tuning.BURST.RETURN_PARTICLES
    })
end

function self.onIceWall(p35, p36, p37) -- line: 674
    -- upvalues: Players (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy)
    if p37 == nil then
        return nil
    end

    local ICE_WALL = p35.context.tuning.ICE_WALL
    local t6 = {
        position = p37,
        rollOffMaxDistance = ICE_WALL.ROLLOFF,
        volumeMultiplier = ICE_WALL.VOLUME
    }

    if p36 == Players.LocalPlayer then
        p35.context.sounds:playOwn(GameSound.SPIKE_ERUPT, t6)
    else
        p35.context.sounds:play(GameSound.SPIKE_ERUPT, WinterCrownWorldSoundPriority.NORMAL, t6)
    end
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 695
        return "WinterCrownWorldController"
    end,
    __index = KnitController
})

self2.__index = self2

function self2.new(...) -- line: 701
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p38) -- line: 705
    -- upvalues: KnitController (copy), WinterCrownAnchorWatch (copy)
    KnitController.constructor(p38)
    p38.Name = "WinterCrownWorldController"
    p38.anchorWatch = WinterCrownAnchorWatch.new(function(p39, p40) -- line: 708
        -- upvalues: p38 (copy)
        return p38:bindAnchor(p39, p40)
    end, function() -- line: 710
        -- upvalues: p38 (copy)
        return p38:endSession("anchor gone")
    end)
end

function self2.KnitStart(p41) -- line: 714
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p41)
    p41.anchorWatch:start()
    default2.Client:Get("WinterCrownEffect"):Connect(function(p42) -- line: 717
        -- upvalues: p41 (copy)
        local session = p41.session

        if session ~= nil then
            session = session:onEffect(p42)
        end

        return session
    end)
end

function self2.bindAnchor(p43, p44, p45) -- line: 725
    -- upvalues: default (copy), Workspace (copy), WinterCrownAttribute (copy), WinterCrownState (copy), t1 (copy), self (copy)
    local function v27() -- line: 726
        -- upvalues: p43 (copy), p44 (copy), default (copy), Workspace (copy), WinterCrownAttribute (copy), WinterCrownState (copy), t1 (copy), self (copy)
        if p44:GetAttribute(WinterCrownAttribute.WINTER_CROWN_STATE) == WinterCrownState.ENDED or not p44:IsDescendantOf(Workspace) then
            local session = p43.session

            if session ~= nil then
                session = session.anchorPart
            end

            if session == p44 then
                p43:endSession("crown ended")
            end

            return nil
        end

        local session = p43.session

        if session ~= nil then
            session = session.anchorPart
        end

        if session == p44 then
            return nil
        end

        p43.session = self.new(p44, t1)
        default.Info("[WinterCrown] World visuals started")
    end

    p45:GiveTask(p44:GetAttributeChangedSignal(WinterCrownAttribute.WINTER_CROWN_STATE):Connect(v27))
    p45:GiveTask(p44.AncestryChanged:Connect(v27))
    v27()
end

function self2.endSession(p46, p47) -- line: 752
    -- upvalues: default (copy)
    local session = p46.session

    if not session then
        return nil
    end

    p46.session = nil
    session:destroy()
    default.Info("[WinterCrown] World visuals cleaned up: " .. p47)
end

KnitClient.CreateController(self2.new())

return {
    WORLD_VISUALS_LOCAL_TUNING = t1
}
