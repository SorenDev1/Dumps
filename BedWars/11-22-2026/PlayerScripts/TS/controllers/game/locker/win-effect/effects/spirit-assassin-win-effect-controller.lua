-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, GameQueryUtil = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.GameQueryUtil
local MathExtras, AudioManager = out.MathExtras, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutExpo, Linear = v1.InOutExpo, v1.Linear
local lib = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "electric-arc", "lib")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "SpiritAssassinWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: Maid (copy), WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.SPIRIT_ASSASSIN)
    p1.Name = "SpiritAssassinWinEffectController"
    p1.canUseTeleport = false
    p1.spiritOrbIsFlashing = false
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 58
    -- upvalues: AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), WinEffectType (copy), default2 (copy), GameSound (copy), WinEffect (copy)
    WinEffect.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.FORGE_CRYSTAL_EXPLODE,
            GameSound.BLACKHOLE_LOOP
        }
    })

    if Players.LocalPlayer:GetAttribute("WinEffect") == WinEffectType.SPIRIT_ASSASSIN then
    end

    default2.Client:Get("SpiritAssassinWinEffectSetupComplete"):Connect(function(p3) -- line: 66
        -- upvalues: p2 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.FORGE_CRYSTAL_EXPLODE, {
            volumeMultiplier = 1,
            position = p3.spiritOrb:GetPrimaryPartCFrame().Position
        })
        AudioManager:playAudio(GameSound.BLACKHOLE_LOOP, {
            volumeMultiplier = 1,
            looped = true,
            position = p3.spiritOrb:GetPrimaryPartCFrame().Position,
            category = AudioCategory.COSMETICS
        })

        local spiritModels = p3.spiritModels

        local function v4(p4) -- line: 82
            -- upvalues: p2 (copy), AnimationType (copy), GameAnimationUtil (copy)
            local Humanoid = p4:FindFirstChild("Humanoid")

            if Humanoid then
                local v5 = if Humanoid == nil then Humanoid else Humanoid:FindFirstChildOfClass("Animator")

                if v5 then
                    local v6 = GameAnimationUtil:playAnimation(v5, AnimationType.ROBLOX_DEFAULT_FREEFALL, {
                        looped = true
                    })

                    if v6 then
                        p2.maid:GiveTask(function() -- line: 97
                            -- upvalues: v6 (copy)
                            v6:Stop()
                            v6:Destroy()
                        end)
                    end
                end
            end

            task.spawn(function() -- line: 106
                -- upvalues: p4 (copy), p2 (copy)
                p2:setTransparency(p4)
            end)
        end

        for v7, v8 in spiritModels do
            v4(v8, v7 - 1, spiritModels)
        end

        if Players.LocalPlayer ~= p3.winningPlayer then
            return nil
        end

        local spiritModels2 = p3.spiritModels

        local function v9(p5) -- line: 119
            -- upvalues: p2 (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy), EntityUtil (copy)
            local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
            local SpiritPlayerName = p5:GetAttribute("SpiritPlayerName")

            if SpiritPlayerName == nil then
                SpiritPlayerName = "Player"
            end

            local t4 = {}

            t4.Name = "Soul of " .. tostring(SpiritPlayerName)

            local SpiritPlayerName2 = p5:GetAttribute("SpiritPlayerName")

            if SpiritPlayerName2 == nil then
                SpiritPlayerName2 = "Player"
            end

            t4.ObjectText = "Soul of " .. tostring(SpiritPlayerName2)
            t4.ActionText = "Teleport"
            t4.AutoLocalize = false
            t4.ClickablePrompt = DeviceUtil.isMobileControls()
            t4.KeyboardKeyCode = Enum.KeyCode.F
            t4.RequiresLineOfSight = false
            t4.Parent = p5
            t4.MaxActivationDistance = 1e999
            ProximityPromptController:createProximityPrompt(t4).Triggered:Connect(function(p6) -- line: 142
                -- upvalues: p5 (copy), p2 (copy), Players (copy), EntityUtil (copy)
                if not p2.canUseTeleport then
                    return nil
                end

                if p6 ~= Players.LocalPlayer then
                    return
                end

                local v10 = EntityUtil:getEntity(p6)

                if v10 ~= nil then
                    v10 = v10:isAlive()
                end

                if not v10 then
                    return nil
                end

                p2:useSpirit(p6, (p5:GetAttribute("SpiritId")))
            end)
        end

        for v11, v12 in spiritModels2 do
            v9(v12, v11 - 1, spiritModels2)
        end

        p2.canUseTeleport = true
        p2.spiritOrb = p3.spiritOrb
    end)
    default2.Client:Get("SpiritAssassinWinEffectTeleportSuccessful"):Connect(function(p7) -- line: 174
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), AnimationType (copy)
        p2:createTrail(p7.originalPosition, p7.endPosition)
        p2:playSlashAnimation(p7.player, p7.targetSpirit)
        task.spawn(function() -- line: 177
            -- upvalues: p2 (copy)
            p2:flashSpiritOrb(p2.spiritOrb)
        end)

        if p7.player == Players.LocalPlayer then
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_DAGGER_SLASH)
            task.delay(0.5, function() -- line: 183
                -- upvalues: p2 (copy)
                p2.canUseTeleport = true
            end)
        end
    end)
