-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, DeviceUtil, GameQueryUtil = out.AudioCategory, out.AudioManager, out.DeviceUtil, out.GameQueryUtil
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local WinterCrownAudio = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WinterCrownAudio
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LOW = 0
t1[0] = "LOW"
self.NORMAL = 1
t1[1] = "NORMAL"
self.HIGH = 2
t1[2] = "HIGH"
self.CRITICAL = 3
t1[3] = "CRITICAL"
self.MAP_WIDE = 4
t1[4] = "MAP_WIDE"

local isOutOfEarshot
local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "WinterCrownWorldSounds"
    end
})

self2.__index = self2

function self2.new(...) -- line: 39
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1, p2, p3) -- line: 43
    p1.maxConcurrent = p2
    p1.slotSeconds = p3
    p1.slots = {}
end

function self2.play(p4, p5, p6, p7) -- line: 48
    -- upvalues: AudioCategory (copy), AudioManager (copy), isOutOfEarshot (ref)
    local v4 = if p7 == nil then p7 else p7.position
    local v5 = if p7 == nil then p7 else p7.rollOffMaxDistance

    if v4 ~= nil and v5 ~= nil and isOutOfEarshot(v4, v5) then
        return nil
    end

    local elapsed = os.clock()
    local v6 = (if p7 == nil then p7 else p7.looped) == true
    local slots = p4.slots
    local t7 = {}
    local n1 = 0

    for v7, v8 in slots do
        local _ = v7 - 1

        if elapsed < v8.endsAt == true then
            n1 += 1
            t7[n1] = v8
        end
    end

    p4.slots = t7

    if #p4.slots >= p4.maxConcurrent then
        local v9 = p4:findVictim(p6, v6)

        if v9 == nil then
            return nil
        end

        local slots = p4.slots
        local t8 = {}
        local n2 = 0

        for v10, v11 in slots do
            local _ = v10 - 1

            if v11 ~= v9 == true then
                n2 += 1
                t8[n2] = v11
            end
        end

        p4.slots = t8
        v9.playback:Destroy()
    end

    local t9 = {
        category = AudioCategory.EFFECTS
    }

    for v12, v13 in p7 or {} do
        t9[v12] = v13
    end

    local v14 = AudioManager:playAudio(p5, t9)

    if v14 == nil then
        return nil
    end

    table.insert(p4.slots, {
        playback = v14,
        priority = p6,
        endsAt = if v6 then 1e999 else elapsed + p4.slotSeconds
    })

    return v14
end

function self2.playOwn(_, p9, p10) -- line: 126
    -- upvalues: AudioCategory (copy), AudioManager (copy)
    local t11 = {
        category = AudioCategory.EFFECTS
    }

    for v15, v16 in p10 or {} do
        t11[v15] = v16
    end

    return AudioManager:playAudio(p9, t11)
end

function self2.stop(p11, p12) -- line: 137
    local slots = p11.slots
    local t12 = {}
    local n3 = 0

    for v17, v18 in slots do
        local _ = v17 - 1

        if v18.playback ~= p12 == true then
            n3 += 1
            t12[n3] = v18
        end
    end

    p11.slots = t12
    p12:Destroy()
end

function self2.destroy(p13) -- line: 155
    for _, v19 in p13.slots do
        if v19.endsAt == 1e999 then
            v19.playback:Destroy()
        end
    end

    table.clear(p13.slots)
end

function self2.findVictim(p14, p15, p16) -- line: 163
    local v20, v21

    for _, v22 in p14.slots do
        if v22.endsAt ~= 1e999 then
            if v22.priority < p15 then
                if v20 == nil or v22.priority < v20.priority or v22.priority == v20.priority and v22.endsAt < v20.endsAt then
                    v20 = v22
                end
            elseif v22.priority == p15 and (v21 == nil or v22.endsAt < v21.endsAt) then
                v21 = v22
            end
        end
    end

    if v20 ~= nil then
        return v20
    end

    return if not p16 then v21 else nil
end

local v23

local function getWinterCrownSounds() -- line: 186
    -- upvalues: WinterCrownAudio (copy), self2 (copy), v23 (ref)
    if v23 == nil then
        v23 = self2.new(WinterCrownAudio.MAX_CROWN_SOUNDS, WinterCrownAudio.SOUND_SLOT_SECONDS)
    end

    return v23
end

function isOutOfEarshot(p17, p18) -- line: 192
    -- upvalues: Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera

    return CurrentCamera ~= nil and p18 < (CurrentCamera.CFrame.Position - p17).Magnitude
