-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local FrankensteinCurseClientStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "status-effect", "handlers", "frankenstein-curse-client-status-effect-handler").FrankensteinCurseClientStatusEffectHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "FrankensteinLightningController"
    end
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: GameSound (copy)
    p1.lightning_strike_sounds = {
        GameSound.FRANKEN_LIGHTNING_STRIKE_1,
        GameSound.FRANKEN_LIGHTNING_STRIKE_2,
        GameSound.FRANKEN_LIGHTNING_STRIKE_3
    }
    p1.lightning_hit_player_sounds = {
        GameSound.FRANKEN_LIGHTNING_HIT_PLAYER_1,
        GameSound.FRANKEN_LIGHTNING_HIT_PLAYER_2,
        GameSound.FRANKEN_LIGHTNING_HIT_PLAYER_3
    }
end

function self.onStart(p2) -- line: 38
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), GameType (copy), getQueueMeta (copy), default (copy), GameSound (copy), StatusEffectType (copy), FrankensteinCurseClientStatusEffectHandler (copy)
    local v3, v4 = KnitClient.Controllers.MatchController:getQueueTypeAsync():await()

    if v3 and getQueueMeta(v4).luckyBlock ~= nil then
        local PreloadController = KnitClient.Controllers.PreloadController
        local t4 = {}
        local t5 = {
            GameSound.FRANKEN_LIGHTNING_CHARGE
        }
        local v5 = #t5
        local lightning_strike_sounds = p2.lightning_strike_sounds
        local v6 = #lightning_strike_sounds

        table.move(lightning_strike_sounds, 1, v6, v5 + 1, t5)

        local v7 = v5 + v6
        local lightning_hit_player_sounds = p2.lightning_hit_player_sounds

        table.move(lightning_hit_player_sounds, 1, #lightning_hit_player_sounds, v7 + 1, t5)
        t4.sounds = t5
        t4.loadOnGameTypes = { GameType.BEDWARS }
        PreloadController:runPreload(t4)
    end

    default.Client:Get("LightningDischarge"):Connect(function(p3) -- line: 59
        -- upvalues: p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy)
        local v8 = not not p3.sourcePlayer

        for v9, v10 in p3.struckInstances do
            local _ = v9 - 1

            p2:shockCharacter(v10)
        end

        local struckInstances = p3.struckInstances

        local function v11(p4) -- line: 69
            -- upvalues: p3 (copy), v8 (copy), p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy)
            local v12

            if v8 then
                local sourcePlayer = p3.sourcePlayer

                if sourcePlayer ~= nil then
                    sourcePlayer = sourcePlayer.Character
                end

                v12 = sourcePlayer
            else
                v12 = v8
            end

            if v12 then
                AudioManager:playAudio(RandomUtil.fromList(unpack(p2.lightning_hit_player_sounds)), {
                    rollOffMinDistance = 10,
                    rollOffMaxDistance = 80,
                    volumeMultiplier = 0.4,
                    position = p2:getSoundPosition(p4)
                })
                p2:charactersConnectedShock(p3.sourcePlayer.Character, p4)
            else
                local sourceBlock = p3.sourceBlock

                if not sourceBlock then
                    return nil
                end

                AudioManager:playAudio(RandomUtil.fromList(unpack(p2.lightning_strike_sounds)), {
                    rollOffMinDistance = 10,
                    rollOffMaxDistance = 80,
                    volumeMultiplier = 0.4,
                    position = sourceBlock.Position,
                    category = AudioCategory.EFFECTS
                })
                p2:coilConnectedShock(sourceBlock, p4)
            end
        end

        for v13, v14 in struckInstances do
            v11(v14, v13 - 1, struckInstances)
        end
    end)
    default.Client:Get("LightningChargeUp"):Connect(function(p5) -- line: 105
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
        if not p5.source then
            return nil
        end

        local Accessories = p5.source.Humanoid:GetAccessories()

        local function v15(p6) -- line: 111
            return p6.Name == "FrankenBolt"
        end

        local v16

        for v17, v18 in Accessories do
            local _ = v17 - 1

            if v18.Name == "FrankenBolt" == true then
                v16 = v18
                break
            end

            v16 = nil
        end

        if not v16 then
            return
        end

        local Handle = v16:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle:FindFirstChild("Lightning")
        end

        if not Handle then
            return
        end

        Handle.Enabled = true
        AudioManager:playAudio(GameSound.FRANKEN_LIGHTNING_CHARGE, {
            rollOffMinDistance = 10,
            rollOffMaxDistance = 80,
            volumeMultiplier = 0.4,
            position = p2:getSoundPosition(p5.source)
        })
        task.delay(1, function() -- line: 138
            -- upvalues: Handle (ref)
            Handle.Enabled = false

            return Handle.Enabled
        end)
    end)
    KnitClient.Controllers.StatusEffectController:setHandler(StatusEffectType.FRANKENSTEIN_MONSTER, FrankensteinCurseClientStatusEffectHandler)
