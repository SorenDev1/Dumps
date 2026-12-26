-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local WinterCrownClaim, getWinterCrownTimeline = v1.WinterCrownClaim, v1.getWinterCrownTimeline
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WinterCrownAttribute, WinterCrownState = v2.WinterCrownAttribute, v2.WinterCrownState
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v3 = RuntimeLib.import(script, script.Parent, "winter-crown-world-fx")
local WinterCrownWorldSoundPriority, getEmitters, makeInert, playFrostShockwave = v3.WinterCrownWorldSoundPriority, v3.getEmitters, v3.makeInert, v3.playFrostShockwave
local playWorldBurst = v3.playWorldBurst
local t1 = {
    GameSound.WINTER_MINER_ICE_HIT,
    GameSound.WINTER_MINER_ICE_HIT_2,
    GameSound.WINTER_MINER_ICE_HIT_3
}
local SNOWBALL_FALL = GameSound.SNOWBALL_FALL
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "WinterCrownWorldIncoming"
    end
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 32
    p1.context = p2
end

function self.update(p3, p4) -- line: 35
    -- upvalues: getWinterCrownTimeline (copy), WinterCrownAttribute (copy), WinterCrownState (copy), WinterCrownWorldSoundPriority (copy), t1 (copy), SNOWBALL_FALL (copy)
    local anchor = p3.context.anchor
    local INCOMING = p3.context.tuning.INCOMING
    local v6 = anchor:getTime(WinterCrownAttribute.WINTER_CROWN_ARRIVAL_TIME)
    local v7 = anchor:getFloor()
    local v8 = anchor:getState() == WinterCrownState.INCOMING and v6 > 0 and v7 ~= nil
    local lastNow = p3.lastNow

    if lastNow == nil then
        lastNow = p4
    end

    p3.lastNow = p4

    local v9

    if not v8 or v7 == nil then
        p3:hideAll(true)

        return nil
    else
        local v11 = getWinterCrownTimeline()
        local v12 = anchor:getTime(WinterCrownAttribute.WINTER_CROWN_WARNING_TIME, v6 - (v11.arrival - v11.warning))

        v9 = anchor:getTime(WinterCrownAttribute.WINTER_CROWN_COUNTDOWN_TIME, v6 - (v11.arrival - v11.countdown))

        if not (v12 <= p4) or not (p4 < v6) or v6 == p3.landedArrival then
            p3:hideColumn(true)
        else
            p3:showColumn(v7)
        end
    end

    if v9 <= p4 then
        local v14 = math.max(0.1, v6 - v9)

        p3:showShadow(v7, math.clamp((p4 - v9) / v14, 0, 1), p4)
    else
        p3:hideShadow()
    end

    if v9 <= p4 and p4 < v6 then
        local v17 = math.ceil(v6 - p4)
        local v19 = math.ceil(v6 - lastNow)
        local v20 = lastNow < v9

        if (v17 < v19 or v20) and lastNow ~= p4 then
            p3.context.sounds:play(t1[v17 % #t1 + 1], WinterCrownWorldSoundPriority.NORMAL, {
                position = v7,
                rollOffMaxDistance = INCOMING.TICK_ROLLOFF,
                volumeMultiplier = 1 + INCOMING.TICK_VOLUME_RAMP * (1 - v17 / math.max(1, v6 - v9))
            })
        end
    end

    local v23 = v6 == p3.landedArrival
    local v24 = math.max(0.1, INCOMING.WHISTLE_LEAD)
    local v25 = v6 - v24
    local v26 = v6 - math.min(INCOMING.WHOOSH_LEAD, v24)

    if not v23 then
        if lastNow < v26 and v26 <= p4 and p4 < v6 then
            p3.context.sounds:play(SNOWBALL_FALL, WinterCrownWorldSoundPriority.HIGH, {
                position = v7,
                rollOffMaxDistance = INCOMING.WHISTLE_ROLLOFF,
                volumeMultiplier = p3.context.tuning.VOLUME.COMET_WHOOSH
            })
        end

        if v25 <= p4 and p4 < v6 then
            p3:showComet(v7, (p4 - v25) / v24)

            return
        end
    end

    p3:hideComet(true)
