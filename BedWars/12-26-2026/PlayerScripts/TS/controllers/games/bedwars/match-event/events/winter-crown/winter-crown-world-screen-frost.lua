-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local WinterCrownBlizzard, WinterCrownFrostbite = v1.WinterCrownBlizzard, v1.WinterCrownFrostbite
local WinterCrownCharacterAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types").WinterCrownCharacterAttribute
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local t1 = {
    {
        rotation = 0,
        anchor = Vector2.new(0, 0),
        image = images.effects.overlays.winter_crown_frost_corner_a
    },
    {
        rotation = 90,
        anchor = Vector2.new(1, 0),
        image = images.effects.overlays.winter_crown_frost_corner_b
    },
    {
        rotation = 180,
        anchor = Vector2.new(1, 1),
        image = images.effects.overlays.winter_crown_frost_corner_a
    },
    {
        rotation = 270,
        anchor = Vector2.new(0, 1),
        image = images.effects.overlays.winter_crown_frost_corner_b
    }
}
local v2 = Vector2.new(656, 656)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 42
        return "WinterCrownWorldScreenFrost"
    end
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 51
    -- upvalues: KnitClient (copy), images (copy)
    p1.context = p2
    p1.strength = 0
    p1.cornerStrength = 0
    p1.frostParticles = false
    p1.iceParticles = false
    KnitClient.Controllers.PreloadController:runPreload({
        imageIds = {
            images.effects.overlays.winter_crown_frost_corner_a,
            images.effects.overlays.winter_crown_frost_corner_b
        }
    })
end

function self.update(p3, p4, p5) -- line: 62
    -- upvalues: Players (copy), WinterCrownBlizzard (copy), WinterCrownFrostbite (copy), WinterCrownCharacterAttribute (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local SCREEN_FROST = p3.context.tuning.SCREEN_FROST
    local Character = Players.LocalPlayer.Character
    local v5 = if Character == nil then Character else Character:FindFirstChildOfClass("Humanoid")
    local v6 = Character ~= nil and v5 ~= nil and v5.Health > 0
    local v7, v8, v9, v10

    if Character ~= nil then
        if v6 then
            v7 = StatusEffectUtil:getStacks(Character, StatusEffectType.WINTER_CROWN_FREEZING)

            local Attribute = Character:GetAttribute(WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE)

            v8 = if type(Attribute) == "number" then Attribute / WinterCrownFrostbite.MAX else 0

            local v14 = math.max(math.clamp(p5, 0, 1), (math.clamp(v7 / WinterCrownBlizzard.STACKS_TO_BRITTLE, 0, 1)))

            v9 = math.max(v14, math.clamp(v8, 0, 1) * SCREEN_FROST.FROSTBITE_MAX_STRENGTH)
            v10 = math.max(v14, math.clamp(v8, 0, 1) * SCREEN_FROST.CORNER_FROSTBITE_MAX_STRENGTH)
        else
            v9 = 0
            v10 = 0
        end
    else
        v9 = 0
        v10 = 0
    end

    p3.strength = p3:ease(p3.strength, v9, p4)
    p3.cornerStrength = math.min(p3:ease(p3.cornerStrength, v10, p4), p3.strength)
    p3:updateImage()
    p3:updateParticles(v6, p5 > 0)
    p3:updateLoop(v6)
end

function self.destroy(p6) -- line: 87
    -- upvalues: KnitClient (copy), VignetteType (copy)
    local overlay = p6.overlay

    if overlay ~= nil then
        overlay.gui:Destroy()
    end

    p6.overlay = nil

    if p6.frostParticles then
        KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.WINTER_CROWN_FROST)
    end

    if p6.iceParticles then
        KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.WINTER_CROWN_ICE)
    end

    p6.frostParticles = false
    p6.iceParticles = false

    local loop = p6.loop

    if loop ~= nil then
        loop:Destroy()
    end

    p6.loop = nil
    p6.strength = 0
    p6.cornerStrength = 0
end

function self.ease(p7, p8, p9, p10) -- line: 109
    local SCREEN_FROST = p7.context.tuning.SCREEN_FROST

    if p8 < p9 then
        return (math.min(p9, p8 + SCREEN_FROST.FADE_IN_SPEED * p10))
    end

    return (math.max(p9, p8 - SCREEN_FROST.FADE_OUT_SPEED * p10))
end

