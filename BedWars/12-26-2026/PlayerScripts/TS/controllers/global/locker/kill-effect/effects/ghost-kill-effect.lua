-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local OutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v1 = Color3.fromRGB(115, 192, 144)
local v2 = Color3.fromRGB(48, 117, 87)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "GhostKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 31
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, _) -- line: 35
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), OutExpo (copy), Maid (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), GameSound (copy), KillEffect (copy), v1 (copy), v2 (copy)
    local v5 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Parent = Workspace
    v5:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)
    v5:GiveTask(AudioManager:playAudio(GameSound.GHOST_VACUUM_SUCKING_LOOP, {
        position = clone:GetPivot().Position,
        category = AudioCategory.COSMETICS
    }))

    local v6 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    local v7 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            TweenService:Create(descendant, v6, {
                Transparency = 1
            }):Play()
            TweenService:Create(descendant, v7, {
                Color = v1
            }):Play()

            if descendant.Name == "LeftHand"
                or descendant.Name == "LeftFoot"
                or descendant.Name == "RightHand"
                or descendant.Name == "RightFoot"
                or descendant.Name == "UpperTorso"
                or descendant.Name == "Head" then
                for _, child in ReplicatedStorage.Assets.Effects.GhostSmokeEffect:Clone():GetChildren() do
                    child.Parent = descendant
                    child.Enabled = true
                    child.LockedToPart = false
                    child.Acceleration = Vector3.new(0, 0.1, 0)
                    child.Rate = 25
                end
            end
        elseif descendant:IsA("Texture") or descendant:IsA("Clothing") then
            if descendant:IsA("Texture") then
                TweenService:Create(descendant, v6, {
                    Transparency = 0.45
                }):Play()
            end

            TweenService:Create(descendant, v7, {
                Color3 = v2
            }):Play()
        end
    end

    local Pivot = clone:GetPivot()
    local v8 = RuntimeLib.Promise.new(function() -- line: 85
        -- upvalues: v5 (copy), clone (copy), Pivot (copy), OutExpo (copy), default (copy)
        task.delay(0.75, function() -- line: 86
            -- upvalues: clone (copy), Pivot (copy), OutExpo (copy), default (copy)
            default(1.5, OutExpo, function(p7) -- line: 87
                -- upvalues: clone (copy)
                return clone:PivotTo(p7)
            end, clone:GetPivot(), Pivot * CFrame.new(0, 15, 0)):Play()
        end)
        task.delay(2.25, function() -- line: 96
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end)
    end)

    v5:GiveTask(function() -- line: 100
        -- upvalues: v8 (copy)
        return v8:cancel()
    end)

    return v5
end

return self
