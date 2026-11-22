-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, MathExtras, AudioManager = out.AnimationUtil, out.MathExtras, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, OutBack = v1.InQuad, v1.OutBack
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "ToiletKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 37
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    p1.totalToiletHeight = 7.9
    p1.topOfToiletSeatOffset = 3.4
    p1.insideToiletRelativePositionOffest = Vector3.new(0, 1.38, 0.38)
    p1.characterFloorOffset = 3
    p1.playerPopUpDuration = 0.4
    p1.toiletRiseDuration = 1
    p1.headRiseDuration = 1.2
    p1.playerGoIntoToiletDuration = 1
    p1.playerSpinSpeed = 0.5
    p1.headSize = 3
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 51
    -- upvalues: RuntimeLib (copy), AnimationUtil (copy), MathExtras (copy), AudioManager (copy), InQuad (copy), OutBack (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), CFrameUtil (copy), EntityUtil (copy), GameSound (copy)
    local v4 = Maid.new()
    local v5 = p6.Position - Vector3.new(0, p3.characterFloorOffset, 0)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if Character == nil then
        Character = Vector3.new()
    end

    local Unit = (Vector3.new(Character.X, 0, Character.Z) - Vector3.new(v5.X, 0, v5.Z)).Unit
    local v7 = math.atan2(Unit.X, Unit.Z) + 3.141592653589793
    local v8 = v5 - Vector3.new(0, p3.totalToiletHeight, 0)
    local v9 = v5 + Vector3.new(0, 0, 0)
    local v10 = v5 + Vector3.new(0, p3.topOfToiletSeatOffset, 0)
    local v11 = v9 + CFrame.Angles(0, v7, 0) * p3.insideToiletRelativePositionOffest
    local clone = ReplicatedStorage.Assets.Misc.Toilet:Clone()

    v4:GiveTask(clone)
    clone.Parent = Workspace
    CFrameUtil.setPositionAndGlobalRotationRadians(clone, v8, (Vector3.new(0, v7, 0)))
    p5.Archivable = true

    local clone2 = p5:Clone()

    clone2.HumanoidRootPart.Anchored = true
    v4:GiveTask(clone2)
    clone2.Parent = Workspace

    if clone2.PrimaryPart then
        clone2.PrimaryPart.CFrame = p6
    end

    local _DamageHighlight_ = clone2:FindFirstChild("_DamageHighlight_")

    if _DamageHighlight_ then
        _DamageHighlight_:Destroy()
    end

    local v12 = EntityUtil:getEntity(clone2)

    if v12 then
        v12:hideNametag()
    end

    local Head = clone2:FindFirstChild("Head")

    if Head ~= nil then
        Head = Head:FindFirstChild("Nametag")
    end

    if Head then
        Head:Destroy()
    end

    local Head2 = clone2:FindFirstChild("Head")

    if Head2 ~= nil then
        Head2 = Head2:FindFirstChild("StatusEffectTagGui")
    end

    if Head2 then
        Head2:Destroy()
    end

    p3:hideCharacter(p5)

    local v13 = AnimationUtil:playAnimation(clone2, GameAnimationUtil:getAssetId(AnimationType.ROBLOX_GHOST_FLOATING))

    if v13 then
        v4:GiveTask(v13)
    end

    local PrimaryPart = clone2.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position + Vector3.new(0, 7, 0)
    end

    if PrimaryPart == nil then
        PrimaryPart = Vector3.new()
    end

    local v14 = TweenInfo.new(p3.playerPopUpDuration, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
    local v15 = TweenService:Create(clone2.PrimaryPart, v14, {
        CFrame = CFrame.new(PrimaryPart)
    })

    v15:Play()
    v4:GiveTask(v15)

    local v16 = RuntimeLib.Promise.new(function() -- line: 150
        -- upvalues: p3 (copy), v4 (copy), v7 (copy), v9 (copy), v10 (copy), v11 (copy), clone (copy), clone2 (copy), v13 (copy), PrimaryPart (ref), MathExtras (copy), AudioManager (copy), InQuad (copy), OutBack (copy), TweenService (copy), default (copy), GameSound (copy)
        local v17 = TweenInfo.new(p3.toiletRiseDuration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        local v18 = TweenService:Create(clone.PrimaryPart, v17, {
            CFrame = CFrame.new(v9) * clone:GetPivot().Rotation
        })

        v18:Play()
        v4:GiveTask(v18)
        v18.Completed:Wait()
        v4:GiveTask(AudioManager:playAudio(GameSound.TOILET_FLUSH, {
            volumeMultiplier = 5,
            position = v10
        }))

        local PrimaryPart3 = clone2.PrimaryPart

        if PrimaryPart3 ~= nil then
            PrimaryPart3 = PrimaryPart3.Rotation.Y
        end

        if PrimaryPart3 == nil then
            PrimaryPart3 = 0
        end

        local v19 = PrimaryPart3
        local Scale = clone2:GetScale()

        default(p3.playerGoIntoToiletDuration, InQuad, function(p7) -- line: 181
            -- upvalues: v19 (ref), Scale (copy), p3 (copy), v11 (copy), clone2 (copy), PrimaryPart (ref), MathExtras (copy)
            local v20 = PrimaryPart:Lerp(v11, p7)
            local v21 = v19

            v19 = v21 + p3.playerSpinSpeed * p7

            local v23 = Vector3.new(0, v19, 0)
            local v24 = CFrame.new(v20) * CFrame.Angles(v23.X, v23.Y, v23.Z)

            if clone2.PrimaryPart then
                clone2.PrimaryPart.CFrame = v24
            end

            clone2:ScaleTo(MathExtras:lerp(Scale, 0.1, p7))
        end):Play():Wait()

        local Head = clone2:FindFirstChild("Head")
        local v25 = clone2:FindFirstChild("3DClothing")

        if v25 ~= nil then
            v25 = v25:FindFirstChild("Head")
        end

        local Descendants = clone2:GetDescendants()

        local function v26(p8) -- line: 202
            -- upvalues: Head (copy), v25 (ref)
            if Head and (p8:IsDescendantOf(Head) or p8 == Head) or v25 and (p8:IsDescendantOf(v25) or p8 == v25) then
                return nil
            end

            if p8:IsA("BasePart") then
                p8.Transparency = 1
                p8.CanCollide = false
            elseif p8:IsA("Decal") then
                p8.Transparency = 1
            elseif p8:IsA("BillboardGui") then
                p8:Destroy()
            end
        end

        for v27, v28 in Descendants do
            v26(v28, v27 - 1, Descendants)
        end

        task.wait(0.4)

        if v13 ~= nil then
            v13:Destroy()
        end

        local v29 = v11 + Vector3.new(0, 0, 0)
        local v30 = v10 + Vector3.new(0, -2, 0)
        local v31 = default(p3.headRiseDuration, OutBack, function(p9) -- line: 238
            -- upvalues: v29 (copy), v30 (copy), v7 (copy), clone2 (copy), MathExtras (copy)
            local v32 = v29:Lerp(v30, p9)
            local v33 = Vector3.new(0, v7, 0)

            clone2:PivotTo(CFrame.new(v32) * CFrame.fromEulerAnglesYXZ(v33.X, v33.Y, v33.Z))
            clone2:ScaleTo(MathExtras:lerp(0.1, 2, p9))
        end)

        v4:GiveTask(function() -- line: 249
            -- upvalues: v31 (copy)
            return v31:Cancel()
        end)
        v31:Play():Wait()
        task.delay(4, function() -- line: 254
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end)
    end)

    v4:GiveTask(function() -- line: 258
        -- upvalues: v16 (copy)
        return v16:cancel()
    end)

    return v4
end

return self
