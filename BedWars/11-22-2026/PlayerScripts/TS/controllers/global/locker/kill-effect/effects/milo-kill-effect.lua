-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService, Workspace = services.CollectionService, services.ReplicatedStorage, services.RunService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getClosestBlockToWorldPosition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").getClosestBlockToWorldPosition
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "MiloKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 38
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, p4, p5, p6) -- line: 42
    -- upvalues: default (copy), Maid (copy), make (copy), scaleModel (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), getClosestBlockToWorldPosition (copy), ItemType (copy), ItemUtil (copy), PlaceUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    task.spawn(function() -- line: 44
        -- upvalues: p3 (copy), p4 (copy), p5 (copy), p6 (copy), v3 (copy), default (copy), make (copy), scaleModel (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), getClosestBlockToWorldPosition (copy), ItemType (copy), ItemUtil (copy), PlaceUtil (copy), KillEffect (copy)
        local v4 = if PlaceUtil.isLobbyServer() then nil else getClosestBlockToWorldPosition(p6.Position)
        local v5 = if v4 == nil then ItemType.GRASS else v4.Name
        local v6 = ReplicatedStorage:WaitForChild("Items", 10)

        if not v6 then
            default.Warn("[MiloKillEffect] Missing ReplicatedStorage.Items")

            return nil
        end

        local v7 = v6:WaitForChild(v5, 3)

        if v7 then
            p5.Archivable = true

            local clone = p5:Clone()

            clone.HumanoidRootPart.Anchored = true
            clone.Parent = Workspace
            v3:GiveTask(clone)
            GameAnimationUtil:playAnimation(clone, AnimationType.ROBLOX_DEFAULT_IDLE, {
                looped = true,
                speed = 1
            })

            local _DamageHighlight_ = clone:FindFirstChild("_DamageHighlight_")

            if _DamageHighlight_ then
                _DamageHighlight_:Destroy()
            end

            KillEffect.hideCharacter(p3, p5)

            local UpperTorso = clone:FindFirstChild("UpperTorso")

            if not UpperTorso then
                return nil
            end

            local v8 = ItemUtil.cloneItemIntoModel(v7)

            v3:GiveTask(v8)
            v8.Parent = UpperTorso
            v8.Name = "MiloKillEffectBlock_" .. tostring(p4.UserId)

            local Descendants = v8:GetDescendants()

            local function v9(p7) -- line: 86
                if p7:IsA("BasePart") then
                    p7.CanCollide = false
                    p7.Anchored = false
                end
            end

            for v10, v11 in Descendants do
                local _ = v10 - 1

                if v11:IsA("BasePart") then
                    v11.CanCollide = false
                    v11.Anchored = false
                end
            end

            CollectionService:AddTag(v8, "DontBlockSwordRaycast")
            v8:PivotTo(UpperTorso.CFrame)
            scaleModel(v8, 2.5)
            make("WeldConstraint", {
                Part0 = v8.PrimaryPart,
                Part1 = UpperTorso,
                Parent = UpperTorso
            })

            local Head = clone:FindFirstChild("Head")

            if Head then
                Head.Transparency = 1
            end

            local v12 = p5:FindFirstChild("3DClothing")

            if v12 ~= nil then
                local Head = v12:FindFirstChild("Head")

                if Head ~= nil then
                    local Children = Head:GetChildren()

                    local function v13(p8) -- line: 114
                        if p8:IsA("MeshPart") then
                            p8.Transparency = 1
                        end

                        if p8:IsA("Part") then
                            p8.Transparency = 1
                        end
                    end

                    for v14, v15 in Children do
                        local _ = v14 - 1

                        if v15:IsA("MeshPart") then
                            v15.Transparency = 1
                        end

                        if v15:IsA("Part") then
                            v15.Transparency = 1
                        end
                    end
                end
            end

            p3:playEffect(UpperTorso.Position)
            task.wait(1.5)
            GameAnimationUtil:playAnimation(clone, AnimationType.ROBLOX_DEFAULT_WALK, {
                looped = true,
                speed = 2
            })

            local Character = p3.killerPlayer.Character
            local v16 = if Character == nil then Character else Character.PrimaryPart

            if Character and v16 then
                local Unit = (clone:GetPivot().Position - v16.Position).Unit
                local v17 = clone:GetPivot().Position + Unit

                clone.HumanoidRootPart.CFrame = CFrame.lookAt(clone:GetPivot().Position, v17, (Vector3.new(0, 1, 0)))
            end

            local Unit = Vector3.new(clone:GetPivot().LookVector.X, 0, clone:GetPivot().LookVector.Z).Unit
            local connection = RunService.Heartbeat:Connect(function(p9) -- line: 152
                -- upvalues: clone (copy), Unit (copy)
                clone:SetPrimaryPartCFrame(clone:GetPrimaryPartCFrame() + Unit * (40 * p9))
            end)

            v3:GiveTask(function() -- line: 159
                -- upvalues: connection (copy)
                if connection and connection.Connected then
                    connection:Disconnect()
                end
            end)
            task.delay(10, function() -- line: 164
                -- upvalues: clone (copy), connection (copy)
                if connection and connection.Connected then
                    connection:Disconnect()
                end

                clone:Destroy()
            end)

            return
        end

        default.Warn("[MiloKillEffect] Missing block item " .. v5)

        return nil
    end)

    return v3
end

function self.playEffect(_, p11) -- line: 174
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local MIMIC_HIDE = GameSound.MIMIC_HIDE
    local clone = ReplicatedStorage.Assets.Effects.MimicBlockEffect:Clone()

    clone.Parent = Workspace
    clone.Position = p11
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 1
    })
    AudioManager:playAudio(MIMIC_HIDE, {
        volumeMultiplier = 0.25,
        position = p11,
        category = AudioCategory.COSMETICS
    })
end

return self
