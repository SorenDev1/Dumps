-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "SoulReaverEnchantController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SoulReaverEnchantController"
    p1.effectMap = {}
    p1.effectEndTime = {}
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), VignetteType (copy), KnitController (copy), EnchantBalance (copy), default (copy), GameSound (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 41
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p3.statusEffect ~= StatusEffectType.INVISIBILITY and p3.statusEffect ~= StatusEffectType.SMOKE_INVISIBILITY and p3.statusEffect ~= StatusEffectType.NINJA_INVISIBLE then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        p2.effectEndTime[PlayerFromCharacter] = nil
    end)
    default.Client:Get("SoulReaverEnchantEffect"):Connect(function(p4) -- line: 51
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), VignetteType (copy), EnchantBalance (copy), GameSound (copy)
        local Character = p4.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.CFrame
            end
        end

        if not Character then
            return nil
        end

        local v3 = Workspace:GetServerTimeNow() + EnchantBalance.SOUL_REAVER_DURATION

        p2.effectEndTime[p4.player] = v3

        local v4 = p2.effectMap[p4.player]
        local v5 = v4
        local n1 = 1
        local v6 = Maid.new()
        local v7, v8, v9

        if v4 then
            v9 = false
            v7 = v4
            v8 = 1
        else
            local clone = ReplicatedStorage.Assets.Effects.SoulReaverAura:Clone()

            v5 = clone
            clone.Parent = p4.player.Character
            clone:PivotTo(Character - Vector3.new(0, 3, 0))
            p2.effectMap[p4.player] = clone

            if p4.player == Players.LocalPlayer then
                KnitClient.Controllers.VignetteController:createVignette(VignetteType.SOUL_REAVER)
            end

            v6:GiveTask(function() -- line: 88
                -- upvalues: p4 (copy), p2 (copy), KnitClient (copy), Players (copy), VignetteType (copy)
                p2.effectMap[p4.player] = nil

                if p4.player == Players.LocalPlayer then
                    KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.SOUL_REAVER)
                end
            end)

            local stacks = p4.stacks

            v8 = stacks
            n1 = stacks

            local v10 = AudioManager:playAudioPlayer(GameSound.SOUL_REAVER_LOOP, {
                looped = true,
                volumeMultiplier = 0.75,
                position = Character.Position,
                parent = p4.player.Character
            })

            v9 = true
            v6:GiveTask(function() -- line: 104
                -- upvalues: v10 (copy), TweenService (copy)
                TweenService:Create(v10, TweenInfo.new(0.25), {
                    Volume = 0
                }):Play()
                task.delay(0.4, function() -- line: 108
                    -- upvalues: v10 (copy)
                    return v10:Destroy()
                end)
            end)
            v7 = clone
        end

        v6:GiveTask(v7)

        local stacks = p4.stacks

        if stacks ~= 0 and stacks == stacks and stacks then
            v7.Size = Vector3.new(v7.Size.X + v8 * 0.8, v7.Size.Y, v7.Size.Z + v8 * 0.8)

            local Descendants = v7:GetDescendants()

            local function v13(p5) -- line: 118
                -- upvalues: n1 (ref)
                if p5:IsA("Beam") then
                    p5.Width0 += n1 * 0.2
                    p5.Width1 += n1 * 0.2

                    if p5.CurveSize0 ~= 0 then
                        local v14 = if p5.CurveSize0 < 0 then -1 else 1
                        local CurveSize0 = p5.CurveSize0
                        local v15 = n1

                        p5.CurveSize0 = CurveSize0 + v15 * 0.2 * v14
                    end

                    if p5.CurveSize1 ~= 0 then
                        local v16 = p5.CurveSize1 < 0 and -1 or 1

                        p5.CurveSize1 += n1 * 0.2 * v16
                    end
                end

                if not p5:IsA("ParticleEmitter") then
                    return
                end

                local Pulse = string.match(p5.Name, "Pulse")

                if Pulse ~= 0 and Pulse == Pulse and Pulse ~= "" and Pulse then
                    local v17 = p5.Size.Keypoints[1]
                    local v18 = p5.Size.Keypoints[2]

                    p5.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, v17.Value + n1 * 0.5),
                        NumberSequenceKeypoint.new(1, v18.Value + n1 * 1.2)
                    })
                else
                    local Smoke = string.match(p5.Name, "Smoke")

                    if Smoke ~= 0 and Smoke == Smoke and Smoke ~= "" and Smoke then
                        p5.Rate += n1 * 3
                    else
                        local Souls = string.match(p5.Name, "Souls")

                        if Souls ~= 0 and Souls == Souls and Souls ~= "" and Souls then
                            p5.Rate += n1
                        end
                    end
                end
            end

            for v19, v20 in Descendants do
                v13(v20, v19 - 1, Descendants)
            end
        end

        if not v9 then
            return
        end

        local connection

        connection = RunService.Heartbeat:Connect(function() -- line: 156
            -- upvalues: p4 (copy), v5 (ref), v6 (copy), connection (ref), p2 (copy), Workspace (copy)
            v6:GiveTask(connection)

            local v21 = p2.effectEndTime[p4.player]

            if v21 ~= 0 and v21 == v21 and v21 and not (v21 < Workspace:GetServerTimeNow()) then
                local Character = p4.player.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart
                end

                if Character then
                    if not v5 then
                        return nil
                    end

                    local v22 = Character.CFrame - Vector3.new(0, 3, 0)

                    v5:PivotTo(v22)

                    return
                end

                v6:DoCleaning()

                return nil
            end

            v6:DoCleaning()

            return nil
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
