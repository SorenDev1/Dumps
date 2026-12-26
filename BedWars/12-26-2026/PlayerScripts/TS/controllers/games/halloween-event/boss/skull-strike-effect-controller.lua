-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SkullStrikeEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SkullStrikeEffectController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: AudioManager (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), default2 (copy), GameSound (copy), EffectUtil (copy), ModelUtil (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("SkullStrike"):Connect(function(p3, p4, p5, p6) -- line: 36
        -- upvalues: AudioManager (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy), ModelUtil (copy)
        AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_CAST, {
            rollOffMaxDistance = 200,
            rollOffMinDistance = 10,
            position = p4,
            playbackSpeedMultiplier = math.random() * 0.1 + 0.95
        })

        local v5 = make("Part", {
            CFrame = CFrame.new(p3) * CFrame.Angles(0, 0, 1.5707963267948966),
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            Shape = Enum.PartType.Cylinder,
            Size = Vector3.new(0.5, p5 * 2, p5 * 2),
            Material = Enum.Material.ForceField,
            Transparency = 0.2,
            Color = Color3.fromRGB(255, 41, 0),
            Parent = Workspace
        })
        local clone = v5:Clone()

        clone.Material = Enum.Material.Neon
        clone.Size = Vector3.new(0.6, 0, 0)
        clone.Transparency = 0.6
        clone.Parent = Workspace

        local v7 = math.max(p6 - Workspace:GetServerTimeNow(), 0.1)
        local clone2 = ReplicatedStorage.Assets.Misc.HalloweenSkull:Clone()
        local Descendants = clone2:GetDescendants()

        local function v8(p7) -- line: 66
            if p7:IsA("BasePart") then
                p7.CanCollide = false
                p7.CanQuery = false
            end
        end

        for v9, v10 in Descendants do
            local _ = v9 - 1

            if v10:IsA("BasePart") then
                v10.CanCollide = false
                v10.CanQuery = false
            end
        end

        clone2:PivotTo(CFrame.new(p4))
        ModelUtil.scaleModel(clone2, p5 * 0.6 / 0.8)
        clone2.Parent = Workspace

        local v11 = (if math.random() < 0.5 then -1 else 1) * (0.5235987755982988 + math.random() * 0.5235987755982988)
        local v12 = clone2:GetPrimaryPartCFrame().Position

        default(v7, Linear, function(p8) -- line: 80
            -- upvalues: p3 (copy), p4 (copy), p5 (copy), clone (copy), clone2 (copy), v11 (copy), v12 (ref)
            if clone.Parent then
                clone.Size = Vector3.new(0.6, p8 * p5 * 2, p8 * p5 * 2)
            end

            if clone2.Parent then
                local v15 = p3 - p4
                local v16 = CFrame.lookAt(Vector3.new(0, 0, 0), v15) * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(0, v11, 0) * Vector3.new(0, 0, 1)
                local v20 = (p3 - p4) * p8 + p4 + v16 * (math.sin((math.pow(9.87 * p8, 0.5))) * 0.16666666666666666 * v15.Magnitude)
                local v21 = v20 - v12

                clone2:PivotTo(CFrame.new(v20, v20 + v21) * CFrame.Angles(0, 1.5707963267948966, 0))
                v12 = v20
            end
        end)
        task.delay(v7, function() -- line: 112
            -- upvalues: p3 (copy), p5 (copy), v5 (copy), clone (copy), clone2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            clone2:Destroy()
            clone:Destroy()
            v5:Destroy()

            local clone3 = ReplicatedStorage.Assets.Effects.HalloweenExplosion:Clone()

            clone3.Position = p3
            clone3.Parent = Workspace
            AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_RUNE_EXPLODE, {
                rollOffMaxDistance = 200,
                rollOffMinDistance = 10,
                position = p3,
                playbackSpeedMultiplier = math.random() * 0.1 + 0.95
            })
            EffectUtil:playEffects({
                clone3
            }, nil, {
                destroyAfterSec = 4,
                sizeMultiplier = 1.2 * p5 / 12
            })
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
