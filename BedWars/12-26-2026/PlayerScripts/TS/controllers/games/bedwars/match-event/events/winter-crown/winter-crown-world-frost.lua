-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local WinterCrownBlizzard, WinterCrownBrittle, WinterCrownNames, WinterCrownUiText = v1.WinterCrownBlizzard, v1.WinterCrownBrittle, v1.WinterCrownNames, v1.WinterCrownUiText
local WinterCrownCharacterAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types").WinterCrownCharacterAttribute
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local v2 = RuntimeLib.import(script, script.Parent, "winter-crown-world-fx")
local WinterCrownWorldRig, WinterCrownWorldSoundPriority, easeOutQuad, getBaseParts = v2.WinterCrownWorldRig, v2.WinterCrownWorldSoundPriority, v2.easeOutQuad, v2.getBaseParts
local makeInert, playWorldBurst = v2.makeInert, v2.playWorldBurst
local t1 = {
    GameSound.SHATTER_STRIKE_BREAK_1,
    GameSound.SHATTER_STRIKE_BREAK_2,
    GameSound.SHATTER_STRIKE_BREAK_3
}
local v3 = StatusEffectUtil:getAttributeName(StatusEffectType.WINTER_CROWN_BRITTLE)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "WinterCrownWorldFrost"
    end
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 42
    -- upvalues: WatchCharacter (copy), Maid (copy), ClientSyncEvents (copy), WinterCrownCharacterAttribute (copy), StatusEffectType (copy)
    p1.context = p2
    p1.maid = Maid.new()
    p1.shells = {}
    p1.recentShellPositions = {}
    p1.pips = {}
    p1.wards = {}
    p1.characterMaids = {}
    p1.random = Random.new()
    p1.maid:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 51
        -- upvalues: p1 (copy)
        return p1:onStatusChanged(p3.entityInstance, p3.statusEffect)
    end))
    p1.maid:GiveTask(ClientSyncEvents.StatusEffectChanged:connect(function(p4) -- line: 54
        -- upvalues: p1 (copy)
        return p1:onStatusChanged(p4.entityInstance, p4.statusEffect)
    end))
    p1.maid:GiveTask(ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 57
        -- upvalues: p1 (copy), StatusEffectType (copy)
        if p5.statusEffect == StatusEffectType.WINTER_CROWN_BRITTLE then
            p1:removeShell(p5.entityInstance)
        elseif p5.statusEffect == StatusEffectType.WINTER_CROWN_FREEZING then
            p1:removePips(p5.entityInstance)
        end
    end))
    p1.maid:GiveTask(WatchCharacter(function(_, p7, p8) -- line: 64
        -- upvalues: p1 (copy), Maid (copy), WinterCrownCharacterAttribute (copy), StatusEffectType (copy)
        p1:onStatusChanged(p7, StatusEffectType.WINTER_CROWN_BRITTLE)
        p1:onStatusChanged(p7, StatusEffectType.WINTER_CROWN_FREEZING)

        local v6 = Maid.new()
        local v7 = p1.characterMaids[p7]

        if v7 ~= nil then
            v7:DoCleaning()
        end

        p1.characterMaids[p7] = v6
        v6:GiveTask(p7:GetAttributeChangedSignal(WinterCrownCharacterAttribute.WINTER_CROWN_WARD_UNTIL):Connect(function() -- line: 77
            -- upvalues: p7 (copy), p1 (copy)
            return p1:refreshWard(p7)
        end))
        v6:GiveTask(function() -- line: 80
            -- upvalues: p7 (copy), p1 (copy)
            return p1:forgetCharacter(p7)
        end)
        p8:GiveTask(function() -- line: 83
            -- upvalues: p7 (copy), v6 (copy), p1 (copy)
            v6:DoCleaning()
            p1.characterMaids[p7] = nil
        end)
        p1:refreshWard(p7)
    end))
end

function self.update(p9, p10, _) -- line: 92
    p9:updateShells(p10)
    p9:updatePips()
    p9:updateWards(p10)
    p9:pruneShellPositions()
end

function self.pruneShellPositions(p12) -- line: 98
    local n1 = 0

    for _ in p12.recentShellPositions do
        n1 += 1
    end

    if n1 == 0 then
        return nil
    end

    local elapsed = os.clock()
    local POSITION_MEMORY = p12.context.tuning.SHATTER.POSITION_MEMORY

    for v8, v9 in p12.recentShellPositions do
        if POSITION_MEMORY <= elapsed - v9.at then
            p12.recentShellPositions[v8] = nil
        end
    end
