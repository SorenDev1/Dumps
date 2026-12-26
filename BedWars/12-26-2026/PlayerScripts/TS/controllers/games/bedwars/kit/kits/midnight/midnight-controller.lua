-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Lighting, Players, TweenService = services.CollectionService, services.Lighting, services.Players, services.TweenService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local MidnightConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "midnight", "midnight-constants").MidnightConstants
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local t1 = {
    correctionBrightness = 0,
    correctionContrast = 0.05,
    atmosphereDensity = 0.2,
    atmosphereHaze = 10,
    brightness = 1,
    farIntensity = 0.25,
    correctionTintColor = Color3.fromRGB(118, 132, 209),
    atmosphereColor = Color3.fromRGB(45, 56, 46),
    atmosphereDecay = Color3.fromRGB(30, 32, 35),
    outdoorAmbient = Color3.fromRGB(115, 111, 167),
    ambient = Color3.fromRGB(170, 170, 170)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "MidnightController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.MIDNIGHT)
    p1.Name = "MidnightController"
    p1.activeMidnightMaid = Maid.new()
end

function self.onKitLocalActivated(p2, p3) -- line: 56
    -- upvalues: KnitClient (copy), Players (copy)
    p3:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 57
        -- upvalues: p2 (copy), Players (copy)
        if p4.entityInstance ~= Players.LocalPlayer.Character then
            return nil
        end

        p2.activeMidnightMaid:DoCleaning()
    end))
end

function self.onKitLocalDeactivated(_) -- line: 64
end

function self.onKitReplicationActivated(_, _) -- line: 66
end

function self.onKitReplicationDeactivated(_) -- line: 68
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 70
end

function self.onAbilityUsed(p12, p13, p14) -- line: 72
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), make (copy), CollectionService (copy), Lighting (copy), Players (copy), TweenService (copy), Workspace (copy), default (copy), AbilityId (copy), PlayerEntity (copy), EntityUtil (copy), MidnightConstants (copy), GameSound (copy), t1 (copy)
    if p14.ability ~= AbilityId.MIDNIGHT then
        return nil
    end

    local v3 = EntityUtil:getEntity(p13)

    if not RuntimeLib.instanceof(v3, PlayerEntity) then
        return nil
    end

    local extra = p14.extra

    if v3:getPlayer() ~= Players.LocalPlayer then
        return nil
    end

    p12.activeMidnightMaid:DoCleaning()
    task.delay(extra.expirationTime - Workspace:GetServerTimeNow(), function() -- line: 86
        -- upvalues: p12 (copy)
        p12.activeMidnightMaid:DoCleaning()
    end)

    local v4 = extra.team == Players.LocalPlayer:GetAttribute("Team")
    local MIDNIGHT_ACTIVATE = GameSound.MIDNIGHT_ACTIVATE
    local PrimaryPart

    if not v4 then
        PrimaryPart = v3:getInstance().PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end
    end

    local t5 = {
        position = PrimaryPart
    }

    t5.category = AudioCategory.EFFECTS
    AudioManager:playAudio(MIDNIGHT_ACTIVATE, t5)

    if not v4 then
        return
    end

    local v5 = AudioManager:playAudioPlayer(GameSound.RAVEN_SPACE_AMBIENT)
    local Volume = v5.Volume

    v5.Looping = true
    v5.Volume = 0

    local v6 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = MidnightConstants.MIDNIGHT_SPEED_BOOST
    })

    p12.activeMidnightMaid:GiveTask(v6)
    p12.activeMidnightMaid:GiveTask(function() -- line: 117
        -- upvalues: v5 (copy), TweenService (copy)
        TweenService:Create(v5, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
            Volume = 0
        }):Play()
        task.delay(1, function() -- line: 121
            -- upvalues: v5 (copy)
            v5:Destroy()
        end)
    end)

    local v7 = make("Folder", {
        Name = "Disabled",
        Parent = Lighting
    })
    local Atmosphere = Lighting:FindFirstChildWhichIsA("Atmosphere")
    local SunRaysEffect = Lighting:FindFirstChildWhichIsA("SunRaysEffect")

    if SunRaysEffect then
        SunRaysEffect.Parent = v7
        p12.activeMidnightMaid:GiveTask(function() -- line: 133
            -- upvalues: SunRaysEffect (copy), Lighting (copy)
            SunRaysEffect.Parent = Lighting
        end)
    end

    local clone = Atmosphere:Clone()
    local v8 = make("ColorCorrectionEffect", {
        Parent = Lighting
    })
    local v9 = make("DepthOfFieldEffect", {
        Name = "MidnightDepthOfField",
        FocusDistance = 19.76,
        InFocusRadius = 28.2,
        FarIntensity = 0,
        NearIntensity = 0,
        Parent = Lighting
    })
    local OutdoorAmbient, Ambient, Brightness = Lighting.OutdoorAmbient, Lighting.Ambient, Lighting.Brightness

    Lighting.OutdoorAmbient = t1.outdoorAmbient
    Lighting.Ambient = t1.ambient
    Lighting.Brightness = t1.brightness
    p12.activeMidnightMaid:GiveTask(v8)
    p12.activeMidnightMaid:GiveTask(v9)
    p12.activeMidnightMaid:GiveTask(function() -- line: 157
        -- upvalues: Atmosphere (copy), clone (copy), OutdoorAmbient (copy), Ambient (copy), Brightness (copy), Lighting (copy)
        Lighting.OutdoorAmbient = OutdoorAmbient
        Lighting.Ambient = Ambient
        Lighting.Brightness = Brightness
        clone.Parent = Lighting
        Atmosphere:Destroy()
    end)

    local t6 = {}

    for _, v10 in CollectionService:GetTagged("DisableDuringMidnight") do
        if v10:IsA("PointLight") and v10.Enabled == true then
            v10.Enabled = false
            table.insert(t6, v10)
        end
    end

    p12.activeMidnightMaid:GiveTask(function() -- line: 171
        -- upvalues: t6 (copy)
        for _, v11 in t6 do
            v11.Enabled = true
        end
    end)
    default(1, InQuad, function(p15) -- line: 176
        -- upvalues: v5 (copy), Volume (copy), Atmosphere (copy), clone (copy), v8 (copy), v9 (copy), t1 (copy)
        v8.Brightness = -0.05 * p15
        v8.Contrast = 0.05 * p15
        v8.TintColor = Color3.fromRGB(255, 255, 255):Lerp(t1.correctionTintColor, p15)
        v9.FarIntensity = t1.farIntensity * p15
        Atmosphere.Density = t1.atmosphereDensity * p15 + clone.Density * (1 - p15)
        Atmosphere.Color = clone.Color:Lerp(t1.atmosphereColor, p15)
        Atmosphere.Decay = clone.Decay:Lerp(t1.atmosphereDecay, p15)
        Atmosphere.Haze = t1.atmosphereHaze * p15 + clone.Haze * (1 - p15)
        v5.Volume = p15 * Volume
    end, 0, 1)
end

KnitClient.CreateController(self.new())

return nil
