-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local WinterCrownUiText = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WinterCrownUiText
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WinterCrownAttribute, WinterCrownState = v1.WinterCrownAttribute, v1.WinterCrownState
local WinterCrownUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-util").WinterCrownUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WinterCrownWorldCageBar = RuntimeLib.import(script, script.Parent, "winter-crown-world-cage-bar").WinterCrownWorldCageBar
local v2 = RuntimeLib.import(script, script.Parent, "winter-crown-world-fx")
local WinterCrownWorldSoundPriority, createWorldRing, easeOutQuad, makeInert = v2.WinterCrownWorldSoundPriority, v2.createWorldRing, v2.easeOutQuad, v2.makeInert
local placeWorldRing = v2.placeWorldRing
local t1 = {
    GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_1,
    GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_2,
    GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_3,
    GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_4
}
local t2 = {
    GameSound.ICICLE_IMPACT_1,
    GameSound.ICICLE_IMPACT_2
}
local v3 = Color3.new(0, 0, 0)
local v4 = Font.fromName("RobotoMono", Enum.FontWeight.Bold)

local function destroyRingLabel(p1) -- line: 34
    -- upvalues: src (copy)
    if p1.bar then
        src.unmount(p1.bar.tree)
    end

    p1.bar = nil
    p1.gui:Destroy()
    p1.pin:Destroy()
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "WinterCrownWorldClaimRing"
    end
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2, p3) -- line: 54
    p2.context = p3
    p2.ringBornAt = 0
    p2.shownProgress = 0
    p2.lastClock = 0
    p2.lastTeam = ""
    p2.lastQuarter = 0
    p2.nextCrackle = 0
end