end

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 204
        return "WinterCrownWorldTransients"
    end
})

self3.__index = self3

function self3.new(...) -- line: 209
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(p19) -- line: 213
    p19.items = {}
end

function self3.add(p20, p21) -- line: 216
    table.insert(p20.items, {
        start = os.clock(),
        transient = p21
    })

    local update = p21.update

    if update ~= nil then
        update(0)
    end
end

function self3.update(p22) -- line: 228
    if #p22.items == 0 then
        return nil
    end

    local elapsed = os.clock()
    local items = p22.items

    p22.items = {}

    for _, v26 in items do
        local transient = v26.transient
        local v27 = if transient.duration > 0 then (elapsed - v26.start) / transient.duration else 1

        if v27 >= 1 then
            local update = transient.update

            if update ~= nil then
                update(1)
            end

            transient.finish(false)
        else
            local update = transient.update

            if update ~= nil then
                update(v27)
            end

            table.insert(p22.items, v26)
        end
    end
end

function self3.destroy(p23) -- line: 254
    local items = p23.items

    p23.items = {}

    for _, v28 in items do
        v28.transient.finish(true)
    end
end

local getBaseParts
local self4 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 266
        return "WinterCrownWorldRig"
    end
})

self4.__index = self4

function self4.new(...) -- line: 271
    -- upvalues: self4 (copy)
    local self = setmetatable({}, self4)

    return self:constructor(...) or self
end

