-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "MeteorShowerService"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MeteorShowerService"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), Maid (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), KnitController (copy), BLOCK_SIZE (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("MeteorSummon", function(p3) -- line: 41
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), Maid (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy), GameSound (copy), EffectUtil (copy)
        local v3 = Maid.new()
        local clone = ReplicatedStorage.Assets.Effects.CosmicMeteorIndicator:Clone()
        local v5 = p3.position + Vector3.new(BLOCK_SIZE, -BLOCK_SIZE / 2, BLOCK_SIZE)

        clone.Position = v5 + Vector3.new(0, BLOCK_SIZE / 2, 0)
        clone.Parent = Workspace
        clone.Size = Vector3.new(0, 0, 0)
        TweenService:Create(clone, TweenInfo.new(p3.duration, Enum.EasingStyle.Linear), {
            Size = Vector3.new(9, 0, 9)
        }):Play()
        v3:GiveTask(clone)

        local clone2 = ReplicatedStorage.Assets.Misc.CosmicMeteor:Clone()

        v3:GiveTask(clone2)
        scaleModel(clone2, 0.8 + math.random(0, 2) * 0.2)

        local v7 = math.random() * 3.141592653589793 * 2
        local v8 = CFrame.new(p3.position)
        local v11 = Vector3.new(math.cos(v7) * 15, 450, math.sin(v7) * 15)
        local v13 = Vector3.new(math.random(-90, 90), 0, math.random(-90, 90))
        local v14 = v8 + v11 + v13

        clone2:PivotTo(v14)
        clone2.Parent = Workspace

        local v15 = AudioManager:playAudio(GameSound.METEOR_COSMIC_LOOP, {
            looped = true,
            position = p3.position,
            category = AudioCategory.EFFECTS
        })

        if v15 then
            AudioManager:tweenAudioVolume(v15, 5, p3.duration)
            v3:GiveTask(v15)
        end

        local v16

        v16 = default(p3.duration, OutQuad, function(p4) -- line: 81
            -- upvalues: p3 (copy), clone2 (copy), v14 (copy), v16 (ref)
            local PrimaryPart = clone2.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Parent
            end

            if not PrimaryPart then
                v16:Cancel()

                return nil
            end

            clone2:PivotTo(v14:Lerp(CFrame.new(p3.position), (math.pow(p4, 2) + math.pow(p4, 8)) / 2))
        end)
        task.delay(p3.duration, function() -- line: 93
            -- upvalues: v3 (copy), v5 (copy), clone2 (copy), AudioManager (copy), KnitClient (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            scaleModel(clone2, 0)
            task.delay(0.1, function() -- line: 95
                -- upvalues: v3 (copy)
                v3:DoCleaning()
            end)

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = (Character.Position - v5).Magnitude
                end
            end

            if Character == nil then
                Character = 250
            end

            if Character < 200 then
                KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Vector3.new(0, -1, 0), {
                    magnitude = 0.4 * Character / 200
                })
            end

            AudioManager:playAudio(GameSound.METEOR_HITS, {
                rollOffMaxDistance = 200,
                position = v5
            })

            local clone = ReplicatedStorage.Assets.Effects.CosmicMeteorExplosion:Clone()

            clone.Position = v5
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                sizeMultiplier = 1.3,
                destroyAfterSec = 3
            })
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
