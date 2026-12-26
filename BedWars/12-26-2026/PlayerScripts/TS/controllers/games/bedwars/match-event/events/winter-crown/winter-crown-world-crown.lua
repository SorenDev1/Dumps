-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local WinterCrownCage, WinterCrownTransfer = v1.WinterCrownCage, v1.WinterCrownTransfer
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WinterCrownAttribute, WinterCrownState = v2.WinterCrownAttribute, v2.WinterCrownState
local v3 = RuntimeLib.import(script, script.Parent, "winter-crown-world-fx")
local WinterCrownWorldRig, easeOutQuad, makeInert = v3.WinterCrownWorldRig, v3.easeOutQuad, v3.makeInert
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "WinterCrownWorldCrown"
    end
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 27
    p1.context = p2
    p1.visible = false
    p1.showingSealed = false
    p1.spin = 0
    p1.bobWeight = 0
end

function self.pop(p3, p4, p5) -- line: 34
    p3.pending = {
        start = os.clock(),
        from = p4,
        height = p5
    }
end

function self.update(p6, p7, p8) -- line: 41
    -- upvalues: WinterCrownCage (copy), WinterCrownTransfer (copy), WinterCrownAttribute (copy), WinterCrownState (copy), easeOutQuad (copy)
    local anchor = p6.context.anchor
    local CROWN = p6.context.tuning.CROWN
    local v6 = anchor:getState()
    local v7 = anchor:getFloor()
    local v8 = anchor:getVector(WinterCrownAttribute.WINTER_CROWN_POSITION)
    local v9 = if v8 ~= nil then v8 elseif v7 ~= nil then v7 + Vector3.new(0, WinterCrownTransfer.CENTER_HOVER_HEIGHT, 0) else v7

    if v6 ~= WinterCrownState.RISING then
        p6.riseFrom = nil
        p6.riseStart = nil
    end

    if v6 ~= WinterCrownState.RETURNING then
        p6.flightSeenAt = nil
    end

    local SPIN_SPEED = CROWN.SPIN_SPEED
    local v10 = true

    if v6 == WinterCrownState.CAGED then
        local v11 = if v8 ~= nil then v8 elseif v7 ~= nil then v7 + Vector3.new(0, WinterCrownCage.CROWN_HEIGHT, 0) else v7

        p6.cagePosition = v11
        SPIN_SPEED = CROWN.CAGE_SPIN_SPEED
        v9 = v11
        v10 = false
    elseif v6 == WinterCrownState.RISING then
        v9 = p6:getRisePosition(p7, v8)
        v10 = false
    elseif v6 == WinterCrownState.AT_CENTER then
    elseif v6 == WinterCrownState.ON_GROUND then
        v9 = v8
    elseif v6 == WinterCrownState.RETURNING then
        v9 = p6:getFlightPosition(p7, v8)
        SPIN_SPEED = CROWN.FLIGHT_SPIN_SPEED
        v10 = false
    else
        v9 = nil
    end

    if v9 == nil then
        p6:hide()

        return nil
    end

    local v12 = v6 == WinterCrownState.CAGED

    p6:show(v12)

    if p6.pending == nil or not (os.clock() - p6.pending.start < CROWN.POP_TIME) then
        p6.pending = nil
    end

    if p6.pending then
        local v13 = (os.clock() - p6.pending.start) / CROWN.POP_TIME
        local v15 = math.sin(v13 * 3.141592653589793) * p6.pending.height

        p6.drawn = p6.pending.from:Lerp(v9, easeOutQuad(v13)) + Vector3.new(0, v15, 0)
        SPIN_SPEED = CROWN.POP_SPIN_SPEED
        v10 = false
    elseif p6.drawn == nil or (p6.drawn - v9).Magnitude > CROWN.SNAP_DISTANCE then
        p6.drawn = v9
    else
        p6.drawn = p6.drawn:Lerp(v9, 1 - math.exp(-CROWN.SMOOTHING * p8))
    end

    p6.spin = (p6.spin + SPIN_SPEED * p8) % 6.283185307179586

    if v10 then
        p6.bobWeight = math.min(1, p6.bobWeight + p8 / math.max(CROWN.BOB_RAMP_TIME, 0.01))
    else
        p6.bobWeight = 0
    end

    local v18 = p6.bobWeight * p6.bobWeight * (3 - 2 * p6.bobWeight)
    local v19 = if v10 then math.sin(p7 * CROWN.BOB_SPEED) * CROWN.BOB_HEIGHT * v18 else 0
    local v21 = if v12 then p6.sealedRig else p6.rig

    if v21 == nil then
        return
    end

    local drawn = p6.drawn
    local v22 = Vector3.new(0, v19, 0)

    v21:moveTo(CFrame.new(drawn + v22) * CFrame.Angles(0, p6.spin, 0))
end

function self.destroy(p9) -- line: 138
    local model = p9.model

    if model ~= nil then
        model:Destroy()
    end

    p9.model = nil
    p9.rig = nil

    local sealedModel = p9.sealedModel

    if sealedModel ~= nil then
        sealedModel:Destroy()
    end

    p9.sealedModel = nil
    p9.sealedRig = nil
    p9.visible = false
end

