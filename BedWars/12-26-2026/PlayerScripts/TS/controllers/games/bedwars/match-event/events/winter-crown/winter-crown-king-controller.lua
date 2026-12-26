-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil = out.DeviceUtil, out.GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, GuiService, PhysicsService, Players = services.CollectionService, services.GuiService, services.PhysicsService, services.Players
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local WINTER_CROWN_THEME_COLOR, WinterCrownFrostbite, WinterCrownVisibility = v1.WINTER_CROWN_THEME_COLOR, v1.WinterCrownFrostbite, v1.WinterCrownVisibility
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WinterCrownAttribute, WinterCrownCharacterAttribute, WinterCrownEffectType, WinterCrownState = v2.WinterCrownAttribute, v2.WinterCrownCharacterAttribute, v2.WinterCrownEffectType, v2.WinterCrownState
local WinterCrownUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-util").WinterCrownUtil
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "footstep-sounds")
local BlockFootstepSound, FootstepSounds = v3.BlockFootstepSound, v3.FootstepSounds
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local WinterCrownAnchorWatch = RuntimeLib.import(script, script.Parent, "winter-crown-anchor-watch").WinterCrownAnchorWatch
local WinterCrownFrostbiteBar = RuntimeLib.import(script, script.Parent, "winter-crown-frostbite-bar").WinterCrownFrostbiteBar
local WinterCrownKingBeam = RuntimeLib.import(script, script.Parent, "winter-crown-king-beam").WinterCrownKingBeam
local v4 = RuntimeLib.import(script, script.Parent, "winter-crown-king-frost")
local WinterCrownKingFrost, getWinterCrownFrostStage = v4.WinterCrownKingFrost, v4.getWinterCrownFrostStage
local WinterCrownKingMemory = RuntimeLib.import(script, script.Parent, "winter-crown-king-memory").WinterCrownKingMemory
local WinterCrownKingPointer = RuntimeLib.import(script, script.Parent, "winter-crown-king-pointer").WinterCrownKingPointer
local v5 = RuntimeLib.import(script, script.Parent, "winter-crown-world-fx")
local WinterCrownWorldSoundPriority, capParticleRates, getWinterCrownSounds = v5.WinterCrownWorldSoundPriority, v5.capParticleRates, v5.getWinterCrownSounds
local t1 = {
    KILL_FEED_GRACE = 2,
    LOW_QUALITY_LEVEL = 3,
    LOCAL_TEAM_REFRESH = 0.5,
    CROWN = {
        HEAD_OFFSET = 0.4,
        ROOT_FALLBACK_HEIGHT = 3,
        SEAT_RAYS = 12,
        SEAT_RIM_SHARE = 0.45,
        SEAT_MARGIN = 0.05,
        SEAT_MAX_LIFT = 1.5,
        SEAT_REFRESH = 0.5,
        SEAT_EASE_RATE = 12,
        FLY_TIME = 0.7,
        CORONATION_START_SCALE = 1.4,
        FLY_SPINS = 2,
        FLY_ARC = 4,
        FLY_FALLBACK_HEIGHT = 14,
        LAND_FLASH_TRANSPARENCY = 0.5,
        LAND_FLASH_TIME = 0.5,
        ICICLE_COUNT = 6,
        ICICLE_LENGTH = 1.3,
        ICICLE_WIDTH_RATIO = 0.3,
        ICICLE_TRANSPARENCY = 0.05,
        ICICLE_RIM_FRACTION = 0.4,
        ICICLE_DROP_FRACTION = 0.5,
        FLASH_COLOR = Color3.fromRGB(255, 255, 255),
        LAND_FLASH_COLOR = Color3.fromRGB(110, 210, 255),
        ICICLE_COLOR = Color3.fromRGB(190, 230, 250)
    },
    BEAM = {
        INNER_DIAMETER = 3,
        INNER_TRANSPARENCY = 0.25,
        EDGE_DIAMETER = 4.5,
        EDGE_TRANSPARENCY = 0.5,
        PUNCH_TIME = 0.35,
        COLLAPSE_TIME = 0.4,
        FLASH_EDGE_TRANSPARENCY = 0.2,
        FLASH_TIME = 1,
        GROUND_BASE_OFFSET = 2,
        INNER_COLOR = Color3.fromRGB(220, 245, 255),
        FLASH_COLOR = Color3.fromRGB(255, 255, 255)
    },
    AURA = {
        SPIN_SPEED = 0.6,
        PARTICLE_CAP = 30,
        FEET_LIFT = 0.2
    },
    CAPE = {
        COLOR = Color3.fromRGB(205, 240, 255),
        MATERIAL = Enum.Material.Ice
    },
    OUTLINE = {
        STATUE_FILL_TRANSPARENCY = 0.55,
        SHIMMER_FILL_TRANSPARENCY = 0.7,
        STATUE_FILL_TRANSPARENCY_ON_TOP = 0.8,
        SHIMMER_FILL_TRANSPARENCY_ON_TOP = 0.85,
        SHIMMER_TIME = 0.5,
        COLOR = Color3.fromRGB(170, 235, 255),
        FILL_COLOR = Color3.fromRGB(240, 248, 255)
    },
    POINTER = {
        STUDS_PER_METER = 3,
        CLOSE_RANGE = 60,
        CLOSE_TRANSPARENCY = 0.8,
        TOUCH_ON_SCREEN_TRANSPARENCY = 1,
        FADE_TIME = 0.15,
        CLOSE_HYSTERESIS = 5,
        EDGE_BORDER = 0.065,
        EDGE_HYSTERESIS = 0.03,
        POP_TIME = 0.15,
        POP_SIZE = 1.5,
        GROUND_PULSE_SCALE = 0.1,
        GROUND_PULSE_PERIOD = 1.2,
        LOCK_SIZE = 0.35,
        ENEMY_COLOR = WINTER_CROWN_THEME_COLOR,
        GROUND_COLOR = WINTER_CROWN_THEME_COLOR,
        PROTECT_COLOR = Color3.fromRGB(120, 255, 140),
        LOCK_COLOR = Color3.fromRGB(255, 120, 120),
        LOCK_POSITION = Vector2.new(0.8, 0.25)
    },
    FROST = {
        BOOT_TRANSPARENCY = 0.5,
        BREATH_OFFSET = Vector3.new(0, -0.2, -0.6),
        BREATH_RATE = 6,
        BREATH_SIZE = 0.25,
        BREATH_SPREAD = 15,
        BREATH_RISE = 0.5,
        SHOULDER_SNOW_SIZE = Vector3.new(0.9, 0.35, 0.8),
        SHOULDER_SNOW_LIFT = 0.15,
        SHOULDER_FALLBACK_OFFSET = Vector3.new(0.75, 0.85, 0),
        SHOULDER_SNOW_RATE = 4,
        TORSO_SNOW_RATE = 8,
        TORSO_SNOW_SIZE_SCALE = 0.35,
        LOW_VFX_RATE_MULTIPLIER = 0.5,
        THAW_BURST_SCALE = 0.6,
        THAW_BURST_LIFETIME = 1.5,
        THAW_FADE_MAX = 3,
        THAW_SOUND_VOLUME = 0.6,
        THAW_SOUND_ROLL_OFF_MAX_DISTANCE = 100,
        BREATH_LIFETIME = NumberRange.new(0.5, 0.9),
        BREATH_SPEED = NumberRange.new(1.5, 2.5),
        BREATH_TRANSPARENCY = NumberRange.new(0.3, 1),
        SHOULDER_SNOW_COLOR = Color3.fromRGB(245, 250, 255)
    },
    FOOTSTEPS = {
        ICE_FROM_FROSTBITE = 1
    },
    SOUND = {
        ROLL_OFF_MAX_DISTANCE = 220,
        SHIELD_VOLUME = 0.8,
        STAGE_VOLUME = 0.8,
        RESOLVE_VOLUME = 1,
        STAGE_EXTRA_PITCH = 0.15
    },
    FROSTBITE_BAR = {
        SIZE_SHRINK = 0.3,
        PILLS = 4,
        BACKGROUND_TRANSPARENCY = 0.4,
        DIVIDER_TRANSPARENCY = 0.2,
        MIN_COLOR = Color3.fromRGB(80, 165, 255),
        MAX_COLOR = Color3.fromRGB(235, 248, 255),
        SHEEN_TOP_COLOR = Color3.fromRGB(255, 255, 255),
        SHEEN_BOTTOM_COLOR = Color3.fromRGB(205, 225, 240),
        BACKGROUND_COLOR = Color3.fromRGB(18, 32, 48)
    },
    FINAL_KING = {
        HOLD_TIME = 0.4,
        POST_WAIT = 5
    }
}
local t2 = {
    GameSound.FROST_BITE_HIT1,
    GameSound.FROST_BITE_HIT2,
    GameSound.FROST_BITE_HIT3
}