end

function self.onLanding(p5, p6) -- line: 96
    -- upvalues: ReplicatedStorage (copy), WinterCrownClaim (copy), WinterCrownAttribute (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playFrostShockwave (copy), playWorldBurst (copy)
    p6 = p6 or p5.context.anchor:getFloor()
    p5.landedArrival = p5.context.anchor:getTime(WinterCrownAttribute.WINTER_CROWN_ARRIVAL_TIME)
    p5:hideAll(true)

    if p6 == nil then
        return nil
    end

    local LANDING = p5.context.tuning.LANDING

    p5.context.sounds:play(GameSound.METEOR_COSMIC_IMPACT, WinterCrownWorldSoundPriority.HIGH, {
        position = p6,
        rollOffMaxDistance = LANDING.BOOM_ROLLOFF,
        volumeMultiplier = p5.context.tuning.VOLUME.LANDING_BOOM
    })
    playWorldBurst(p5.context, ReplicatedStorage.Assets.Effects.IceBreakEffect, p6 + Vector3.new(0, 1, 0), {
        scale = LANDING.BURST_SCALE
    })
    playFrostShockwave(p5.context, p6, WinterCrownClaim.CENTER_RING_RADIUS)
end

function self.destroy(p7) -- line: 117
    p7:hideAll(false)
end

function self.hideAll(p8, p9) -- line: 120
    p8:hideColumn(p9)
    p8:hideShadow()
    p8:hideComet(p9)
end

function self.showColumn(p10, p11) -- line: 125
    -- upvalues: ReplicatedStorage (copy), getEmitters (copy), makeInert (copy)
    local INCOMING = p10.context.tuning.INCOMING

    if not p10.column then
        local clone = ReplicatedStorage.Assets.Effects.SnowflakeFallPart:Clone()

        clone.Name = "WinterCrownSnowColumn"
        clone.Transparency = 1
        makeInert(clone)
        clone.Size = Vector3.new(INCOMING.COLUMN_RADIUS * 2, 0.5, INCOMING.COLUMN_RADIUS * 2)

        local v30 = if p10.context.lowVfx then p10.context.tuning.LOW_VFX_BURST_MULTIPLIER else 1

        for _, v31 in getEmitters(clone) do
            v31.Rate = (if v31.Name == "Snowflake" then INCOMING.COLUMN_FLAKE_RATE else INCOMING.COLUMN_SNOW_RATE) * v30
            v31.Speed = INCOMING.COLUMN_SPEED
            v31.Enabled = true
        end

        clone.Parent = p10.context.folder

        local Part = Instance.new("Part")

        Part.Name = "WinterCrownSnowColumnGlow"
        Part.Shape = Enum.PartType.Cylinder
        Part.Material = Enum.Material.ForceField
        Part.Color = p10.context.tuning.ICE_COLOR
        Part.Transparency = INCOMING.COLUMN_GLOW_TRANSPARENCY
        Part.Size = Vector3.new(INCOMING.COLUMN_HEIGHT, INCOMING.COLUMN_RADIUS * 2, INCOMING.COLUMN_RADIUS * 2)
        makeInert(Part)
        Part.Parent = p10.context.folder
        p10.column = {
            emitterPart = clone,
            glow = Part
        }
    end

    local v34 = Vector3.new(0, INCOMING.COLUMN_HEIGHT, 0)

    p10.column.emitterPart.CFrame = CFrame.new(p11 + v34)

    local v36 = Vector3.new(0, INCOMING.COLUMN_HEIGHT / 2, 0)
    local v37 = CFrame.new(p11 + v36)
    local v38 = CFrame.Angles(0, 0, 1.5707963267948966)

    p10.column.glow.CFrame = v37 * v38
end

function self.hideColumn(p12, p13) -- line: 163
    -- upvalues: getEmitters (copy)
    local column = p12.column

    if column then
        p12.column = nil

        local emitterPart, glow = column.emitterPart, column.glow

        if p13 then
            local n1 = 0

            for _, v39 in getEmitters(emitterPart) do
                v39.Enabled = false
                n1 = math.max(n1, v39.Lifetime.Max)
            end

            local Transparency = glow.Transparency

            p12.context.transients:add({
                duration = p12.context.tuning.INCOMING.COLUMN_GLOW_FADE_TIME,
                update = function(p14) -- update | line: 185
                    -- upvalues: glow (copy), Transparency (copy)
                    glow.Transparency = Transparency + (1 - Transparency) * p14
                end,
                finish = function() -- finish | line: 188
                    -- upvalues: glow (copy)
                    return glow:Destroy()
                end
            })
            p12.context.transients:add({
                duration = n1,
                finish = function() -- finish | line: 194
                    -- upvalues: emitterPart (copy)
                    return emitterPart:Destroy()
                end
            })

            return
        end

        emitterPart:Destroy()
        glow:Destroy()
    end

    return nil
end

function self.showShadow(p15, p16, p17, p18) -- line: 199
    -- upvalues: ReplicatedStorage (copy), makeInert (copy)
    local INCOMING = p15.context.tuning.INCOMING

    if not p15.shadow then
        local clone = ReplicatedStorage.Assets.Effects.CosmicMeteorIndicator:Clone()

        clone.Name = "WinterCrownLandingShadow"
        clone.Transparency = 1
        makeInert(clone)

        local t8 = {}

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("SurfaceGui") then
                descendant.LightInfluence = 0
            elseif descendant:IsA("ImageLabel") then
                descendant.ImageColor3 = p15.context.tuning.ICE_GLOW_COLOR
                table.insert(t8, descendant)
            end
        end

        clone.Parent = p15.context.folder
        p15.shadow = {
            part = clone,
            images = t8
        }
    end

    local v41 = math.max(0.05, INCOMING.SHADOW_SIZE * p17)

    p15.shadow.part.Size = Vector3.new(v41, 0.05, v41)
    p15.shadow.part.CFrame = CFrame.new(p16 + Vector3.new(0, 0.05, 0))

    local v43 = math.sin(p18 * INCOMING.SHADOW_PULSE_SPEED) * 0.15 + 0.15

    for _, v44 in p15.shadow.images do
        v44.ImageTransparency = v43
    end
end

function self.hideShadow(p19) -- line: 231
    local shadow = p19.shadow

    if shadow ~= nil then
        shadow.part:Destroy()
    end

    p19.shadow = nil
end

function self.showComet(p20, p21, p22) -- line: 238
    local INCOMING = p20.context.tuning.INCOMING
    local comet = p20.comet

    if comet ~= nil then
        comet = comet.path
    end

    if comet == nil then
        comet = p20:getCometPath()
    end

    local v46 = math.pow(math.clamp(p22, 0, 1), INCOMING.COMET_EASE_POWER)
    local v48 = Vector3.new(0, INCOMING.COMET_SIZE / 2, 0)
    local offset = comet.offset
    local v49 = 1 - v46
    local v50 = p21 + v48 + offset * v49
    local v51 = CFrame.new(v50) * comet.rotation

    if p20.comet then
        p20.comet.part.CFrame = v51
    else
        p20.comet = p20:createComet(v51, comet)
    end
end

function self.getCometPath(p23) -- line: 264
    local INCOMING = p23.context.tuning.INCOMING
    local v52 = math.rad(INCOMING.COMET_SLANT_HEADING)
    local v57 = Vector3.new(math.sin(v52), 0, (math.cos(v52))) * INCOMING.COMET_SLANT_OFFSET + Vector3.new(0, math.max(1, INCOMING.COMET_HEIGHT), 0)
    local v58 = v57.Unit * -1
    local v59 = if math.abs(v58.Y) > 0.99 then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)

    return {
        offset = v57,
        rotation = CFrame.lookAt(Vector3.new(0, 0, 0), v58, v59)
    }
