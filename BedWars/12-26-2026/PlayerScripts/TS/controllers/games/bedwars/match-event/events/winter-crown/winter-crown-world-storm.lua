-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local WinterCrownBlizzard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WinterCrownBlizzard
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WinterCrownAttribute, WinterCrownState = v1.WinterCrownAttribute, v1.WinterCrownState
local v2 = RuntimeLib.import(script, script.Parent, "winter-crown-world-fx")
local capParticleRates, createWorldRing, easeOutQuad, getEmitters = v2.capParticleRates, v2.createWorldRing, v2.easeOutQuad, v2.getEmitters
local makeInert, placeWorldRing = v2.makeInert, v2.placeWorldRing
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "WinterCrownWorldStorm"
    end
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 31
    p1.context = p2
end

function self.update(p3, p4, p5) -- line: 34
    -- upvalues: Players (copy), Workspace (copy), WinterCrownAttribute (copy), WinterCrownState (copy)
    local anchor = p3.context.anchor
    local v5 = anchor:getTime(WinterCrownAttribute.WINTER_CROWN_BLIZZARD_ACTIVE_FROM)
    local v6 = anchor:getHolderUserId()
    local v7 = if v6 == 0 then nil else Players:GetPlayerByUserId(v6)
    local v8 = if v7 == nil then v7 else v7.Character
    local v9 = if v8 == nil then v8 else v8.PrimaryPart

    if v8 ~= nil then
        v8 = v8:FindFirstChildOfClass("Humanoid")
    end

    local v10

    if not (v5 > 0) or not (v5 <= p4) or anchor:getState() ~= WinterCrownState.HELD or v9 == nil then
        v10 = false
    else
        v10 = v9:IsDescendantOf(Workspace)

        if v10 then
            v10 = v8 ~= nil and v8.Health > 0
        end
    end

    if p3.active and (not v10 or p3.active.kingUserId ~= v6) then
        p3:stop(true)
    end

    local v11

    if not v10 or v9 == nil or v7 == nil then
        return nil
    else
        v11 = p3.active or p3:start(v7, v6)
    end

    p3:follow(v11, v9, p5)
end

function self.onStackEffect(p6) -- line: 64
    local active = p6.active

    if active == nil then
        return nil
    end

    local STORM = p6.context.tuning.STORM

    if active.pulseAt ~= nil and active.elapsed - active.pulseAt < STORM.PULSE_MIN_GAP then
        return nil
    end

    active.pulseAt = active.elapsed
end

function self.destroy(p7) -- line: 75
    p7:stop(false)
end

function self.start(p8, p9, p10) -- line: 78
    -- upvalues: Players (copy), ReplicatedStorage (copy), WinterCrownBlizzard (copy), capParticleRates (copy), createWorldRing (copy), getEmitters (copy), makeInert (copy)
    local STORM = p8.context.tuning.STORM
    local RADIUS = WinterCrownBlizzard.RADIUS
    local v13 = STORM.RATE_SCALE * (if p9 == Players.LocalPlayer then STORM.SELF_RATE_SCALE else 1)
    local clone = ReplicatedStorage.Assets.Effects.FrostHammerAura:Clone()

    clone.Name = "WinterCrownBlizzardAura"
    clone.Transparency = 1
    makeInert(clone)
    clone.Size = Vector3.new(RADIUS * 2, clone.Size.Y, RADIUS * 2)

    local t4 = {}

    for _, v16 in getEmitters(clone) do
        v16.LockedToPart = false
        v16.VelocityInheritance = 0
        v16.Rate *= v13
        v16.Speed = NumberRange.new(v16.Speed.Min * STORM.SPEED_SCALE, v16.Speed.Max * STORM.SPEED_SCALE)
        v16.Enabled = true
        table.insert(t4, v16)
    end

    capParticleRates(t4, if p8.context.lowVfx then WinterCrownBlizzard.PARTICLE_CAP_LOW else WinterCrownBlizzard.PARTICLE_CAP)

    local v18 = createWorldRing(p8.context, "WinterCrownBlizzardEdge", false)

    if v18.fill then
        v18.fill.ImageTransparency = 1
    end

    if v18.ring then
        v18.ring.ImageColor3 = STORM.EDGE_COLOR
        v18.ring.ImageTransparency = STORM.EDGE_TRANSPARENCY
    end

    clone.Parent = p8.context.folder

    local v19 = RaycastParams.new()

    v19.FilterType = Enum.RaycastFilterType.Exclude

    local t5 = {
        p8.context.folder
    }
    local v20 = #t5
    local t6 = if p9.Character then { p9.Character } else {}

    table.move(t6, 1, #t6, v20 + 1, t5)
    v19.FilterDescendantsInstances = t5

    local t7 = {
        elapsed = 0,
        kingUserId = p10,
        aura = clone,
        edge = v18,
        emitters = t4,
        rayParams = v19
    }

    p8.active = t7

    return t7
end

function self.follow(p11, p12, p13, p14) -- line: 126
    -- upvalues: Workspace (copy), WinterCrownBlizzard (copy), easeOutQuad (copy), placeWorldRing (copy)
    local STORM = p11.context.tuning.STORM

    p12.elapsed += p14

    local Position = p13.Position
    local v21 = CFrame.new(Position)
    local v22 = CFrame.Angles(0, p12.elapsed * STORM.SPIN_SPEED, 0)

    p12.aura.CFrame = v21 * v22

    local v24 = Workspace:Raycast(Position, Vector3.new(0, -STORM.FLOOR_RAY_DEPTH, 0), p12.rayParams)
    local v25 = if v24 then v24.Position.Y else Position.Y - STORM.ROOT_HEIGHT
    local v26 = WinterCrownBlizzard.RADIUS * easeOutQuad(p12.elapsed / STORM.EDGE_GROW_TIME)

    placeWorldRing(p12.edge, Vector3.new(Position.X, v25, Position.Z), v26)

    local ring = p12.edge.ring

    if not ring then
        return
    end

    local v28 = math.clamp((if p12.pulseAt == nil then 1e999 else p12.elapsed - p12.pulseAt) / STORM.PULSE_TIME, 0, 1)

    ring.ImageTransparency = STORM.PULSE_TRANSPARENCY + (STORM.EDGE_TRANSPARENCY - STORM.PULSE_TRANSPARENCY) * v28
end

function self.stop(p15, p16) -- line: 144
    local active = p15.active

    if active then
        p15.active = nil

        local STORM = p15.context.tuning.STORM

        for _, v29 in active.emitters do
            v29.Enabled = false
        end

        if p16 then
            local ring = active.edge.ring
            local v30 = if ring == nil then ring else ring.ImageTransparency

            if v30 == nil then
                v30 = 1
            end

            p15.context.transients:add({
                duration = STORM.FADE_TIME,
                update = function(p17) -- update | line: 171
                    -- upvalues: ring (copy), v30 (ref)
                    if ring then
                        ring.ImageTransparency = v30 + (1 - v30) * p17
                    end
                end,
                finish = function() -- finish | line: 176
                    -- upvalues: active (copy)
                    active.edge.part:Destroy()
                    active.aura:Destroy()
                end
            })

            return
        end

        active.edge.part:Destroy()
        active.aura:Destroy()
    end

    return nil
end

return {
    WinterCrownWorldStorm = self
}