function self.getRisePosition(p10, p11, p12) -- line: 153
    -- upvalues: WinterCrownCage (copy), WinterCrownAttribute (copy), easeOutQuad (copy)
    local CROWN = p10.context.tuning.CROWN

    if p10.riseFrom == nil then
        p10.riseStart = p11

        if p10.visible then
            p10.riseFrom = p10.drawn
        else
            p10.riseFrom = p10.cagePosition
        end

        if p10.riseFrom == nil then
            if p12 ~= nil then
                p10.riseFrom = p12 - Vector3.new(0, CROWN.RISE_FALLBACK_HEIGHT, 0)
            else
                p10.riseFrom = p12
            end
        end
    end

    local riseFrom = p10.riseFrom

    if riseFrom == nil then
        return nil
    end

    local v23 = if p12 == nil or not ((p12 - riseFrom).Magnitude > 0.5) then riseFrom + Vector3.new(0, CROWN.RISE_FALLBACK_HEIGHT, 0) else p12
    local anchor = p10.context.anchor
    local WINTER_CROWN_CLAIMABLE_AT = WinterCrownAttribute.WINTER_CROWN_CLAIMABLE_AT
    local riseStart = p10.riseStart

    if riseStart == nil then
        riseStart = p11
    end

    return riseFrom:Lerp(v23, easeOutQuad(1 - (anchor:getTime(WINTER_CROWN_CLAIMABLE_AT, riseStart + WinterCrownCage.RISE_TIME) - p11) / WinterCrownCage.RISE_TIME))
end

function self.getFlightPosition(p13, p14, p15) -- line: 191
    -- upvalues: WinterCrownTransfer (copy), WinterCrownAttribute (copy)
    local CROWN = p13.context.tuning.CROWN
    local anchor = p13.context.anchor
    local v25 = anchor:getVector(WinterCrownAttribute.WINTER_CROWN_FLIGHT_FROM)

    if p15 == nil then
        return v25
    end

    if v25 == nil then
        return p15
    end

    if p13.flightSeenAt == nil then
        p13.flightSeenAt = p14
    end

    local v26 = anchor:getTime(WinterCrownAttribute.WINTER_CROWN_FLIGHT_START, p13.flightSeenAt)
    local v27 = anchor:getTime(WinterCrownAttribute.WINTER_CROWN_FLIGHT_END, v26 + WinterCrownTransfer.RETURN_FLIGHT_TIME)
    local v31 = math.clamp((p14 - v26) / math.max(0.1, v27 - v26), 0, 1)
    local v32 = v31 * v31 * (3 - v31 * 2)
    local v36 = math.sin(v31 * 3.141592653589793) * math.min(CROWN.FLIGHT_ARC_MAX, (p15 - v25).Magnitude * CROWN.FLIGHT_ARC_FRACTION)

    return v25:Lerp(p15, v32) + Vector3.new(0, v36, 0)
end

function self.show(p16, p17) -- line: 214
    if not p16.model then
        p16:build()
    end

    local v37

    if p17 then
        if not p16.sealedModel then
            p16:buildSealed()
        end

        v37 = p16.sealedModel ~= nil
    else
        v37 = p17
    end

    if p16.visible and p16.showingSealed == v37 then
        return nil
    end

    local v38 = if v37 then p16.sealedModel else p16.model

    if not v38 then
        return nil
    end

    local v39 = if v37 then p16.model else p16.sealedModel

    if v39 then
        v39.Parent = nil
    end

    p16.visible = true
    p16.showingSealed = v37
    v38.Parent = p16.context.folder
end

function self.hide(p18) -- line: 237
    p18.drawn = nil
    p18.bobWeight = 0

    if not p18.visible then
        return nil
    end

    p18.visible = false

    if p18.model then
        p18.model.Parent = nil
    end

    if p18.sealedModel then
        p18.sealedModel.Parent = nil
    end
end

function self.build(p19) -- line: 251
    local CROWN = p19.context.tuning.CROWN
    local v40 = p19:buildCrown("WinterCrownUnheld", CROWN.SCALE, CROWN.LIGHT_RANGE, CROWN.LIGHT_BRIGHTNESS)
    local v41 = v40[1]
    local v42 = v40[2]

    p19.model = v41
    p19.rig = v42
end

function self.buildSealed(p20) -- line: 259
    local CROWN = p20.context.tuning.CROWN
    local v43 = p20:buildCrown("WinterCrownSealed", CROWN.CAGED_SCALE, CROWN.CAGED_LIGHT_RANGE, CROWN.CAGED_LIGHT_BRIGHTNESS)
    local v44 = v43[1]
    local v45 = v43[2]

    p20.sealedModel = v44
    p20.sealedRig = v45
end

function self.buildCrown(p21, p22, p23, p24, p25) -- line: 267
    -- upvalues: scaleModel (copy), ReplicatedStorage (copy), WinterCrownWorldRig (copy), makeInert (copy)
    local clone = ReplicatedStorage.Assets.Misc.WinterCrownWearable.Handle:Clone()
    local Model = Instance.new("Model")

    Model.Name = p22
    clone.Parent = Model
    Model.PrimaryPart = clone
    makeInert(Model)

    local PointLight = Instance.new("PointLight")

    PointLight.Color = p21.context.tuning.ICE_GLOW_COLOR
    PointLight.Range = p24
    PointLight.Brightness = p25
    PointLight.Parent = clone

    if p23 ~= 1 then
        scaleModel(Model, p23)
    end

    return {
        Model,
        WinterCrownWorldRig.new(Model, clone.CFrame)
    }
end

return {
    WinterCrownWorldCrown = self
}