end

function self.createComet(p24, p25, p26) -- line: 280
    -- upvalues: ReplicatedStorage (copy), makeInert (copy)
    local context = p24.context
    local INCOMING = context.tuning.INCOMING
    local Part = Instance.new("Part")

    Part.Name = "WinterCrownComet"
    Part.Shape = Enum.PartType.Ball
    Part.Material = Enum.Material.Glass
    Part.Color = context.tuning.ICE_COLOR
    Part.Transparency = 0.15
    Part.Size = Vector3.new(1, 1, 1) * INCOMING.COMET_SIZE
    makeInert(Part)
    Part.CFrame = p25

    local PointLight = Instance.new("PointLight")

    PointLight.Color = context.tuning.ICE_GLOW_COLOR
    PointLight.Range = INCOMING.COMET_LIGHT_RANGE
    PointLight.Brightness = INCOMING.COMET_LIGHT_BRIGHTNESS
    PointLight.Parent = Part

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, INCOMING.COMET_TRAIL_WIDTH / 2, 0)
    Attachment.Parent = Part

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -INCOMING.COMET_TRAIL_WIDTH / 2, 0)
    Attachment2.Parent = Part

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.FaceCamera = true
    Trail.Lifetime = INCOMING.COMET_TRAIL_LIFETIME
    Trail.Color = ColorSequence.new(context.tuning.ICE_COLOR, context.tuning.ICE_GLOW_COLOR)
    Trail.Transparency = NumberSequence.new(INCOMING.COMET_TRAIL_TRANSPARENCY, 1)
    Trail.WidthScale = NumberSequence.new(1, 0)
    Trail.LightEmission = INCOMING.COMET_TRAIL_LIGHT_EMISSION
    Trail.LightInfluence = 0
    Trail.Parent = Part

    local clone = ReplicatedStorage.Assets.Effects.SnowflakeFallPart.Snow:Clone()

    clone.Name = "WinterCrownCometSnow"
    clone.Rate = INCOMING.COMET_SNOW_RATE * (if context.lowVfx then context.tuning.LOW_VFX_BURST_MULTIPLIER else 1)
    clone.Lifetime = INCOMING.COMET_SNOW_LIFETIME
    clone.Speed = INCOMING.COMET_SNOW_SPEED
    clone.Acceleration = INCOMING.COMET_SNOW_ACCELERATION
    clone.SpreadAngle = Vector2.new(180, 180)
    clone.Size = NumberSequence.new(INCOMING.COMET_SNOW_SIZE, 0)
    clone.Transparency = NumberSequence.new(0.1, 1)
    clone.Color = ColorSequence.new(context.tuning.ICE_COLOR)
    clone.LightInfluence = 0
    clone.LockedToPart = false
    clone.Enabled = true
    clone.Parent = Part
    Part.Parent = context.folder

    return {
        part = Part,
        light = PointLight,
        trail = Trail,
        snow = clone,
        path = p26
    }
end

function self.hideComet(p27, p28) -- line: 339
    local comet = p27.comet

    if comet then
        p27.comet = nil

        local part, light, trail, snow = comet.part, comet.light, comet.trail, comet.snow

        if p28 then
            part.Transparency = 1
            light.Enabled = false
            trail.Enabled = false
            snow.Enabled = false
            p27.context.transients:add({
                duration = math.max(trail.Lifetime, snow.Lifetime.Max),
                finish = function() -- finish | line: 360
                    -- upvalues: part (copy)
                    return part:Destroy()
                end
            })

            return
        end

        part:Destroy()
    end

    return nil
end

return {
    WinterCrownWorldIncoming = self
}