local function isLowVfx() -- line: 188
    -- upvalues: DeviceUtil (copy), t1 (copy)
    if DeviceUtil.isMobileControls() then
        return true
    end

    local Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value

    if Value == 0 then
        return false
    end

    return Value <= t1.LOW_QUALITY_LEVEL
end

local function getLowestPoint(p1, p2) -- line: 195
    local _, _, _, _, _, _, Components, Components2, Components3 = p1:GetComponents()

    return p1.Y - (math.abs(Components) * p2.X + math.abs(Components2) * p2.Y + math.abs(Components3) * p2.Z) / 2
end

local function flatDistance(p3, p4) -- line: 199
    local v6 = p3.X - p4.X
    local v7 = p3.Z - p4.Z

    return (math.sqrt(v6 * v6 + v7 * v7))
end

local function isBodyHidden(p5, p6) -- line: 205
    local Transparency = p6:GetAttribute("Transparency")

    if type(Transparency) ~= "number" or not (Transparency > 0) then
        return p5:HasTag("PlayerHidden")
    end

    return true
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 216
        return "KingVisualsSession"
    end
})

self.__index = self

function self.new(...) -- line: 221
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p7, p8, p9) -- line: 225
    -- upvalues: DeviceUtil (copy), GameQueryUtil (copy), KnitClient (copy), Maid (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), WINTER_CROWN_THEME_COLOR (copy), WinterCrownVisibility (copy), WinterCrownAttribute (copy), WinterCrownState (copy), GameSound (copy), WinterCrownKingBeam (copy), WinterCrownKingFrost (copy), WinterCrownKingPointer (copy), t1 (copy)
    p7.anchor = p8
    p7.onDestroyed = p9
    p7.maid = Maid.new()

    local v11

    if DeviceUtil.isMobileControls() then
        v11 = true
    else
        local Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value

        v11 = Value ~= 0 and Value <= t1.LOW_QUALITY_LEVEL
    end

    p7.lowVfx = v11
    p7.isTouch = DeviceUtil.isMobileControls()
    p7.destroyed = false
    p7.primed = false
    p7.kingUserId = 0
    p7.kingTeamColor = WINTER_CROWN_THEME_COLOR
    p7.localTeamCheckedAt = (-1e999)
    p7.crownParts = {}
    p7.crownMeshes = {}
    p7.crownSurfaces = {}
    p7.crownScale = 1
    p7.crownSize = Vector3.new(1, 1, 1)
    p7.crownBaseDepth = 0
    p7.crownEmitters = {}
    p7.icicles = {}
    p7.landPending = false
    p7.kingFirstPerson = false
    p7.auraAngle = 0
    p7.beamFlashUntil = 0
    p7.shimmerUntil = 0
    p7.kingOnScreen = false
    p7.kingClose = false
    p7.outlineState = {
        enabled = false,
        alwaysOnTop = true,
        outlineTransparency = 0,
        fillTransparency = 1
    }
    p7.ending = false
    p7.endingDeadline = 0
    p7.endingKept = false
    p7.lastFrostbite = 0
    p7.lastLostUserId = 0
    p7.droppedUserId = 0
    p7.folder = make("Folder", {
        Name = "WinterCrownKingVisuals",
        Parent = Workspace
    })
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = { GameSound.SHATTER_STRIKE_ENCHANT_APPLY }
    })
    p7.focus = make("Part", {
        Name = "WinterCrownFocus",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        CastShadow = false,
        CFrame = p8.CFrame,
        Parent = p7.folder
    })
    GameQueryUtil:setQueryIgnored(p7.focus, true)
    p7.groundBeam = WinterCrownKingBeam.new(p7.folder, WinterCrownVisibility.BEAM_HEIGHT, t1.BEAM)
    p7.pointer = WinterCrownKingPointer.new(p7.focus, t1.POINTER)
    p7.frost = WinterCrownKingFrost.new(t1.FROST, p7.lowVfx, p7.folder)
    p7.outline = make("Highlight", {
        Name = "WinterCrownKingOutline",
        Enabled = false,
        OutlineTransparency = 0,
        FillTransparency = 1,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
        OutlineColor = t1.OUTLINE.COLOR,
        FillColor = t1.OUTLINE.FILL_COLOR,
        Parent = p7.folder
    })
    p7.maid:GiveTask(p8:GetAttributeChangedSignal(WinterCrownAttribute.WINTER_CROWN_HOLDER):Connect(function() -- line: 297
        -- upvalues: p7 (copy)
        return p7:onHolderChanged()
    end))
    p7.maid:GiveTask(p8:GetAttributeChangedSignal(WinterCrownAttribute.WINTER_CROWN_HOLDER_TEAM):Connect(function() -- line: 300
        -- upvalues: p7 (copy)
        if p7.holderClearedAt ~= nil or p7.ending then
            return nil
        end

        p7:refreshKingTeam()
    end))
    p7.maid:GiveTask(p8:GetAttributeChangedSignal(WinterCrownAttribute.WINTER_CROWN_STATE):Connect(function() -- line: 307
        -- upvalues: p7 (copy), WinterCrownState (copy)
        if p7:getState() == WinterCrownState.ENDED then
            p7:onEnded()

            return nil
        end

        p7.holderClearedAt = nil
        p7:reconcile()
    end))
    p7.maid:GiveTask(RunService.Heartbeat:Connect(function(p10) -- line: 315
        -- upvalues: p7 (copy)
        return p7:onFrame(p10)
    end))
    p7.maid:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(function(p11) -- line: 318
        -- upvalues: p7 (copy)
        return p7:watchLocalCharacter(p11)
    end))
    p7:reconcile()
    p7:watchLocalCharacter(Players.LocalPlayer.Character)
end

function self.destroy(p12) -- line: 324
    -- upvalues: default (copy), WinterCrownKingMemory (copy)
    if p12.destroyed then
        return nil
    end

    p12.destroyed = true
    default.Info("[WinterCrown] King visuals stopped.")
    p12.maid:DoCleaning()

    local localFrostbiteConnection = p12.localFrostbiteConnection

    if localFrostbiteConnection ~= nil then
        localFrostbiteConnection:Disconnect()
    end

    p12.localFrostbiteConnection = nil
    p12.pointer:clear()
    p12:unmountFrostbiteBar()
    p12:removeKingPieces()
    p12.frost:destroy()
    p12.groundBeam:destroy()
    p12.folder:Destroy()
    WinterCrownKingMemory.clear()
    p12.onDestroyed(p12)
end

