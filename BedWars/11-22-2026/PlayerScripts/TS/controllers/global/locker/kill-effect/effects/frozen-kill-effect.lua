-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "FrozenKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 26
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 30
    -- upvalues: AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local _DamageHighlight_ = clone:FindFirstChild("_DamageHighlight_")

    if _DamageHighlight_ then
        _DamageHighlight_:Destroy()
    end

    local Descendants = clone:GetDescendants()

    local function v4(p7) -- line: 47
        if p7:IsA("GuiObject") or p7:IsA("UIStroke") or p7:IsA("Decal") then
            p7.Transparency = 1
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("GuiObject") or v6:IsA("UIStroke") or v6:IsA("Decal") then
            v6.Transparency = 1
        end
    end

    AudioManager:playAudio(GameSound.SEAHORSE_FREEZE, {
        position = p6.Position
    })

    local clone2 = ReplicatedStorage.Assets.Effects.FrostKillEffect:Clone()

    for v7, child in (clone2.Root["ice shards"]:GetChildren()) do
        local _ = v7 - 1

        if child:IsA("Model") then
            p3:fade(child:GetChildren(), "out")
        end
    end

    p3:fade(clone2.Root.ice:GetChildren(), "out")
    clone2:PivotTo(p6)
    clone2.Parent = Workspace
    v3:GiveTask(clone2)

    local n1 = 0

    for v8, child in (clone2.Root["ice shards"]:GetChildren()) do
        local _ = v8 - 1

        if child:IsA("Model") then
            task.delay(n1 * 0.5, function() -- line: 80
                -- upvalues: p3 (copy), child (copy)
                p3:fade(child:GetChildren(), "in", 1)
            end)
            n1 += 1
        end
    end

    p3:fade(clone2.Root.ice:GetChildren(), "in", 1.5)
    task.delay(4, function() -- line: 90
        -- upvalues: p3 (copy), clone (copy), clone2 (copy)
        p3:fade(clone:GetDescendants(), "out", 1.5)

        for v10, child in (clone2.Root["ice shards"]:GetChildren()) do
            local _ = v10 - 1

            if child:IsA("Model") then
                p3:fade(child:GetChildren(), "out", 1.5)
            end
        end

        p3:fade(clone2.Root.ice:GetChildren(), "out", 1.5)
    end)
    task.delay(5.5, function() -- line: 103
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

function self.fade(_, p9, p10, p11) -- line: 108
    -- upvalues: Linear (copy), default (copy)
    local function v11(p12) -- line: 110
        -- upvalues: p10 (copy), p11 (copy), Linear (copy), default (copy)
        if not p12:IsA("BasePart") then
            return
        end

        local default2, v12, Linear2, v13, v14, v15

        if p11 == 0 then
            v15 = true
        elseif p11 == p11 and p11 then
            default2 = default
            v12 = p11
            Linear2 = Linear

            v13 = function(p13) -- line: 113
                -- upvalues: p12 (copy)
                p12.LocalTransparencyModifier = p13
            end

            v14 = if p10 == "in" then 1 else 0
            v15 = false
        else
            v15 = true
        end

        if not v15 then
            default2(v12, Linear2, v13, v14, p10 == "in" and 0 or 1):Play()
        else
            p12.LocalTransparencyModifier = p10 == "in" and 0 or 1
        end
    end

    for v16, v17 in p9 do
        v11(v17, v16 - 1, p9)
    end
end

return self