function self.updateImage(p11) -- line: 113
    -- upvalues: Players (copy), ClientStore (copy), images (copy), t1 (copy), v2 (copy)
    local SCREEN_FROST = p11.context.tuning.SCREEN_FROST

    if ClientStore:getState().Settings.enable_on_screen_effects == false or p11.strength <= 0 then
        local overlay = p11.overlay

        if overlay ~= nil then
            overlay.gui:Destroy()
        end

        p11.overlay = nil

        return nil
    end

    if not p11.overlay then
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if not PlayerGui then
            return nil
        end

        local ScreenGui = Instance.new("ScreenGui")

        ScreenGui.Name = "WinterCrownScreenFrost"
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None
        ScreenGui.ResetOnSpawn = false
        ScreenGui.DisplayOrder = -1

        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Image = images.effects.overlays.vignette_overlay
        ImageLabel.ImageColor3 = p11.context.tuning.ICE_GLOW_COLOR
        ImageLabel.ImageTransparency = 1
        ImageLabel.Size = UDim2.fromScale(1, 1)
        ImageLabel.Parent = ScreenGui

        local function v20(p12) -- line: 143
            -- upvalues: ScreenGui (copy), v2 (copy)
            local ImageLabel = Instance.new("ImageLabel")

            ImageLabel.Name = "Corner"
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.Image = p12.image
            ImageLabel.ImageRectSize = v2
            ImageLabel.ImageTransparency = 1
            ImageLabel.AnchorPoint = p12.anchor
            ImageLabel.Position = UDim2.fromScale(p12.anchor.X, p12.anchor.Y)
            ImageLabel.Rotation = p12.rotation
            ImageLabel.Size = UDim2.fromOffset(0, 0)
            ImageLabel.ZIndex = 2
            ImageLabel.Parent = ScreenGui

            return ImageLabel
        end

        local v22 = table.create(#t1)

        for v23, v24 in t1 do
            v22[v23] = v20(v24, v23 - 1, t1)
        end

        ScreenGui.Parent = PlayerGui
        p11.overlay = {
            gui = ScreenGui,
            image = ImageLabel,
            corners = v22
        }
    end

    p11.overlay.image.ImageTransparency = 1 - (1 - SCREEN_FROST.IMAGE_TRANSPARENCY) * p11.strength

    local cornerStrength = p11.cornerStrength
    local AbsoluteSize = p11.overlay.gui.AbsoluteSize
    local v26 = math.min(AbsoluteSize.Y, AbsoluteSize.X / 2 / (SCREEN_FROST.CORNER_SIZE_BASE + SCREEN_FROST.CORNER_SIZE_GROWTH)) * (SCREEN_FROST.CORNER_SIZE_BASE + SCREEN_FROST.CORNER_SIZE_GROWTH * cornerStrength) * 0.640625
    local v28 = math.clamp(cornerStrength / SCREEN_FROST.CORNER_FULL_FROM, 0, 1) * (SCREEN_FROST.CORNER_OPACITY_BASE + SCREEN_FROST.CORNER_OPACITY_GROWTH * cornerStrength)

    for _, v29 in p11.overlay.corners do
        v29.Size = UDim2.fromOffset(v26, v26)
        v29.ImageTransparency = 1 - v28
    end
end

function self.updateParticles(p13, p14, p15) -- line: 184
    -- upvalues: KnitClient (copy), VignetteType (copy)
    local SCREEN_FROST = p13.context.tuning.SCREEN_FROST
    local VignetteController = KnitClient.Controllers.VignetteController
    local v30 = p14 and not p13.context.lowVfx
    local v31 = v30 and p13.strength >= (if p13.frostParticles then SCREEN_FROST.PARTICLES_OFF_BELOW else SCREEN_FROST.PARTICLES_FROM)

    if v31 then
        VignetteController:createVignette(VignetteType.WINTER_CROWN_FROST, {
            transparencyMultiplier = function() -- transparencyMultiplier | line: 191
                -- upvalues: p13 (copy)
                return p13:getParticleMultiplier()
            end,
            maxRate = SCREEN_FROST.PARTICLE_MAX_RATE
        })
    elseif p13.frostParticles then
        VignetteController:destroyVignette(VignetteType.WINTER_CROWN_FROST)
    end

    p13.frostParticles = v31

    local v32 = v30 and p15

    if v32 then
        VignetteController:createVignette(VignetteType.WINTER_CROWN_ICE, {
            maxRate = SCREEN_FROST.PARTICLE_MAX_RATE
        })
    elseif p13.iceParticles then
        VignetteController:destroyVignette(VignetteType.WINTER_CROWN_ICE)
    end

    p13.iceParticles = v32
end

function self.getParticleMultiplier(p16) -- line: 210
    local SCREEN_FROST = p16.context.tuning.SCREEN_FROST
    local v34 = math.clamp((p16.strength - SCREEN_FROST.PARTICLES_FROM) / (1 - SCREEN_FROST.PARTICLES_FROM), 0, 1)

    return SCREEN_FROST.PARTICLE_FAINT_MULTIPLIER + (1 - SCREEN_FROST.PARTICLE_FAINT_MULTIPLIER) * v34
end

function self.updateLoop(p17, p18) -- line: 215
    -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
    local SCREEN_FROST = p17.context.tuning.SCREEN_FROST

    if not p18 or p17.strength <= SCREEN_FROST.LOOP_FROM then
        if p17.loop and (not p18 or p17.strength <= 0) then
            p17.loop:Destroy()
            p17.loop = nil
        elseif p17.loop then
            p17.loop:setProperty("Volume", SCREEN_FROST.LOOP_VOLUME * p17.strength)
        end

        return nil
    elseif p17.loop == nil then
        p17.loop = AudioManager:playAudio(GameSound.WINTER_BOSS_FROST_LOOP, {
            looped = true,
            volumeMultiplier = 0,
            category = AudioCategory.EFFECTS
        })
    end

    p17.loop:setProperty("Volume", SCREEN_FROST.LOOP_VOLUME * p17.strength)
end

return {
    WinterCrownWorldScreenFrost = self
}
