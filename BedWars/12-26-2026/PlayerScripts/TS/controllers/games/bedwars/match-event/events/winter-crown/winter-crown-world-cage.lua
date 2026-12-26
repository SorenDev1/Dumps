-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local WinterCrownCage, WinterCrownUiText = v1.WinterCrownCage, v1.WinterCrownUiText
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WINTER_CROWN_CAGE_BLOCK_TAG, WinterCrownAttribute, WinterCrownState = v2.WINTER_CROWN_CAGE_BLOCK_TAG, v2.WinterCrownAttribute, v2.WinterCrownState
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v3 = RuntimeLib.import(script, script.Parent, "winter-crown-world-cage-bar")
local WinterCrownScreenCageBar, WinterCrownWorldCageBar = v3.WinterCrownScreenCageBar, v3.WinterCrownWorldCageBar
local v4 = RuntimeLib.import(script, script.Parent, "winter-crown-world-fx")
local WinterCrownWorldSoundPriority, easeOutQuad, getBaseParts, makeInert = v4.WinterCrownWorldSoundPriority, v4.easeOutQuad, v4.getBaseParts, v4.makeInert
local playFrostShockwave, playWorldBurst = v4.playFrostShockwave, v4.playWorldBurst

local function getHalfHeight(p1, p2) -- line: 39
    local _, _, _, _, _, _, Components, Components2, Components3 = p1:GetComponents()

    return (math.abs(Components) * p2.X + math.abs(Components2) * p2.Y + math.abs(Components3) * p2.Z) / 2
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "WinterCrownWorldCage"
    end
})

self.__index = self

function self.new(...) -- line: 51
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4) -- line: 55
    -- upvalues: BlockEngine (copy), BlockEngineClientEvents (copy), Maid (copy), CollectionService (copy), Players (copy), ItemType (copy), WINTER_CROWN_CAGE_BLOCK_TAG (copy)
    p3.context = p4
    p3.maid = Maid.new()
    p3.blocks = {}
    p3.stage = 0
    p3.effectStage = 0
    p3.shellMissing = false
    p3.lastCrackBurst = 0
    p3.shownSplit = 0
    p3.shownWhiten = 0
    p3.lastOwnHit = 0
    p3.lastOnlookerHit = 0
    p3.lastHitTick = 0
    p3.maid:GiveTask(BlockEngineClientEvents.DamageBlockEffect:connect(function(p5) -- line: 68
        -- upvalues: p3 (copy), BlockEngine (copy), Players (copy), ItemType (copy)
        if p5.blockType ~= ItemType.WINTER_CROWN_ICE or p5.fromPlayer ~= Players.LocalPlayer then
            return nil
        end

        p3:onOwnHit(BlockEngine:getWorldPosition(p5.blockPosition))
    end))

    for _, v7 in CollectionService:GetTagged(WINTER_CROWN_CAGE_BLOCK_TAG) do
        p3:addBlock(v7)
    end

    p3.maid:GiveTask(CollectionService:GetInstanceAddedSignal(WINTER_CROWN_CAGE_BLOCK_TAG):Connect(function(p6) -- line: 77
        -- upvalues: p3 (copy)
        return p3:addBlock(p6)
    end))
    p3.maid:GiveTask(CollectionService:GetInstanceRemovedSignal(WINTER_CROWN_CAGE_BLOCK_TAG):Connect(function(p7) -- line: 80
        -- upvalues: p3 (copy)
        return p3:removeBlock(p7)
    end))
end

function self.update(p8, p9) -- line: 84
    -- upvalues: WinterCrownAttribute (copy), WinterCrownState (copy)
    local anchor = p8.context.anchor
    local v8 = anchor:getState()
    local lastState = p8.lastState

    p8.lastState = v8

    if v8 == WinterCrownState.CAGED and lastState ~= nil and lastState ~= WinterCrownState.CAGED and anchor:isStateFresh(p9, p8.context.tuning.STALE_BURST_WINDOW) then
        p8.freezeStart = p9
    end

    if v8 ~= WinterCrownState.CAGED then
        p8.effectStage = 0
        p8:endFreezeUp()
    end

    local v9 = anchor:getNumber(WinterCrownAttribute.WINTER_CROWN_CAGE_MAX_HEALTH)
    local v10 = anchor:getNumber(WinterCrownAttribute.WINTER_CROWN_CAGE_HEALTH)
    local v11 = v8 == WinterCrownState.CAGED and v9 > 0
    local v12 = if v11 then math.clamp(v10 / v9, 0, 1) else 1
    local v14 = p8.shatteredAt ~= nil and os.clock() - p8.shatteredAt < p8.context.tuning.CAGE.SHATTER_BAR_HOLD

    if v8 ~= WinterCrownState.CAGED then
        p8.shatteredAt = nil
    end

    local v15 = anchor:getFloor()
    local v16 = p8.visual ~= nil

    if v8 == WinterCrownState.CAGED and not v14 and v15 ~= nil then
        if not p8.visual and not p8.shellMissing then
            p8:tryBuildVisual(v15)
        end
    elseif not v14 then
        p8:clearVisual()
    end

    p8:setStage(if v11 then math.max(p8:getRatioStage(v12), p8.effectStage) else 0, v16)
    p8:updateStageEase()
    p8:updateFreezeUp(p9)
    p8:revealCracks(if v11 then 1 - v12 else 0)

    if not v11 or v14 then
        v10 = nil
    end

    p8:updateOnlookerHit(v10)

    if v11 and not v14 and v15 ~= nil then
        p8:showBar(v15, v12)
    else
        p8:hideBar()
    end
end

