-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager = out.AnimationUtil, out.RandomUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalloonSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "balloon", "balloon-skin").BalloonSkin
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "FloatAwayKillEffect"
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
    -- upvalues: RuntimeLib (copy), AnimationUtil (copy), Maid (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), KillEffect (copy)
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

    local function v4(p7) -- line: 54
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

    local Animator = clone:FindFirstChild("Humanoid"):FindFirstChild("Animator")
    local v7 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.FLOAT_AWAY_HIT), {
        looped = false
    })

    v3:GiveTask(function() -- line: 71
        -- upvalues: v7 (copy)
        local v8 = v7

        if v7 ~= nil then
            v8 = v7:Destroy()
        end

        return v8
    end)

    if v7 ~= nil then
        v7.Stopped:Connect(function() -- line: 80
            -- upvalues: v3 (copy), Animator (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
            local v9 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.FLOAT_AWAY_LOOP), {
                looped = true
            })

            if v9 then
                v3:GiveTask(v9)
            end
        end)
    end

    local v10 = p6 + Vector3.new(0, 200, 0)
    local PrimaryPart = clone.PrimaryPart

    if PrimaryPart then
        local v11 = TweenService:Create(PrimaryPart, TweenInfo.new(5, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            CFrame = v10
        })

        v11:Play()
        v3:GiveTask(v11)
        v11.Completed:Connect(function() -- line: 101
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)

        local v12 = RuntimeLib.Promise.new(function() -- line: 105
            -- upvalues: p3 (copy), v3 (copy), clone (copy), PrimaryPart (copy), TweenService (copy)
            local t4 = {}
            local n1 = 0
            local v13 = false

            while true do
                if v13 then
                    n1 += 1
                else
                    v13 = true
                end

                if n1 < 3 then
                    local v14 = p3:createBalloon(clone)

                    if v14 then
                        table.insert(t4, v14)
                        p3:hookBalloon(clone, v14)
                        v3:GiveTask(v14)
                        task.wait(0.5)
                        continue
                    end
                end

                break
            end

            task.delay(4, function() -- line: 130
                -- upvalues: t4 (copy), clone (copy), PrimaryPart (copy), TweenService (copy)
                local Descendants = clone:GetDescendants()

                local function v15(p8) -- line: 132
                    -- upvalues: PrimaryPart (copy), TweenService (copy)
                    if p8:IsA("BasePart") or p8:IsA("Decal") then
                        TweenService:Create(PrimaryPart, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                            Transparency = 1
                        }):Play()
                    end
                end

                for v16, v17 in Descendants do
                    v15(v17, v16 - 1, Descendants)
                end

                local function v18(p9) -- line: 143
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p9.Balloon, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                        Transparency = 1
                    }):Play()
                end

                for v19, v20 in t4 do
                    v18(v20, v19 - 1, t4)
                end
            end)
        end)

        v3:GiveTask(function() -- line: 153
            -- upvalues: v12 (copy)
            return v12:cancel()
        end)
    end

    return v3
end

function self.createBalloon(_, p11) -- line: 158
    -- upvalues: default (copy), RandomUtil (copy), AudioManager (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), BalloonSkin (copy), GameSound (copy)
    local BALLOON_FLOAT_AWAY_SKIN_MODELS = BalloonSkin.BALLOON_FLOAT_AWAY_SKIN_MODELS
    local v21 = if BALLOON_FLOAT_AWAY_SKIN_MODELS and #BALLOON_FLOAT_AWAY_SKIN_MODELS > 0 then RandomUtil.fromList(unpack(BALLOON_FLOAT_AWAY_SKIN_MODELS)) else "InflatedBalloon"
    local v22 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v22 then
        default.Warn("[FloatAwayKillEffect] Missing ReplicatedStorage.Assets")

        return nil
    end

    local v23 = v22:WaitForChild("Effects", 3)

    if not v23 then
        default.Warn("[FloatAwayKillEffect] Missing ReplicatedStorage.Assets.Effects")

        return nil
    end

    local v24 = v23:WaitForChild(v21, 3)

    if v24 then
        local clone = v24:Clone()

        clone.Balloon:SetAttribute("IgnoreProjectileCollision", true)
        clone.Balloon:PivotTo(p11.PrimaryPart.CFrame)
        clone.Parent = p11
        clone.Balloon.CollisionGroup = "InflatedBalloons"
        make("BodyForce", {
            Name = "BodyForce",
            Force = Vector3.new(0, Workspace.Gravity * clone.Balloon.Mass * 1.3, 0),
            Parent = clone.Balloon
        })
        make("BodyGyro", {
            D = 1000,
            P = 10,
            CFrame = clone.Balloon.CFrame,
            Parent = clone.Balloon
        })
        AudioManager:playAudio(GameSound.BALLOON_INFLATE, {
            position = clone.Balloon.Position
        })

        return clone
    end

    default.Warn("[FloatAwayKillEffect] Missing balloon effect " .. v21)

    return nil
end

function self.hookBalloon(_, p13, p14) -- line: 200
    -- upvalues: default (copy)
    local v26 = p14:WaitForChild("RopeConstraint", 3)

    if not v26 then
        default.Warn("[FloatAwayKillEffect] Missing RopeConstraint on " .. p14:GetFullName())

        return nil
    end

    v26.Attachment0 = p14.Balloon.Attachment

    local UpperTorso = p13:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyBackAttachment")
    end

    if UpperTorso then
        v26.Attachment1 = UpperTorso
    end
end

return self
