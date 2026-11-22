-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutExpo, OutQuint = v1.Linear, v1.OutExpo, v1.OutQuint
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "SoulLeaveKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 33
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 37
    -- upvalues: AudioCategory (copy), AudioManager (copy), Linear (copy), OutExpo (copy), OutQuint (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    v4:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)
    AudioManager:playAudio(GameSound.GHOST_PILLAR_ERUPT, {
        position = clone:GetPivot().Position,
        category = AudioCategory.COSMETICS
    })

    local function v5(p7) -- line: 53
        -- upvalues: clone (copy)
        return clone:PivotTo(p7)
    end

    local v6 = CFrame.new(0, -3, 0)
    local v7 = CFrame.Angles(1.5707963267948966, 0, 0)

    default(0.5, OutExpo, v5, p6, p6 * v6 * v7)
    default(0.7, OutQuint, function(p8) -- line: 62
        -- upvalues: clone (copy)
        local Descendants = clone:GetDescendants()

        local function v8(p9) -- line: 64
            -- upvalues: p8 (copy)
            if p9:IsA("BasePart") and p8 > p9.Transparency or p9:IsA("GuiObject") or p9:IsA("UIStroke") or p9:IsA("Decal") then
                p9.Transparency = p8
            end
        end

        for v9, v10 in Descendants do
            v8(v10, v9 - 1, Descendants)
        end
    end, 0, 1)

    local clone2 = ReplicatedStorage.Assets.Effects.SoulLeaveKillEffect.DeathEffect:Clone()

    clone2.Position = clone.PrimaryPart:GetPivot().Position
    clone2.Parent = clone.PrimaryPart
    EffectUtil:playEffects({
        clone2
    }, nil, {
        destroyAfterSec = 2.2
    })
    task.delay(0.5, function() -- line: 87
        -- upvalues: p3 (copy), v4 (copy), clone (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy)
        local GhostKillEffect = ReplicatedStorage.Assets.Misc:FindFirstChild("GhostKillEffect")

        if GhostKillEffect ~= nil then
            GhostKillEffect = GhostKillEffect:Clone()
        end

        v4:GiveTask(GhostKillEffect)

        local RootPart = GhostKillEffect:FindFirstChild("RootPart")
        local v11 = if RootPart == nil then RootPart else RootPart:FindFirstChild("HeadAttachment")
        local v12 = if v11 == nil then v11 else v11.WorldCFrame + Vector3.new(0, 0, 0.1)

        if not (RootPart and v12) then
            return v4
        end

        local clone2 = clone.Head:Clone()

        clone2.Neck:Destroy()
        clone2.Anchored = true
        clone2:PivotTo(v12)
        make("WeldConstraint", {
            Part0 = RootPart,
            Part1 = clone2,
            Parent = clone2
        })
        clone2.Parent = GhostKillEffect
        clone2.Transparency = 1

        local Children = clone:GetChildren()

        local function v13(p10) -- line: 126
            -- upvalues: v11 (copy), clone2 (copy), make (copy)
            if not p10:IsA("Accessory") or p10.AccessoryType ~= Enum.AccessoryType.Hat and p10.AccessoryType ~= Enum.AccessoryType.Hair and p10.AccessoryType ~= Enum.AccessoryType.Face then
                return nil
            end

            if p10.AccessoryType == Enum.AccessoryType.Hat then
                local MeshPart = p10:FindFirstChildOfClass("MeshPart")

                if not MeshPart then
                    return nil
                end

                local t4 = {
                    MeshPart.Size.X,
                    MeshPart.Size.Y,
                    MeshPart.Size.Z
                }

                local function v14(p11, p12) -- line: 140
                    return p12 < p11
                end

                table.sort(t4, v14)

                if t4[1] > 3.5 then
                    return nil
                end
            end

            local clone = p10:Clone()
            local v15 = clone:WaitForChild("Handle", 1)

            if not v15 then
                return
            end

            v15.Name = clone.Name
            v15:PivotTo(v11.WorldCFrame)
            make("WeldConstraint", {
                Part0 = v15,
                Part1 = clone2,
                Parent = v15
            })
            v15.Parent = clone2
        end

        for v16, v17 in Children do
            v13(v17, v16 - 1, Children)
        end

        local v18 = clone:FindFirstChild("3DClothing") or clone:FindFirstChild("Clothing")
        local t5 = {
            "Hat",
            "Head",
            "Mesh/Hat",
            "Mesh/Face",
            "Mesh/Head",
            "Mesh/Hair",
            "Mesh/Eyes"
        }

        if v18 ~= nil then
            local Children = v18:GetChildren()

            local function v19(p13) -- line: 172
                -- upvalues: v12 (copy), clone2 (copy), t5 (copy), make (copy)
                local Name = p13.Name

                if table.find(t5, Name) == nil then
                    return
                end

                local clone = p13:Clone()

                clone.Parent = clone2
                make("WeldConstraint", {
                    Part0 = clone,
                    Part1 = clone2,
                    Parent = clone
                })

                if v12 and clone ~= nil then
                    clone:PivotTo(v12)
                end
            end

            for v20, v21 in Children do
                v19(v21, v20 - 1, Children)
            end
        end

        local Descendants = clone2:GetDescendants()

        local function v22(p14) -- line: 196
            if p14:IsA("BasePart") or p14:IsA("Decal") then
                p14.Transparency = 0.5
            end
        end

        for v23, v24 in Descendants do
            local _ = v23 - 1

            if v24:IsA("BasePart") or v24:IsA("Decal") then
                v24.Transparency = 0.5
            end
        end

        GhostKillEffect:PivotTo(clone.PrimaryPart:GetPivot())
        GhostKillEffect.Parent = Workspace

        local Character = p3.killerPlayer.Character
        local _CFrame = CFrame
        local Position = GhostKillEffect:GetPivot().Position
        local v25 = if Character then (if Character == nil then Character else Character.PrimaryPart).Position else GhostKillEffect:GetPivot().LookVector
        local v26 = _CFrame.lookAt(Position, v25)

        local function v27(p15) -- line: 221
            -- upvalues: GhostKillEffect (ref)
            local v28 = math.sin(p15.Y)
            local v29 = math.sin(p15.Y)

            GhostKillEffect:PivotTo(p15 + Vector3.new(v28, 0, v29))
        end

        local _CFrame2 = CFrame
        local Position2 = (GhostKillEffect:GetPivot() + Vector3.new(0, 9, 0)).Position
        local v30 = if Character then (if Character == nil then Character else Character.PrimaryPart).Position else GhostKillEffect:GetPivot().LookVector

        default(2, Linear, v27, v26, _CFrame2.lookAt(Position2, v30))
        default(2, Linear, function(p16) -- line: 243
            -- upvalues: GhostKillEffect (ref)
            for v31, descendant in (GhostKillEffect:GetDescendants()) do
                local _ = v31 - 1

                if descendant:IsA("BasePart") and descendant.Transparency < p16 then
                    descendant.Transparency = p16
                end
            end
        end, 0, 1)
        task.delay(3, function() -- line: 254
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end)
    end)

    return v4
end

return self