function self4.constructor(p24, p25, p26) -- line: 275
    -- upvalues: getBaseParts (ref)
    p24.parts = getBaseParts(p25)

    local parts = p24.parts
    local v32 = table.create(#parts)

    for v33, v34 in parts do
        local _ = v33 - 1

        v32[v33] = p26:ToObjectSpace(v34.CFrame)
    end

    p24.offsets = v32
end

function self4.moveTo(p27, p28) -- line: 289
    -- upvalues: Workspace (copy)
    local parts, offsets = p27.parts, p27.offsets
    local v36 = table.create(#offsets)

    for v37, v38 in offsets do
        local _ = v37 - 1

        v36[v37] = p28 * v38
    end

    Workspace:BulkMoveTo(parts, v36, Enum.BulkMoveMode.FireCFrameChanged)
end

function self4.getParts(p29) -- line: 306
    return p29.parts
end

function getBaseParts(p30) -- line: 310
    local t20 = {}

    if p30:IsA("BasePart") then
        table.insert(t20, p30)
    end

    for _, descendant in p30:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(t20, descendant)
        end
    end

    return t20
end

local function getEmitters(p31) -- line: 323
    local t21 = {}

    for _, descendant in p31:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            table.insert(t21, descendant)
        end
    end

    return t21
end

local function makeInert(p32) -- line: 332
    -- upvalues: GameQueryUtil (copy), getBaseParts (ref)
    for _, v39 in getBaseParts(p32) do
        v39.Anchored = true
        v39.CanCollide = false
        v39.CanTouch = false
        v39.CanQuery = false
        v39.CastShadow = false
        GameQueryUtil:setQueryIgnored(v39, true)
    end

    for _, descendant in p32:GetDescendants() do
        if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
            descendant:Destroy()
        end
    end
end

local function isWinterCrownLowVfx() -- line: 348
    -- upvalues: DeviceUtil (copy)
    if DeviceUtil.isMobileControls() then
        return true
    end

    local Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value

    if Value == 0 then
        return false
    end

    return Value <= Enum.SavedQualitySetting.QualityLevel3.Value
end

local function getParticleBudget(p33) -- line: 355
    local n4 = 0

    for _, v40 in p33 do
        n4 += v40.Rate * v40.Lifetime.Max
    end

    return n4
end

local function capParticleRates(p34, p35) -- line: 362
    local n5 = 0

    for _, v41 in p34 do
        n5 += v41.Rate * v41.Lifetime.Max
    end

    if n5 <= p35 or n5 <= 0 then
        return nil
    end

    local v42 = p35 / n5

    for _, v43 in p34 do
        v43.Rate *= v42
    end
end

local function playWorldBurst(p36, p37, p38, p39) -- line: 372
    -- upvalues: EffectUtil (copy), makeInert (copy)
    local clone = p37:Clone()

    clone.Transparency = 1
    makeInert(clone)
    clone.CFrame = CFrame.new(p38)

    if (if p39 == nil then p39 else p39.scale) ~= nil and p39.scale ~= 1 then
        EffectUtil:scaleEffect({
            clone
        }, p39.scale)
    end

    clone.Parent = p36.folder

    local v44 = if p39 == nil then p39 else p39.particleMultiplier

    if v44 == nil then
        v44 = 1
    end

    local v45 = v44 * (if p36.lowVfx then p36.tuning.LOW_VFX_BURST_MULTIPLIER else 1)
    local t22 = {
        clone
    }
    local t23 = {
        particleMultiplier = v45
    }
    local v46 = if p39 == nil then p39 else p39.lifetime

    t23.destroyAfterSec = if v46 == nil then p36.tuning.BURST_LIFETIME else v46
    EffectUtil:playEffects(t22, nil, t23)
end

local function createWorldRing(p40, p41, p42) -- line: 415
    -- upvalues: ReplicatedStorage (copy), makeInert (copy)
    local clone = ReplicatedStorage.Assets.Effects.CircleRing:Clone()

    clone.Name = p41
    clone.Transparency = 1
    makeInert(clone)

    local t24 = {}
    local descendant, descendant2

    for _, descendant3 in clone:GetDescendants() do
        if descendant3:IsA("SurfaceGui") then
            descendant3.LightInfluence = 0
        elseif descendant3:IsA("ImageLabel") then
            if descendant3.Name == "Ring" then
                descendant = descendant3
            elseif descendant3.Name == "SolidCircle" then
                descendant2 = descendant3
            end
        elseif descendant3:IsA("ParticleEmitter") then
            descendant3.Enabled = p42

            if p42 then
                table.insert(t24, descendant3)
            end
        elseif descendant3:IsA("Light") then
            descendant3.Enabled = p42
        end
    end

    if descendant2 then
        descendant2.AnchorPoint = Vector2.new(0.5, 0.5)
        descendant2.Position = UDim2.fromScale(0.5, 0.5)
    end

    clone.Parent = p40.folder

    return {
        part = clone,
        ring = descendant,
        fill = descendant2,
        emitters = t24
    }
end

local function placeWorldRing(p43, p44, p45) -- line: 453
    local v49 = Vector3.new(p45 * 2, 0.05, p45 * 2)

    if p43.part.Size ~= v49 then
        p43.part.Size = v49
    end

    p43.part.CFrame = CFrame.new(p44 + Vector3.new(0, 0.06, 0))
end

local function playFrostShockwave(p46, p47, p48) -- line: 462
    -- upvalues: createWorldRing (copy)
    local SHOCKWAVE = p46.tuning.SHOCKWAVE
    local v50 = createWorldRing(p46, "WinterCrownShockwave", false)

    if v50.fill then
        v50.fill.ImageTransparency = 1
    end

    if v50.ring then
        v50.ring.ImageColor3 = p46.tuning.ICE_COLOR
    end

    p46.transients:add({
        duration = SHOCKWAVE.DURATION,
        update = function(p49) -- update | line: 473
            -- upvalues: p47 (copy), p48 (copy), v50 (copy)
            local v54 = math.max(0.5, p48 * (1 - math.pow(1 - p49, 3)))
            local v57 = Vector3.new(v54 * 2, 0.05, v54 * 2)

            if v50.part.Size ~= v57 then
                v50.part.Size = v57
            end

            v50.part.CFrame = CFrame.new(p47 + Vector3.new(0, 0.06, 0))

            if v50.ring then
                v50.ring.ImageTransparency = p49 * p49
            end
        end,
        finish = function() -- finish | line: 480
            -- upvalues: v50 (copy)
            return v50.part:Destroy()
        end
    })
end

local function easeOutQuad(p50) -- line: 485
    local v58 = math.clamp(p50, 0, 1)

    return 1 - (1 - v58) * (1 - v58)
end

return {
    getWinterCrownSounds = getWinterCrownSounds,
    isOutOfEarshot = isOutOfEarshot,
    getBaseParts = getBaseParts,
    getEmitters = getEmitters,
    makeInert = makeInert,
    isWinterCrownLowVfx = isWinterCrownLowVfx,
    getParticleBudget = getParticleBudget,
    capParticleRates = capParticleRates,
    playWorldBurst = playWorldBurst,
    createWorldRing = createWorldRing,
    placeWorldRing = placeWorldRing,
    playFrostShockwave = playFrostShockwave,
    easeOutQuad = easeOutQuad,
    WinterCrownWorldSoundPriority = self,
    WinterCrownWorldSounds = self2,
    WinterCrownWorldTransients = self3,
    WinterCrownWorldRig = self4
}
