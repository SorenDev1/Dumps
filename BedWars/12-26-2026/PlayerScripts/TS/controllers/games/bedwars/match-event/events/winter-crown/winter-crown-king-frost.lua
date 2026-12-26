-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage = services.CollectionService, services.ReplicatedStorage
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local v1 = RuntimeLib.import(script, script.Parent, "winter-crown-world-fx")
local WinterCrownWorldSoundPriority, getWinterCrownSounds, makeInert = v1.WinterCrownWorldSoundPriority, v1.getWinterCrownSounds, v1.makeInert

local function getWinterCrownFrostStage(p1, p2) -- line: 17
    local n1 = 0

    for _, v2 in p2 do
        if v2 <= p1 then
            n1 += 1
        end
    end

    return n1
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "WinterCrownKingFrost"
    end
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4, p5, p6) -- line: 38
    -- upvalues: Maid (copy)
    p3.tuning = p4
    p3.lowVfx = p5
    p3.folder = p6
    p3.stages = {}
    p3.dying = Maid.new()
    p3.hasDying = false
    p3.builtStage = 0
end

function self.update(p7, p8, p9, p10, p11) -- line: 47
    local v5 = if not p8 or not p10 then 0 else p9

    if p8 == p7.character and (p10 or not (p7.builtStage > 0) and not p7.hasDying) then
        if p8 and v5 < p7.builtStage then
            p7:thaw(p8, v5)
        end
    else
        p7:clear()
    end

    p7.character = p8

    if not p8 or v5 <= p7.builtStage then
        return nil
    end

    local v6 = p7.builtStage + 1
    local v7 = false

    while true do
        if v7 then
            v6 += 1
        else
            v7 = true
        end

        if v6 <= v5 then
            p7:buildStage(p8, v6, p11)
            continue
        end

        break
    end

    p7.builtStage = v5
end

function self.clear(p12) -- line: 75
    for _, v8 in p12.stages do
        for _, v9 in v8 do
            v9:Destroy()
        end
    end

    table.clear(p12.stages)
    p12.dying:DoCleaning()
    p12.hasDying = false
    p12.builtStage = 0
end

function self.destroy(p13) -- line: 86
    p13:clear()
    p13.character = nil
end

function self.buildStage(p14, p15, p16, p17) -- line: 90
    local t4 = {}

    if p16 == 1 then
        p14:addFrostBoots(p15, t4)
        p14:addBreath(p15, p17, t4)
    elseif p16 == 2 then
        p14:addShoulderSnow(p15, p17, t4)
    elseif p16 == 3 then
        p14:addTorsoFrost(p15, p17, t4)
    elseif p16 == 4 then
        p14:addStatueParticles(p15, p17, t4)
    end

    p14.stages[p16] = t4
end

function self.thaw(p18, p19, p20) -- line: 106
    local v10 = p18.builtStage
    local v11 = false

    while true do
        if v11 then
            v10 -= 1
        else
            v11 = true
        end

        if p20 < v10 then
            local v12 = p18.stages[v10]

            p18.stages[v10] = nil

            if v12 then
                for _, v13 in v12 do
                    p18:letDie(v13)
                end
            end

            continue
        end

        break
    end

    p18.builtStage = p20
    p18:playThaw(p19)
end

function self.letDie(p21, p22) -- line: 135
    -- upvalues: CollectionService (copy)
    local t5 = {}

    if p22:IsA("ParticleEmitter") then
        table.insert(t5, p22)
    end

    for _, descendant in p22:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            table.insert(t5, descendant)
        end
    end

    if #t5 == 0 then
        p22:Destroy()

        return nil
    end

    local n2 = 0

    for _, v14 in t5 do
        CollectionService:RemoveTag(v14, "FirstPersonHidden")
        v14:SetAttribute("FirstPersonVisible", nil)
        v14.Enabled = false
        n2 = math.max(n2, v14.Lifetime.Max)
    end

    if p22:IsA("BasePart") then
        p22.LocalTransparencyModifier = 1
    end

    for _, descendant in p22:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 1
        end
    end

    p21.dying:GiveTask(p22)
    p21.hasDying = true
    task.delay(math.min(n2, p21.tuning.THAW_FADE_MAX), function() -- line: 169
        -- upvalues: p22 (copy)
        return p22:Destroy()
    end)
end