function self.onEffect(p13, p14) -- line: 346
    -- upvalues: WinterCrownEffectType (copy), GameSound (copy), WinterCrownKingMemory (copy), t1 (copy)
    if p13.destroyed then
        return nil
    end

    local v12 = p14.player ~= nil and p14.player.UserId == p13.kingUserId

    if p14.effect ~= WinterCrownEffectType.SHIELD or not v12 then
        if p14.effect ~= WinterCrownEffectType.FROSTBITE_STAGE or not v12 then
            if p14.effect == WinterCrownEffectType.RESOLVE then
                p13:playResolveSound(p14.player)
            elseif p14.effect == WinterCrownEffectType.CROWN_DROPPED then
                if p13.kingUserId ~= 0 then
                    p13.droppedUserId = p13.kingUserId
                elseif p13.lastLostUserId ~= 0 then
                    WinterCrownKingMemory.forget(p13.lastLostUserId)
                    p13.lastLostUserId = 0
                end
            end
        else
            p13:playFrostbiteStageSound(p14.player, p14.value)
        end
    else
        local elapsed = os.clock()

        p13.beamFlashUntil = elapsed + t1.BEAM.FLASH_TIME
        p13.shimmerUntil = elapsed + t1.OUTLINE.SHIMMER_TIME
        p13:playSound(GameSound.FROST_SHIELD_SUMMON, p13:getKingRootPosition(), t1.SOUND.SHIELD_VOLUME)
    end
end

function self.isDropping(p15) -- line: 370
    if p15.kingUserId == 0 then
        return false
    end

    return p15.droppedUserId == p15.kingUserId
end

function self.getState(p16) -- line: 373
    -- upvalues: WinterCrownAttribute (copy), WinterCrownState (copy)
    local Attribute = p16.anchor:GetAttribute(WinterCrownAttribute.WINTER_CROWN_STATE)

    if type(Attribute) == "string" then
        return Attribute
    end

    return WinterCrownState.INACTIVE
end

function self.getHolder(p17) -- line: 377
    -- upvalues: WinterCrownAttribute (copy)
    local Attribute = p17.anchor:GetAttribute(WinterCrownAttribute.WINTER_CROWN_HOLDER)

    if type(Attribute) == "number" then
        return Attribute
    end

    return 0
end

function self.getCrownPosition(p18) -- line: 381
    -- upvalues: WinterCrownAttribute (copy)
    local Attribute = p18.anchor:GetAttribute(WinterCrownAttribute.WINTER_CROWN_POSITION)

    return if typeof(Attribute) == "Vector3" then Attribute else nil
end

function self.isCrownOnGround(p19) -- line: 385
    -- upvalues: WinterCrownState (copy)
    if p19.kingUserId == 0 then
        return p19:getState() == WinterCrownState.ON_GROUND
    end

    return false
end

function self.onHolderChanged(p20) -- line: 388
    -- upvalues: WinterCrownKingMemory (copy)
    if p20.destroyed or p20.ending then
        return nil
    end

    if p20.primed and p20.kingUserId ~= 0 and p20:getHolder() == 0 then
        if p20.holderClearedAt == nil then
            p20.holderClearedAt = os.clock()
            WinterCrownKingMemory.recordLoss(p20.kingUserId)
        end

        return nil
    end

    p20.holderClearedAt = nil
    p20:reconcile()
end

function self.onEnded(p21) -- line: 403
    -- upvalues: default (copy), t1 (copy)
    if p21.destroyed or p21.ending then
        return nil
    end

    if p21.kingUserId == 0 then
        p21:destroy()

        return nil
    end

    p21.ending = true
    p21.endingDeadline = os.clock() + t1.FINAL_KING.POST_WAIT
    p21.holderClearedAt = nil
    p21:unmountFrostbiteBar()
    default.Info("[WinterCrown] Crown ended with a king: keeping their visuals while the match ends.")
end

function self.updateEnding(p22, p23) -- line: 417
    -- upvalues: KnitClient (copy), default (copy), MatchState (copy)
    if p22.endingKept then
        return true
    end

    if KnitClient.Controllers.MatchController:getMatchState() == MatchState.POST then
        p22.endingKept = true
        default.Info("[WinterCrown] Match over: the final king keeps their crown.")

        return true
    end

    if p23 < p22.endingDeadline then
        return true
    end

    p22:destroy()

    return false
end

function self.reconcile(p24) -- line: 432
    if p24.destroyed or p24.ending then
        return nil
    end

    local primed = p24.primed
    local v13 = p24:getHolder()

    if v13 ~= p24.kingUserId then
        if p24.kingUserId ~= 0 then
            p24:loseKing()
        end

        if v13 ~= 0 then
            p24:gainKing(v13, primed)
        end
    end

    if p24:isCrownOnGround() then
        p24.groundBeam:show(primed)
    elseif p24.groundBeam:isUp() then
        if primed then
            p24.groundBeam:collapse()
        else
            p24.groundBeam:hide()
        end
    end

    p24.primed = true
end

function self.gainKing(p25, p26, p27) -- line: 457
    -- upvalues: default (copy), Players (copy), t1 (copy)
    p25.kingUserId = p26
    p25.king = Players:GetPlayerByUserId(p26)
    p25:refreshKingTeam()
    default.Info("[WinterCrown] Drawing the Winter King (user " .. tostring(p26) .. ").")
    p25:createCrown()
    p25:createAura(p26 == Players.LocalPlayer.UserId)

    if p27 then
        p25.flyStart = os.clock()
        p25.flyFrom = p25.lastUnheldPosition
        p25.landPending = true
        p25.lastUnheldPosition = nil
        p25:setCrownScale(t1.CROWN.CORONATION_START_SCALE)
    else
        p25.flyStart = nil
        p25.flyFrom = nil
        p25.landPending = false
    end

    p25:updateFrostbiteBar()
end

function self.loseKing(p28) -- line: 478
    -- upvalues: WinterCrownKingMemory (copy)
    if p28.kingUserId == p28.droppedUserId then
        WinterCrownKingMemory.forget(p28.kingUserId)
        p28.lastLostUserId = 0
    else
        WinterCrownKingMemory.recordLoss(p28.kingUserId)
        p28.lastLostUserId = p28.kingUserId
    end

    p28.droppedUserId = 0
    p28:removeKingPieces()
    p28.kingUserId = 0
    p28.king = nil
    p28.kingTeamId = nil
    p28.lastFrostbite = 0
    p28:updateFrostbiteBar()
end

function self.removeKingPieces(p29) -- line: 494
    local crown = p29.crown

    if crown ~= nil then
        crown:Destroy()
    end

    p29.crown = nil
    p29.crownParts = {}
    p29.crownMeshes = {}
    p29.crownSurfaces = {}
    p29.crownScale = 1
    p29.crownEmitters = {}
    p29.icicles = {}
    p29.crownSeat = nil
    p29.crownSeatAttachment = nil
    p29.seatLift = nil
    p29.crownHidden = nil
    p29.crownFlashing = nil
    p29.flyStart = nil
    p29.flyFrom = nil
    p29.landPending = false
    p29.kingFirstPerson = false
    p29:removeLandFlash()

    local aura = p29.aura

    if aura ~= nil then
        aura:Destroy()
    end

    p29.aura = nil
    p29:removeCape()
    p29.capeCharacter = nil
    p29.frost:clear()
    p29:updateIceSteps(nil)
    p29:applyOutline({
        enabled = false,
        alwaysOnTop = true,
        outlineTransparency = 0,
        fillTransparency = 1
    })
end

function self.refreshKingTeam(p30) -- line: 532
    -- upvalues: KnitClient (copy), WINTER_CROWN_THEME_COLOR (copy), WinterCrownAttribute (copy)
    local Attribute = p30.anchor:GetAttribute(WinterCrownAttribute.WINTER_CROWN_HOLDER_TEAM)

    p30.kingTeamId = if type(Attribute) ~= "string" or Attribute == "" then nil else Attribute

    local v14 = if p30.kingTeamId == nil then nil else KnitClient.Controllers.TeamController:getTeam(p30.kingTeamId)

    if v14 ~= nil then
        v14 = v14.color
    end

    p30.kingTeamColor = if v14 == nil then WINTER_CROWN_THEME_COLOR else v14
end

function self.getLocalTeamId(p31) -- line: 546
    -- upvalues: Players (copy), GamePlayerUtil (copy), t1 (copy)
    local elapsed = os.clock()

    if elapsed - p31.localTeamCheckedAt >= t1.LOCAL_TEAM_REFRESH then
        p31.localTeamCheckedAt = elapsed
        p31.localTeamId = GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()
    end

    return p31.localTeamId