end

function self.onFreezingStack(p13, p14, p15, p16) -- line: 116
    -- upvalues: GameSound (copy), WinterCrownWorldSoundPriority (copy)
    local FREEZE = p13.context.tuning.FREEZE
    local v10 = if p14 == nil then p14 else p14.Character

    if v10 == nil then
        v10 = p16
    end

    if v10 ~= nil then
        v10 = v10.PrimaryPart

        if v10 ~= nil then
            v10 = v10.Position
        end
    end

    if v10 == nil then
        return nil
    end

    local HIT_FROZEN_BLOCK = GameSound.HIT_FROZEN_BLOCK
    local LOW = WinterCrownWorldSoundPriority.LOW
    local t5 = {
        position = v10,
        rollOffMaxDistance = FREEZE.TICK_ROLLOFF
    }
    local _math = math
    local v11 = (if p15 == nil then 1 else p15) - 1

    t5.playbackSpeedMultiplier = 1 + _math.max(0, v11) * FREEZE.TICK_PITCH_STEP
    p13:playVictimSound(p14, HIT_FROZEN_BLOCK, LOW, t5)
end

function self.onBrittle(p17, p18, p19) -- line: 154
    -- upvalues: ReplicatedStorage (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playWorldBurst (copy)
    local BRITTLE = p17.context.tuning.BRITTLE
    local v12 = if p18 == nil then p18 else p18.Character

    if v12 == nil then
        v12 = p19
    end

    if v12 ~= nil then
        v12 = v12.PrimaryPart

        if v12 ~= nil then
            v12 = v12.Position
        end
    end

    if v12 == nil then
        return nil
    end

    p17:playVictimSound(p18, GameSound.SEAHORSE_FREEZE, WinterCrownWorldSoundPriority.HIGH, {
        position = v12,
        rollOffMaxDistance = BRITTLE.FREEZE_ROLLOFF,
        volumeMultiplier = p17.context.tuning.VOLUME.BRITTLE
    })
    playWorldBurst(p17.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, v12, {
        particleMultiplier = p17.context.tuning.BURST.BRITTLE_PARTICLES
    })
end

function self.onShatter(p20, p21, p22, p23, p24) -- line: 184
    -- upvalues: ReplicatedStorage (copy), WinterCrownWorldSoundPriority (copy), playWorldBurst (copy), t1 (copy)
    local SHATTER = p20.context.tuning.SHATTER
    local _math = math
    local v13 = if p23 == nil then 1 else p23
    local v14 = _math.max(1, v13)
    local v15 = if p21 == nil then p21 else p21.Character

    if v15 == nil then
        v15 = p24
    end

    local v16

    if p22 ~= nil then
        v16 = p22
    else
        local PrimaryPart

        if v15 ~= nil then
            PrimaryPart = v15.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end
        else
            PrimaryPart = v15
        end

        v16 = PrimaryPart
    end

    local v17

    if v15 then
        local v18 = p20.shells[v15]
        local lastCFrame = v16

        if v18 then
            if v16 == nil then
                lastCFrame = v18.lastCFrame

                if lastCFrame ~= nil then
                    lastCFrame = lastCFrame.Position
                end
            end

            p20:burstShell(v15, v18)
        end

        local v19 = p20.recentShellPositions[v15]

        v17 = if lastCFrame == nil and v19 and os.clock() - v19.at < SHATTER.POSITION_MEMORY then v19.position else lastCFrame
    else
        v17 = v16
    end

    if v17 == nil then
        return nil
    end

    p20:playVictimSound(p21, t1[math.min(v14, #t1) - 1 + 1], WinterCrownWorldSoundPriority.CRITICAL, {
        position = v17,
        rollOffMaxDistance = SHATTER.ROLLOFF,
        volumeMultiplier = SHATTER.VOLUME,
        playbackSpeedMultiplier = math.min(SHATTER.MAX_PITCH, 1 + (v14 - 1) * SHATTER.PITCH_STEP)
    })
    playWorldBurst(p20.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, v17, {
        scale = p20.context.tuning.BURST.SHATTER_SCALE
    })
    p20:popShatterText(v17, v14)
end

function self.playVictimSound(p25, p26, p27, p28, p29) -- line: 244
    -- upvalues: Players (copy)
    if p26 ~= Players.LocalPlayer then
        p25.context.sounds:play(p27, p28, p29)

        return
    end

    local sounds = p25.context.sounds
    local t7 = {}

    for v23, v24 in p29 do
        t7[v23] = v24
    end

    t7.position = nil
    sounds:playOwn(p27, t7)
end

function self.destroy(p30) -- line: 258
    p30.maid:DoCleaning()

    for _, v25 in p30.characterMaids do
        v25:DoCleaning()
    end

    table.clear(p30.characterMaids)

    for _, v26 in p30.shells do
        v26.model:Destroy()
    end

    table.clear(p30.shells)
    table.clear(p30.recentShellPositions)

    for _, v27 in p30.pips do
        v27.gui:Destroy()
    end

    table.clear(p30.pips)

    for _, v28 in p30.wards do
        v28.part:Destroy()
    end

    table.clear(p30.wards)
end

function self.onStatusChanged(p31, p32, p33) -- line: 278
    -- upvalues: StatusEffectType (copy), StatusEffectUtil (copy)
    if not p32:IsA("Model") then
        return nil
    end

    if p33 == StatusEffectType.WINTER_CROWN_BRITTLE then
        if StatusEffectUtil:isActive(p32, StatusEffectType.WINTER_CROWN_BRITTLE) then
            p31:addShell(p32)
        end
    elseif p33 == StatusEffectType.WINTER_CROWN_FREEZING then
        local v29 = StatusEffectUtil:getStacks(p32, StatusEffectType.WINTER_CROWN_FREEZING)

        if v29 > 0 then
            p31:setPips(p32, v29)
        else
            p31:removePips(p32)
        end
    end
end

function self.forgetCharacter(p34, p35) -- line: 295
    local v30 = p34.shells[p35]

    if v30 then
        v30.model:Destroy()
        p34.shells[p35] = nil
    end

    p34:removePips(p35)

    local v31 = p34.wards[p35]

    if v31 then
        v31.part:Destroy()
        p34.wards[p35] = nil
    end
end

function self.addShell(p36, p37) -- line: 316
    -- upvalues: scaleModel (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), WinterCrownBrittle (copy), WinterCrownWorldRig (copy), getBaseParts (copy), makeInert (copy)
    local v32 = p36.shells[p37]

    if v32 then
        v32.removeAt = nil

        return nil
    end

    local BRITTLE = p36.context.tuning.BRITTLE
    local clone = ReplicatedStorage.Assets.Effects.FracturedIceBlock:Clone()

    clone.Name = "WinterCrownBrittleShell"
    makeInert(clone)

    local v33 = p37 == Players.LocalPlayer.Character
    local v34 = if v33 then BRITTLE.LOCAL_SHELL_TRANSPARENCY else BRITTLE.SHELL_TRANSPARENCY
    local v35 = getBaseParts(clone)

    for _, v36 in v35 do
        v36.Material = Enum.Material.Glass
        v36.Color = p36.context.tuning.ICE_COLOR
        v36.Transparency = v34
    end

    local _, BoundingBox = clone:GetBoundingBox()

    if BoundingBox.Y > 0 and math.abs(BoundingBox.Y - BRITTLE.SHELL_HEIGHT) / BRITTLE.SHELL_HEIGHT > 0.15 then
        scaleModel(clone, BRITTLE.SHELL_HEIGHT / BoundingBox.Y)
    end

    local BoundingBox2 = clone:GetBoundingBox()

    clone.Parent = p36.context.folder

    local ServerTimeNow = Workspace:GetServerTimeNow()

    p36.shells[p37] = {
        model = clone,
        rig = WinterCrownWorldRig.new(clone, BoundingBox2),
        parts = v35,
        baseTransparency = v34,
        flickerTransparency = if v33 then BRITTLE.LOCAL_FLICKER_TRANSPARENCY else BRITTLE.FLICKER_TRANSPARENCY,
        transparency = v34,
        shownAt = ServerTimeNow,
        expireTime = ServerTimeNow + WinterCrownBrittle.DURATION
    }
end

function self.removeShell(p38, p39) -- line: 358
    if not p39:IsA("Model") then
        return nil
    end

    local v38 = p38.shells[p39]

    if v38 and v38.removeAt == nil then
        v38.removeAt = os.clock() + p38.context.tuning.BRITTLE.SHATTER_GRACE
    end
end

function self.updateShells(p40, p41) -- line: 369
    -- upvalues: Workspace (copy), WinterCrownBrittle (copy), v3 (copy)
    local BRITTLE = p40.context.tuning.BRITTLE
    local elapsed = os.clock()

    for v39, v40 in p40.shells do
        local PrimaryPart = v39.PrimaryPart

        if PrimaryPart and PrimaryPart:IsDescendantOf(Workspace) then
            if v40.removeAt ~= nil then
                if v40.removeAt <= elapsed then
                    p40:fadeShell(v39, v40)
                else
                    local v44 = PrimaryPart.CFrame + Vector3.new(0, BRITTLE.SHELL_Y_OFFSET, 0)

                    v40.rig:moveTo(v44)
                    v40.lastCFrame = v44

                    local Attribute = v39:GetAttribute(v3)

                    if type(Attribute) ~= "number" or not (Attribute > 0) then
                        Attribute = v40.shownAt + WinterCrownBrittle.DURATION
                    end

                    v40.expireTime = Attribute

                    local flickerTransparency = if not (Attribute - WinterCrownBrittle.FLICKER_TIME <= p41) then v40.baseTransparency elseif math.floor(p41 / BRITTLE.FLICKER_PERIOD) % 2 == 0 then v40.flickerTransparency else v40.baseTransparency

                    if flickerTransparency ~= v40.transparency then
                        v40.transparency = flickerTransparency

                        for _, v46 in v40.parts do
                            v46.Transparency = flickerTransparency
                        end
                    end
                end
            else
                local v41 = PrimaryPart.CFrame + Vector3.new(0, BRITTLE.SHELL_Y_OFFSET, 0)

                v40.rig:moveTo(v41)
                v40.lastCFrame = v41

                local Attribute = v39:GetAttribute(v3)

                if type(Attribute) ~= "number" or not (Attribute > 0) then
                    Attribute = v40.shownAt + WinterCrownBrittle.DURATION
                end

                v40.expireTime = Attribute

                local flickerTransparency = if not (Attribute - WinterCrownBrittle.FLICKER_TIME <= p41) then v40.baseTransparency elseif math.floor(p41 / BRITTLE.FLICKER_PERIOD) % 2 == 0 then v40.flickerTransparency else v40.baseTransparency

                if flickerTransparency ~= v40.transparency then
                    v40.transparency = flickerTransparency

                    for _, v43 in v40.parts do
                        v43.Transparency = flickerTransparency
                    end
                end
            end
        else
            p40:dropShell(v39, v40)
        end
    end
end

function self.dropShell(p42, p43, p44) -- line: 400
    p42:rememberShell(p43, p44)
    p44.model:Destroy()
    p42.shells[p43] = nil
end

function self.fadeShell(p45, p46, p47) -- line: 407
    p45:rememberShell(p46, p47)
    p45.shells[p46] = nil

    local transparency = p47.transparency

    p45.context.transients:add({
        duration = p45.context.tuning.BRITTLE.FADE_TIME,
        update = function(p48) -- update | line: 415
            -- upvalues: p47 (copy), transparency (copy)
            for _, v47 in p47.parts do
                v47.Transparency = transparency + (1 - transparency) * p48
            end
        end,
        finish = function() -- finish | line: 420
            -- upvalues: p47 (copy)
            return p47.model:Destroy()
        end
    })
end

function self.burstShell(p49, p50, p51) -- line: 425
    p49:rememberShell(p50, p51)
    p49.shells[p50] = nil

    local SHATTER = p49.context.tuning.SHATTER
    local v48 = p49.context.tuning.BRITTLE.FADE_TIME * 2
    local lastCFrame = p51.lastCFrame

    if lastCFrame ~= nil then
        lastCFrame = lastCFrame.Position
    end

    if lastCFrame == nil then
        lastCFrame = p51.model:GetPivot().Position
    end

    local parts = p51.parts

    local function v49(p52) -- line: 442
        -- upvalues: p49 (copy), SHATTER (copy), lastCFrame (ref)
        local v50 = p52.Position - lastCFrame
        local v51 = if v50.Magnitude > 0.01 then v50.Unit else Vector3.new(0, 1, 0)
        local t10 = {
            part = p52,
            rotation = p52.CFrame.Rotation,
            position = p52.Position,
            velocity = v51 * (SHATTER.SHARD_SPEED * (0.6 + math.random() * 0.6)) + Vector3.new(0, SHATTER.SHARD_LIFT * (0.6 + math.random() * 0.6), 0)
        }

        t10.spinAxis = p49.random:NextUnitVector()
        t10.spin = SHATTER.SHARD_SPIN * (0.5 + math.random())

        return t10
    end

    local v55 = table.create(#parts)

    for v56, v57 in parts do
        v55[v56] = v49(v57, v56 - 1, parts)
    end

    p49.context.transients:add({
        duration = v48,
        update = function(p53) -- update | line: 468
            -- upvalues: p51 (copy), SHATTER (copy), v48 (copy), v55 (copy)
            local v58 = p53 * v48
            local v60 = Vector3.new(0, -0.5 * SHATTER.SHARD_GRAVITY * v58 * v58, 0)
            local v61 = p51.transparency + (1 - p51.transparency) * p53

            for _, v62 in v55 do
                local v63 = CFrame.fromAxisAngle(v62.spinAxis, v62.spin * v58)
                local rotation = v62.rotation
                local v64 = v62.position + v62.velocity * v58 + v60

                v62.part.CFrame = v63 * rotation + v64
                v62.part.Transparency = v61
            end
        end,
        finish = function() -- finish | line: 482
            -- upvalues: p51 (copy)
            return p51.model:Destroy()
        end
    })
end

function self.rememberShell(p54, p55, p56) -- line: 487
    local lastCFrame = p56.lastCFrame

    if lastCFrame ~= nil then
        lastCFrame = lastCFrame.Position
    end

    if lastCFrame ~= nil then
        p54.recentShellPositions[p55] = {
            position = lastCFrame,
            at = os.clock()
        }
    end
end

function self.getLocalBrittleFrost(p57, p58) -- line: 503
    -- upvalues: Players (copy), WinterCrownBrittle (copy)
    local Character = Players.LocalPlayer.Character
    local v65 = if Character then p57.shells[Character] else nil

    if v65 == nil or v65.removeAt ~= nil then
        return 0
    end

    return (math.clamp((v65.expireTime - p58) / WinterCrownBrittle.FLICKER_TIME, 0, 1))
end

function self.setPips(p59, p60, p61) -- line: 511
    -- upvalues: Players (copy), BedwarsImageId (copy), WinterCrownBlizzard (copy)
    local FREEZE = p59.context.tuning.FREEZE
    local v67 = p59.pips[p60]

    if not v67 then
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local Head = p60:FindFirstChild("Head")

        if not (PlayerGui and Head and Head:IsA("BasePart")) then
            return nil
        end

        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "WinterCrownFreezingPips"
        BillboardGui.Adornee = Head
        BillboardGui.Size = UDim2.fromOffset(FREEZE.PIP_SIZE * WinterCrownBlizzard.STACKS_TO_BRITTLE + 8, FREEZE.PIP_SIZE)
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, FREEZE.PIP_OFFSET, 0)
        BillboardGui.LightInfluence = 0
        BillboardGui.MaxDistance = FREEZE.PIP_MAX_DISTANCE
        BillboardGui.ResetOnSpawn = false
        BillboardGui.ClipsDescendants = false

        local UIListLayout = Instance.new("UIListLayout")

        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        UIListLayout.Padding = UDim.new(0, 4)
        UIListLayout.Parent = BillboardGui

        local t12 = {}
        local n2 = 0
        local v68 = false

        while true do
            if v68 then
                n2 += 1
            else
                v68 = true
            end

            if n2 < WinterCrownBlizzard.STACKS_TO_BRITTLE then
                local Frame = Instance.new("Frame")

                Frame.BackgroundTransparency = 1
                Frame.Size = UDim2.fromOffset(FREEZE.PIP_SIZE, FREEZE.PIP_SIZE)
                Frame.LayoutOrder = n2
                Frame.Parent = BillboardGui

                local ImageLabel = Instance.new("ImageLabel")

                ImageLabel.BackgroundTransparency = 1
                ImageLabel.Image = BedwarsImageId.SNOWFLAKE_ICON
                ImageLabel.ImageColor3 = p59.context.tuning.ICE_GLOW_COLOR
                ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
                ImageLabel.Size = UDim2.fromOffset(FREEZE.PIP_SIZE, FREEZE.PIP_SIZE)
                ImageLabel.Parent = Frame
                table.insert(t12, ImageLabel)
                continue
            end

            break
        end

        BillboardGui.Parent = PlayerGui
        v67 = {
            stacks = 0,
            gui = BillboardGui,
            icons = t12
        }
        p59.pips[p60] = v67
    end

    local PIP_EMPTY_TRANSPARENCY = FREEZE.PIP_EMPTY_TRANSPARENCY

    for v69, v70 in v67.icons do
        if v69 - 1 < p61 then
            v70.ImageTransparency = 0
        else
            v70.ImageTransparency = PIP_EMPTY_TRANSPARENCY
        end

        local _ = v70.ImageTransparency
    end

    local stacks = v67.stacks

    v67.stacks = p61

    if not (stacks < p61) then
        return
    end

    p59:popPip(v67.icons[math.min(p61, #v67.icons) - 1 + 1])
end

function self.popPip(p62, p63) -- line: 593
    -- upvalues: easeOutQuad (copy)
    local FREEZE = p62.context.tuning.FREEZE

    p62.context.transients:add({
        duration = FREEZE.PIP_POP_TIME,
        update = function(p64) -- update | line: 597
            -- upvalues: p63 (copy), FREEZE (copy), easeOutQuad (copy)
            local v72 = FREEZE.PIP_SIZE * (FREEZE.PIP_POP_SCALE + (1 - FREEZE.PIP_POP_SCALE) * easeOutQuad(p64))

            p63.Size = UDim2.fromOffset(v72, v72)
        end,
        finish = function() -- finish | line: 601
            -- upvalues: p63 (copy), FREEZE (copy)
            p63.Size = UDim2.fromOffset(FREEZE.PIP_SIZE, FREEZE.PIP_SIZE)
        end
    })
end

function self.removePips(p65, p66) -- line: 606
    if not p66:IsA("Model") then
        return nil
    end

    local v73 = p65.pips[p66]

    if not v73 then
        return nil
    end

    v73.gui:Destroy()
    p65.pips[p66] = nil
end

function self.updatePips(p67) -- line: 621
    -- upvalues: Workspace (copy)
    for v74, v75 in p67.pips do
        if v74:IsDescendantOf(Workspace) then
            local Transparency = v74:GetAttribute("Transparency")
            local v76 = type(Transparency) == "number" and Transparency > 0

            if v75.gui.Enabled == v76 then
                v75.gui.Enabled = not v76
            end
        else
            p67:removePips(v74)
        end
    end
end

function self.refreshWard(p68, p69) -- line: 634
    -- upvalues: Workspace (copy), WinterCrownCharacterAttribute (copy), makeInert (copy)
    local Attribute = p69:GetAttribute(WinterCrownCharacterAttribute.WINTER_CROWN_WARD_UNTIL)

    if type(Attribute) ~= "number" then
        Attribute = 0
    end

    local v77 = p68.wards[p69]

    if Attribute <= Workspace:GetServerTimeNow() then
        if v77 then
            p68:popWard(p69, v77)
        end

        return nil
    end

    if v77 then
        v77.expiresAt = Attribute

        return nil
    end

    local WARD = p68.context.tuning.WARD
    local Part = Instance.new("Part")

    Part.Name = "WinterCrownWard"
    Part.Shape = Enum.PartType.Ball
    Part.Material = Enum.Material.ForceField
    Part.Color = p68.context.tuning.ICE_GLOW_COLOR
    Part.Transparency = WARD.TRANSPARENCY
    Part.Size = Vector3.new(1, 1, 1) * WARD.BUBBLE_SIZE
    makeInert(Part)
    Part.Parent = p68.context.folder
    p68.wards[p69] = {
        part = Part,
        expiresAt = Attribute
    }
end

function self.updateWards(p70, p71) -- line: 670
    -- upvalues: Workspace (copy)
    for v78, v79 in p70.wards do
        local PrimaryPart = v78.PrimaryPart

        if PrimaryPart and PrimaryPart:IsDescendantOf(Workspace) then
            if v79.expiresAt <= p71 then
                p70:popWard(v78, v79)
            else
                v79.part.CFrame = CFrame.new(PrimaryPart.Position)
            end
        else
            v79.part:Destroy()
            p70.wards[v78] = nil
        end
    end
end

function self.popWard(p72, p73, p74) -- line: 685
    -- upvalues: ReplicatedStorage (copy), GameSound (copy), WinterCrownWorldSoundPriority (copy), playWorldBurst (copy)
    p72.wards[p73] = nil

    local partPosition = p74.part.Position

    p74.part:Destroy()
    p72.context.sounds:play(GameSound.ABSORPTION_BUBBLE_POP, WinterCrownWorldSoundPriority.LOW, {
        position = partPosition,
        rollOffMaxDistance = p72.context.tuning.WARD.POP_ROLLOFF
    })
    playWorldBurst(p72.context, ReplicatedStorage.Assets.Effects.SmallIceBreakEffect, partPosition, {
        particleMultiplier = p72.context.tuning.BURST.WARD_PARTICLES
    })
end

function self.popShatterText(p75, p76, p77) -- line: 699
    -- upvalues: Players (copy), WinterCrownNames (copy), WinterCrownUiText (copy), makeInert (copy)
    local SHATTER = p75.context.tuning.SHATTER
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local v80 = p76 + Vector3.new(0, SHATTER.TEXT_HEIGHT, 0)
    local Part = Instance.new("Part")

    Part.Name = "WinterCrownShatterPin"
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    makeInert(Part)
    Part.CFrame = CFrame.new(v80)
    Part.Parent = p75.context.folder

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "WinterCrownShatterPop"
    BillboardGui.Adornee = Part
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.ResetOnSpawn = false
    BillboardGui.MaxDistance = SHATTER.ROLLOFF
    BillboardGui.Size = UDim2.fromScale(SHATTER.TEXT_STUDS.X, SHATTER.TEXT_STUDS.Y)

    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.TextScaled = true
    TextLabel.FontFace = Font.fromEnum(Enum.Font.GothamBlack)

    local v81

    if p77 > 1 then
        local SHATTER_COMBO_FORMAT = WinterCrownUiText.SHATTER_COMBO_FORMAT
        local SHATTER = WinterCrownNames.SHATTER

        v81 = string.format(SHATTER_COMBO_FORMAT, SHATTER, p77)
    else
        v81 = WinterCrownNames.SHATTER
    end

    TextLabel.Text = v81
    TextLabel.TextColor3 = SHATTER.TEXT_COLOR
    TextLabel.TextStrokeColor3 = Color3.fromRGB(10, 30, 60)
    TextLabel.TextStrokeTransparency = 0
    TextLabel.AutoLocalize = false

    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")

    UITextSizeConstraint.MaxTextSize = SHATTER.TEXT_MAX_SIZE
    UITextSizeConstraint.Parent = TextLabel
    TextLabel.Parent = BillboardGui
    BillboardGui.Parent = PlayerGui
    p75.context.transients:add({
        duration = SHATTER.TEXT_TIME,
        update = function(p78) -- update | line: 750
            -- upvalues: SHATTER (copy), v80 (copy), Part (copy), BillboardGui (copy), TextLabel (copy), UITextSizeConstraint (copy)
            local v82 = if p78 < 0.15 then 0.6 + p78 / 0.15 * 0.6 else 1.2 - math.min(0.2, (p78 - 0.15) * 1.5)

            BillboardGui.Size = UDim2.fromScale(SHATTER.TEXT_STUDS.X * v82, SHATTER.TEXT_STUDS.Y * v82)
            UITextSizeConstraint.MaxTextSize = math.round(SHATTER.TEXT_MAX_SIZE * v82)

            local v86 = Vector3.new(0, SHATTER.TEXT_RISE * p78, 0)

            Part.CFrame = CFrame.new(v80 + v86)

            local v87 = if p78 < 0.6 then 0 else (p78 - 0.6) / 0.4

            TextLabel.TextTransparency = v87
            TextLabel.TextStrokeTransparency = v87
        end,
        finish = function() -- finish | line: 761
            -- upvalues: Part (copy), BillboardGui (copy)
            BillboardGui:Destroy()
            Part:Destroy()
        end
    })
end

return {
    WinterCrownWorldFrost = self
}
