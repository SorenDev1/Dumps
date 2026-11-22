-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local t1 = {
    {
        time = 0.4,
        color = Color3.fromRGB(255, 0, 255)
    },
    {
        time = 0.4,
        color = Color3.fromRGB(3, 77, 253)
    },
    {
        time = 0.4,
        color = Color3.fromRGB(41, 246, 255)
    },
    {
        time = 0.4,
        color = Color3.fromRGB(43, 255, 14)
    },
    {
        time = 0.4,
        color = Color3.fromRGB(249, 243, 28)
    },
    {
        time = 0.4,
        color = Color3.fromRGB(250, 105, 9)
    },
    {
        time = 0.4,
        color = Color3.fromRGB(254, 41, 174)
    },
    {
        time = 0.4,
        color = Color3.fromRGB(112, 0, 255)
    },
    {
        time = 0.4,
        color = Color3.fromRGB(140, 255, 0)
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "RaveKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 60
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, p4, p5, p6) -- line: 64
    -- upvalues: default (copy), AnimationUtil (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy), KillEffect (copy), t1 (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone:PivotTo(p6)

    local t5 = {}

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Material = Enum.Material.ForceField
            descendant.Color = Color3.fromRGB(0, 0, 0)

            if descendant:IsA("MeshPart") then
                descendant.TextureID = ""
            end

            table.insert(t5, descendant)
        elseif descendant:IsA("Texture") or descendant:IsA("Shirt") then
            descendant:Destroy()
        end
    end

    local v4 = clone:WaitForChild("Humanoid", 5)

    if v4 then
        local v5 = v4:WaitForChild("Animator", 5)

        if v5 then
            local clone2 = ReplicatedStorage.Assets.Effects.RaveHelmet:Clone()

            clone2.Parent = clone
            v4:AddAccessory(clone2)
            WeldUtil:weldCharacterAccessories(clone)

            local v6 = make("Highlight", {
                FillTransparency = 1,
                OutlineTransparency = 0,
                Parent = clone,
                OutlineColor = Color3.fromRGB(255, 255, 255),
                FillColor = Color3.fromRGB(255, 255, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            })

            clone.Parent = Workspace
            KillEffect.hideCharacter(p3, p5)

            local v7 = AudioManager:playAudio(GameSound.RAVE_MUSIC, {
                position = clone:GetPivot().Position
            })
            local v8 = AnimationUtil:playAnimation(v5, GameAnimationUtil:getAssetId(AnimationType.WIGGLE), {
                looped = true
            })

            if v8 ~= nil then
                v8:AdjustSpeed(2)
            end

            v3:GiveTask(function() -- line: 121
                -- upvalues: v7 (copy)
                if v7 then
                    v7:Destroy()
                end
            end)
            v3:GiveTask(function() -- line: 126
                -- upvalues: v8 (copy)
                if v8 then
                    v8:Destroy()
                end
            end)
            v3:GiveTask(clone)
            task.spawn(function() -- line: 132
                -- upvalues: t5 (copy), clone2 (copy), v6 (copy), TweenService (copy), t1 (copy)
                local n1 = 0
                local v9 = false

                while true do
                    if v9 then
                        n1 += 1
                    else
                        v9 = true
                    end

                    if n1 < #t1 then
                        TweenService:Create(v6, TweenInfo.new(t1[n1 + 1].time), {
                            OutlineColor = t1[n1 + 1].color
                        }):Play()

                        for _, v10 in t5 do
                            TweenService:Create(v10, TweenInfo.new(t1[n1 + 1].time), {
                                Color = t1[n1 + 1].color
                            }):Play()
                        end

                        for _, descendant in clone2:GetDescendants() do
                            if descendant:IsA("BasePart") and descendant.Name ~= "Handle" then
                                TweenService:Create(descendant, TweenInfo.new(t1[n1 + 1].time), {
                                    Color = t1[n1 + 1].color
                                }):Play()
                            end
                        end

                        task.wait(t1[n1 + 1].time)
                        continue
                    end

                    break
                end
            end)
            task.delay(2.7, function() -- line: 164
                -- upvalues: t5 (copy), clone2 (copy), TweenService (copy)
                for _, v11 in t5 do
                    TweenService:Create(v11, TweenInfo.new(0.5), {
                        Transparency = 1
                    }):Play()
                end

                for _, descendant in clone2:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        TweenService:Create(descendant, TweenInfo.new(0.5), {
                            Transparency = 1
                        }):Play()
                    end
                end
            end)
            task.delay(#t1 * 0.4, function() -- line: 178
                -- upvalues: v3 (copy)
                v3:DoCleaning()
            end)
        else
            default.Warn("[RaveKillEffect] Missing Animator for player " .. tostring(p4.UserId))
            clone:Destroy()
        end
    else
        default.Warn("[RaveKillEffect] Missing Humanoid for player " .. tostring(p4.UserId))
        clone:Destroy()
    end

    return v3
end

return self