end

function self.getKingRootPosition(p32) -- line: 554
    local king = p32.king

    if king ~= nil then
        king = king.Character

        if king ~= nil then
            king = king.PrimaryPart

            if king ~= nil then
                king = king.Position
            end
        end
    end

    return king
end

function self.onFrame(p33, p34) -- line: 567
    -- upvalues: Players (copy), Workspace (copy), WINTER_CROWN_THEME_COLOR (copy), t1 (copy)
    if p33.destroyed then
        return nil
    end

    local elapsed = os.clock()
    local holderClearedAt = p33.holderClearedAt

    if holderClearedAt ~= nil and elapsed - holderClearedAt >= t1.FINAL_KING.HOLD_TIME then
        p33.holderClearedAt = nil
        p33:reconcile()
    end

    if p33.ending and not p33:updateEnding(elapsed) then
        return nil
    end

    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v15 = p33:getCrownPosition()

    if p33.kingUserId == 0 and v15 then
        p33.lastUnheldPosition = v15
    end

    local v16

    if p33.kingUserId == 0 then
        v16 = false
    else
        if not p33.king then
            p33.king = Players:GetPlayerByUserId(p33.kingUserId)
        end

        local king = p33.king
        local v17 = if king == nil then king else king.Character
        local v18 = if v17 == nil then v17 else v17.PrimaryPart
        local v19 = if v17 == nil then v17 else v17:FindFirstChildOfClass("Humanoid")

        if king and v17 and v18 and v19 and v19.Health > 0 and v18:IsDescendantOf(Workspace) then
            v16 = true
            p33:updateKing(king, v17, v18, v19, p34, elapsed)
        else
            if p33.ending then
                p33:destroy()

                return nil
            end

            p33:setCrownHidden(true)
            p33.frost:update(nil, 0, false, false)
            p33:updateIceSteps(nil)

            local t6 = {}

            for v20, v21 in p33.outlineState do
                t6[v20] = v21
            end

            t6.enabled = false
            v16 = false
            p33:applyOutline(t6)
        end
    end

    local v22 = p33:isCrownOnGround() and v15 ~= nil

    if not v22 or not v15 then
        p33.groundBeam:update(nil, WINTER_CROWN_THEME_COLOR, false)
    else
        p33.focus.CFrame = CFrame.new(v15)
        p33.groundBeam:update(v15 + Vector3.new(0, t1.BEAM.GROUND_BASE_OFFSET, 0), WINTER_CROWN_THEME_COLOR, false)
    end

    p33:updatePointer(v16 and not p33:isDropping(), v22, ServerTimeNow)
    p33:updateLandFlash(elapsed)
end

function self.updateKing(p35, p36, p37, p38, p39, p40, p41) -- line: 637
    -- upvalues: KnitClient (copy), Players (copy), WinterCrownFrostbite (copy), WinterCrownCharacterAttribute (copy), getWinterCrownFrostStage (copy), t1 (copy)
    p35.focus.CFrame = CFrame.new(p38.Position)

    local Transparency = p37:GetAttribute("Transparency")
    local v23 = type(Transparency) == "number" and Transparency > 0 or p36:HasTag("PlayerHidden")
    local lastFrostbite = p35.lastFrostbite
    local Attribute, v24

    if p35.holderClearedAt ~= nil or p35.ending then
        v24 = lastFrostbite
    else
        Attribute = p37:GetAttribute(WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE)

        if type(Attribute) ~= "number" then
            Attribute = 0
        end

        v24 = Attribute
        p35.lastFrostbite = Attribute
    end

    local v25 = getWinterCrownFrostStage(v24, WinterCrownFrostbite.STAGES)
    local v26 = p36 == Players.LocalPlayer

    p35.kingFirstPerson = v26 and KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
    p35:updateCrown(p37, p38, v25, p41, p35.kingFirstPerson, v23)
    p35:updateAura(p38, p39, p40)
    p35:updateCape(p37, v23)
    p35.frost:update(p37, v25, not v23, v26)
    p35:updateOutline(p37, v23, v24, p41)
    p35:updateIceSteps(if t1.FOOTSTEPS.ICE_FROM_FROSTBITE <= v24 then p37 else nil)
end

function self.updateIceSteps(p42, p43) -- line: 657
    -- upvalues: KnitClient (copy), BlockFootstepSound (copy), FootstepSounds (copy)
    if p43 == p42.iceStepsCharacter then
        return nil
    end

    local clearIceSteps = p42.clearIceSteps

    if clearIceSteps ~= nil then
        clearIceSteps()
    end

    p42.clearIceSteps = nil
    p42.iceStepsCharacter = p43

    local v27 = FootstepSounds[BlockFootstepSound.ICE]

    if p43 and v27 then
        p42.clearIceSteps = KnitClient.Controllers.FootstepsController:setCharacterSoundOverride(p43, v27)
    end
end

function self.createCrown(p44) -- line: 673
    -- upvalues: GameQueryUtil (copy), ReplicatedStorage (copy)
    local crown = p44.crown

    if crown ~= nil then
        crown:Destroy()
    end

    local clone = ReplicatedStorage.Assets.Misc.WinterCrownWearable:Clone()

    clone.Name = "WinterCrownWorn"

    local Handle = clone.Handle

    p44.crownSize = Handle.Size
    p44.crownParts = {}
    p44.crownMeshes = {}
    p44.crownSurfaces = {}
    p44.crownScale = 1
    p44.crownEmitters = {}
    p44.icicles = {}

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanTouch = false
            descendant.CanQuery = false
            descendant.CastShadow = false
            GameQueryUtil:setQueryIgnored(descendant, true)

            local v28 = Handle.CFrame:ToObjectSpace(descendant.CFrame)

            table.insert(p44.crownParts, {
                part = descendant,
                offset = v28,
                baseOffset = v28,
                baseSize = descendant.Size
            })
        elseif descendant:IsA("SpecialMesh") then
            table.insert(p44.crownMeshes, {
                mesh = descendant,
                baseScale = descendant.Scale,
                baseOffset = descendant.Offset
            })
        elseif descendant:IsA("SurfaceAppearance") then
            table.insert(p44.crownSurfaces, {
                surface = descendant,
                baseColor = descendant.Color
            })
        elseif descendant:IsA("ParticleEmitter") then
            if descendant.Enabled then
                table.insert(p44.crownEmitters, descendant)
            end

            descendant.Enabled = false
        end
    end

    p44.crownSeatAttachment = Handle:FindFirstChildWhichIsA("Attachment")
    p44.crownSeat = nil
    p44.seatLift = nil
    p44.crownBaseDepth = 0

    for _, v29 in p44.crownParts do
        local crownBaseDepth = p44.crownBaseDepth
        local offset, baseSize = v29.offset, v29.baseSize
        local _, _, _, _, _, _, Components, Components2, Components3 = offset:GetComponents()

        p44.crownBaseDepth = math.max(crownBaseDepth, -(offset.Y - (math.abs(Components) * baseSize.X + math.abs(Components2) * baseSize.Y + math.abs(Components3) * baseSize.Z) / 2))
    end

    p44.crownHidden = nil
    p44.crownFlashing = nil
    clone.Parent = p44.folder
    p44.crown = clone
end

function self.getCrownSeat(p45, p46, p47, p48, p49) -- line: 741
    local v31 = p45:getBareSeat(p46, p47)
    local Head = p46:FindFirstChild("Head")

    if if Head == nil then Head else Head:IsA("BasePart") then
        local v32 = p45:updateSeatLift(p46, Head, v31, p48, p49)

        if v32 > 0 then
            return v31 + v31.UpVector * v32
        end
    end

    return v31
end

