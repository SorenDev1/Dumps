-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "PillowKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 29
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, _) -- line: 33
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace

    local PrimaryPart = clone.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.CFrame
    end

    if not PrimaryPart then
        clone:Destroy()

        return v3
    end

    local clone2 = ReplicatedStorage.Assets.Effects.PillowKillEffect:Clone()
    local v4 = clone2:WaitForChild("Main", 3)

    if if v4 == nil then v4 else v4:IsA("Part") then
        KillEffect.hideCharacter(p3, p5)
        clone2:PivotTo(PrimaryPart)
        clone2.Parent = Workspace
        v3:GiveTask(clone2)
        v3:GiveTask(clone)

        local PrimaryPart2 = PrimaryPart
        local v5 = RuntimeLib.Promise.new(function() -- line: 65
            -- upvalues: v3 (copy), v4 (copy), PrimaryPart2 (copy), RuntimeLib (copy), default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
            local clone = ReplicatedStorage.Assets.Effects.WhiteFeatherEffect:Clone()

            clone.Parent = Workspace

            local clone2 = ReplicatedStorage.Assets.Effects.SmallWhiteFeatherEffect:Clone()

            clone2.Parent = Workspace
            v3:GiveTask(clone2)
            v3:GiveTask(clone)

            local Children = v4:GetChildren()

            local function v6(p7, p8) -- line: 73
                return p7.Name < p8.Name
            end

            table.sort(Children, v6)

            local function v7(p9) -- line: 77
                -- upvalues: clone2 (copy), v3 (copy), default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
                if p9:IsA("Model") then
                    local PrimaryPart = p9.PrimaryPart
                    local v8 = p9:WaitForChild("PIllow", 1)
                    local v9 = not PrimaryPart

                    if not v9 then
                        v9 = not (if v8 == nil then v8 else v8:IsA("MeshPart"))
                    end

                    if v9 then
                        default.Warn("[PillowKillEffect] Missing PrimaryPart or PIllow MeshPart on " .. p9:GetFullName())

                        return nil
                    end

                    local v10 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                    local PrimaryPart2 = p9.PrimaryPart

                    if PrimaryPart2 ~= nil then
                        PrimaryPart2 = PrimaryPart2.CFrame
                    end

                    local v11 = TweenService:Create(v8, v10, {
                        CFrame = PrimaryPart2
                    })

                    clone2:PivotTo(CFrame.new(PrimaryPart.Position))
                    v11:Play()
                    task.wait(0.2)

                    local Children = clone2:GetChildren()

                    local function v12(p10) -- line: 107
                        if p10:IsA("ParticleEmitter") then
                            p10:Emit(3)
                        end
                    end

                    for v13, v14 in Children do
                        local _ = v13 - 1

                        if v14:IsA("ParticleEmitter") then
                            v14:Emit(3)
                        end
                    end

                    local v15 = RandomUtil.fromList(GameSound.PILLOW_HIT_1, GameSound.PILLOW_HIT_2, GameSound.PILLOW_HIT_3)
                    local PrimaryPart3 = p9.PrimaryPart

                    if PrimaryPart3 ~= nil then
                        PrimaryPart3 = PrimaryPart3.Position
                    end

                    local t5 = {
                        position = PrimaryPart3,
                        rollOffMaxDistance = 220
                    }

                    t5.category = AudioCategory.COSMETICS
                    v3:GiveTask(AudioManager:playAudio(v15, t5))
                end
            end

            for v16, v17 in Children do
                v7(v17, v16 - 1, Children)
            end

            clone:PivotTo(PrimaryPart2)

            local v18 = RuntimeLib.Promise.delay(0.75):andThen(function() -- line: 135
                -- upvalues: clone (copy), v3 (copy), PrimaryPart2 (copy), RuntimeLib (copy), AudioManager (copy), GameSound (copy)
                if not PrimaryPart2 then
                    return
                end

                local Children = clone:GetChildren()

                local function v19(p11) -- line: 138
                    if p11:IsA("ParticleEmitter") then
                        p11:Emit(30)
                    end
                end

                for v20, v21 in Children do
                    local _ = v20 - 1

                    if v21:IsA("ParticleEmitter") then
                        v21:Emit(30)
                    end
                end

                v3:DoCleaning()
                v3:GiveTask(AudioManager:playAudio(GameSound.PILLOW_HIT_3, {
                    rollOffMaxDistance = 220,
                    volumeMultiplier = 1.5,
                    position = PrimaryPart2.Position
                }))
                RuntimeLib.Promise.delay(1):andThen(function() -- line: 153
                    -- upvalues: clone (copy)
                    clone:Destroy()
                end)
            end)

            v3:GiveTask(function() -- line: 160
                -- upvalues: v18 (copy)
                return v18:cancel()
            end)
        end)

        v3:GiveTask(function() -- line: 164
            -- upvalues: v5 (copy)
            return v5:cancel()
        end)
    else
        default.Warn("[PillowKillEffect] Missing Main Part on PillowKillEffect asset")
        clone:Destroy()
        clone2:Destroy()
    end

    return v3
end

return self
