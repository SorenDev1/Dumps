-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, DeviceUtil, AudioManager = out.AudioCategory, out.ColorUtil, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Promise = src.KnitClient, src.Promise
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GrimReaperBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "grim-reaper-balance").GrimReaperBalance
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "GrimReaperController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.GRIM_REAPER)
    p1.Name = "GrimReaperController"
    p1.soulsByPosition = {}
end

function self.onKitLocalActivated(p2, p3) -- line: 51
    -- upvalues: default2 (copy)
    p2:registerSoulInteractions()
    default2.Client:OnEvent("SpawnGrimReaperSoul", function(p4) -- line: 53
        -- upvalues: p2 (copy)
        p2:spawnSoul(p4.position, p4.secret, p4.soulOfPlayer, p4.soulModel)
    end):andThen(function(p5) -- line: 55
        -- upvalues: p3 (copy)
        p3:GiveTask(p5)
    end)
end

function self.onKitReplicationActivated(p6, p7) -- line: 59
    -- upvalues: default2 (copy)
    default2.Client:OnEvent("EntityConsumeGrimReaperSoul", function(p8) -- line: 60
        -- upvalues: p6 (copy)
        p6:startChannel(p8.entity, p8.position)
    end):andThen(function(p9) -- line: 62
        -- upvalues: p7 (copy)
        p7:GiveTask(p9)
    end)
end

function self.onKitLocalDeactivated(_) -- line: 66
end

function self.onKitReplicationDeactivated(_) -- line: 68
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 70
end

function self.onAbilityUsed(_, _, _) -- line: 72
end

function self.registerSoulInteractions(p18) -- line: 74
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Player's Soul",
        interactionObjectText = "CONSUME",
        interactionTag = "GrimSoul",
        instantActivation = true,
        maxActivationDistance = 120,
        removePromptOnInteract = false,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(p19, p20, p21) -- onInteracted | line: 85
            -- upvalues: p18 (copy), Players (copy)
            if not p20:IsA("Model") then
                return nil
            end

            if p19 ~= Players.LocalPlayer then
                return
            end

            local Character = p19.Character

            if Character ~= nil then
                Character = Character:GetAttribute("GrimReaperChannel")
            end

            if Character ~= true then
                p18:consumeSoul(p20)
                p21:Destroy()
            end
        end
    })
end

function self.spawnSoul(p22, p23, p24, _, p26) -- line: 102
    -- upvalues: Promise (copy), default (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GrimReaperBalance (copy)
    local v4 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v4 then
        default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Assets")

        return nil
    end

    local v5 = v4:WaitForChild("Misc", 3)

    if not v5 then
        default.Warn("Timed out waiting for " .. v4:GetFullName() .. ".Misc")

        return nil
    end

    local v6 = v5:WaitForChild("GrimReaperSoul", 3)

    if v6 then
        local v7 = if p26 == nil then p26 else p26:Clone()

        if v7 == nil then
            v7 = v6:Clone()
        end

        CollectionService:AddTag(v7, "GrimSoul")
        v7:SetAttribute("GrimReaperSoulSecret", p24)
        v7:PivotTo(CFrame.new(p23))
        p22.soulsByPosition[tostring(p23)] = v7

        local Descendants = v7:GetDescendants()

        local function v8(p27) -- line: 134
            if not p27:IsA("BasePart") then
                return
            end

            p27.CanCollide = false
            p27.CanQuery = false
            p27.CanTouch = false
        end

        for v9, v10 in Descendants do
            local _ = v9 - 1

            if v10:IsA("BasePart") then
                v10.CanCollide = false
                v10.CanQuery = false
                v10.CanTouch = false
            end
        end

        v7.Parent = Workspace
        Promise.delay(GrimReaperBalance.SOUL_ORB_EXPIRE_TIME):andThen(function() -- line: 146
            -- upvalues: v7 (ref)
            if v7.Parent then
                v7:Destroy()
            end
        end)

        return
    end

    default.Warn("Timed out waiting for " .. v5:GetFullName() .. ".GrimReaperSoul")

    return nil
end

function self.consumeSoul(_, p29) -- line: 153
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy)
    local GrimReaperSoulSecret = p29:GetAttribute("GrimReaperSoulSecret")

    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.GRIM_REAPER_CONSUME)
    default2.Client:Get("ConsumeGrimReaperSoul"):CallServer({
        secret = GrimReaperSoulSecret
    })
end

