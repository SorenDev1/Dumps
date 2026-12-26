-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "PumpkinBombController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PumpkinBombController"
    p1.miniPumpkinCount = 3
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("PumpkinExplode"):andThen(function(p3) -- line: 37
        -- upvalues: p2 (copy)
        p3:Connect(function(p4) -- line: 38
            -- upvalues: p2 (copy)
            p2:playExplosion(p4.position)
            p2:playMiniEffects(p4.position)
        end)
    end)
end

function self.playExplosion(_, p6) -- line: 54
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        sizeMultiplier = 1
    })
    clone.CFrame = CFrame.new(p6)
    task.delay(2, function() -- line: 61
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.playMiniEffects(p7, p8) -- line: 65
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
    local t4 = {
        (Vector3.new(0, 5, 0)),
        (Vector3.new(6, 2, 3)),
        (Vector3.new(-6, 2, -3))
    }
    local n1 = 0
    local v3 = false

    while true do
        local v4 = n1

        if v3 then
            n1 += 1
            v4 = n1
        else
            v3 = true
        end

        if n1 < p7.miniPumpkinCount then
            local clone = ReplicatedStorage.Assets.Misc.PumpkinBomb:Clone()
            local v5 = clone

            clone.CFrame = CFrame.new(p8)

            for v6, child in (clone:GetChildren()) do
                local _ = v6 - 1

                if child.Name == "Pumpkin" then
                    v5 = child
                    child.CFrame = CFrame.new(p8)
                end
            end

            clone.Parent = Workspace

            local v7 = v5.Position + t4[n1 + 1]

            task.delay(0.1, function() -- line: 98
                -- upvalues: v4 (ref), v5 (ref), v7 (copy), TweenService (copy)
                TweenService:Create(v5, TweenInfo.new(v4 * 0.55 + 0.55, Enum.EasingStyle.Elastic, Enum.EasingDirection.InOut), {
                    Orientation = Vector3.new(90, 180, 90),
                    Position = v7,
                    Size = v5.Size * 2
                }):Play()
            end)
            task.delay(v4 * 0.5 + 0.5, function() -- line: 105
                -- upvalues: p7 (copy), clone (copy), v7 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                p7:playExplosion(v7)
                AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
                    rollOffMaxDistance = 300,
                    position = v7,
                    category = AudioCategory.EFFECTS
                })
                clone:Destroy()
            end)
            n1 = v4
            continue
        end

        break
    end
end

KnitClient.CreateController(self.new())

return nil
