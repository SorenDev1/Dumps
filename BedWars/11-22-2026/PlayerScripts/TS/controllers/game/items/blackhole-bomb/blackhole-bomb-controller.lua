-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, OutQuad = v1.InExpo, v1.OutQuad
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out")
local scaleModel, scalePart = out2.scaleModel, out2.scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "BlackholeBombController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BlackholeBombController"
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), InExpo (copy), OutQuad (copy), scaleModel (copy), scalePart (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), KnitController (copy), ItemUtil (copy), default2 (copy), GameSound (copy), EffectUtil (copy), ModelUtil (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("BlackholeBombEffect", function(p3) -- line: 48
        -- upvalues: AudioCategory (copy), AudioManager (copy), InExpo (copy), OutQuad (copy), TweenService (copy), GameSound (copy), ModelUtil (copy)
        local v4 = p3.growTime + p3.implosionTime
        local v5 = AudioManager:playAudio(GameSound.BLACKHOLE_LOOP, {
            rollOffMaxDistance = 100,
            looped = true,
            position = p3.position,
            category = AudioCategory.EFFECTS
        })

        ModelUtil.tweenModelSize(p3.blackhole, p3.growTime, OutQuad, p3.growthGoal)
        task.delay(p3.growTime, function() -- line: 60
            -- upvalues: p3 (copy), v5 (copy), AudioManager (copy), InExpo (copy), GameSound (copy), ModelUtil (copy)
            if v5 ~= nil then
                v5:Stop()
            end

            if v5 ~= nil then
                v5:Destroy()
            end

            AudioManager:playAudio(GameSound.BLACKHOLE_COLLAPSE, {
                rollOffMaxDistance = 100,
                position = p3.position
            })
            ModelUtil.tweenModelSize(p3.blackhole, p3.implosionTime, InExpo, 0)
        end)

        local n1 = 1

        for _, descendant in p3.blackhole:GetDescendants() do
            local v6 = descendant:IsA("BasePart") and string.match(descendant.Name, "ring")

            if v6 ~= 0 and v6 == v6 and v6 ~= "" and v6 then
                TweenService:Create(descendant, TweenInfo.new(v4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Orientation = Vector3.new(0, n1 * 1000, 0)
                }):Play()
                n1 += 1
            end
        end
    end)
    default2.Client:OnEvent("BlackholeBombExplode", function(p4) -- line: 88
        -- upvalues: scalePart (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

        scalePart(clone, 3.5)
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil)
        clone.CFrame = CFrame.new(p4.position)
        task.delay(2, function() -- line: 94
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    default2.Client:OnEvent("BlackholeBombPull", function(p5) -- line: 99
        -- upvalues: default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), scaleModel (copy), ReplicatedStorage (copy), ItemUtil (copy), GameSound (copy)
        local v9 = ReplicatedStorage:WaitForChild("Items", 10)

        if not v9 then
            default.Warn("BlackholeBombController: \"Items\" did not appear under " .. ReplicatedStorage:GetFullName())

            return nil
        end

        local v10 = v9:WaitForChild(p5.blockType, 3)

        if v10 then
            local v11 = ItemUtil.cloneItemIntoModel(v10)

            scaleModel(v11, 2)
            AudioManager:playAudio(RandomUtil.fromList(unpack({
                GameSound.BLACKHOLE_BLOCKPULL_1,
                GameSound.BLACKHOLE_BLOCKPULL_2,
                GameSound.BLACKHOLE_BLOCKPULL_3,
                GameSound.BLACKHOLE_BLOCKPULL_4
            })), {
                volumeMultiplier = 0.5,
                rollOffMaxDistance = 100,
                position = p5.startPosition,
                category = AudioCategory.EFFECTS
            })
            KnitClient2.Controllers.ReceiveItemEffectController:playEffect(v11, p5.startPosition, function() -- line: 118
                -- upvalues: p5 (copy)
                return CFrame.new(p5.endPosition)
            end, 1)

            return
        end

        default.Warn("BlackholeBombController: \"" .. p5.blockType .. "\" did not appear under " .. v9:GetFullName())

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