end

function self.onWin(_, _) -- line: 189
end

function self.useSpirit(p10, _, p12) -- line: 191
    -- upvalues: default2 (copy)
    p10.canUseTeleport = false
    default2.Client:Get("SpiritAssassinWinEffectUseSpirit"):SendToServer({
        spiritId = p12
    })
end

function self.createTrail(_, p14, p15) -- line: 197
    -- upvalues: lib (copy), Maid (copy), make (copy), Workspace (copy)
    local v14 = make("Attachment", {
        Parent = make("Part", {
            Transparency = 1,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Anchored = true,
            Position = p14,
            Parent = Workspace
        })
    })
    local v16 = make("Attachment", {
        Parent = make("Part", {
            Transparency = 1,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Anchored = true,
            Position = p15,
            Parent = Workspace
        })
    })
    local v17 = lib.link(v16, v14, Color3.fromRGB(180, 128, 255))
    local v18 = Maid.new()

    v18:GiveTask(v17)
    task.delay(0.3, function() -- line: 225
        -- upvalues: v14 (copy), v16 (copy), v17 (copy), v18 (copy)
        v17:Destroy()
        v14:Destroy()
        v16:Destroy()
        v18:DoCleaning()
    end)
end

function self.playSlashAnimation(p16, p17, p18) -- line: 232
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), InOutExpo (copy), make (copy), scaleModel (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), GameSound (copy), ModelUtil (copy)
    local Character = p17.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.SpiritAssassinWinEffectGhostExplosion:Clone()

    clone.Parent = Workspace
    clone.CFrame = p18:GetPrimaryPartCFrame()
    clone.Smoke.Enabled = true
    task.delay(0.5, function() -- line: 246
        -- upvalues: clone (copy)
        clone.Smoke.Enabled = false
    end)
    task.delay(2, function() -- line: 249
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    AudioManager:playAudio(GameSound.SMOKE_GRENADE_POP, {
        position = p18:GetPrimaryPartCFrame().Position,
        category = AudioCategory.COSMETICS
    })

    if p16.antiGravityForce then
        p16.antiGravityForce:Destroy()
    end

    Character.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    p16.antiGravityForce = make("BodyForce", {
        Name = "SpiritAssassinWinEffectAntiGravity",
        Force = Vector3.new(0, Workspace.Gravity * Character.AssemblyMass, 0),
        Parent = Character
    })

    local v20 = AnimationUtil:playAnimation(p17, GameAnimationUtil:getAssetId(AnimationType.DAGGER_SLASH))

    if v20 ~= nil then
        v20:AdjustSpeed(0.8)
    end

    local v21 = EntityUtil:getEntity(p17)

    if not v21 then
        return nil
    end

    local v22 = if v21 == nil then v21 else v21:getInstance()
    local DEFAULT = BedwarsKitSkin.DEFAULT

    if v22 then
        DEFAULT = KnitClient.Controllers.KitController:getKitSkin(v22)
    end

    local spiritAssassin = BedwarsKitSkinMeta[DEFAULT].spiritAssassin
    local v23 = if spiritAssassin == nil then spiritAssassin else spiritAssassin.daggerSlashSound

    if v23 == nil then
        v23 = GameSound.SPIRIT_DAGGER_SLASH
    end

    local Character2 = p17.Character

    if Character2 ~= nil then
        Character2 = Character2:GetPrimaryPartCFrame().Position
    end

    AudioManager:playAudio(v23, {
        position = Character2,
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.5,
        category = AudioCategory.COSMETICS
    })

    local Effects = ReplicatedStorage.Assets.Effects

    if spiritAssassin ~= nil then
        spiritAssassin = spiritAssassin.spinEffect
    end

    if spiritAssassin == nil then
        spiritAssassin = "DaggerSpin"
    end

    local v24 = Effects:FindFirstChild(spiritAssassin)

    if not (if v24 == nil then v24 else v24:IsA("Model")) then
        v24 = Effects.DaggerSpin
    end

    local clone2 = v24:Clone()

    clone2:PivotTo(v21:getInstance():GetPrimaryPartCFrame())
    scaleModel(clone2, 0.04)
    clone2.Parent = Workspace

    for _, child in clone2:GetChildren() do
        if child:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(child, true)
        end
    end

    ModelUtil.tweenModelSize(clone2, 0, InOutExpo, 10)
    task.delay(0.3, function() -- line: 329
        -- upvalues: clone2 (copy)
        clone2:Destroy()
    end)
end

function self.enterSpiritForm(p19, p20) -- line: 333
    -- upvalues: TweenService (copy), BalanceFile (copy)
    for _, descendant in p20:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Transparency < 0.5 then
            local SpiritTransparency = descendant:GetAttribute("SpiritTransparency")
            local v25 = SpiritTransparency

            if SpiritTransparency == nil then
                local Transparency = descendant.Transparency

                v25 = Transparency
                descendant:SetAttribute("SpiritTransparency", Transparency)
            end

            local Material = descendant.Material

            TweenService:Create(descendant, TweenInfo.new(0.1), {
                Transparency = 0.369
            }):Play()
            descendant.Material = Enum.Material.ForceField
            p19.maid:GiveTask(function() -- line: 348
                -- upvalues: descendant (copy), v25 (ref), Material (copy), TweenService (copy), BalanceFile (copy)
                if descendant.Parent then
                    TweenService:Create(descendant, TweenInfo.new(BalanceFile.SPIRIT_ARMOR_DELAY), {
                        Transparency = v25
                    }):Play()
                    descendant.Material = Material
                end
            end)
        end

        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
            descendant.Enabled = true
            p19.maid:GiveTask(function() -- line: 360
                -- upvalues: descendant (copy)
                descendant.Enabled = false
            end)
        end
    end
end

function self.setTransparency(p21, p22) -- line: 366
    -- upvalues: MathExtras (copy), Linear (copy), default (copy)
    p22:AddTag("entity")
    p22:SetAttribute("Transparency", 0.3)

    local v26 = true

    p21.maid:GiveTask(function() -- line: 371
        -- upvalues: v26 (ref)
        v26 = false
    end)

    while v26 do
        default(0.5, Linear, function(p23) -- line: 375
            -- upvalues: p22 (copy), v26 (ref), MathExtras (copy)
            if not v26 then
                return nil
            end

            p22:SetAttribute("Transparency", (MathExtras:lerp(0.4, 0.7, p23)))
        end):Wait()
        default(0.5, Linear, function(p24) -- line: 382
            -- upvalues: p22 (copy), v26 (ref), MathExtras (copy)
            if not v26 then
                return nil
            end

            p22:SetAttribute("Transparency", (MathExtras:lerp(0.7, 0.4, p24)))
        end):Wait()
    end
end

function self.flashSpiritOrb(p25, p26) -- line: 391
    -- upvalues: MathExtras (copy), Linear (copy), default (copy)
    if not p26 or p25.spiritOrbIsFlashing then
        return nil
    end

    p25.spiritOrbIsFlashing = true

    local v29 = true

    p25.maid:GiveTask(function() -- line: 400
        -- upvalues: v29 (ref)
        v29 = false
    end)

    local bigball = p26:FindFirstChild("bigball")

    if bigball ~= nil then
        bigball = bigball:FindFirstChild("inside")
    end

    local bigball2 = p26:FindFirstChild("bigball")

    if bigball2 ~= nil then
        bigball2 = bigball2:FindFirstChild("outside")
    end

    local bigball3 = p26:FindFirstChild("bigball")
    local t7 = { bigball.Color:ToHSV() }
    local t8 = { bigball2.Color:ToHSV() }
    local t9 = { bigball3.Color:ToHSV() }
    local v30

    default(0.2, Linear, function(p27) -- line: 419
        -- upvalues: p25 (copy), v29 (ref), bigball (ref), bigball2 (ref), bigball3 (copy), t7 (copy), t8 (copy), t9 (copy), v30 (ref), MathExtras (copy)
        if not v29 then
            return nil
        end

        v30 = MathExtras:lerp(t7[3], t7[3] * 1.3, p27)
        p25:setColorValue(bigball, v30)
        v30 = MathExtras:lerp(t8[3], t8[3] * 1.3, p27)
        p25:setColorValue(bigball2, v30)
        v30 = MathExtras:lerp(t9[3], t9[3] * 1.3, p27)
        p25:setColorValue(bigball3, v30)
    end):Wait()
    default(0.2, Linear, function(p28) -- line: 430
        -- upvalues: p25 (copy), v29 (ref), bigball (ref), bigball2 (ref), bigball3 (copy), t7 (copy), t8 (copy), t9 (copy), v30 (ref), MathExtras (copy)
        if not v29 then
            return nil
        end

        v30 = MathExtras:lerp(t7[3] * 1.3, t7[3], p28)
        p25:setColorValue(bigball, v30)
        v30 = MathExtras:lerp(t8[3] * 1.3, t8[3], p28)
        p25:setColorValue(bigball2, v30)
        v30 = MathExtras:lerp(t9[3] * 1.3, t9[3], p28)
        p25:setColorValue(bigball3, v30)
    end):Wait()
    p25.spiritOrbIsFlashing = false
end

function self.setColorValue(_, p30, p31) -- line: 443
    local t10 = { p30.Color:ToHSV() }

    p30.Color = Color3.fromHSV(t10[1], t10[2], p31)
end

KnitClient.CreateController(self.new())

return nil