function self.getBareSeat(p50, p51, p52) -- line: 761
    -- upvalues: t1 (copy)
    local crownSeatAttachment = p50.crownSeatAttachment

    if crownSeatAttachment then
        local crownSeat = p50.crownSeat
        local v33 = (if crownSeat == nil then crownSeat else crownSeat.attachment) ~= nil and not crownSeat.attachment:IsDescendantOf(p51)

        if crownSeat ~= nil then
            crownSeat = crownSeat.character
        end

        if crownSeat ~= p51 or v33 then
            p50.crownSeat = {
                character = p51,
                attachment = p50:findSeatAttachment(p51, crownSeatAttachment.Name)
            }
        end

        local crownSeat2 = p50.crownSeat

        if crownSeat2 ~= nil then
            crownSeat2 = crownSeat2.attachment
        end

        if crownSeat2 then
            return crownSeat2.WorldCFrame * crownSeatAttachment.CFrame:Inverse()
        end
    end

    local Head = p51:FindFirstChild("Head")

    if if Head == nil then Head else Head:IsA("BasePart") then
        local v35 = Head.Position + Vector3.new(0, Head.Size.Y / 2 + t1.CROWN.HEAD_OFFSET, 0)

        return CFrame.new(v35) * p52.CFrame.Rotation
    end

    local Position = p52.Position
    local v36 = Vector3.new(0, t1.CROWN.ROOT_FALLBACK_HEIGHT, 0)

    return CFrame.new(Position + v36) * p52.CFrame.Rotation
end

function self.updateSeatLift(p53, p54, p55, p56, p57, p58) -- line: 818
    -- upvalues: t1 (copy)
    local CROWN = t1.CROWN
    local seatLift = p53.seatLift

    if seatLift and seatLift.character == p54 then
        if not p58 and p57 - seatLift.measuredAt >= CROWN.SEAT_REFRESH then
            local v37 = p53:measureSeatLift(p54, p55, p56)

            seatLift.target = if v37 == nil then seatLift.target else v37
            seatLift.measuredAt = p57
        end

        local v38 = p57 - seatLift.drawnAt

        seatLift.drawnAt = p57
        seatLift.shown = seatLift.shown + (seatLift.target - seatLift.shown) * math.min(1, v38 * CROWN.SEAT_EASE_RATE)

        if math.abs(seatLift.target - seatLift.shown) < 0.001 then
            seatLift.shown = seatLift.target
        end

        return seatLift.shown
    end

    local v42

    if p58 then
        v42 = 0
    else
        v42 = p53:measureSeatLift(p54, p55, p56)

        if v42 == nil then
            v42 = 0
        end
    end

    local t10 = {
        character = p54,
        target = v42,
        shown = v42,
        measuredAt = p57,
        drawnAt = p57
    }

    p53.seatLift = t10

    return t10.shown
end

