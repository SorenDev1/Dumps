-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, GuiService, Players, ReplicatedStorage = services.Debris, services.GuiService, services.Players, services.ReplicatedStorage
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = 3 * BLOCK_SIZE
local n1 = 0
local overlays = images.effects.overlays
local t1 = {
    {
        rotation = 0,
        anchor = Vector2.new(0, 0),
        image = overlays.winter_crown_frost_corner_a
    },
    {
        rotation = 90,
        anchor = Vector2.new(1, 0),
        image = overlays.winter_crown_frost_corner_b
    },
    {
        rotation = 180,
        anchor = Vector2.new(1, 1),
        image = overlays.winter_crown_frost_corner_a
    },
    {
        rotation = 270,
        anchor = Vector2.new(0, 1),
        image = overlays.winter_crown_frost_corner_b
    }
}

local function preloadGlacialRoarEffects() -- line: 41
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), AnimationType (copy), BedwarsImageId (copy), GameSound (copy), overlays (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = { AnimationType.YETI_ROAR },
        sounds = { GameSound.YETI_ROAR },
        instances = {
            ReplicatedStorage.Assets.Effects.SnowBlast,
            ReplicatedStorage.Assets.Effects.SnowballHit
        },
        imageIds = {
            BedwarsImageId.EYE_SLASH_SOLID,
            overlays.vignette_overlay,
            overlays.winter_crown_frost_corner_a,
            overlays.winter_crown_frost_corner_b
        }
    })
end

local function playGlacialRoarBreath(p1, p2) -- line: 49
    -- upvalues: Debris (copy), ReplicatedStorage (copy), Workspace (copy)
    local Head = p1:FindFirstChild("Head")
    local CurrentCamera = Workspace.CurrentCamera

    if not (if Head == nil then Head else Head:IsA("BasePart")) or not CurrentCamera or (CurrentCamera.CFrame.Position - Head.Position).Magnitude < 2 then
        return nil
    end

    local Dust = ReplicatedStorage.Assets.Effects.SnowballHit.Attachment:FindFirstChild("Dust")

    if not (if Dust == nil then Dust else Dust:IsA("ParticleEmitter")) then
        return nil
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, -0.16, -Head.Size.Z / 2 - 0.35)
    Attachment.Parent = Head
    Debris:AddItem(Attachment, 0.6)

    local clone = Dust:Clone()

    clone.Enabled = false
    clone.EmissionDirection = Enum.NormalId.Front
    clone.SpreadAngle = Vector2.new(14, 14)
    clone.Speed = NumberRange.new(10, 15)
    clone.Drag = 4
    clone.Lifetime = NumberRange.new(0.32, 0.5)
    clone.Color = p2 or ColorSequence.new(Color3.fromRGB(231, 252, 255), Color3.fromRGB(126, 214, 255))
    clone.Size = NumberSequence.new(0.6, 2.6)
    clone.Transparency = NumberSequence.new(0.4, 1)
    clone.Parent = Attachment
    clone:Emit(10)
end

local playRoarDebris

local function playGlacialRoarBurst(p3, p4, p5) -- line: 94
    -- upvalues: Debris (copy), ReplicatedStorage (copy), Workspace (copy), playRoarDebris (ref)
    playRoarDebris(p3, nil, p5)

    local SnowBlast = ReplicatedStorage.Assets.Effects.SnowBlast
    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Workspace.Terrain
    Attachment.WorldPosition = p3 - Vector3.new(0, 1.4, 0)
    Debris:AddItem(Attachment, 1.5)

    local v3 = SnowBlast:FindFirstChild("Shockwaves", true)

    if if v3 == nil then v3 else v3:IsA("ParticleEmitter") then
        local clone = v3:Clone()

        clone.Enabled = false
        clone.EmissionDirection = Enum.NormalId.Top
        clone.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        clone.SpreadAngle = Vector2.new(4, 4)
        clone.Speed = NumberRange.new(0.8, 1.8)
        clone.Lifetime = NumberRange.new(0.4, 0.53)
        clone.Color = p5 or ColorSequence.new(Color3.fromRGB(225, 253, 255), Color3.fromRGB(93, 193, 255))
        clone.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.38, p4 * 1.45),
            NumberSequenceKeypoint.new(1, p4 * 2)
        })
        clone.Transparency = NumberSequence.new(0.38, 1)
        clone.Parent = Attachment
        clone:Emit(2)
    end

    local v4 = SnowBlast:FindFirstChild("Snowflake", true)

    if not (if v4 == nil then v4 else v4:IsA("ParticleEmitter")) then
        return
    end

    local clone = v4:Clone()

    if p5 then
        clone.Color = p5
    end

    clone.Enabled = false
    clone.Speed = NumberRange.new(14, 23)
    clone.Drag = 2.5
    clone.Parent = Attachment
    clone:Emit(16)