function self.startChannel(p30, p31, p32) -- line: 160
    -- upvalues: AudioCategory (copy), ColorUtil (copy), AudioManager (copy), KnitClient (copy), Promise (copy), Maid (copy), make (copy), default (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), GrimReaperBalance (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local t5 = {
        consume = GameSound.GRIM_REAPER_CONSUME,
        channel = GameSound.GRIM_REAPER_CHANNEL
    }
    local v11 = ColorSequence.new(ColorUtil.WHITE)
    local v12 = p31:FindFirstChild("3DClothing")

    if v12 ~= nil then
        local Descendants = v12:GetDescendants()

        local function v13(p33) -- line: 169
            return p33.Name == "GrimReaperChannelAttachment"
        end

        v12 = nil

        for v14, v15 in Descendants do
            local _ = v14 - 1

            if v15.Name == "GrimReaperChannelAttachment" == true then
                v12 = v15
                break
            end

            v12 = nil
        end
    end

    if v12 == nil then
        local UpperTorso = p31:FindFirstChild("UpperTorso")

        if UpperTorso ~= nil then
            UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
        end

        v12 = UpperTorso
    end

    if not v12 then
        return
    end

    local v16 = Maid.new()
    local v17 = p31 == Players.LocalPlayer.Character
    local v19 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p31)]

    if v19.grimReaper then
        t5.consume = v19.grimReaper.consumeSound
        t5.channel = v19.grimReaper.channelSound
        v11 = v19.grimReaper.beamColor
    end

    AudioManager:playAudio(t5.consume, {
        position = if v17 then nil else p31:GetPrimaryPartCFrame().Position,
        category = AudioCategory.EFFECTS
    })

    local channel = t5.channel
    local t7 = {
        looped = true
    }

    if v17 then
        t7.position = nil
        t7.parent = nil
    else
        t7.position = p31:GetPrimaryPartCFrame().Position
        t7.parent = p31.PrimaryPart
    end

    t7.category = AudioCategory.EFFECTS

    local v20 = AudioManager:playAudio(channel, t7)

    if v20 then
        v16:GiveTask(function() -- line: 213
            -- upvalues: v20 (copy), AudioManager (copy)
            AudioManager:tweenAudioVolume(v20, 0, 0.1).Completed:Wait()

            if v20 ~= nil then
                v20:Stop()
            end

            if v20 ~= nil then
                v20:Destroy()
            end
        end)
    end

    local v21 = p30.soulsByPosition[tostring(p32)]

    if v21 == nil or v21.Parent == nil then
        local v22 = ReplicatedStorage:WaitForChild("Assets", 10)

        if not v22 then
            default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Assets")

            return nil
        end

        local v23 = v22:WaitForChild("Misc", 3)

        if not v23 then
            default.Warn("Timed out waiting for " .. v22:GetFullName() .. ".Misc")

            return nil
        end

        local v24 = v23:WaitForChild("GrimReaperSoul", 3)

        if not v24 then
            default.Warn("Timed out waiting for " .. v23:GetFullName() .. ".GrimReaperSoul")

            return nil
        end

        v21 = v24:Clone()
        v21:PivotTo(CFrame.new(p32))
        v21.Parent = Workspace
    end

    v16:GiveTask(function() -- line: 250
        -- upvalues: v21 (ref)
        local v25 = v21

        if v25 ~= nil then
            v25:Destroy()
        end
    end)

    local Spirit = v21:FindFirstChild("Spirit")

    if Spirit ~= nil then
        Spirit = Spirit:FindFirstChild("Attachment")
    end

    local v26 = make("Beam", {
        Attachment0 = Spirit,
        Attachment1 = v12,
        LightEmission = 0.6,
        LightInfluence = 1,
        Transparency = NumberSequence.new(0),
        Width0 = 0.4,
        Width1 = 0.2,
        CurveSize0 = 3,
        CurveSize1 = -3,
        FaceCamera = true,
        Color = v11,
        Parent = v21
    })
    local clone = v26:Clone()

    clone.FaceCamera = false
    clone.Parent = v21
    Promise.defer(function() -- line: 280
        -- upvalues: v26 (copy), clone (copy), TweenService (copy)
        local n1 = 1

        while v26.Parent do
            local v27 = 0.4 + 0.2 * math.random()
            local v28 = TweenService:Create(v26, TweenInfo.new(v27), {
                CurveSize0 = n1 * -3,
                CurveSize1 = n1 * 3
            })

            TweenService:Create(clone, TweenInfo.new(v27), {
                CurveSize0 = n1 * -3,
                CurveSize1 = n1 * 3
            }):Play()
            v28:Play()
            v28.Completed:Wait()
            n1 *= -1
        end
    end)

    for _, descendant in p31:GetDescendants() do
        if descendant:IsA("BasePart") then
            if descendant.Transparency < 0.5 then
                local Transparency, Material = descendant.Transparency, descendant.Material

                TweenService:Create(descendant, TweenInfo.new(0.1), {
                    Transparency = 0.369
                }):Play()
                descendant.Material = Enum.Material.ForceField
                v16:GiveTask(function() -- line: 309
                    -- upvalues: descendant (copy), Transparency (copy), Material (copy), TweenService (copy)
                    if descendant.Parent then
                        TweenService:Create(descendant, TweenInfo.new(0.1), {
                            Transparency = Transparency
                        }):Play()
                        descendant.Material = Material
                    end
                end)
            end
        elseif descendant:IsA("ParticleEmitter") then
            local _ = descendant.Transparency
        end
    end

    if v17 then
        v16:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = GrimReaperBalance.CONSUME_SPEED_MULTIPLIER
        }))

        local v29 = ClientSyncEvents.PerformCombat:connect(function(p34) -- line: 337
            p34:setCancelled(true)
        end)

        task.delay(GrimReaperBalance.INVISIBILITY_ABILITY_DURATION, function() -- line: 340
            -- upvalues: v29 (copy)
            v29:Destroy()
        end)
    end

    Promise.delay(GrimReaperBalance.INVISIBILITY_ABILITY_DURATION):andThen(function() -- line: 346
        -- upvalues: v16 (copy)
        v16:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