function self.update(p4, p5) -- line: 63
    -- upvalues: KnitClient (copy), WinterCrownAttribute (copy), WinterCrownState (copy), WinterCrownWorldSoundPriority (copy), createWorldRing (copy), easeOutQuad (copy), placeWorldRing (copy), t1 (copy), t2 (copy)
    local anchor = p4.context.anchor
    local RING = p4.context.tuning.RING
    local elapsed = os.clock()
    local v7 = elapsed - p4.lastClock

    p4.lastClock = elapsed

    local v8 = anchor:getNumber(WinterCrownAttribute.WINTER_CROWN_RING_RADIUS)
    local v9 = anchor:getVector(WinterCrownAttribute.WINTER_CROWN_RING_CENTER)
    local v10 = anchor:getState()

    if v8 <= 0 or v9 == nil or v10 == WinterCrownState.ENDED then
        if v10 ~= WinterCrownState.HELD or not p4.ring then
            p4:hide()
        else
            p4:playPayoff()
        end

        return nil
    end

    local v11 = anchor:getString(WinterCrownAttribute.WINTER_CROWN_CLAIM_TEAM)
    local v13 = math.clamp(anchor:getNumber(WinterCrownAttribute.WINTER_CROWN_CLAIM_PROGRESS), 0, 1)
    local v14 = anchor:getBoolean(WinterCrownAttribute.WINTER_CROWN_CLAIM_CONTESTED)
    local v15 = anchor:getNumber(WinterCrownAttribute.WINTER_CROWN_CLAIM_COUNT)
    local v16

    if v11 == "" then
        v16 = p4.context.tuning.NEUTRAL_RING_COLOR
    else
        v16 = KnitClient.Controllers.TeamController:getTeam(v11)

        if v16 ~= nil then
            v16 = v16.color
        end

        if v16 == nil then
            v16 = p4.context.tuning.NEUTRAL_RING_COLOR
        end
    end

    local ring = p4.ring

    if not ring then
        ring = createWorldRing(p4.context, "WinterCrownClaimRing", true)
        p4.ring = ring
        p4.ringBornAt = elapsed
    end

    placeWorldRing(ring, v9, v8 * (if RING.GROW_TIME > 0 then easeOutQuad((elapsed - p4.ringBornAt) / RING.GROW_TIME) else 1))

    local v18 = if v14 then p4.context.tuning.CONTESTED_COLOR else v16

    if p4.ringColor ~= v18 then
        p4.ringColor = v18

        if ring.ring then
            ring.ring.ImageColor3 = v18
        end

        for _, v19 in ring.emitters do
            v19.Color = ColorSequence.new(v18)
        end
    end

    if ring.ring then
        local v20 = 0

        if v14 then
            local v22 = math.floor(p5 * RING.CONTESTED_FLICKER_RATE) % 256

            v20 = math.clamp(math.noise(v22 + 0.5, 0.5) / 0.5, 0, 1) * RING.CONTESTED_FLICKER_TRANSPARENCY
        end

        ring.ring.ImageTransparency = v20
    end

    p4.shownProgress = p4.shownProgress + (v13 - p4.shownProgress) * (1 - math.exp(-RING.FILL_EASE_RATE * v7))

    if math.abs(v13 - p4.shownProgress) < 0.001 then
        p4.shownProgress = v13
    end

    if ring.fill then
        local v27 = math.sqrt(p4.shownProgress)

        ring.fill.Size = UDim2.fromScale(v27, v27)
        ring.fill.ImageColor3 = v18

        local fill = ring.fill

        if p4.shownProgress > 0 then
            fill.ImageTransparency = RING.FILL_TRANSPARENCY
        else
            fill.ImageTransparency = 1
        end
    end

    local v29 = math.floor(v13 * 4 + 0.001)

    if v11 == p4.lastTeam then
        if p4.lastQuarter < v29 and v29 >= 1 and not v14 then
            p4.context.sounds:play(t1[math.min(v29, #t1) - 1 + 1], WinterCrownWorldSoundPriority.NORMAL, {
                position = v9,
                rollOffMaxDistance = RING.CHIME_ROLLOFF
            })
        end
    else
        p4.lastTeam = v11
    end

    p4.lastQuarter = v29

    if v14 and p4.nextCrackle <= p5 then
        p4.nextCrackle = p5 + RING.CRACKLE_INTERVAL
        p4.context.sounds:play(t2[math.random(0, #t2 - 1) + 1], WinterCrownWorldSoundPriority.LOW, {
            position = v9,
            rollOffMaxDistance = RING.CRACKLE_ROLLOFF,
            volumeMultiplier = p4.context.tuning.VOLUME.CRACKLE
        })
    end

    p4:updateLabel(p5, v9, v16, v18, v14, v15, v13)
    p4:updateMarker(v16)
end

function self.destroy(p6) -- line: 160
    p6:hide()
end

function self.hide(p7) -- line: 163
    -- upvalues: src (copy)
    local ring = p7.ring

    if ring ~= nil then
        ring.part:Destroy()
    end

    p7.ring = nil
    p7.ringColor = nil
    p7.shownProgress = 0
    p7.lastTeam = ""
    p7.lastQuarter = 0

    if p7.label then
        local label = p7.label

        if label.bar then
            src.unmount(label.bar.tree)
        end

        label.bar = nil
        label.gui:Destroy()
        label.pin:Destroy()
        p7.label = nil
    end

    local marker = p7.marker

    if marker ~= nil then
        marker.gui:Destroy()
    end

    p7.marker = nil
end

function self.playPayoff(p8) -- line: 183
    -- upvalues: src (copy), WinterCrownWorldSoundPriority (copy), easeOutQuad (copy), t1 (copy)
    local ring = p8.ring

    if not ring then
        return nil
    end

    local RING = p8.context.tuning.RING

    if p8.lastQuarter < #t1 then
        p8.context.sounds:play(t1[#t1 - 1 + 1], WinterCrownWorldSoundPriority.NORMAL, {
            position = ring.part.Position,
            rollOffMaxDistance = RING.CHIME_ROLLOFF
        })
    end

    for _, v31 in ring.emitters do
        v31.Enabled = false
    end

    local label = p8.label

    if if label == nil then label else label.bar then
        label.bar.progress = 1
        src.update(label.bar.tree, p8:renderBar(label.pin, 1, label.bar.color))
    end

    local v32 = math.sqrt(p8.shownProgress)
    local fill = ring.fill

    if fill ~= nil then
        fill = fill.ImageColor3
    end

    local ring2 = ring.ring

    if ring2 ~= nil then
        ring2 = ring2.ImageColor3
    end

    local PAYOFF_FLASH_COLOR = RING.PAYOFF_FLASH_COLOR
    local v33 = math.clamp(RING.PAYOFF_FILL_SHARE, 0, 1)

    p8.ring = nil
    p8.label = nil
    p8:hide()
    p8.context.transients:add({
        duration = RING.PAYOFF_TIME,
        update = function(p9) -- update | line: 227
            -- upvalues: ring (copy), RING (copy), v32 (copy), fill (ref), ring2 (ref), PAYOFF_FLASH_COLOR (copy), v33 (copy), easeOutQuad (copy)
            if p9 < v33 then
                local v34 = easeOutQuad(p9 / v33)
                local v35 = v32 + (1 - v32) * v34

                if ring.fill and fill then
                    ring.fill.Size = UDim2.fromScale(v35, v35)
                    ring.fill.ImageColor3 = fill:Lerp(PAYOFF_FLASH_COLOR, v34)
                    ring.fill.ImageTransparency = RING.FILL_TRANSPARENCY * (1 - v34)
                end

                if ring.ring and ring2 then
                    ring.ring.ImageColor3 = ring2:Lerp(PAYOFF_FLASH_COLOR, v34)
                    ring.ring.ImageTransparency = 0
                end

                return nil
            end

            local v36 = if v33 < 1 then (p9 - v33) / (1 - v33) else 1

            if ring.fill then
                ring.fill.Size = UDim2.fromScale(1, 1)
                ring.fill.ImageColor3 = PAYOFF_FLASH_COLOR
                ring.fill.ImageTransparency = v36
            end

            if ring.ring then
                ring.ring.ImageColor3 = PAYOFF_FLASH_COLOR
                ring.ring.ImageTransparency = v36
            end
        end,
        finish = function() -- finish | line: 253
            -- upvalues: ring (copy), label (copy), src (copy)
            ring.part:Destroy()

            if not label then
                return
            end

            if label.bar then
                src.unmount(label.bar.tree)
            end

            label.bar = nil
            label.gui:Destroy()
            label.pin:Destroy()
        end
    })
end

function self.updateLabel(p10, p11, p12, p13, p14, p15, p16, p17) -- line: 261
    -- upvalues: Players (copy), WinterCrownUiText (copy), WinterCrownAttribute (copy), WinterCrownUtil (copy)
    local RING = p10.context.tuning.RING
    local v37 = p10.label or p10:createLabel()

    if not v37 then
        return nil
    end

    local v38 = p10.context.anchor:getVector(WinterCrownAttribute.WINTER_CROWN_POSITION)
    local v39 = p12.Y + RING.LABEL_HEIGHT

    if v38 ~= nil then
        v39 = math.max(v39, v38.Y + RING.LABEL_ABOVE_CROWN)
    end

    local v41 = Vector3.new(p12.X, v39, p12.Z)

    if v37.pin.Position ~= v41 then
        v37.pin.CFrame = CFrame.new(v41)
    end

    v37.countFrame.Visible = p16 > 0
    v37.countText.Text = tostring(p16)
    v37.countText.TextColor3 = p13
    v37.countIcon.ImageColor3 = p13
    v37.contestedText.Visible = p15

    local v42 = p10.context.anchor:getTime(WinterCrownAttribute.WINTER_CROWN_CLAIM_PROTECTED_UNTIL) - p11
    local v43 = v42 > 0

    v37.protectedFrame.Visible = v43

    if v43 then
        local RING_LOCK_FORMAT = WinterCrownUiText.RING_LOCK_FORMAT
        local v44 = math.ceil(v42)

        v37.protectedText.Text = string.format(RING_LOCK_FORMAT, v44)
        v37.protectedText.TextColor3 = p13
        v37.protectedIcon.ImageColor3 = p13
    end

    local v45 = WinterCrownUtil.getLockedUntil(Players.LocalPlayer)
    local v46 = p11 < v45

    v37.lockFrame.Visible = v46

    if v46 then
        local RING_LOCK_FORMAT = WinterCrownUiText.RING_LOCK_FORMAT
        local v48 = math.ceil(v45 - p11)

        v37.lockText.Text = string.format(RING_LOCK_FORMAT, v48)
    end

    local gui = v37.gui

    if p16 > 0 then
        gui.Enabled = true
    else
        gui.Enabled = p15 or v46 or v43
    end

    p10:updateBar(v37, p17, p14)
end

function self.updateBar(p18, p19, p20, p21) -- line: 303
    -- upvalues: src (copy), Players (copy)
    if p20 <= 0 then
        if p19.bar then
            src.unmount(p19.bar.tree)
            p19.bar = nil
        end

        return nil
    end

    local bar = p19.bar

    if bar then
        if bar.progress == p20 and bar.color == p21 then
            return nil
        end

        bar.progress = p20
        bar.color = p21
        src.update(bar.tree, p18:renderBar(p19.pin, p20, p21))

        return nil
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    p19.bar = {
        tree = src.mount(p18:renderBar(p19.pin, p20, p21), PlayerGui, "WinterCrownRingBar"),
        progress = p20,
        color = p21
    }
end

function self.renderBar(p22, p23, p24, p25) -- line: 332
    -- upvalues: src (copy), WinterCrownUiText (copy), WinterCrownWorldCageBar (copy), v3 (copy)
    local RING = p22.context.tuning.RING
    local t7 = {
        Adornee = p23,
        Progress = p24
    }
    local CAGE_PERCENT_FORMAT = WinterCrownUiText.CAGE_PERCENT_FORMAT
    local v50 = math.round(p24 * 100)

    t7.Text = string.format(CAGE_PERCENT_FORMAT, v50)
    t7.Size = UDim2.fromOffset(RING.BAR_SIZE.X, RING.BAR_SIZE.Y)
    t7.MaxDistance = RING.LABEL_MAX_DISTANCE
    t7.BarColor = p25
    t7.BarEdgeColor = p25:Lerp(v3, RING.BAR_EDGE_DARKEN)

    return src.createElement(WinterCrownWorldCageBar, t7)
end

function self.createLabel(p26) -- line: 349
    -- upvalues: Players (copy), BedwarsImageId (copy), WinterCrownUiText (copy), makeInert (copy)
    local RING = p26.context.tuning.RING
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local Part = Instance.new("Part")

    Part.Name = "WinterCrownRingLabelPin"
    Part.Transparency = 1
    Part.Size = Vector3.new(0.2, 0.2, 0.2)
    makeInert(Part)
    Part.Parent = p26.context.folder

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "WinterCrownRingLabel"
    BillboardGui.Adornee = Part
    BillboardGui.Size = UDim2.fromOffset(RING.LABEL_SIZE.X, RING.LABEL_SIZE.Y)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = RING.LABEL_MAX_DISTANCE
    BillboardGui.ResetOnSpawn = false
    BillboardGui.SizeOffset = Vector2.new(0, (RING.BAR_SIZE.Y + RING.LABEL_SIZE.Y) / 2 / RING.LABEL_SIZE.Y)

    local UIListLayout = Instance.new("UIListLayout")

    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 6)
    UIListLayout.Parent = BillboardGui

    local v51 = p26:createIconText(BedwarsImageId.USERS_SOLID, 1)

    v51.frame.Parent = BillboardGui

    local v52 = p26:createIconText(BedwarsImageId.SHIELD, 2)

    v52.frame.Parent = BillboardGui

    local v53 = p26:createText(WinterCrownUiText.RING_CONTESTED, 3)

    v53.TextColor3 = p26.context.tuning.CONTESTED_COLOR
    v53.Size = UDim2.fromScale(0.3, 0.8)
    v53.Parent = BillboardGui

    local v54 = p26:createIconText(BedwarsImageId.LOCK_SOLID, 4)

    v54.text.TextColor3 = p26.context.tuning.RING.LOCK_COLOR
    v54.icon.ImageColor3 = p26.context.tuning.RING.LOCK_COLOR
    v54.frame.Parent = BillboardGui
    BillboardGui.Parent = PlayerGui
    p26.label = {
        gui = BillboardGui,
        pin = Part,
        countFrame = v51.frame,
        countIcon = v51.icon,
        countText = v51.text,
        protectedFrame = v52.frame,
        protectedIcon = v52.icon,
        protectedText = v52.text,
        contestedText = v53,
        lockFrame = v54.frame,
        lockText = v54.text
    }

    return p26.label
end

function self.createIconText(p27, p28, p29) -- line: 406
    local Frame = Instance.new("Frame")

    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromScale(0.2, 1)
    Frame.LayoutOrder = p29
    Frame.Visible = false

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = p28
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.Size = UDim2.fromScale(0.45, 0.8)
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel.Position = UDim2.fromScale(0, 0.5)
    ImageLabel.Parent = Frame

    local v55 = p27:createText("", 0)

    v55.AnchorPoint = Vector2.new(1, 0.5)
    v55.Position = UDim2.fromScale(1, 0.5)
    v55.Size = UDim2.fromScale(0.55, 0.8)
    v55.Parent = Frame

    return {
        frame = Frame,
        icon = ImageLabel,
        text = v55
    }
end

function self.createText(_, p31, p32) -- line: 431
    -- upvalues: v4 (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = p31
    TextLabel.TextScaled = true
    TextLabel.FontFace = v4
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    TextLabel.TextStrokeTransparency = 0
    TextLabel.AutoLocalize = false
    TextLabel.LayoutOrder = p32
    TextLabel.Visible = p32 == 0

    return TextLabel
end

function self.updateMarker(p33, p34) -- line: 445
    -- upvalues: Players (copy), BedwarsImageId (copy), WinterCrownAttribute (copy)
    local RING = p33.context.tuning.RING
    local v56 = p33.context.anchor:getNumber(WinterCrownAttribute.WINTER_CROWN_CLAIMANT)
    local v57 = if v56 == 0 then nil else Players:GetPlayerByUserId(v56)

    if v57 ~= nil then
        v57 = v57.Character

        if v57 ~= nil then
            v57 = v57:FindFirstChild("Head")
        end
    end

    if not (v57 and v57:IsA("BasePart")) then
        if p33.marker then
            p33.marker.gui.Enabled = false
        end

        return nil
    end

    if not p33.marker then
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if not PlayerGui then
            return nil
        end

        local BillboardGui = Instance.new("BillboardGui")

        BillboardGui.Name = "WinterCrownClaimantMarker"
        BillboardGui.Size = UDim2.fromOffset(RING.MARKER_SIZE, RING.MARKER_SIZE)
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, RING.MARKER_OFFSET, 0)
        BillboardGui.AlwaysOnTop = true
        BillboardGui.LightInfluence = 0
        BillboardGui.ResetOnSpawn = false

        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Image = BedwarsImageId.CROWN_SOLID
        ImageLabel.ScaleType = Enum.ScaleType.Fit
        ImageLabel.Size = UDim2.fromScale(1, 1)
        ImageLabel.Parent = BillboardGui
        BillboardGui.Parent = PlayerGui
        p33.marker = {
            gui = BillboardGui,
            icon = ImageLabel
        }
    end

    if p33.marker.gui.Adornee ~= v57 then
        p33.marker.gui.Adornee = v57
    end

    p33.marker.icon.ImageColor3 = p34
    p33.marker.gui.Enabled = true
end

return {
    WinterCrownWorldClaimRing = self
}