function self.measureSeatLift(p59, p60, p61, p62) -- line: 859
    -- upvalues: PhysicsService (copy), Workspace (copy), t1 (copy)
    local CROWN = t1.CROWN
    local t11 = {}

    for _, child in p60:GetChildren() do
        if child:IsA("Accessory") then
            local Handle = child:FindFirstChild("Handle")

            if (if Handle == nil then Handle else Handle:IsA("BasePart")) and not (Handle.Transparency >= 0.99) then
                local Attachment = Handle:FindFirstChildWhichIsA("Attachment")
                local v43 = not Attachment

                if not v43 then
                    local v44 = p61:FindFirstChild(Attachment.Name)

                    if v44 ~= nil then
                        v44 = v44:IsA("Attachment")
                    end

                    v43 = not v44
                end

                if not v43 then
                    for _, descendant in child:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 0.99 then
                            table.insert(t11, descendant)
                        end
                    end
                end
            end
        end
    end

    if #t11 == 0 then
        return 0
    end

    local function v45(p63) -- line: 899
        -- upvalues: PhysicsService (copy)
        local CollisionGroup = p63.CollisionGroup

        if CollisionGroup == "" or not CollisionGroup then
            CollisionGroup = "Default"
        end

        return not PhysicsService:CollisionGroupsAreCollidable(CollisionGroup, "Default")
    end

    local v46 = false

    for v47, v48 in t11 do
        local _ = v47 - 1
        local CollisionGroup = v48.CollisionGroup

        if not PhysicsService:CollisionGroupsAreCollidable(CollisionGroup ~= "" and CollisionGroup or "Default", "Default") then
            v46 = true
            break
        end
    end

    if v46 then
        return nil
    end

    local function v49(p64) -- line: 919
        return not p64.CanQuery
    end

    local t12 = {}
    local n1 = 0

    for v50, v51 in t11 do
        local _ = v50 - 1

        if not v51.CanQuery == true then
            n1 += 1
            t12[n1] = v51
        end
    end

    for _, v52 in t12 do
        v52.CanQuery = true
    end

    local v53 = RaycastParams.new()

    v53.FilterType = Enum.RaycastFilterType.Include
    v53.FilterDescendantsInstances = t11

    local v54 = -p59.crownBaseDepth
    local v55 = math.min(p59.crownSize.X, p59.crownSize.Z) * CROWN.SEAT_RIM_SHARE
    local v56 = v54 + CROWN.SEAT_MAX_LIFT + p59.crownSize.Y + 1
    local v58 = p62:VectorToWorldSpace((Vector3.new(0, -(v56 - v54 + 1), 0)))
    local t13 = {}
    local n2 = 0
    local v59 = false

    while true do
        if v59 then
            n2 += 1
        else
            v59 = true
        end

        if not (n2 < CROWN.SEAT_RAYS) then
            break
        end

        local v60 = n2 / CROWN.SEAT_RAYS * 2 * 3.141592653589793
        local v64 = Workspace:Raycast(p62:PointToWorldSpace((Vector3.new(v55 * math.cos(v60), v56, v55 * math.sin(v60)))), v58, v53)

        table.insert(t13, if v64 then math.max(v54, p62:PointToObjectSpace(v64.Position).Y) else v54)
    end

    for _, v66 in t12 do
        v66.CanQuery = false
    end

    local function v67(p65, p66) -- line: 966
        return p65 < p66
    end

    table.sort(t13, v67)

    local v69 = t13[math.floor(#t13 / 2) + 1]

    if v69 <= v54 then
        return 0
    end

    return (math.min(v69 - v54 + CROWN.SEAT_MARGIN, CROWN.SEAT_MAX_LIFT))
end

function self.findSeatAttachment(_, p68, p69) -- line: 976
    local Head = p68:FindFirstChild("Head")

    if Head ~= nil then
        Head = Head:FindFirstChild(p69)
    end

    if if Head == nil then Head else Head:IsA("Attachment") then
        return Head
    end

    local v71 = p68:FindFirstChild(p69, true)

    return if if v71 == nil then v71 else v71:IsA("Attachment") then v71 else nil
end

function self.updateCrown(p70, p71, p72, p73, p74, p75, p76) -- line: 996
    -- upvalues: t1 (copy)
    if not p70.crown then
        return nil
    end

    local v72 = p70:getCrownSeat(p71, p72, p74, p76)
    local flyStart = p70.flyStart

    if flyStart ~= nil then
        local v74 = (p74 - flyStart) / math.max(t1.CROWN.FLY_TIME, 0.01)

        if v74 < 1 then
            local v75 = 1 - (1 - v74) * (1 - v74)
            local flyFrom = p70.flyFrom

            if flyFrom == nil then
                flyFrom = v72.Position + Vector3.new(0, t1.CROWN.FLY_FALLBACK_HEIGHT, 0)
            end

            local v79 = flyFrom:Lerp(v72.Position, v75) + Vector3.new(0, math.sin(3.141592653589793 * v74) * t1.CROWN.FLY_ARC, 0)
            local v80 = CFrame.Angles(0, (1 - v75) * t1.CROWN.FLY_SPINS * 2 * 3.141592653589793, 0)

            v72 = CFrame.new(v79) * v72.Rotation * v80

            local CORONATION_START_SCALE = t1.CROWN.CORONATION_START_SCALE

            p70:setCrownScale(CORONATION_START_SCALE + (1 - CORONATION_START_SCALE) * v75)
        else
            p70.flyStart = nil
            p70.flyFrom = nil
            p70:setCrownScale(1)
            p70:onCrownLanded(p75)
        end
    end

    for _, v81 in p70.crownParts do
        local offset = v81.offset

        v81.part.CFrame = v72 * offset
    end

    if p73 >= 3 and #p70.icicles == 0 and p70.flyStart == nil then
        p70:addIcicles()
    elseif p73 < 3 and #p70.icicles ~= 0 then
        p70:removeIcicles()
    end

    for _, v82 in p70.icicles do
        local offset = v82.offset

        v82.part.CFrame = v72 * offset
    end

    p70:setCrownHidden(p75)
    p70:setCrownFlashing(p74 < p70.beamFlashUntil or p70.flyStart ~= nil)
end

function self.setCrownScale(p77, p78) -- line: 1049
    if p78 == p77.crownScale then
        return nil
    end

    p77.crownScale = p78

    local v83 = p78 == 1

    for _, v84 in p77.crownParts do
        local v85 = if v83 then v84.baseSize else v84.baseSize * p78

        v84.part.Size = v85

        if v83 then
            v84.offset = v84.baseOffset
        else
            v84.offset = v84.baseOffset.Rotation + v84.baseOffset.Position * p78
        end
    end

    for _, v86 in p77.crownMeshes do
        if v86.mesh.MeshType == Enum.MeshType.FileMesh then
            local v87 = if v83 then v86.baseScale else v86.baseScale * p78

            v86.mesh.Scale = v87
        end

        local v88 = if v83 then v86.baseOffset else v86.baseOffset * p78

        v86.mesh.Offset = v88
    end
end

function self.onCrownLanded(p79, p80) -- line: 1100
    if not p79.landPending then
        return nil
    end

    p79.landPending = false

    if p80 then
        p79:startLandFlash()
    end
end

function self.startLandFlash(p81) -- line: 1109
    -- upvalues: make (copy), Players (copy), ClientStore (copy), images (copy), t1 (copy)
    p81:removeLandFlash()

    if ClientStore:getState().Settings.enable_on_screen_effects == false then
        return nil
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local v89 = make("ImageLabel", {
        Name = "Flash",
        BackgroundTransparency = 1,
        Image = images.effects.overlays.vignette_overlay,
        ImageColor3 = t1.CROWN.LAND_FLASH_COLOR,
        ImageTransparency = t1.CROWN.LAND_FLASH_TRANSPARENCY,
        Size = UDim2.fromScale(1, 1)
    })

    p81.landFlash = {
        gui = make("ScreenGui", {
            Name = "WinterCrownCoronationFlash",
            IgnoreGuiInset = true,
            ResetOnSpawn = false,
            DisplayOrder = -1,
            Children = { v89 },
            Parent = PlayerGui
        }),
        image = v89,
        start = os.clock()
    }
end

function self.updateLandFlash(p82, p83) -- line: 1140
    -- upvalues: t1 (copy)
    local landFlash = p82.landFlash

    if not landFlash then
        return nil
    end

    local v91 = (p83 - landFlash.start) / math.max(t1.CROWN.LAND_FLASH_TIME, 0.01)

    if v91 >= 1 then
        p82:removeLandFlash()

        return nil
    end

    local LAND_FLASH_TRANSPARENCY = t1.CROWN.LAND_FLASH_TRANSPARENCY

    landFlash.image.ImageTransparency = LAND_FLASH_TRANSPARENCY + (1 - LAND_FLASH_TRANSPARENCY) * v91 * v91
end

function self.removeLandFlash(p84) -- line: 1153
    local landFlash = p84.landFlash

    if landFlash ~= nil then
        landFlash.gui:Destroy()
    end

    p84.landFlash = nil
end

function self.setCrownHidden(p85, p86) -- line: 1160
    if p86 == p85.crownHidden then
        return nil
    end

    p85.crownHidden = p86

    local v92 = if p86 then 1 else 0

    for _, v93 in p85.crownParts do
        v93.part.LocalTransparencyModifier = v92
    end

    for _, v94 in p85.icicles do
        v94.part.LocalTransparencyModifier = v92
    end

    for _, v95 in p85.crownEmitters do
        v95.Enabled = not p86

        if p86 then
            v95:Clear()
        end
    end
end

function self.setCrownFlashing(p87, p88) -- line: 1179
    -- upvalues: t1 (copy)
    if p88 == p87.crownFlashing then
        return nil
    end

    p87.crownFlashing = p88

    for _, v96 in p87.crownSurfaces do
        local surface = v96.surface

        if p88 then
            surface.Color = t1.CROWN.FLASH_COLOR
        else
            surface.Color = v96.baseColor
        end
    end
end

function self.addIcicles(p89) -- line: 1189
    -- upvalues: GameQueryUtil (copy), ReplicatedStorage (copy), t1 (copy)
    local crown = p89.crown

    if not crown then
        return nil
    end

    local v97 = ReplicatedStorage.Assets.Effects.BhaaSpike:FindFirstChildWhichIsA("MeshPart", true)

    if not v97 then
        return nil
    end

    local ICICLE_LENGTH = t1.CROWN.ICICLE_LENGTH
    local v98 = ICICLE_LENGTH * t1.CROWN.ICICLE_WIDTH_RATIO
    local v99 = math.max(p89.crownSize.X, p89.crownSize.Z) * t1.CROWN.ICICLE_RIM_FRACTION
    local v100 = p89.crownSize.Y * t1.CROWN.ICICLE_DROP_FRACTION
    local n3 = 0
    local v101 = false

    while true do
        if v101 then
            n3 += 1
        else
            v101 = true
        end

        if not (n3 < t1.CROWN.ICICLE_COUNT) then
            break
        end

        local v102 = n3 / t1.CROWN.ICICLE_COUNT * 2 * 3.141592653589793
        local clone = v97:Clone()

        clone:ClearAllChildren()
        clone.Size = Vector3.new(v98, ICICLE_LENGTH, v98)
        clone.Material = Enum.Material.Glass
        clone.Transparency = t1.CROWN.ICICLE_TRANSPARENCY
        clone.Anchored = true
        clone.CanCollide = false
        clone.CanTouch = false
        clone.CanQuery = false
        clone.CastShadow = false
        clone.Color = t1.CROWN.ICICLE_COLOR
        clone.LocalTransparencyModifier = p89.crownHidden and 1 or 0
        GameQueryUtil:setQueryIgnored(clone, true)
        clone.Parent = crown

        local v103 = CFrame.new(math.cos(v102) * v99, -v100, math.sin(v102) * v99) * CFrame.Angles(3.141592653589793, 0, 0)

        table.insert(p89.icicles, {
            part = clone,
            offset = v103
        })
    end
end

function self.removeIcicles(p90) -- line: 1242
    for _, v104 in p90.icicles do
        v104.part:Destroy()
    end

    p90.icicles = {}
end

function self.createAura(p91, p92) -- line: 1248
    -- upvalues: GameQueryUtil (copy), CollectionService (copy), ReplicatedStorage (copy), WinterCrownVisibility (copy), capParticleRates (copy), t1 (copy)
    local aura = p91.aura

    if aura ~= nil then
        aura:Destroy()
    end

    local clone = ReplicatedStorage.Assets.Effects.FrostHammerAura:Clone()

    clone.Name = "WinterCrownAura"
    clone.Anchored = true
    clone.CanCollide = false
    clone.CanTouch = false
    clone.CanQuery = false
    clone.CastShadow = false

    local v105 = math.max(clone.Size.X, clone.Size.Z)

    if v105 > 0 then
        local v106 = WinterCrownVisibility.AURA_RADIUS * 2 / v105

        clone.Size = Vector3.new(clone.Size.X * v106, clone.Size.Y, clone.Size.Z * v106)
    end

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.LockedToPart = false
            descendant.VelocityInheritance = 0
        end
    end

    local Descendants = clone:GetDescendants()

    local function v109(p93) -- line: 1272
        return p93:IsA("ParticleEmitter")
    end

    local t15 = {}
    local n4 = 0

    for v110, v111 in Descendants do
        local _ = v110 - 1

        if v111:IsA("ParticleEmitter") == true then
            n4 += 1
            t15[n4] = v111
        end
    end

    capParticleRates(t15, t1.AURA.PARTICLE_CAP)

    if p91.lowVfx then
        for _, v112 in t15 do
            v112.Rate *= t1.FROST.LOW_VFX_RATE_MULTIPLIER
        end
    end

    GameQueryUtil:setQueryIgnored(clone, true)
    clone.Parent = p91.folder

    if p92 then
        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("ParticleEmitter") and descendant.Enabled then
                CollectionService:AddTag(descendant, "FirstPersonHidden")
            end
        end
    end

    p91.aura = clone
    p91.auraAngle = 0
end

function self.updateAura(p94, p95, p96, p97) -- line: 1305
    -- upvalues: t1 (copy)
    local aura = p94.aura

    if not aura then
        return nil
    end

    p94.auraAngle = (p94.auraAngle + p97 * t1.AURA.SPIN_SPEED) % 6.283185307179586

    local v114 = p95.Position - Vector3.new(0, p96.HipHeight + p95.Size.Y / 2 - t1.AURA.FEET_LIFT, 0)

    aura.CFrame = CFrame.new(v114) * CFrame.Angles(0, p94.auraAngle, 0)
end

function self.updateCape(p98, p99, p100) -- line: 1318
    -- upvalues: ReplicatedStorage (copy), AccessoryUtil (copy), WeldUtil (copy), t1 (copy)
    if p98.capeCharacter ~= p99 or p100 then
        p98:removeCape()
    end

    if p100 then
        p98.capeCharacter = nil

        return nil
    end

    if p98.capeCharacter == p99 then
        return nil
    end

    p98.capeCharacter = p99

    local clone = ReplicatedStorage.Assets.Misc.LuckyBlockHeroCape:Clone()
    local Handle = clone:FindFirstChild("Handle")
    local v115 = if Handle == nil then Handle else Handle:FindFirstChildWhichIsA("Attachment")

    if Handle ~= nil then
        Handle = Handle:IsA("BasePart")
    end

    if not Handle or not v115 or not p99:FindFirstChild(v115.Name, true) then
        clone:Destroy()

        return nil
    end

    clone.Name = "WinterCrownCape"
    clone:SetAttribute("NoArmorHide", true)

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Color = t1.CAPE.COLOR
            descendant.Material = t1.CAPE.MATERIAL
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.Massless = true

            if descendant:IsA("MeshPart") then
                descendant.TextureID = ""
            end
        elseif descendant:IsA("SpecialMesh") then
            descendant.TextureId = ""
        end
    end

    AccessoryUtil:addAccessory(p99, clone)

    if clone.Parent == p99 then
        WeldUtil:weldAccessory(p99, clone)
    end

    p98.cape = clone
end

function self.removeCape(p101) -- line: 1373
    local cape = p101.cape

    if cape ~= nil then
        cape:Destroy()
    end

    p101.cape = nil
end

function self.updateOutline(p102, p103, p104, p105, p106) -- line: 1380
    -- upvalues: Players (copy), WinterCrownFrostbite (copy), t1 (copy)
    local LocalPlayer = Players.LocalPlayer
    local v116 = p102:getLocalTeamId()
    local v117 = LocalPlayer.UserId ~= p102.kingUserId and not (v116 ~= nil and v116 == p102.kingTeamId)

    v117 = v117 and not p102.ending and not p102:isDropping()

    local v118 = if p104 then 1
        elseif WinterCrownFrostbite.MAX <= p105 then if v117 then t1.OUTLINE.STATUE_FILL_TRANSPARENCY_ON_TOP else t1.OUTLINE.STATUE_FILL_TRANSPARENCY
        elseif not (p106 < p102.shimmerUntil) then 1
        elseif v117 then t1.OUTLINE.SHIMMER_FILL_TRANSPARENCY_ON_TOP
        else t1.OUTLINE.SHIMMER_FILL_TRANSPARENCY
    local crown = p102.crown

    if crown ~= nil then
        crown = crown:FindFirstChild("Handle")
    end

    p102:applyOutline({
        enabled = v117 or v118 < 1,
        alwaysOnTop = v117,
        outlineTransparency = v117 and 0 or 1,
        fillTransparency = v118,
        adornee = if not (p104 and v117 and crown) then p103 else crown
    })
end

function self.applyOutline(p107, p108) -- line: 1407
    local outlineState = p107.outlineState

    if p108.adornee ~= outlineState.adornee then
        p107.outline.Adornee = p108.adornee
    end

    if p108.alwaysOnTop ~= outlineState.alwaysOnTop then
        local outline = p107.outline

        if p108.alwaysOnTop then
            outline.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        else
            outline.DepthMode = Enum.HighlightDepthMode.Occluded
        end
    end

    if p108.outlineTransparency ~= outlineState.outlineTransparency then
        p107.outline.OutlineTransparency = p108.outlineTransparency
    end

    if p108.fillTransparency ~= outlineState.fillTransparency then
        p107.outline.FillTransparency = p108.fillTransparency
    end

    if p108.enabled ~= outlineState.enabled then
        p107.outline.Enabled = p108.enabled
    end

    p107.outlineState = p108
end

function self.updatePointer(p109, p110, p111, p112) -- line: 1426
    -- upvalues: Players (copy), BedwarsImageId (copy), WinterCrownUtil (copy), t1 (copy)
    local LocalPlayer = Players.LocalPlayer
    local CROWN_SOLID = BedwarsImageId.CROWN_SOLID
    local GROUND_COLOR = t1.POINTER.GROUND_COLOR
    local ENEMY_COLOR, v119

    if p110 and not p109.ending and p109.kingUserId ~= LocalPlayer.UserId then
        local kingTeamColor = if p109.kingTeamId == nil then nil else p109.kingTeamColor
        local v120 = p109:getLocalTeamId()
        local v121 = false

        if v120 ~= nil then
            if v120 == p109.kingTeamId then
                v121 = true
            else
                ENEMY_COLOR = kingTeamColor or t1.POINTER.ENEMY_COLOR
            end
        else
            ENEMY_COLOR = kingTeamColor or t1.POINTER.ENEMY_COLOR
        end

        if v121 then
            CROWN_SOLID = BedwarsImageId.SHIELD
            ENEMY_COLOR = kingTeamColor or t1.POINTER.PROTECT_COLOR
            v119 = "protect"
        else
            v119 = "enemy"
        end
    else
        ENEMY_COLOR = GROUND_COLOR

        if p111 then
            v119 = "ground"
        end
    end

    local v122

    if v119 == "enemy" then
        v122 = p109:getEnemyPointerTransparency()
    else
        p109.kingOnScreen = false
        v122 = 0
        p109.kingClose = false
    end

    p109.pointer:setTransparency(v122)
    p109.pointer:set(v119, CROWN_SOLID, ENEMY_COLOR)

    if v119 == nil then
        return nil
    end

    p109.pointer:setLocked(v119 == "ground" and p112 < WinterCrownUtil.getLockedUntil(LocalPlayer))
end

function self.getEnemyPointerTransparency(p113) -- line: 1460
    -- upvalues: Players (copy), Workspace (copy), t1 (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        p113.kingOnScreen = p113:isFocusOnScreen(CurrentCamera, p113.kingOnScreen)
    else
        p113.kingOnScreen = false
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    local v123 = if Character ~= nil then Character elseif CurrentCamera == nil then CurrentCamera else CurrentCamera.CFrame.Position
    local v124 = t1.POINTER.CLOSE_RANGE + (if p113.kingClose then t1.POINTER.CLOSE_HYSTERESIS else 0)

    if v123 ~= nil then
        local focusPosition = p113.focus.Position
        local v125 = v123.X - focusPosition.X
        local v126 = v123.Z - focusPosition.Z

        p113.kingClose = math.sqrt(v125 * v125 + v126 * v126) <= v124
    else
        p113.kingClose = false
    end

    if not p113.kingOnScreen then
        return 0
    end

    local v128 = if p113.kingClose then t1.POINTER.CLOSE_TRANSPARENCY else 0

    if p113.isTouch then
        v128 = math.max(v128, t1.POINTER.TOUCH_ON_SCREEN_TRANSPARENCY)
    end

    return v128
end

function self.isFocusOnScreen(p114, p115, p116) -- line: 1490
    -- upvalues: GuiService (copy), t1 (copy)
    local v129 = p115:WorldToViewportPoint(p114.focus.Position)

    if v129.Z <= 0 then
        return false
    end

    local ViewportSize = p115.ViewportSize
    local v130 = t1.POINTER.EDGE_BORDER + (if p116 then 0 else t1.POINTER.EDGE_HYSTERESIS)
    local v131 = math.min(ViewportSize.X, ViewportSize.Y) * v130
    local GuiInset = GuiService:GetGuiInset()

    if v131 <= v129.X and v129.X <= ViewportSize.X - v131 and v129.Y >= GuiInset.Y + v131 then
        return v129.Y <= ViewportSize.Y - v131
    end

    return false
end

function self.watchLocalCharacter(p117, p118) -- line: 1501
    -- upvalues: WinterCrownCharacterAttribute (copy)
    if p117.destroyed then
        return nil
    end

    local localFrostbiteConnection = p117.localFrostbiteConnection

    if localFrostbiteConnection ~= nil then
        localFrostbiteConnection:Disconnect()
    end

    p117.localFrostbiteConnection = if p118 == nil then p118 else p118:GetAttributeChangedSignal(WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE):Connect(function() -- line: 1511
        -- upvalues: p117 (copy)
        return p117:updateFrostbiteBar()
    end)
    p117:updateFrostbiteBar()
end

function self.updateFrostbiteBar(p119) -- line: 1518
    -- upvalues: Flamework (copy), Maid (copy), src (copy), Players (copy), WinterCrownCharacterAttribute (copy), WinterCrownFrostbiteBar (copy), t1 (copy)
    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character
    local v133 = if Character == nil then Character else Character:GetAttribute(WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE)
    local v134 = if Character == nil then Character else Character:FindFirstChildOfClass("Humanoid")
    local v135 = p119.kingUserId ~= 0 and p119.kingUserId == LocalPlayer.UserId
    local v136 = type(v133) == "number" and v133 > 0
    local v137 = not p119.destroyed and not p119.ending and (v135 or v136)

    if v137 then
        local v138 = if v134 == nil then v134 else v134.Health

        if v138 == nil then
            v138 = 0
        end

        v137 = v138 > 0
    end

    if not (v137 and Character and v134) then
        p119:unmountFrostbiteBar()

        return nil
    end

    local frostbiteBar = p119.frostbiteBar

    if frostbiteBar ~= nil then
        frostbiteBar = frostbiteBar.character
    end

    if frostbiteBar == Character then
        return nil
    end

    p119:unmountFrostbiteBar()

    local v139 = Maid.new()

    v139:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(WinterCrownFrostbiteBar, {
        character = Character,
        tuning = t1.FROSTBITE_BAR
    })))
    v139:GiveTask(v134.Died:Connect(function() -- line: 1564
        -- upvalues: p119 (copy)
        return p119:unmountFrostbiteBar()
    end))
    p119.frostbiteBar = {
        character = Character,
        maid = v139
    }
end

function self.unmountFrostbiteBar(p120) -- line: 1572
    local frostbiteBar = p120.frostbiteBar

    p120.frostbiteBar = nil

    if frostbiteBar ~= nil then
        frostbiteBar.maid:DoCleaning()
    end
end

function self.playFrostbiteStageSound(p121, p122, p123) -- line: 1580
    -- upvalues: Players (copy), WinterCrownWorldSoundPriority (copy), getWinterCrownSounds (copy), t1 (copy), t2 (copy)
    local v140 = #t2
    local _math = math
    local v141 = if p123 == nil then 1 else p123
    local v142 = _math.max(1, v141)
    local v143 = t2[math.min(v142, v140) - 1 + 1]
    local v145 = 1 + math.max(0, v142 - v140) * t1.SOUND.STAGE_EXTRA_PITCH

    if p122 == Players.LocalPlayer then
        getWinterCrownSounds():playOwn(v143, {
            volumeMultiplier = t1.SOUND.STAGE_VOLUME,
            playbackSpeedMultiplier = v145
        })

        return nil
    end

    getWinterCrownSounds():play(v143, WinterCrownWorldSoundPriority.NORMAL, {
        position = p121:getKingRootPosition(),
        rollOffMaxDistance = t1.SOUND.ROLL_OFF_MAX_DISTANCE,
        volumeMultiplier = t1.SOUND.STAGE_VOLUME,
        playbackSpeedMultiplier = v145
    })
end

function self.playResolveSound(_, p125) -- line: 1604
    -- upvalues: Players (copy), GameSound (copy), getWinterCrownSounds (copy), t1 (copy)
    if p125 ~= Players.LocalPlayer then
        return nil
    end

    getWinterCrownSounds():playOwn(GameSound.SHATTER_STRIKE_ENCHANT_APPLY, {
        volumeMultiplier = t1.SOUND.RESOLVE_VOLUME
    })
end

function self.playSound(_, p127, p128, p129) -- line: 1612
    -- upvalues: WinterCrownWorldSoundPriority (copy), getWinterCrownSounds (copy), t1 (copy)
    getWinterCrownSounds():play(p127, WinterCrownWorldSoundPriority.NORMAL, {
        position = p128,
        rollOffMaxDistance = t1.SOUND.ROLL_OFF_MAX_DISTANCE,
        volumeMultiplier = p129
    })
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 1624
        return "WinterCrownKingController"
    end,
    __index = KnitController
})