function self.onCrack(p10, p11) -- line: 125
    -- upvalues: ReplicatedStorage (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playWorldBurst (copy)
    local v19 = p10.context.anchor:getFloor()
    local _math = math
    local v20 = if p11 == nil then 0 else p11
    local effectStage = p10.effectStage

    p10.effectStage = _math.clamp(v20, effectStage, 3)

    if v19 == nil then
        return nil
    end

    local v21 = v19 + Vector3.new(0, p10.context.tuning.CAGE.CENTER_HEIGHT, 0)

    p10.context.sounds:play(GameSound.ICICLE_BREAK_1, WinterCrownWorldSoundPriority.NORMAL, {
        position = v21,
        rollOffMaxDistance = p10.context.tuning.CAGE.CRACK_ROLLOFF,
        volumeMultiplier = p10.context.tuning.VOLUME.CAGE_CRACK
    })
    playWorldBurst(p10.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, p10:getSurfacePoint(v19).position, {
        scale = p10.context.tuning.BURST.CRACK_SCALE,
        particleMultiplier = p10.context.tuning.BURST.CRACK_PARTICLES
    })
end

function self.onShatter(p12, p13) -- line: 148
    -- upvalues: ReplicatedStorage (copy), WinterCrownCage (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playFrostShockwave (copy), playWorldBurst (copy)
    local CAGE = p12.context.tuning.CAGE

    p13 = p13 or p12.context.anchor:getFloor()
    p12.shatteredAt = os.clock()
    p12:hideBar()
    p12:shatterVisual()

    if p13 == nil then
        return nil
    end

    local v23 = p13 + Vector3.new(0, CAGE.CENTER_HEIGHT, 0)

    p12.context.sounds:play(GameSound.WINTER_BOSS_ICE_BREAK, WinterCrownWorldSoundPriority.HIGH, {
        position = v23,
        rollOffMaxDistance = CAGE.SHATTER_ROLLOFF,
        volumeMultiplier = p12.context.tuning.VOLUME.CAGE_SHATTER
    })
    p12.context.sounds:play(GameSound.BREAK_FROZEN_BLOCK, WinterCrownWorldSoundPriority.NORMAL, {
        position = v23,
        rollOffMaxDistance = CAGE.SHATTER_ROLLOFF,
        volumeMultiplier = p12.context.tuning.VOLUME.CAGE_SHATTER_BREAK
    })
    playWorldBurst(p12.context, ReplicatedStorage.Assets.Effects.IceBreakEffect, v23, {
        scale = CAGE.SHATTER_BURST_SCALE
    })
    playFrostShockwave(p12.context, p13, WinterCrownCage.SHATTER_PUSH_RADIUS)
end

function self.destroy(p14) -- line: 174
    p14.maid:DoCleaning()
    p14:endFreezeUp()
    p14:hideBar()
    p14:clearVisual()

    for _, v24 in p14.blocks do
        v24.maid:DoCleaning()

        for _, v25 in v24.parts do
            v25.LocalTransparencyModifier = 0
        end
    end

    table.clear(p14.blocks)
end

function self.getRatioStage(_, p16) -- line: 187
    -- upvalues: WinterCrownCage (copy)
    local n1 = 0

    for _, v26 in WinterCrownCage.CRACK_STAGES do
        if p16 <= v26 then
            n1 += 1
        end
    end

    return (math.min(n1, 3))
end

function self.setStage(p17, p18, p19) -- line: 196
    if p18 == p17.stage then
        return nil
    end

    local v27 = p17.stage < p18

    p17.stage = p18

    local visual = p17.visual

    if visual and p19 and v27 and p17.freezeStart == nil then
        local CRACKS = p17.context.tuning.CRACKS

        p17.stageEase = {
            start = os.clock(),
            fromSplit = p17.shownSplit,
            fromWhiten = p17.shownWhiten
        }
        p17:flyChips(p17:getSurfacePoint(visual.floor), CRACKS.STAGE_CHIPS, CRACKS.STAGE_CHIP_SIZE, 1)

        return
    end

    p17:applyStage()

    return nil
end

function self.getStageSplit(p20) -- line: 215
    local CRACK_SPLIT = p20.context.tuning.CRYSTAL.CRACK_SPLIT

    if not (p20.stage > 0) then
        return 0
    end

    return CRACK_SPLIT[math.min(p20.stage, #CRACK_SPLIT) - 1 + 1]
end

function self.updateStageEase(p21) -- line: 219
    local stageEase = p21.stageEase

    if not stageEase then
        return nil
    end

    local CRACKS = p21.context.tuning.CRACKS
    local v31 = math.clamp((os.clock() - stageEase.start) / math.max(CRACKS.STAGE_TWEEN_TIME, 0.01), 0, 1)

    if v31 >= 1 then
        p21:applyStage()

        return nil
    end

    local v32 = 1 - (1 - v31) ^ 3
    local v34 = math.sin(v31 * 3.141592653589793)

    p21.shownSplit = stageEase.fromSplit + (p21:getStageSplit() - stageEase.fromSplit) * v32 + CRACKS.STAGE_KICK * v34

    local v35 = p21.stage / 3

    p21.shownWhiten = math.clamp(stageEase.fromWhiten + (v35 - stageEase.fromWhiten) * v32, 0, 1)
    p21:paintStage(CRACKS.STAGE_FLASH * v34)

    if p21.freezeStart == nil then
        p21:setGrowth(1)
    end
end

function self.addBlock(p22, p23) -- line: 240
    -- upvalues: Maid (copy), getBaseParts (copy)
    if p22.blocks[p23] ~= nil then
        return nil
    end

    local t4 = {
        parts = getBaseParts(p23),
        maid = Maid.new()
    }

    p22.blocks[p23] = t4
    t4.maid:GiveTask(p23.DescendantAdded:Connect(function(p24) -- line: 253
        -- upvalues: p22 (copy), t4 (copy)
        if not p24:IsA("BasePart") then
            return nil
        end

        table.insert(t4.parts, p24)
        p24.LocalTransparencyModifier = p22:getCellModifier()
    end))
    t4.maid:GiveTask(p23.DescendantRemoving:Connect(function(p25) -- line: 262
        -- upvalues: t4 (copy)
        if not p25:IsA("BasePart") then
            return nil
        end

        local parts = t4.parts
        local v37 = (table.find(parts, p25) or 0) - 1

        if v37 >= 0 then
            table.remove(t4.parts, v37 + 1)
        end
    end))

    for _, v38 in t4.parts do
        v38.LocalTransparencyModifier = p22:getCellModifier()
    end
end

function self.removeBlock(p26, p27) -- line: 277
    local v39 = p26.blocks[p27]

    if not v39 then
        return nil
    end

    v39.maid:DoCleaning()

    for _, v40 in v39.parts do
        v40.LocalTransparencyModifier = 0
    end

    p26.blocks[p27] = nil
end

function self.getCellModifier(p28) -- line: 292
    if not p28.shellMissing or p28.freezeStart ~= nil then
        return 1
    end

    return p28.context.tuning.CAGE.ICE_TRANSPARENCY
end

function self.applyCellModifier(p29) -- line: 298
    local v41 = p29:getCellModifier()

    for _, v42 in p29.blocks do
        for _, v43 in v42.parts do
            v43.LocalTransparencyModifier = v41
        end
    end
end

function self.tryBuildVisual(p30, p31) -- line: 306
    -- upvalues: default (copy)
    local function v44() -- line: 307
        -- upvalues: p30 (copy), p31 (copy)
        return p30:buildVisual(p31)
    end

    local ok, result = pcall(v44)

    if ok then
        return nil
    end

    default.Warn("[WinterCrown] Cage crystal failed to build, drawing the blocks instead: " .. tostring(result))

    local WinterCrownCageCrystal = p30.context.folder:FindFirstChild("WinterCrownCageCrystal")

    if WinterCrownCageCrystal ~= nil then
        WinterCrownCageCrystal:Destroy()
    end

    p30.visual = nil
    p30.shellMissing = true
    p30:applyCellModifier()
end

function self.getTemplate(_, p33) -- line: 322
    -- upvalues: ReplicatedStorage (copy)
    local Assets = ReplicatedStorage.Assets

    if p33 == "HEART" then
        return Assets.Misc:FindFirstChild("SorcererIceCrystal")
    end

    local CrystallizeBedEffect = Assets.Effects:FindFirstChild("CrystallizeBedEffect")

    if CrystallizeBedEffect ~= nil then
        CrystallizeBedEffect = CrystallizeBedEffect:FindFirstChild("Root")
    end

    if CrystallizeBedEffect then
        local v45

        if p33 == "MIDDLE" then
            v45 = CrystallizeBedEffect:FindFirstChild("MiddleCrystal")
        elseif p33 == "PURPLE" then
            v45 = CrystallizeBedEffect:FindFirstChild("PurpleCrystal")
        elseif p33 == "LIGHT" then
            v45 = CrystallizeBedEffect:FindFirstChild("LightCrystal")
        elseif p33 == "SHARD" then
            local SmallCrystals = CrystallizeBedEffect:FindFirstChild("SmallCrystals")

            if SmallCrystals ~= nil then
                SmallCrystals = SmallCrystals:FindFirstChildWhichIsA("MeshPart")
            end

            v45 = SmallCrystals
        end

        if if v45 == nil then v45 else v45:IsA("MeshPart") then
            return v45
        end
    end

    return nil
end

function self.buildVisual(p34, p35) -- line: 355
    -- upvalues: makeInert (copy)
    local CRYSTAL = p34.context.tuning.CRYSTAL
    local Model = Instance.new("Model")

    Model.Name = "WinterCrownCageCrystal"

    local t5 = {}

    for _, v46 in CRYSTAL.PIECES do
        local v47 = v46[1]
        local v48 = v46[2]
        local v49 = v46[3]
        local v50 = v46[4]
        local v51 = v46[5]
        local v52 = v46[6]
        local v53 = v46[7]
        local v54 = v46[8]
        local v55 = v47 == "SHARD"

        if v55 then
            if not p34.context.lowVfx then
                local v56 = p34:getTemplate(v47)

                if v56 then
                    local v57 = v47 == "HEART"
                    local clone = v56:Clone()

                    clone:ClearAllChildren()

                    local v58 = v51 / math.max(v56.Size.Y, 0.01)
                    local v61 = Vector3.new(v56.Size.X * v58 * v52, v51, v56.Size.Z * v58 * v52)

                    clone.Size = v61
                    clone.Material = Enum.Material.Glass

                    if v57 then
                        clone.Color = CRYSTAL.HEART_COLOR
                    else
                        clone.Color = CRYSTAL.OUTER_COLOR
                    end

                    if v57 then
                        clone.Transparency = CRYSTAL.HEART_TRANSPARENCY
                    else
                        clone.Transparency = CRYSTAL.SHARD_TRANSPARENCY
                    end

                    clone.Reflectance = 0

                    local v62 = math.rad(v48)
                    local v65 = Vector3.new(math.cos(v62), 0, (math.sin(v62)))
                    local v66 = (Vector3.new(0, 1, 0)):Cross(v65)
                    local v67 = if v54 == 0 then CFrame.new() elseif v66.Magnitude > 0.01 then CFrame.fromAxisAngle(v66.Unit, (math.rad(v54))) else CFrame.new()
                    local v68 = v65 * v49 - Vector3.new(0, v50, 0)
                    local v69 = CFrame.new(v68) * v67
                    local v70 = CFrame.Angles(0, math.rad(v53), 0)
                    local v71 = CFrame.new(0, v51 / 2, 0)
                    local v72 = v69 * v70 * v71
                    local Position, Rotation = v72.Position, v72.Rotation

                    clone.CFrame = CFrame.new(p35 + Position) * Rotation
                    clone.Parent = Model
                    table.insert(t5, {
                        part = clone,
                        size = v61,
                        offset = Position,
                        rotation = Rotation,
                        outward = if not (v49 > 0) then Vector3.new(0, 0, 0) else v65,
                        cracks = not v55,
                        lines = {}
                    })
                elseif v47 == "HEART" then
                    error("missing crystal mesh " .. v47)
                end
            end
        else
            local v73 = p34:getTemplate(v47)

            if v73 then
                local v74 = v47 == "HEART"
                local clone = v73:Clone()

                clone:ClearAllChildren()

                local v75 = v51 / math.max(v73.Size.Y, 0.01)
                local v78 = Vector3.new(v73.Size.X * v75 * v52, v51, v73.Size.Z * v75 * v52)

                clone.Size = v78
                clone.Material = Enum.Material.Glass

                if v74 then
                    clone.Color = CRYSTAL.HEART_COLOR
                else
                    clone.Color = CRYSTAL.OUTER_COLOR
                end

                if v74 then
                    clone.Transparency = CRYSTAL.HEART_TRANSPARENCY
                else
                    clone.Transparency = CRYSTAL.OUTER_TRANSPARENCY
                end

                clone.Reflectance = 0

                local v79 = math.rad(v48)
                local v82 = Vector3.new(math.cos(v79), 0, (math.sin(v79)))
                local v83 = (Vector3.new(0, 1, 0)):Cross(v82)
                local v84 = if v54 == 0 then CFrame.new() elseif v83.Magnitude > 0.01 then CFrame.fromAxisAngle(v83.Unit, (math.rad(v54))) else CFrame.new()
                local v85 = v82 * v49 - Vector3.new(0, v50, 0)
                local v86 = CFrame.new(v85) * v84
                local v87 = CFrame.Angles(0, math.rad(v53), 0)
                local v88 = CFrame.new(0, v51 / 2, 0)
                local v89 = v86 * v87 * v88
                local Position, Rotation = v89.Position, v89.Rotation

                clone.CFrame = CFrame.new(p35 + Position) * Rotation
                clone.Parent = Model
                table.insert(t5, {
                    part = clone,
                    size = v78,
                    offset = Position,
                    rotation = Rotation,
                    outward = if not (v49 > 0) then Vector3.new(0, 0, 0) else v82,
                    cracks = not v55,
                    lines = {}
                })
            elseif v47 == "HEART" then
                error("missing crystal mesh " .. v47)
            end
        end
    end

    if #t5 == 0 then
        error("no crystal pieces")
    end

    makeInert(Model)

    for _, v90 in t5 do
        v90.part.CastShadow = CRYSTAL.CAST_SHADOW
    end

    Model.Parent = p34.context.folder

    local v91 = RaycastParams.new()

    v91.FilterType = Enum.RaycastFilterType.Include

    local function v92(p36) -- line: 426
        return p36.part
    end

    local v94 = table.create(#t5)

    for v95, v96 in t5 do
        local _ = v95 - 1

        v94[v95] = v96.part
    end

    v91.FilterDescendantsInstances = v94

    local t8 = {
        shownDamage = -1,
        cracksPending = true,
        model = Model,
        floor = p35,
        pieces = t5,
        surfaceParams = v91
    }

    p34.visual = t8

    if p34.freezeStart == nil then
        p34:tryBuildCracks(t8)
    end

    p34:applyStage()
    p34:applyCellModifier()

    if p34.freezeStart == nil then
        p34:setGrowth(1)
    end
end

function self.tryBuildCracks(p37, p38) -- line: 455
    -- upvalues: default (copy)
    p38.cracksPending = false

    local pieces = p38.pieces

    local function v97(p39) -- line: 458
        return p39.cracks
    end

    local t9 = {}
    local n2 = 0

    for v98, v99 in pieces do
        local _ = v98 - 1

        if v99.cracks == true then
            n2 += 1
            t9[n2] = v99
        end
    end

    for _, v100 in t9 do
        v100.part.CanQuery = true
    end

    local function v101() -- line: 475
        -- upvalues: p37 (copy), p38 (copy)
        return p37:buildCracks(p38)
    end

    local ok, result = pcall(v101)

    for _, v102 in t9 do
        v102.part.CanQuery = false
    end

    if ok then
        return nil
    end

    default.Warn("[WinterCrown] Cage cracks failed to build, the crystal has none: " .. tostring(result))

    local Cracks = p38.model:FindFirstChild("Cracks")

    if Cracks ~= nil then
        Cracks:Destroy()
    end

    for _, v103 in p38.pieces do
        table.clear(v103.lines)
    end
end

function self.getSurfacePoint(p40, p41) -- line: 493
    local visual = p40.visual

    if visual ~= nil then
        visual = visual.lastSpot
    end

    local v104 = if visual == nil then visual else visual.line.spot

    if visual and v104 then
        local v105 = visual.piece.part.CFrame:PointToWorldSpace(v104)
        local v106 = v105 - p41

        if Vector3.new(v106.X, 0, v106.Z):Dot(p40:getCameraDirection(p41)) > 0 then
            return {
                position = v105,
                normal = visual.line.part.CFrame.UpVector
            }
        end
    end

    return p40:getSurfaceToward(p41, p41 + Vector3.new(0, p40.context.tuning.CRACKS.FALLBACK_BURST_HEIGHT, 0))
end

function self.getSurfaceToward(p42, p43, p44) -- line: 520
    -- upvalues: Workspace (copy), BLOCK_SIZE (copy)
    local visual = p42.visual
    local CurrentCamera = Workspace.CurrentCamera

    if visual and CurrentCamera then
        local CFramePosition = CurrentCamera.CFrame.Position
        local v107 = p44 - CFramePosition
        local Magnitude = v107.Magnitude

        if Magnitude > 0.01 then
            for _, v108 in visual.pieces do
                v108.part.CanQuery = true
            end

            local v109 = Workspace:Raycast(CFramePosition, v107, visual.surfaceParams)

            for _, v110 in visual.pieces do
                v110.part.CanQuery = false
            end

            if v109 then
                return {
                    position = v109.Position,
                    normal = v109.Normal
                }
            end

            local v111 = v107.Unit * -1
            local t10 = {
                position = p44 + v111 * math.min(BLOCK_SIZE / 2, Magnitude / 2)
            }

            t10.normal = v111

            return t10
        end
    end

    local v114 = p42:getCameraDirection(p43)

    return {
        position = Vector3.new(p43.X, p44.Y, p43.Z) + v114 * p42.context.tuning.CRACKS.FALLBACK_BURST_DISTANCE,
        normal = v114
    }
end

function self.getCameraDirection(_, p46) -- line: 564
    -- upvalues: Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera
    local v115 = if CurrentCamera then CurrentCamera.CFrame.Position - p46 else Vector3.new(1, 0, 0)
    local v116 = Vector3.new(v115.X, 0, v115.Z)

    if v116.Magnitude > 0.01 then
        return v116.Unit
    end

    return (Vector3.new(1, 0, 0))
end

function self.flyChips(p47, p48, p49, p50, p51) -- line: 578
    -- upvalues: Workspace (copy), makeInert (copy)
    local SHARD = p47:getTemplate("SHARD")
    local CRACKS, CRYSTAL, v117, CurrentCamera

    if not SHARD or p49 <= 0 then
        return nil
    else
        CRACKS = p47.context.tuning.CRACKS
        CRYSTAL = p47.context.tuning.CRYSTAL
        v117 = CRYSTAL.OUTER_COLOR:Lerp(CRYSTAL.CRACKED_COLOR, p47.shownWhiten)
        CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame.Position
        end
    end

    if CurrentCamera ~= nil then
        CurrentCamera -= p48.position
    end

    local Unit = if CurrentCamera ~= nil and CurrentCamera.Magnitude > 0.01 and CurrentCamera.Magnitude < CRACKS.CHIP_CLOSE_RANGE then CurrentCamera.Unit else nil
    local t11 = {}
    local n3 = 0
    local v119 = false

    while true do
        if v119 then
            n3 += 1
        else
            v119 = true
        end

        if not (n3 < p49) then
            break
        end

        local clone = SHARD:Clone()

        clone:ClearAllChildren()

        local v120 = p50.Min + math.random() * (p50.Max - p50.Min)

        clone.Size = SHARD.Size * (v120 / math.max(SHARD.Size.Y, 0.01))
        clone.Material = Enum.Material.Glass
        clone.Color = v117
        clone.Transparency = CRYSTAL.SHARD_TRANSPARENCY
        clone.Reflectance = 0
        makeInert(clone)

        local v124 = Vector3.new(math.random() * 2 - 1, math.random() * 2 - 1, math.random() * 2 - 1)
        local v125 = p48.normal + v124 * CRACKS.CHIP_SPREAD

        if Unit then
            v125 = v125 - Unit * math.max(0, v125:Dot(Unit)) + Vector3.new(0, 0.5, 0)
        end

        local v126 = if v125.Magnitude > 0.01 then v125.Unit else Vector3.new(0, 1, 0)
        local v130 = Vector3.new(math.random() * 2 - 1, math.random() * 2 - 1, math.random() * 2 - 1)
        local v131 = p48.position + p48.normal * (v120 / 2)
        local v132 = CFrame.Angles(math.random() * 3.141592653589793 * 2, math.random() * 3.141592653589793 * 2, math.random() * 3.141592653589793 * 2)

        clone.CFrame = CFrame.new(v131) * v132
        clone.Parent = p47.context.folder

        local t12 = {
            part = clone,
            start = v131,
            rotation = v132,
            velocity = v126 * (CRACKS.CHIP_SPEED * p51 * (0.7 + math.random() * 0.6)) + Vector3.new(0, CRACKS.CHIP_LIFT * p51 * (0.6 + math.random() * 0.8), 0)
        }

        t12.spinAxis = if v130.Magnitude > 0.01 then v130.Unit else Vector3.new(0, 1, 0)
        t12.spin = CRACKS.CHIP_SPIN * (0.5 + math.random())
        table.insert(t11, t12)
    end

    p47.context.transients:add({
        duration = CRACKS.CHIP_TIME,
        update = function(p52) -- update | line: 661
            -- upvalues: CRACKS (ref), t11 (copy)
            local v135 = p52 * CRACKS.CHIP_TIME
            local v137 = Vector3.new(0, -0.5 * CRACKS.CHIP_GRAVITY * v135 * v135, 0)
            local v138 = p52 * p52

            for _, v139 in t11 do
                local v140 = CFrame.fromAxisAngle(v139.spinAxis, v139.spin * v135)
                local rotation = v139.rotation
                local v141 = v139.start + v139.velocity * v135 + v137

                v139.part.CFrame = v140 * rotation + v141
                v139.part.LocalTransparencyModifier = v138
            end
        end,
        finish = function() -- finish | line: 675
            -- upvalues: t11 (copy)
            for _, v142 in t11 do
                v142.part:Destroy()
            end
        end
    })
end

function self.applyStage(p53) -- line: 682
    p53.stageEase = nil
    p53.shownSplit = p53:getStageSplit()
    p53.shownWhiten = p53.stage / 3

    if not p53.visual then
        return nil
    end

    p53:paintStage(0)

    if p53.freezeStart == nil then
        p53:setGrowth(1)
    end
end

function self.paintStage(p54, p55) -- line: 694
    local visual = p54.visual

    if not visual then
        return nil
    end

    local CRYSTAL = p54.context.tuning.CRYSTAL

    for _, v143 in visual.pieces do
        local v144 = (if v143.outward == Vector3.new(0, 0, 0) then CRYSTAL.HEART_COLOR else CRYSTAL.OUTER_COLOR):Lerp(CRYSTAL.CRACKED_COLOR, p54.shownWhiten)

        v143.part.Color = if p55 > 0 then v144:Lerp(p54.context.tuning.ICE_COLOR, (math.min(p55, 1))) else v144
    end
end

function self.setGrowth(p56, p57) -- line: 706
    local visual = p56.visual

    if not visual then
        return nil
    end

    local shownSplit = p56.shownSplit

    for _, v145 in visual.pieces do
        local v146 = v145.size * p57

        if v145.part.Size ~= v146 then
            v145.part.Size = v146
        end

        local floor = visual.floor
        local offset = v145.offset
        local v147 = v145.outward * shownSplit
        local v148 = floor + offset * p57 + v147
        local v149 = CFrame.new(v148)
        local rotation = v145.rotation

        v145.part.CFrame = v149 * rotation

        if p57 == 1 then
            local CFrame = v145.part.CFrame

            for _, v150 in v145.lines do
                local relative = v150.relative

                v150.part.CFrame = CFrame * relative
            end
        end
    end
end

function self.updateFreezeUp(p58, p59) -- line: 737
    local freezeStart = p58.freezeStart

    if freezeStart == nil then
        return nil
    end

    local LANDING = p58.context.tuning.LANDING
    local v151 = p59 - freezeStart
    local v153 = 1 - (1 - math.clamp(v151 / LANDING.FREEZE_UP_TIME, 0, 1)) ^ 3

    p58:setGrowth(LANDING.FREEZE_UP_START_SCALE + (1 - LANDING.FREEZE_UP_START_SCALE) * v153)

    local v155 = 1 - math.clamp(v151 / (LANDING.FREEZE_UP_BLOCK_FADE * 2), 0, 1)
    local visual = p58.visual

    if visual ~= nil then
        visual = visual.pieces
    end

    if visual == nil then
        visual = {}
    end

    for _, v156 in visual do
        v156.part.LocalTransparencyModifier = v155
    end

    if LANDING.FREEZE_UP_TIME + LANDING.FREEZE_UP_BLOCK_FADE <= v151 then
        p58:endFreezeUp()
    end
end

function self.endFreezeUp(p60) -- line: 763
    if p60.freezeStart == nil then
        return nil
    end

    p60.freezeStart = nil

    local visual = p60.visual

    if visual then
        p60:setGrowth(1)

        for _, v157 in visual.pieces do
            v157.part.LocalTransparencyModifier = 0
        end

        if visual.cracksPending then
            p60:tryBuildCracks(visual)
        end
    end

    p60:applyCellModifier()
end

function self.shatterVisual(p61) -- line: 780
    local visual = p61.visual

    if not visual then
        return nil
    end

    p61.visual = nil
    p61.stageEase = nil

    local CAGE = p61.context.tuning.CAGE

    for _, v158 in visual.pieces do
        for _, v159 in v158.lines do
            if not v159.shown then
                v159.part:Destroy()
            end
        end

        local lines = v158.lines

        local function v160(p62) -- line: 795
            return p62.shown
        end

        local t14 = {}
        local n4 = 0

        for v161, v162 in lines do
            local _ = v161 - 1

            if v162.shown == true then
                n4 += 1
                t14[n4] = v162
            end
        end

        v158.lines = t14
    end

    local t15 = {}
    local t16 = {}

    for _, v163 in visual.pieces do
        local part = v163.part

        part.CastShadow = false

        if v163.outward == Vector3.new(0, 0, 0) then
            table.insert(t15, {
                part = part,
                size = part.Size,
                start = part.CFrame,
                lines = v163.lines
            })
        else
            local v164 = (Vector3.new(0, 1, 0)):Cross(v163.outward)
            local v165 = if v164.Magnitude > 0.01 then v164.Unit else Vector3.new(1, 0, 0)

            table.insert(t16, (p61:makeFlight(part, v163.lines, v163.outward, v165, CAGE.SHARD_SPIN)))
        end
    end

    for _, v167 in p61:throwHeartShards(visual, t15) do
        table.insert(t16, v167)
    end

    local v168 = p61:getGroundParams()

    for _, v169 in t16 do
        v169.ground = p61:findGround(visual.floor, v169, v168)
    end

    local v170 = false

    p61.context.transients:add({
        duration = CAGE.SHARD_TIME,
        update = function(p63) -- update | line: 841
            -- upvalues: p61 (copy), CAGE (copy), t15 (copy), t16 (copy), v170 (ref)
            local v171 = p63 * CAGE.SHARD_TIME

            v170 = v170 or p61:fadeHearts(t15, v171)

            for _, v172 in t16 do
                p61:updateFlight(v172, v171, p63)
            end
        end,
        finish = function() -- finish | line: 850
            -- upvalues: visual (copy)
            return visual.model:Destroy()
        end
    })
end

function self.makeFlight(p64, p65, p66, p67, p68, p69) -- line: 855
    local CAGE = p64.context.tuning.CAGE
    local t19 = {
        part = p65,
        size = p65.Size,
        lines = p66,
        start = p65.CFrame
    }
    local v173 = CAGE.SHARD_SPEED * (0.6 + math.random() * 0.6)
    local v175 = Vector3.new(0, CAGE.SHARD_LIFT * (0.6 + math.random() * 0.6), 0)

    t19.velocity = p67 * v173 + v175
    t19.spinAxis = p68
    t19.spin = p69 * (0.5 + math.random())
    t19.lastY = p65.Position.Y

    return t19
end

function self.throwHeartShards(p70, p71, p72) -- line: 873
    -- upvalues: makeInert (copy)
    local CAGE = p70.context.tuning.CAGE
    local SHARD = p70:getTemplate("SHARD")
    local v176 = if p70.context.lowVfx then CAGE.HEART_SHARDS_LOW_VFX else CAGE.HEART_SHARDS
    local t20 = {}

    if not SHARD or #p72 == 0 or v176 <= 0 then
        return t20
    end

    local Color = p72[1].part.Color
    local HEART_SHARD_SIZE, HEART_SHARD_HEIGHT = CAGE.HEART_SHARD_SIZE, CAGE.HEART_SHARD_HEIGHT
    local v177 = math.random() * 3.141592653589793 * 2
    local n5 = 0
    local v178 = false

    while true do
        if v178 then
            n5 += 1
        else
            v178 = true
        end

        if n5 < v176 then
            local v179 = v177 + (n5 + math.random() * 0.6) * 3.141592653589793 * 2 / v176
            local v182 = Vector3.new(math.cos(v179), 0, (math.sin(v179)))
            local n6 = 0

            for _, v183 in p72 do
                local v184 = v183.start:VectorToObjectSpace(v182)

                n6 = math.max(n6, (math.min(if math.abs(v184.X) > 0.01 then v183.size.X / 2 / math.abs(v184.X) else 1e999, if math.abs(v184.Z) > 0.01 then v183.size.Z / 2 / math.abs(v184.Z) else 1e999, 10)))
            end

            local v190 = HEART_SHARD_SIZE.Min + math.random() * (HEART_SHARD_SIZE.Max - HEART_SHARD_SIZE.Min)
            local v191 = HEART_SHARD_HEIGHT.Min + math.random() * (HEART_SHARD_HEIGHT.Max - HEART_SHARD_HEIGHT.Min)
            local floor = p71.floor
            local v192 = Vector3.new(0, v191, 0)
            local v193 = v182 * (n6 * CAGE.HEART_SHARD_SURFACE + v190 / 2)
            local v194 = floor + v192 + v193
            local clone = SHARD:Clone()

            clone:ClearAllChildren()
            clone.Size = SHARD.Size * (v190 / math.max(SHARD.Size.Y, 0.01))
            clone.Material = Enum.Material.Glass
            clone.Color = Color
            clone.Transparency = p70.context.tuning.CRYSTAL.SHARD_TRANSPARENCY
            clone.Reflectance = 0
            makeInert(clone)
            clone.CFrame = CFrame.new(v194) * CFrame.Angles(math.random() * 3.141592653589793 * 2, math.random() * 3.141592653589793 * 2, math.random() * 3.141592653589793 * 2)
            clone.Parent = p71.model

            local v198 = Vector3.new(math.random() * 2 - 1, math.random() * 2 - 1, math.random() * 2 - 1)
            local v199 = if v198.Magnitude > 0.01 then v198.Unit else Vector3.new(0, 1, 0)

            table.insert(t20, (p70:makeFlight(clone, {}, v182, v199, p70.context.tuning.CRACKS.CHIP_SPIN)))
            continue
        end

        break
    end

    return t20
end

function self.fadeHearts(p73, p74, p75) -- line: 935
    -- upvalues: easeOutQuad (copy)
    local CAGE = p73.context.tuning.CAGE
    local v202 = math.clamp(p75 / math.max(CAGE.HEART_FADE_TIME, 0.01), 0, 1)
    local v203 = 1 - (1 - CAGE.HEART_SHRINK) * easeOutQuad(v202)

    for _, v204 in p74 do
        v204.part.Size = v204.size * v203
        v204.part.CFrame = v204.start
        v204.part.LocalTransparencyModifier = v202

        for _, v205 in v204.lines do
            local relative = v205.relative
            local start = v204.start
            local v206 = relative + relative.Position * (v203 - 1)

            v205.part.CFrame = start * v206
            v205.part.LocalTransparencyModifier = v202
        end
    end

    return v202 >= 1
end

function self.updateFlight(p76, p77, p78, p79) -- line: 955
    local CAGE = p76.context.tuning.CAGE
    local v207 = p79 * p79
    local landedAt = p77.landedAt

    if landedAt ~= nil then
        v207 = math.max(v207, (p78 - landedAt) / math.max(CAGE.SHARD_LAND_FADE, 0.01))
    else
        local v208 = CFrame.fromAxisAngle(p77.spinAxis, p77.spin * p78) * p77.start.Rotation
        local startPosition = p77.start.Position
        local velocity = p77.velocity
        local v210 = Vector3.new(0, -0.5 * CAGE.SHARD_GRAVITY * p78 * p78, 0)
        local v211 = startPosition + velocity * p78 + v210
        local ground = p77.ground

        if ground ~= nil and p77.velocity.Y < CAGE.SHARD_GRAVITY * p78 then
            local size = p77.size
            local _, _, _, _, _, _, Components, Components2, Components3 = v208:GetComponents()
            local v212 = (math.abs(Components) * size.X + math.abs(Components2) * size.Y + math.abs(Components3) * size.Z) / 2

            if ground <= v211.Y - v212 then
                p77.cleared = true
            elseif p77.cleared == true or v211.Y <= p77.start.Position.Y then
                v211 = Vector3.new(v211.X, math.min(ground + v212, p77.lastY), v211.Z)
                p77.landedAt = p78
            end
        end

        p77.lastY = v211.Y

        local v215 = v208 + v211

        p77.part.CFrame = v215

        for _, v216 in p77.lines do
            local relative = v216.relative

            v216.part.CFrame = v215 * relative
        end
    end

    local v219 = math.min(v207, 1)

    p77.part.LocalTransparencyModifier = v219

    for _, v220 in p77.lines do
        v220.part.LocalTransparencyModifier = v219
    end
end

function self.findGround(p80, p81, p82, p83) -- line: 996
    -- upvalues: Workspace (copy)
    local CAGE = p80.context.tuning.CAGE
    local v221 = math.max(CAGE.SHARD_GRAVITY, 0.01)
    local Y = p82.velocity.Y
    local v223 = math.max(p82.start.Position.Y - p81.Y, 0)
    local v226 = math.min((Y + math.sqrt(Y * Y + v221 * 2 * v223)) / v221, CAGE.SHARD_TIME)
    local v227 = p82.start.Position + p82.velocity * v226
    local v231 = Workspace:Raycast(Vector3.new(v227.X, p81.Y + CAGE.SHARD_GROUND_RAY_UP, v227.Z), Vector3.new(0, -CAGE.SHARD_GROUND_RAY_DEPTH, 0), p83)

    return if v231 then math.min(v231.Position.Y, p81.Y) else nil
end

function self.getGroundParams(p84) -- line: 1009
    -- upvalues: Players (copy)
    local t21 = {}

    table.insert(t21, p84.context.folder)

    for v232 in p84.blocks do
        table.insert(t21, v232)
    end

    for _, player in Players:GetPlayers() do
        local Character = player.Character

        if Character then
            table.insert(t21, Character)
        end
    end

    local v233 = RaycastParams.new()

    v233.FilterType = Enum.RaycastFilterType.Exclude
    v233.FilterDescendantsInstances = t21
    v233.RespectCanCollide = true

    return v233
end

function self.buildCracks(p85, p86) -- line: 1028
    -- upvalues: Workspace (copy)
    local model, floor, pieces = p86.model, p86.floor, p86.pieces
    local CRACKS = p85.context.tuning.CRACKS
    local t22 = {}

    for _, v234 in pieces do
        if v234.cracks then
            t22[v234.part] = v234
        end
    end

    local n7 = 0

    for _ in t22 do
        n7 += 1
    end

    if n7 == 0 then
        return nil
    end

    local Folder = Instance.new("Folder")

    Folder.Name = "Cracks"

    local v235 = if p85.context.lowVfx then CRACKS.MAX_LINES_LOW_VFX else CRACKS.MAX_LINES
    local v236 = if p85.context.lowVfx then CRACKS.SPOTS_LOW_VFX else CRACKS.SPOTS
    local v238 = math.ceil(v235 / math.max(1, v236))
    local n8 = 0
    local n9 = 0

    local function v239(p87) -- line: 1058
        return p87.cracks
    end

    local t23 = {}
    local n10 = 0

    for v240, v241 in pieces do
        local _ = v240 - 1

        if v241.cracks == true then
            n10 += 1
            t23[n10] = v241
        end
    end

    local function v242(p88) -- line: 1071
        return p88.part
    end

    local v244 = table.create(#t23)

    for v245, v246 in t23 do
        local _ = v245 - 1

        v244[v245] = v246.part
    end

    local v247 = RaycastParams.new()

    v247.FilterType = Enum.RaycastFilterType.Include
    v247.FilterDescendantsInstances = v244

    local v249 = Random.new((math.floor(floor.X * 11 + floor.Y * 5 + floor.Z * 17)))
    local lowVfx = p85.context.lowVfx

    local function v250(p89, p90, p91) -- line: 1095
        return CFrame.fromAxisAngle(p90, (math.rad(p91))):VectorToWorldSpace(p89)
    end

    local n11 = 0

    local function v251(p92, p93, p94, p95, p96, p97) -- line: 1099
        -- upvalues: CRACKS (copy), t22 (copy), Folder (copy), v238 (copy), n8 (ref), n9 (ref), n11 (ref), v235 (copy)
        local v252 = if p96:IsA("BasePart") then t22[p96] else nil
        local Magnitude = (p93 - p92).Magnitude

        if not v252 or Magnitude < 0.05 or CRACKS.LINE_LENGTH.Max * CRACKS.MAX_LINE_STRETCH < Magnitude then
            return nil
        end

        local v253 = n11

        if v253 > CRACKS.MAX_THRESHOLD or n8 >= v235 or n9 >= v238 then
            return nil
        end

        n8 += 1
        n9 += 1

        local Part = Instance.new("Part")

        Part.Anchored = true
        Part.CanCollide = false
        Part.CanTouch = false
        Part.CanQuery = false
        Part.CastShadow = false
        Part.Material = Enum.Material.Neon
        Part.Color = CRACKS.COLOR
        Part.Transparency = CRACKS.TRANSPARENCY
        Part.Size = Vector3.new(p95, CRACKS.THICKNESS, Magnitude + p95 * 0.6)

        local v255 = p94 * CRACKS.LIFT

        Part.CFrame = CFrame.lookAt((p92 + p93) / 2 + v255, p93 + v255, p94)
        Part.LocalTransparencyModifier = 1
        Part.Parent = Folder
        table.insert(v252.lines, {
            shown = false,
            part = Part,
            relative = v252.part.CFrame:ToObjectSpace(Part.CFrame),
            threshold = n11,
            spot = if p97 == nil then nil else v252.part.CFrame:PointToObjectSpace(p97)
        })

        local v256 = n11

        n11 = v256 + CRACKS.LINE_STEP
    end

    local v257

    v257 = function(p98, p99, p100, p101, p102) -- line: 1150
        -- upvalues: v257 (ref), CRACKS (copy), v247 (copy), v249 (copy), lowVfx (copy), v251 (copy), Workspace (copy)
        local Position, Normal = p98.Position, p98.Normal
        local v258 = p99
        local v259 = p101
        local v260 = 0
        local v261 = false

        while true do
            if v261 then
                v260 += 1
            else
                v261 = true
            end

            if v260 < p100 then
                local v262 = v249:NextNumber(-CRACKS.TURN, CRACKS.TURN)
                local v263 = CFrame.fromAxisAngle(Normal, (math.rad(v262))):VectorToWorldSpace(v258)
                local LINE_LENGTH = CRACKS.LINE_LENGTH
                local v265 = Workspace:Raycast(Position + v263 * (LINE_LENGTH.Min + v249:NextNumber() * (LINE_LENGTH.Max - LINE_LENGTH.Min)) + Normal * 2.5, Normal * -5, v247)

                if v265 then
                    if v265.Instance ~= p98.Instance or math.abs(v265.Distance - 2.5) > CRACKS.MAX_SURFACE_JUMP then
                        return nil
                    end

                    v251(Position, v265.Position, v265.Normal, v259, v265.Instance)

                    if p102 > 0 and not lowVfx and v260 < p100 - 1 and v249:NextNumber() < CRACKS.BRANCH_CHANCE then
                        local v267 = if v249:NextNumber() < 0.5 then -1 else 1
                        local v268 = v257
                        local Normal = v265.Normal
                        local BRANCH_ANGLE = CRACKS.BRANCH_ANGLE
                        local v269 = v267 * (BRANCH_ANGLE.Min + v249:NextNumber() * (BRANCH_ANGLE.Max - BRANCH_ANGLE.Min))

                        v268(v265, CFrame.fromAxisAngle(Normal, (math.rad(v269))):VectorToWorldSpace(v263), math.max(1, p100 - v260 - 1), v259 * CRACKS.BRANCH_WIDTH, p102 - 1)
                    end

                    local v272 = v263 - v265.Normal * v263:Dot(v265.Normal)

                    if v272.Magnitude < 0.01 then
                        return nil
                    end

                    v258 = v272.Unit
                    Position = v265.Position
                    Normal = v265.Normal
                    v259 *= CRACKS.WIDTH_FALLOFF
                    continue
                end

                break
            end

            return
        end

        return nil
    end

    local function v273(p103) -- line: 1198
        return p103.cracks
    end

    local t25 = {}
    local n12 = 0

    for v274, v275 in pieces do
        local _ = v274 - 1

        if v275.cracks == true then
            n12 += 1
            t25[n12] = v275
        end
    end

    local v276 = RaycastParams.new()

    v276.FilterType = Enum.RaycastFilterType.Include

    local v277 = v249:NextNumber(0, 360)
    local t26 = {}
    local n13 = 0
    local v278 = false

    while true do
        if v278 then
            n13 += 1
        else
            v278 = true
        end

        if n13 < v236 then
            local v280 = math.rad(v277 + n13 * CRACKS.SPOT_ANGLE_STEP)
            local v283 = Vector3.new(math.cos(v280), 0, (math.sin(v280)))
            local n14 = 1e999
            local v284

            for _, v285 in t25 do
                local v286 = t26[v285]

                if v286 == nil then
                    v286 = 0
                end

                local v287 = if v285.outward == Vector3.new(0, 0, 0) then v286 / CRACKS.HEART_SPOT_SHARE - 0.5 else v286 - v285.outward:Dot(v283) * 0.4

                if v287 < n14 then
                    v284 = v285
                    n14 = v287
                end
            end

            if not v284 then
                break
            end

            local v288 = t26[v284]

            if v288 == nil then
                v288 = 0
            end

            t26[v284] = v288 + 1
            v276.FilterDescendantsInstances = { v284.part }

            local v289 = v284.outward == Vector3.new(0, 0, 0)

            if not v289 then
                v283 = v284.outward
            end

            local Size = v284.part.Size
            local n15 = 1e999
            local n16 = 0
            local v291 = false
            local v290

            while true do
                if v291 then
                    n16 += 1
                else
                    v291 = true
                end

                if not (n16 < CRACKS.SPOT_TRIES and CRACKS.SPOT_MAX_BURY < n15) then
                    break
                end

                local v293 = CFrame.Angles(0, math.rad(v249:NextNumber(-1, 1) * CRACKS.SPOT_SIDE_SPREAD), 0)
                local v294

                if v289 then
                    local SPOT_HEIGHT = CRACKS.SPOT_HEIGHT

                    v294 = floor + Vector3.new(0, SPOT_HEIGHT.Min + v249:NextNumber() * (SPOT_HEIGHT.Max - SPOT_HEIGHT.Min), 0)
                else
                    v294 = v284.part.CFrame:PointToWorldSpace((Vector3.new(v249:NextNumber(-0.3, 0.3) * Size.X, v249:NextNumber(-0.3, 0.3) * Size.Y, v249:NextNumber(-0.3, 0.3) * Size.Z)))
                end

                local v299 = v294 + v293:VectorToWorldSpace(v283) * 30
                local SPOT_ELEVATION = CRACKS.SPOT_ELEVATION
                local v301 = v299 + Vector3.new(0, SPOT_ELEVATION.Min + v249:NextNumber() * (SPOT_ELEVATION.Max - SPOT_ELEVATION.Min), 0)
                local v302 = (v294 - v301).Unit * 60
                local v303 = Workspace:Raycast(v301, v302, v276)
                local v304 = n15
                local v305 = v290

                if v303 then
                    local v306 = Workspace:Raycast(v301, v302, v247)
                    local v307 = if v306 then v303.Distance - v306.Distance else 0

                    if v307 < n15 then
                        v305 = v303
                        v304 = v307
                    end
                end

                v290 = v305
                n15 = v304
            end

            if v290 then
                n9 = 0
                v247.FilterDescendantsInstances = { v290.Instance }
                n11 = CRACKS.FIRST + n13 * (CRACKS.LAST - CRACKS.FIRST) / math.max(1, v236 - 1)

                local Normal = v290.Normal
                local v310 = Normal:Cross((Vector3.new(0, 1, 0)))

                if v310.Magnitude < 0.1 then
                    v310 = Normal:Cross((Vector3.new(1, 0, 0)))
                end

                local Unit = v310.Unit
                local v312 = v250(Unit, Normal, (v249:NextNumber(0, 360)))
                local v314 = Workspace:Raycast(v290.Position + v312 * 0.3 + Normal * 2.5, Normal * -5, v247)

                if v314 then
                    local Position = v290.Position
                    local Position2, Normal = v314.Position, v314.Normal
                    local WIDTH = CRACKS.WIDTH

                    v251(Position, Position2, Normal, WIDTH.Min + v249:NextNumber() * (WIDTH.Max - WIDTH.Min), v314.Instance, v290.Position)
                end

                local RAYS = CRACKS.RAYS
                local v316 = math.round(RAYS.Min + v249:NextNumber() * (RAYS.Max - RAYS.Min))
                local v317 = v249:NextNumber(0, 360)
                local n17 = 0
                local v318 = false

                while true do
                    if v318 then
                        n17 += 1
                    else
                        v318 = true
                    end

                    if n17 < v316 then
                        local v320 = v250(Unit, Normal, v317 + n17 * 360 / v316 + v249:NextNumber(-20, 20))
                        local v321 = v257
                        local RAY_LINES = CRACKS.RAY_LINES
                        local v323 = math.round(RAY_LINES.Min + v249:NextNumber() * (RAY_LINES.Max - RAY_LINES.Min))
                        local WIDTH = CRACKS.WIDTH

                        v321(v290, v320, v323, WIDTH.Min + v249:NextNumber() * (WIDTH.Max - WIDTH.Min), 1)
                        continue
                    end

                    break
                end

                v247.FilterDescendantsInstances = v244
            end

            continue
        end

        break
    end

    Folder.Parent = model
end

function self.revealCracks(p104, p105) -- line: 1341
    -- upvalues: ReplicatedStorage (copy), playWorldBurst (copy)
    local visual = p104.visual
    local v324, v325

    if not visual or visual.cracksPending then
        v325 = true
    elseif p104.freezeStart ~= nil or p105 == visual.shownDamage then
        v325 = true
    else
        v324 = visual.shownDamage < 0
        v325 = false
    end

    if v325 then
        return nil
    end

    visual.shownDamage = p105

    local CRACKS = p104.context.tuning.CRACKS

    for _, v326 in visual.pieces do
        for _, v327 in v326.lines do
            local v328 = v327.threshold <= p105

            if v328 ~= v327.shown then
                v327.shown = v328
                v327.part.LocalTransparencyModifier = v328 and 0 or 1

                if v328 and v327.spot ~= nil then
                    local v329 = v326.part.CFrame:PointToWorldSpace(v327.spot)

                    visual.lastSpot = {
                        piece = v326,
                        line = v327
                    }

                    if not v324 and not p104.context.lowVfx and not (os.clock() - p104.lastCrackBurst < CRACKS.BURST_INTERVAL) then
                        p104.lastCrackBurst = os.clock()
                        playWorldBurst(p104.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, v329, {
                            scale = CRACKS.BURST_SCALE,
                            particleMultiplier = CRACKS.BURST_PARTICLES
                        })
                    end
                end
            end
        end
    end
end

function self.clearVisual(p106) -- line: 1380
    if not p106.visual then
        return nil
    end

    p106.visual.model:Destroy()
    p106.visual = nil
    p106.stageEase = nil
end

function self.onOwnHit(p107, p108) -- line: 1388
    -- upvalues: ReplicatedStorage (copy), WinterCrownState (copy), GameSound (copy), playWorldBurst (copy)
    local visual = p107.visual

    if not visual or p107.freezeStart ~= nil or p107.lastState ~= WinterCrownState.CAGED then
        return nil
    end

    local CAGE = p107.context.tuning.CAGE

    p107.lastOwnHit = os.clock()

    local v330 = p107:getSurfaceToward(visual.floor, p108)

    playWorldBurst(p107.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, v330.position, {
        scale = CAGE.HIT_BURST_SCALE,
        particleMultiplier = CAGE.HIT_BURST_PARTICLES
    })
    p107:flyChips(v330, CAGE.HIT_CHIPS, CAGE.HIT_CHIP_SIZE, CAGE.HIT_CHIP_SPEED_SCALE)
    p107:playHitTick(GameSound.ICICLE_IMPACT_1, v330.position)
end

function self.updateOnlookerHit(p109, p110) -- line: 1403
    -- upvalues: Players (copy), Workspace (copy), GameSound (copy)
    local lastHealth = p109.lastHealth

    p109.lastHealth = p110

    if p110 == nil or lastHealth == nil or lastHealth <= p110 then
        return nil
    end

    local visual = p109.visual

    if not visual or p109.freezeStart ~= nil then
        return nil
    end

    local CAGE = p109.context.tuning.CAGE
    local elapsed = os.clock()

    if math.max(CAGE.HIT_OWN_HOLD, Players.LocalPlayer:GetNetworkPing() * 2 + 0.1) > elapsed - p109.lastOwnHit or elapsed - p109.lastOnlookerHit < CAGE.HIT_ONLOOKER_INTERVAL then
        return nil
    end

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera or (CurrentCamera.CFrame.Position - visual.floor).Magnitude > CAGE.HIT_ROLLOFF then
        return nil
    end

    p109.lastOnlookerHit = elapsed

    local SPOT_HEIGHT = p109.context.tuning.CRACKS.SPOT_HEIGHT
    local v332 = SPOT_HEIGHT.Min + math.random() * (SPOT_HEIGHT.Max - SPOT_HEIGHT.Min)
    local v333 = p109:getSurfaceToward(visual.floor, visual.floor + Vector3.new(0, v332, 0))

    p109:flyChips(v333, CAGE.HIT_ONLOOKER_CHIPS, CAGE.HIT_CHIP_SIZE, CAGE.HIT_CHIP_SPEED_SCALE)
    p109:playHitTick(GameSound.HIT_FROZEN_BLOCK, v333.position)
end

function self.playHitTick(p111, p112, p113) -- line: 1444
    -- upvalues: WinterCrownWorldSoundPriority (copy)
    local CAGE = p111.context.tuning.CAGE
    local elapsed = os.clock()

    if elapsed - p111.lastHitTick < CAGE.HIT_TICK_INTERVAL then
        return nil
    end

    if p111.context.sounds:play(p112, WinterCrownWorldSoundPriority.LOW, {
        position = p113,
        rollOffMaxDistance = CAGE.HIT_ROLLOFF,
        volumeMultiplier = p111.context.tuning.VOLUME.CAGE_HIT
    }) then
        p111.lastHitTick = elapsed
    end
end

function self.showBar(p114, p115, p116) -- line: 1459
    -- upvalues: src (copy), Players (copy), WinterCrownUiText (copy), makeInert (copy)
    local CAGE = p114.context.tuning.CAGE
    local v335 = math.ceil(p116 * 100)
    local v336 = v335 / 100
    local v337 = string.format(WinterCrownUiText.CAGE_PERCENT_FORMAT, v335)
    local bar = p114.bar

    if bar ~= nil then
        bar = bar.close
    end

    local v338 = p114:isNearCage(p115, bar == true)

    if p114.bar and p114.bar.close ~= v338 then
        p114:hideBar()
    end

    local v339 = p115 + Vector3.new(0, CAGE.BAR_HEIGHT, 0)

    if p114.bar then
        if p114.bar.pin.Position ~= v339 then
            p114.bar.pin.CFrame = CFrame.new(v339)
        end

        if p114.bar.progress == v336 and p114.bar.text == v337 then
            return nil
        end

        p114.bar.progress = v336
        p114.bar.text = v337
        src.update(p114.bar.tree, p114:renderBar(p114.bar.pin, v336, v337, v338))

        return nil
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local Part = Instance.new("Part")

    Part.Name = "WinterCrownCageBarPin"
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    makeInert(Part)
    Part.CFrame = CFrame.new(v339)
    Part.Parent = p114.context.folder
    p114.bar = {
        tree = src.mount(p114:renderBar(Part, v336, v337, v338), PlayerGui, "WinterCrownCageBar"),
        pin = Part,
        progress = v336,
        text = v337,
        close = v338
    }
end

function self.isNearCage(p117, p118, p119) -- line: 1510
    -- upvalues: Players (copy), Workspace (copy)
    local CAGE = p117.context.tuning.CAGE
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if Character == nil then
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame.Position
        end

        Character = CurrentCamera
    end

    if Character == nil then
        return false
    end

    local v340 = CAGE.SCREEN_BAR_RANGE + (if p119 then CAGE.SCREEN_BAR_HYSTERESIS else 0)
    local v341 = Character.X - p118.X
    local v342 = Character.Z - p118.Z

    return v341 * v341 + v342 * v342 <= v340 * v340
end

function self.renderBar(p120, p121, p122, p123, p124) -- line: 1536
    -- upvalues: DeviceUtil (copy), src (copy), WinterCrownScreenCageBar (copy), WinterCrownWorldCageBar (copy)
    local CAGE = p120.context.tuning.CAGE

    if not p124 then
        return src.createElement(WinterCrownWorldCageBar, {
            Adornee = p121,
            Progress = p122,
            Text = p123,
            Size = UDim2.fromScale(CAGE.BAR_STUD_SIZE.X, CAGE.BAR_STUD_SIZE.Y),
            MaxDistance = CAGE.BAR_MAX_DISTANCE,
            BarColor = CAGE.BAR_COLOR,
            BarEdgeColor = CAGE.BAR_EDGE_COLOR
        })
    end

    return src.createElement(WinterCrownScreenCageBar, {
        Progress = p122,
        Text = p123,
        PixelSize = if DeviceUtil.isSmallScreen() == true then CAGE.SCREEN_BAR_SIZE_SMALL else CAGE.SCREEN_BAR_SIZE,
        Position = CAGE.SCREEN_BAR_POSITION,
        BarColor = CAGE.BAR_COLOR,
        BarEdgeColor = CAGE.BAR_EDGE_COLOR
    })
end

function self.hideBar(p125) -- line: 1558
    -- upvalues: src (copy)
    if not p125.bar then
        return nil
    end

    src.unmount(p125.bar.tree)
    p125.bar.pin:Destroy()
    p125.bar = nil
end

return {
    WinterCrownWorldCage = self
}