end

function playRoarDebris(p6, p7, p8) -- line: 139
    -- upvalues: Linear (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy), n1 (ref)
    local CurrentCamera = Workspace.CurrentCamera
    local v5 = CurrentCamera and (CurrentCamera.CFrame.Position - p6).Magnitude > 60
    local v6 = if p7 then if v5 then 6 else 14 elseif v5 then 0 else 5
    local _math = math
    local v7 = if p7 == nil then p7 else #p7

    if v7 == nil then
        v7 = v6
    end

    local v8 = 24 - n1
    local v9 = _math.min(v6, v7, v8)

    if v9 <= 0 then
        return {}
    end

    local t2 = {}
    local t3 = {}
    local t4 = {}
    local t5 = {}
    local v10 = if p7 then 0.7 else 0.45
    local v11 = if p8 == nil then p8 else p8.Keypoints
    local n2 = 0
    local v12 = false

    while true do
        if v12 then
            n2 += 1
        else
            v12 = true
        end

        if not (n2 < v9) then
            break
        end

        local v13 = 6.283185307179586 * n2 / v9
        local v16 = Vector3.new(math.cos(v13), 0, (math.sin(v13)))
        local v17 = if p7 then p7[math.floor(n2 * #p7 / v9) + 1] else p6 + v16 * 2 - Vector3.new(0, 2, 0)
        local v19 = v17 - p6
        local v20 = Vector3.new(v19.X, 0, v19.Z)
        local v21 = if v20.Magnitude > 0.01 then v20.Unit else v16
        local v22 = if p7 then math.random(19, 26) else math.random(14, 20)
        local v23 = if p7 then math.random(28, 34) + math.max(0, v19.Y) else math.random(18, 23)

        table.insert(t4, v17)
        table.insert(t5, v21 * v22 + Vector3.new(0, 1, 0) * v23)

        local Part = Instance.new("Part")

        Part.Name = "blockDebris"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanTouch = false
        Part.CanQuery = false
        Part.CastShadow = false

        if p7 then
            Part.Material = Enum.Material.Snow
        else
            Part.Material = Enum.Material.Ice
        end

        if v11 then
            Part.Color = v11[n2 % #v11 + 1].Value
        elseif p7 then
            Part.Color = Color3.fromRGB(222, 244, 255)
        else
            Part.Color = Color3.fromRGB(131, 215, 255)
        end

        Part.Size = Vector3.new(1, 1, 1) * (if p7 then BLOCK_SIZE * 0.78 else 0.85)
        Part.Position = v17
        Part.Parent = Workspace
        table.insert(t2, Part)
    end

    n1 += v9
    default(v10, Linear, function(p9) -- line: 225
        -- upvalues: v9 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), v10 (copy), Workspace (copy), n1 (ref)
        if p9 >= 1 then
            n1 -= v9

            for _, v26 in t2 do
                v26:Destroy()
            end

            return nil
        end

        local v27 = p9 * v10
        local v28 = Vector3.new(0, 1, 0) * (48 * v27 * v27)
        local n3 = 0
        local v29 = false

        while true do
            if v29 then
                n3 += 1
            else
                v29 = true
            end

            if not (n3 < v9) then
                break
            end

            local v30 = t4[n3 + 1] + t5[n3 + 1] * v27 - v28
            local v31 = CFrame.new(v30)
            local v32 = CFrame.Angles(v27 * (n3 % 5 + 6), v27 * 5, -v27 * (n3 % 7))

            t3[n3 + 1] = v31 * v32

            if p9 > 0.65 then
                t2[n3 + 1].Transparency = (p9 - 0.65) / 0.35
            end
        end

        Workspace:BulkMoveTo(t2, t3, Enum.BulkMoveMode.FireCFrameChanged)
    end)

    return t4
end

local function playYetiNearsight(p10, p11) -- line: 264
    -- upvalues: Linear (copy), Debris (copy), GuiService (copy), Players (copy), Workspace (copy), default (copy), ScreenShakeUtil (copy), ClientStore (copy), v1 (copy), overlays (copy), t1 (copy)
    local CurrentCamera = Workspace.CurrentCamera
    local Character

    if not CurrentCamera or p10 <= 0 or ClientStore:getState().Settings.enable_on_screen_effects == false then
        return nil
    else
        Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end
    end

    if not Character then
        return nil
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui or PlayerGui:FindFirstChild("GlacialRoarFrost") then
        return nil
    elseif not GuiService.ReducedMotionEnabled then
        ScreenShakeUtil.shakeScreenDirection(Vector2.new(0, 1), {
            duration = 0.22,
            cycles = 3,
            magnitude = 0.1 * p11
        })
    end

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "GlacialRoarFrost"
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.DisplayOrder = -1

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Size = UDim2.fromScale(1, 1)
    ImageLabel.Image = overlays.vignette_overlay
    ImageLabel.ImageColor3 = Color3.fromRGB(143, 224, 255)
    ImageLabel.BackgroundColor3 = Color3.fromRGB(200, 240, 255)
    ImageLabel.ImageTransparency = 1
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Parent = ScreenGui

    local v35 = math.min(CurrentCamera.ViewportSize.X, CurrentCamera.ViewportSize.Y) * 0.23

    local function v36(p12) -- line: 301
        -- upvalues: ScreenGui (copy), v35 (copy)
        local anchor, rotation, image = p12.anchor, p12.rotation, p12.image
        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Image = image
        ImageLabel.ImageRectSize = Vector2.new(656, 656)
        ImageLabel.ImageTransparency = 1
        ImageLabel.AnchorPoint = anchor
        ImageLabel.Position = UDim2.fromScale(anchor.X, anchor.Y)
        ImageLabel.Rotation = rotation
        ImageLabel.Size = UDim2.fromOffset(v35, v35)
        ImageLabel.ZIndex = 2
        ImageLabel.Parent = ScreenGui

        return ImageLabel
    end

    local v38 = table.create(#t1)

    for v39, v40 in t1 do
        v38[v39] = v36(v40, v39 - 1, t1)
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

    ColorCorrectionEffect.Name = "GlacialRoarChill"
    ColorCorrectionEffect.Parent = CurrentCamera

    local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect")

    DepthOfFieldEffect.Name = "GlacialRoarNearsight"
    DepthOfFieldEffect.InFocusRadius = v1
    DepthOfFieldEffect.NearIntensity = 0
    DepthOfFieldEffect.FarIntensity = 0
    DepthOfFieldEffect.Parent = CurrentCamera
    ScreenGui.Destroying:Once(function() -- line: 334
        -- upvalues: ColorCorrectionEffect (copy), DepthOfFieldEffect (copy)
        ColorCorrectionEffect:Destroy()
        DepthOfFieldEffect:Destroy()
    end)
    ScreenGui.Parent = PlayerGui
    Debris:AddItem(ScreenGui, p10 + 0.05)

    local v41 = Color3.fromRGB(255, 255, 255)
    local v42 = Color3.fromRGB(199, 235, 255)

    default(p10, Linear, function(p13) -- line: 342
        -- upvalues: p10 (copy), p11 (copy), CurrentCamera (copy), Character (ref), ScreenGui (copy), ImageLabel (copy), v38 (copy), ColorCorrectionEffect (copy), DepthOfFieldEffect (copy), v41 (copy), v42 (copy)
        if not ScreenGui.Parent then
            return nil
        end

        local v43 = p13 * p10
        local v46 = p11 * math.min(v43 / 0.1, 1, p10 - v43)

        DepthOfFieldEffect.FocusDistance = (CurrentCamera.CFrame.Position - Character.Position).Magnitude
        DepthOfFieldEffect.FarIntensity = 0.85 * v46
        ColorCorrectionEffect.TintColor = v41:Lerp(v42, v46)
        ColorCorrectionEffect.Saturation = -0.25 * v46
        ColorCorrectionEffect.Contrast = -0.15 * v46
        ImageLabel.ImageTransparency = 1 - 0.48 * v46
        ImageLabel.BackgroundTransparency = 1 - 0.16 * v46

        for _, v47 in v38 do
            v47.ImageTransparency = 1 - 0.58 * v46
        end
    end)

    return ScreenGui
end

return {
    preloadGlacialRoarEffects = preloadGlacialRoarEffects,
    playGlacialRoarBreath = playGlacialRoarBreath,
    playGlacialRoarBurst = playGlacialRoarBurst,
    playRoarDebris = playRoarDebris,
    playYetiNearsight = playYetiNearsight,
    FROST_CORNERS = t1
}