function self.playThaw(p23, p24) -- line: 173
    -- upvalues: ReplicatedStorage (copy), GameSound (copy), EffectUtil (copy), WinterCrownWorldSoundPriority (copy), getWinterCrownSounds (copy), makeInert (copy)
    local UpperTorso = p24:FindFirstChild("UpperTorso") or p24:FindFirstChild("Torso") or p24.PrimaryPart

    if not (if UpperTorso == nil then UpperTorso else UpperTorso:IsA("BasePart")) then
        return nil
    end

    local UpperTorsoPosition = UpperTorso.Position

    getWinterCrownSounds():play(GameSound.EXTINGUISH, WinterCrownWorldSoundPriority.LOW, {
        position = UpperTorsoPosition,
        rollOffMaxDistance = p23.tuning.THAW_SOUND_ROLL_OFF_MAX_DISTANCE,
        volumeMultiplier = p23.tuning.THAW_SOUND_VOLUME
    })

    local clone = ReplicatedStorage.Assets.Effects.SmallIceBreakEffect:Clone()

    clone.Transparency = 1
    makeInert(clone)
    clone.CFrame = CFrame.new(UpperTorsoPosition)

    if p23.tuning.THAW_BURST_SCALE ~= 1 then
        EffectUtil:scaleEffect({
            clone
        }, p23.tuning.THAW_BURST_SCALE)
    end

    clone.Parent = p23.folder
    EffectUtil:playEffects({
        clone
    }, p24, {
        particleMultiplier = if p23.lowVfx then p23.tuning.LOW_VFX_RATE_MULTIPLIER else 1,
        destroyAfterSec = p23.tuning.THAW_BURST_LIFETIME
    })
end

function self.addFrostBoots(p25, p26, p27) -- line: 201
    -- upvalues: ReplicatedStorage (copy), AccessoryUtil (copy), WeldUtil (copy)
    local frost_boots = ReplicatedStorage.Assets.Armor:FindFirstChild("frost_boots")

    if not frost_boots then
        return nil
    end

    for _, child in frost_boots:GetChildren() do
        if child:IsA("Accessory") then
            local clone = child:Clone()

            clone:SetAttribute("NoArmorHide", true)
            AccessoryUtil:setAccessoryTransparency(clone, p25.tuning.BOOT_TRANSPARENCY)
            table.insert(p27, clone)
            AccessoryUtil:addAccessory(p26, clone)

            if clone.Parent == p26 then
                WeldUtil:weldAccessory(p26, clone)
            end
        end
    end
end

function self.addBreath(p28, p29, p30, p31) -- line: 220
    -- upvalues: make (copy), ReplicatedStorage (copy)
    local Head = p29:FindFirstChild("Head")

    if not (if Head == nil then Head else Head:IsA("BasePart")) then
        return nil
    end

    local v15 = make("Attachment", {
        Name = "WinterCrownBreath",
        Position = p28.tuning.BREATH_OFFSET,
        Parent = Head
    })

    table.insert(p31, v15)

    local clone = ReplicatedStorage.Assets.Effects.SnowflakeFallPart.Snow:Clone()

    clone.Rate = p28:scaleRate(p28.tuning.BREATH_RATE)
    clone.Lifetime = p28.tuning.BREATH_LIFETIME
    clone.Speed = p28.tuning.BREATH_SPEED
    clone.Size = NumberSequence.new(p28.tuning.BREATH_SIZE, 0)
    clone.Transparency = NumberSequence.new(p28.tuning.BREATH_TRANSPARENCY.Min, p28.tuning.BREATH_TRANSPARENCY.Max)
    clone.EmissionDirection = Enum.NormalId.Front
    clone.SpreadAngle = Vector2.new(p28.tuning.BREATH_SPREAD, p28.tuning.BREATH_SPREAD)
    clone.Acceleration = Vector3.new(0, p28.tuning.BREATH_RISE, 0)
    clone.Enabled = true
    clone.Parent = v15

    if p30 then
        p28:hideInFirstPerson(clone)
    end
end

