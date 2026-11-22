-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SpiritAssassinKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 30
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, p4, p5, _) -- line: 34
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Maid (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()
    local PrimaryPart = p5.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.CFrame
    end

    if PrimaryPart ~= nil then
        local v4 = EntityUtil:getEntity(p4)

        if v4 ~= nil then
            v4:hideNametag()
        end

        p5.Archivable = true

        local clone = p5:Clone()

        clone.HumanoidRootPart.Anchored = true
        clone.Parent = Workspace

        local Animator = clone.Humanoid.Animator

        KillEffect.hideCharacter(p3, p5)
        v3:GiveTask(clone)

        local v5 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.SPIRIT_ASSASSIN_KILL_EFFECT_PLAYER), {
            looped = true
        })

        v3:GiveTask(AudioManager:playAudio(GameSound.SPIRIT_ASSASSIN_GHOST_DRAG, {
            rollOffMaxDistance = 160,
            looped = false,
            volumeMultiplier = 0.8,
            position = PrimaryPart.Position
        }))
        v3:GiveTask(p3:setupGhosts(clone, PrimaryPart, v3))

        if v5 ~= nil then
            v5.Stopped:Connect(function() -- line: 68
                -- upvalues: v3 (copy), clone (copy)
                if v3 ~= nil then
                    v3:DoCleaning()
                end

                if clone ~= nil then
                    clone:Destroy()
                end
            end)
        end

        task.delay(7.12, function() -- line: 79
            -- upvalues: v3 (copy), clone (copy)
            if v3 ~= nil then
                v3:DoCleaning()
            end

            if clone ~= nil then
                clone:Destroy()
            end
        end)
    end

    return v3
end

function self.setupGhosts(p7, p8, p9, p10) -- line: 91
    -- upvalues: AnimationUtil (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
    local clone = p8:Clone()
    local clone2 = p8:Clone()
    local clone3 = p8:Clone()
    local t4 = {
        clone,
        clone2,
        clone3
    }

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    clone:PivotTo(p9)
    clone.Name = "GhostFront"
    clone2.HumanoidRootPart.Anchored = true
    clone2.Parent = Workspace
    clone2:PivotTo(p9)
    clone2.Name = "GhostBack1"
    clone3.HumanoidRootPart.Anchored = true
    clone3.Parent = Workspace
    clone3:PivotTo(p9)
    clone3.Name = "GhostBack2"

    local Animator = clone.Humanoid.Animator
    local Animator2 = clone2.Humanoid.Animator
    local Animator3 = clone3.Humanoid.Animator
    local v6 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.SPIRIT_ASSASSIN_KILL_EFFECT_GHOST_1), {
        looped = false
    })
    local v7 = AnimationUtil:playAnimation(Animator2, GameAnimationUtil:getAssetId(AnimationType.SPIRIT_ASSASSIN_KILL_EFFECT_GHOST_2), {
        looped = false
    })
    local v8 = AnimationUtil:playAnimation(Animator3, GameAnimationUtil:getAssetId(AnimationType.SPIRIT_ASSASSIN_KILL_EFFECT_GHOST_3), {
        looped = false
    })

    if v6 ~= nil then
        v6.Stopped:Connect(function() -- line: 123
            -- upvalues: clone (copy)
            if clone ~= nil then
                clone:Destroy()
            end
        end)
    end

    if v7 ~= nil then
        v7.Stopped:Connect(function() -- line: 132
            -- upvalues: clone2 (copy)
            if clone2 ~= nil then
                clone2:Destroy()
            end
        end)
    end

    if v8 ~= nil then
        v8.Stopped:Connect(function() -- line: 141
            -- upvalues: clone3 (copy)
            if clone3 ~= nil then
                clone3:Destroy()
            end
        end)
    end

    p10:GiveTask(clone)
    p10:GiveTask(clone2)
    p10:GiveTask(clone3)
    p7:applyGhostEffects(t4)

    return p10
end

function self.applyGhostEffects(_, p12) -- line: 154
    -- upvalues: TweenService (copy)
    local function v9(p13) -- line: 156
        -- upvalues: TweenService (copy)
        for _, descendant in p13:GetDescendants() do
            if descendant:IsA("BasePart") and descendant.Transparency < 0.5 then
                if descendant:GetAttribute("SpiritTransparency") == nil then
                    descendant:SetAttribute("SpiritTransparency", descendant.Transparency)
                end

                TweenService:Create(descendant, TweenInfo.new(0.1), {
                    Transparency = 0.369
                }):Play()
                descendant.Material = Enum.Material.ForceField
            end
        end
    end

    for v10, v11 in p12 do
        v9(v11, v10 - 1, p12)
    end
end

return self
