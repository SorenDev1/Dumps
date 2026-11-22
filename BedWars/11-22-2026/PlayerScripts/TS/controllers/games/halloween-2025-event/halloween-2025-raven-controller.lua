-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local Halloween2025MapConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "maps", "halloween-2025", "halloween-2025-map-config").Halloween2025MapConfig
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "Halloween2025RavenController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: GameKnitController (copy), GameType (copy), default2 (copy)
    GameKnitController.constructor(p1, { GameType.BEDWARS })
    p1.Name = "Halloween2025RavenController"
    p1.setRavenGroupAmbient = default2.Client:Get("SetRavenGroupAmbient")
    p1.getAllRavenGroupsAmbient = default2.Client:Get("GetAllRavenGroupsAmbient")
    p1.ravenGroupMap = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: GameKnitController (copy), Halloween2025MapConfig (copy)
    GameKnitController.KnitStart(p2)

    if not Halloween2025MapConfig.ENABLED_RAVEN_SPAWNS then
        return nil
    end

    for v3, v4 in (p2.getAllRavenGroupsAmbient:CallServer()) do
        p2:spawnRavenGroup(v3, v4.otherPositions)
    end
end

function self.onGameInit(p3) -- line: 55
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), Halloween2025MapConfig (copy), GameSound (copy)
    if not Halloween2025MapConfig.ENABLED_RAVEN_SPAWNS or KnitClient.Controllers.MatchController:getCustomMatchConfig() then
        return nil
    end

    p3.maid = Maid.new()
    KnitClient.Controllers.PreloadController:runPreload({
        animations = { AnimationType.HALLOWEEN_RAVEN_FLIGHT_LOOP },
        sounds = {
            GameSound.HALLOWEEN_RAVENS_1,
            GameSound.HALLOWEEN_RAVENS_2
        }
    })
    p3.maid:GiveTask(function() -- line: 68
        -- upvalues: p3 (copy)
        table.clear(p3.ravenGroupMap)
    end)
    p3.maid:GiveTask(p3.setRavenGroupAmbient:Connect(function(p4, p5, p6) -- line: 71
        -- upvalues: p3 (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), GameSound (copy)
        if p4 then
            p3:spawnRavenGroup(p5, p6 or {})
        else
            local v5 = p3.ravenGroupMap[p5]

            if not v5 then
                return nil
            end

            v5.maid:GiveTask(task.delay(2.5, function() -- line: 82
                -- upvalues: p5 (copy), v5 (copy), p3 (copy)
                v5.maid:Destroy()
                p3.ravenGroupMap[p5] = nil
            end))
            AudioManager:playAudio(RandomUtil.fromList(GameSound.HALLOWEEN_RAVENS_1, GameSound.HALLOWEEN_RAVENS_2), {
                rollOffMaxDistance = 120,
                volumeMultiplier = 0.7,
                position = p5
            })

            local models = v5.models

            local function v6(p7) -- line: 94
                -- upvalues: v5 (copy), Linear (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy)
                local v7 = GameAnimationUtil:playAnimation(p7.AnimationController.Animator, AnimationType.HALLOWEEN_RAVEN_FLIGHT_LOOP)

                if v7 then
                    v7:Play()
                    v5.maid:GiveTask(function() -- line: 98
                        -- upvalues: v7 (copy)
                        v7:Stop()
                        v7:Destroy()
                    end)
                end

                local Pivot = p7:GetPivot()
                local PivotPosition = Pivot.Position
                local v8 = Pivot.LookVector * ((35 + math.random() * 15) * BLOCK_SIZE)
                local v10 = Vector3.new(0, 35 + math.random() * 15, 0)
                local v11 = PivotPosition + v8 + v10
                local LookVector = Pivot.LookVector
                local v12 = CFrame.new(v11, v11 + LookVector)
                local v13 = default(2.5, Linear, function(p8) -- line: 112
                    -- upvalues: p7 (copy), Pivot (copy), v12 (copy)
                    p7:PivotTo(Pivot:Lerp(v12, p8))
                end)

                v13:Play()
                v5.maid:GiveTask(function() -- line: 116
                    -- upvalues: v13 (copy)
                    v13:Cancel()
                end)
                v5.maid:GiveTask(task.delay(2, function() -- line: 119
                    -- upvalues: p7 (copy), v5 (copy), Linear (copy), default (copy)
                    local Descendants = p7:GetDescendants()

                    local function v14(p9) -- line: 121
                        -- upvalues: v5 (copy), Linear (copy), default (copy)
                        if not p9:IsA("BasePart") then
                            return nil
                        end

                        local Transparency = p9.Transparency

                        if Transparency == 1 then
                            return nil
                        end

                        local v15 = default(0.5, Linear, function(p10) -- line: 129
                            -- upvalues: p9 (copy), Transparency (copy)
                            if p9.Parent ~= nil then
                                p9.Transparency = p10 * 1 + (1 - p10) * Transparency
                            end
                        end)

                        v15:Play()
                        v5.maid:GiveTask(function() -- line: 135
                            -- upvalues: v15 (copy)
                            v15:Cancel()
                        end)
                    end

                    for v16, v17 in Descendants do
                        v14(v17, v16 - 1, Descendants)
                    end
                end))
            end

            for v18, v19 in models do
                v6(v19, v18 - 1, models)
            end
        end
    end))
end

function self.spawnRavenGroup(p11, p12, p13) -- line: 150
    -- upvalues: Maid (copy)
    local v20 = Maid.new()
    local t4 = { p11:spawnRavenModel(p12, v20) }
    local v21 = #t4
    local v22 = table.create(#p13)

    for v23, v24 in p13 do
        local _ = v23 - 1

        v22[v23] = p11:spawnRavenModel(v24, v20)
    end

    table.move(v22, 1, #v22, v21 + 1, t4)

    for v25, v26 in t4 do
        local _ = v25 - 1

        v20:GiveTask(v26)
    end

    p11.ravenGroupMap[p12] = {
        otherPositions = p13,
        models = t4,
        maid = v20
    }
end

function self.spawnRavenModel(_, p15, p16) -- line: 181
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.Raven:Clone()

    clone:PivotTo(CFrame.new(p15 - Vector3.new(0, 0.8, 0)) * CFrame.Angles(0, math.rad(360 * math.random()), 0))
    clone.Parent = Workspace

    local v29 = GameAnimationUtil:playAnimation(clone.AnimationController.Animator, AnimationType.HALLOWEEN_RAVEN_IDLE_LOOP)

    if v29 then
        v29:Play()
        p16:GiveTask(function() -- line: 193
            -- upvalues: v29 (copy)
            v29:Stop()
            v29:Destroy()
        end)
    end

    return clone
end

KnitClient.CreateController(self.new())

return nil