self2.__index = self2

function self2.new(...) -- line: 1630
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p130) -- line: 1634
    -- upvalues: KnitController (copy), WinterCrownAnchorWatch (copy)
    KnitController.constructor(p130)
    p130.Name = "WinterCrownKingController"
    p130.anchorWatch = WinterCrownAnchorWatch.new(function(p131) -- line: 1637
        -- upvalues: p130 (copy)
        return p130:bindAnchor(p131)
    end, function() -- line: 1639
        -- upvalues: p130 (copy)
        local session = p130.session

        if session ~= nil then
            session = session:destroy()
        end

        return session
    end)
end

function self2.KnitStart(p132) -- line: 1647
    -- upvalues: KnitController (copy), default2 (copy), WinterCrownKingMemory (copy), t1 (copy)
    KnitController.KnitStart(p132)
    WinterCrownKingMemory.setGraceSeconds(t1.KILL_FEED_GRACE)
    p132.anchorWatch:start()
    default2.Client:Get("WinterCrownEffect"):Connect(function(p133) -- line: 1651
        -- upvalues: p132 (copy)
        local session = p132.session

        if session ~= nil then
            session = session:onEffect(p133)
        end

        return session
    end)
end

function self2.bindAnchor(p134, p135) -- line: 1659
    -- upvalues: default (copy), WinterCrownAttribute (copy), WinterCrownState (copy), self (copy)
    if p135:GetAttribute(WinterCrownAttribute.WINTER_CROWN_STATE) == WinterCrownState.ENDED then
        return nil
    end

    default.Info("[WinterCrown] King visuals started.")
    p134.session = self.new(p135, function(p136) -- line: 1664
        -- upvalues: p134 (copy)
        if p134.session == p136 then
            p134.session = nil
        end
    end)
end

KnitClient.CreateController(self2.new())

return {
    KING_VISUALS_LOCAL_TUNING = t1
}