function self.addShoulderSnow(p32, p33, p34, p35) -- line: 250
    -- upvalues: make (copy), ReplicatedStorage (copy)
    local v16 = p33:FindFirstChild("UpperTorso") or p33:FindFirstChild("Torso")

    if not (if v16 == nil then v16 else v16:IsA("BasePart")) then
        return nil
    end

    for _, v17 in { -1, 1 } do
        local v18 = v16:FindFirstChild(if v17 < 0 then "LeftShoulderAttachment" else "RightShoulderAttachment")
        local v19 = v16.CFrame * CFrame.new(p32.tuning.SHOULDER_FALLBACK_OFFSET.X * v17, p32.tuning.SHOULDER_FALLBACK_OFFSET.Y, p32.tuning.SHOULDER_FALLBACK_OFFSET.Z)

        if if v18 == nil then v18 else v18:IsA("Attachment") then
            v19 = v18.WorldCFrame
        end

        local t8 = {
            Name = "WinterCrownShoulderSnow",
            Anchored = false,
            Massless = true,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            CastShadow = false,
            Size = p32.tuning.SHOULDER_SNOW_SIZE,
            Color = p32.tuning.SHOULDER_SNOW_COLOR,
            Material = Enum.Material.Snow
        }
        local Position = v19.Position
        local v20 = Vector3.new(0, p32.tuning.SHOULDER_SNOW_LIFT, 0)

        t8.CFrame = CFrame.new(Position + v20) * v16.CFrame.Rotation
        t8.Children = {
            make("SpecialMesh", {
                MeshType = Enum.MeshType.Sphere
            })
        }

        local v21 = make("Part", t8)

        make("WeldConstraint", {
            Part0 = v21,
            Part1 = v16,
            Parent = v21
        })

        if p34 then
            p32:hideInFirstPerson(v21)
        end

        v21.Parent = p33
        table.insert(p35, v21)
    end

    local clone = ReplicatedStorage.Assets.Effects.SnowflakeFallPart.Snowflake:Clone()

    clone.Rate = p32:scaleRate(p32.tuning.SHOULDER_SNOW_RATE)
    clone.Enabled = true

    if p34 then
        p32:hideInFirstPerson(clone)
    end

    clone.Parent = v16
    table.insert(p35, clone)
end

function self.addTorsoFrost(p36, p37, p38, p39) -- line: 312
    -- upvalues: ReplicatedStorage (copy)
    local v22 = p37:FindFirstChild("UpperTorso") or p37:FindFirstChild("Torso")

    if not (if v22 == nil then v22 else v22:IsA("BasePart")) then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.FrostedEffect:Clone()

    for _, child in clone:GetChildren() do
        if child:IsA("ParticleEmitter") then
            if child.Name == "Snow" then
                child.Rate = math.min(child.Rate, p36.tuning.TORSO_SNOW_RATE)

                local TORSO_SNOW_SIZE_SCALE = p36.tuning.TORSO_SNOW_SIZE_SCALE
                local Keypoints = child.Size.Keypoints
                local v24 = table.create(#Keypoints)

                for v25, v26 in Keypoints do
                    local _ = v25 - 1

                    v24[v25] = NumberSequenceKeypoint.new(v26.Time, v26.Value * TORSO_SNOW_SIZE_SCALE, v26.Envelope * TORSO_SNOW_SIZE_SCALE)
                end

                child.Size = NumberSequence.new(v24)
            end

            child.Rate = p36:scaleRate(child.Rate)
        end

        child.Parent = v22
        table.insert(p39, child)

        if p38 then
            p36:hideInFirstPerson(child)
        end
    end

    clone:Destroy()
end

function self.addStatueParticles(p40, p41, p42, p43) -- line: 349
    -- upvalues: make (copy), ReplicatedStorage (copy)
    local v27 = p41:FindFirstChild("UpperTorso") or p41.PrimaryPart

    if not (if v27 == nil then v27 else v27:IsA("BasePart")) then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.FrostBiteParticles:Clone()

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Rate = p40:scaleRate(descendant.Rate)

            if p42 then
                p40:hideInFirstPerson(descendant)
            end
        end
    end

    clone.Anchored = false
    clone.Massless = true
    clone.CanCollide = false
    clone.CanQuery = false
    clone.CanTouch = false
    clone.CFrame = v27.CFrame
    make("WeldConstraint", {
        Part0 = clone,
        Part1 = v27,
        Parent = clone
    })
    clone.Parent = p41
    table.insert(p43, clone)
end

function self.hideInFirstPerson(_, p45) -- line: 383
    -- upvalues: CollectionService (copy)
    CollectionService:AddTag(p45, "FirstPersonHidden")
    p45:SetAttribute("FirstPersonVisible", false)
end

function self.scaleRate(p46, p47) -- line: 387
    if p46.lowVfx then
        return p47 * p46.tuning.LOW_VFX_RATE_MULTIPLIER
    end

    return p47
end

return {
    getWinterCrownFrostStage = getWinterCrownFrostStage,
    WinterCrownKingFrost = self
}
