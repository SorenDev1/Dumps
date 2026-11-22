-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "WinterEventVictoryController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WinterEventVictoryController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Linear (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), FireworkType (copy), default2 (copy), BedWarsAudioBuses (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("WinWinterEvent"):Connect(function(p3, p4) -- line: 40
        -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Linear (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), FireworkType (copy), BedWarsAudioBuses (copy), GameSound (copy)
        task.delay(5, function() -- line: 41
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.WinterEventController:enableThirdPersonMode()
        end)
        KnitClient.Controllers.WinterEventController:tweenWinterEffectStrength(0, 4)

        local v3 = KnitClient.Controllers.WinterEventController:getClimbAudioVolume()

        default(4, Linear, function(p5) -- line: 47
            -- upvalues: v3 (copy), KnitClient (copy)
            KnitClient.Controllers.WinterEventController:setClimbAudioVolume((1 - p5) * v3 + p5 * 0.15)
        end)
        task.wait(1)
        task.spawn(function() -- line: 51
            -- upvalues: p4 (copy), KnitClient (copy), FireworkType (copy)
            local n1 = 0
            local v4 = false

            while true do
                if v4 then
                    n1 += 1
                else
                    v4 = true
                end

                if n1 < 10 then
                    local n2 = 0
                    local v5 = false

                    while true do
                        if v5 then
                            n2 += 1
                        else
                            v5 = true
                        end

                        if n2 < 4 then
                            local v6 = math.random() * 3.141592653589793 * 2
                            local v7 = math.random() * 50 + 20

                            KnitClient.Controllers.FireworkController:playFireworkEffect(p4 + Vector3.new(math.cos(v6) * v7, 40, math.sin(v6) * v7), FireworkType.NORMAL)
                            task.wait(0.1)
                            continue
                        end

                        break
                    end

                    task.wait(2)
                    continue
                end

                break
            end
        end)
        task.wait(3)
        AudioManager:playAudio(GameSound.WINTER_BOSS_VICTORY_TRACK, {
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })

        local LocalPlayer = Players.LocalPlayer

        if table.find(p3, LocalPlayer) == nil then
            return
        end

        local clone = ReplicatedStorage.Assets.Misc.MinigameMountain.WinterRewards:Clone()
        local Present = clone.Present

        Present.Parent = Workspace
        Present:PivotTo(CFrame.new(p4))
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            MaxActivationDistance = 20,
            RequiresLineOfSight = false,
            HoldDuration = 1,
            ActionText = "Open",
            ObjectText = "Summit Gift",
            Parent = Present.PrimaryPart
        }).Triggered:Connect(function() -- line: 111
            -- upvalues: clone (copy), Present (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Workspace (copy), FireworkType (copy), GameSound (copy)
            local Position = Present:GetPrimaryPartCFrame().Position

            KnitClient.Controllers.FireworkController:playFireworkEffect(Position, FireworkType.HEART)
            Present:Destroy()

            local Children = clone:GetChildren()

            local function v10(p6) -- line: 118
                return p6:IsA("BasePart")
            end

            local t4 = {}
            local n3 = 0

            for v11, v12 in Children do
                local _ = v11 - 1

                if v12:IsA("BasePart") == true then
                    n3 += 1
                    t4[n3] = v12
                end
            end

            local n4 = 0
            local n5 = 0

            for _, v13 in t4 do
                if v13:IsA("BasePart") then
                    local clone = v13:Clone()

                    clone.Position = Position
                    clone.Parent = Workspace
                    clone.Velocity = Vector3.new(math.cos(n4) * 33, 40, math.sin(n4) * 33)
                    n4 += 6.283185307179586 / #t4
                    AudioManager:playAudio(GameSound.NEW_EMERALD_PICKUP, {
                        playbackSpeedMultiplier = 1.1 - n5 * 0.1
                    })
                    AudioManager:playAudio(RandomUtil.fromList(GameSound.FIREWORK_EXPLODE_1, GameSound.FIREWORK_EXPLODE_2, GameSound.FIREWORK_EXPLODE_3), {
                        playbackSpeedMultiplier = 1.1 - n5 * 0.1
                    })
                    n5 += 1
                    AudioManager:playAudio(GameSound.EMERALD_GENERATOR_AURA, {
                        rollOffMaxDistance = 120,
                        rollOffMinDistance = 30,
                        volumeMultiplier = 1.5,
                        parent = clone
                    })
                    task.wait(0.2)
                end
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