end

function self.charactersConnectedShock(p7, p8, p9) -- line: 147
    local v19 = p7:getShockAttachment(p8)
    local v20 = p7:getShockAttachment(p9)

    if v19 and v20 then
        p7:spawnConnectedShocks(v19, v20)
    end
end

function self.coilConnectedShock(p10, p11, p12) -- line: 154
    local v21 = p10:getLightningCoilAttachment(p11)
    local v22 = p10:getShockAttachment(p12)

    p10:activateCoilParticles(p11)

    if v21 and v22 then
        p10:spawnConnectedShocks(v21, v22)
    end
end

function self.activateCoilParticles(_, p14) -- line: 162
    local pSphere1 = p14:GetRootPart():FindFirstChild("pSphere1")
    local v23 = if pSphere1 == nil then pSphere1 else pSphere1:FindFirstChild("Lightning")

    if pSphere1 ~= nil then
        pSphere1 = pSphere1:FindFirstChild("z")
    end

    local v24 = (if v23 == nil then v23 else v23.Enabled) and (if pSphere1 == nil then pSphere1 else pSphere1.Enabled)

    if v23 and pSphere1 and not v24 then
        v23.Enabled = true
        pSphere1.Enabled = true
        task.delay(1.2, function() -- line: 190
            -- upvalues: pSphere1 (ref), v23 (copy)
            v23.Enabled = false
            pSphere1.Enabled = false
        end)
    end
end

function self.spawnConnectedShocks(_, p16, p17) -- line: 196
    -- upvalues: ReplicatedStorage (copy), TweenService (copy)
    local StaticConnection = ReplicatedStorage.Assets.Effects.StaticConnection
    local clone = StaticConnection.Beam1:Clone()
    local clone2 = StaticConnection.Beam2:Clone()
    local clone3 = StaticConnection.PointLight:Clone()

    clone.Parent = p16
    clone.Attachment0 = p16
    clone.Attachment1 = p17
    clone2.Parent = p16
    clone2.Attachment0 = p16
    clone2.Attachment1 = p17
    clone3.Parent = p16
    task.delay(0.24, function() -- line: 208
        -- upvalues: clone (copy), clone2 (copy), clone3 (copy), TweenService (copy)
        TweenService:Create(clone, TweenInfo.new(0.12), {
            Width0 = 0,
            Width1 = 0
        }):Play()
        TweenService:Create(clone2, TweenInfo.new(0.12), {
            Width0 = 0,
            Width1 = 0
        }):Play()
        task.wait(0.12)
        clone:Destroy()
        clone2:Destroy()
        clone3:Destroy()
    end)
end

function self.shockCharacter(_, p19) -- line: 223
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local UpperTorso = p19:FindFirstChild("UpperTorso")

    if not UpperTorso then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.StaticHit:Clone()

    clone.Parent = Workspace
    clone.Anchored = false
    clone.CFrame = UpperTorso.CFrame
    clone.Lightning.Anchored = false
    clone.Lightning.CFrame = UpperTorso.CFrame
    EffectUtil:playEffects(clone:GetChildren(), p19)
    task.delay(0.2, function() -- line: 235
        -- upvalues: clone (copy)
        clone.Attachment.PointLight.Enabled = false
    end)
    task.delay(5, function() -- line: 238
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.getShockAttachment(_, p21) -- line: 242
    local UpperTorso = p21:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
    end

    return UpperTorso
end

function self.getLightningCoilAttachment(_, p23) -- line: 249
    local Glow = p23:GetRootPart():FindFirstChild("Glow")

    if Glow ~= nil then
        Glow = Glow:FindFirstChild("GlowAttachment")
    end

    return Glow
end

function self.getSoundPosition(_, p25) -- line: 256
    -- upvalues: Players (copy)
    if Players.LocalPlayer.Character == p25 then
        return nil
    end

    local PrimaryPart = p25.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    return PrimaryPart
end

Reflect.defineMetadata(self, "identifier", "client/controllers/game/items/frankenstein-lightning/frankenstein-lightning-controller@FrankensteinLightningController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    default = self
}
