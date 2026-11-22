-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager, WorldUtil = out.GameQueryUtil, out.AudioManager, out.WorldUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, TableUtil = src.KnitClient, src.TableUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutCirc, OutExpo = v1.Linear, v1.OutCirc, v1.OutExpo
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "DeadToMeEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DeadToMeEmoteController"
end

function self.KnitStart(p2) -- line: 47
    -- upvalues: BedWarsAudioBuses (copy), GameQueryUtil (copy), AudioManager (copy), WorldUtil (copy), KnitClient (copy), TableUtil (copy), Linear (copy), OutCirc (copy), OutExpo (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), KnitController (copy), AnimationType (copy), BLOCK_SIZE (copy), EmoteType (copy), GamePlayerUtil (copy), GameSound (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local DEAD_TO_ME = EmoteType.DEAD_TO_ME
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 55
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 61
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 65
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 68
        -- upvalues: BedWarsAudioBuses (copy), GameQueryUtil (copy), AudioManager (copy), WorldUtil (copy), TableUtil (copy), Linear (copy), OutCirc (copy), OutExpo (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), BLOCK_SIZE (copy), GamePlayerUtil (copy), GameSound (copy), WeldUtil (copy)
        if not p6.PrimaryPart then
            return nil
        end

        local Humanoid = p6.Humanoid

        if not Humanoid then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Misc.ReaperScythe:Clone()

        clone.Parent = p6

        local Descendants = clone:GetDescendants()

        local function v6(p9) -- line: 82
            -- upvalues: GameQueryUtil (copy)
            if p9:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(p9, true)
                p9.Transparency = 1
            end
        end

        for v7, v8 in Descendants do
            local _ = v7 - 1

            if v8:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v8, true)
                v8.Transparency = 1
            end
        end

        WeldUtil:weldCharacterAccessories(p6)

        local clone2

        p8:GiveTask(p4:watchEmoteAnimation(p5, p6, AnimationType.GRIM_REAPER_DEAD_TO_ME_EMOTE, function(p10) -- line: 94
            -- upvalues: p8 (copy), clone (copy), clone2 (ref), BedWarsAudioBuses (copy), AudioManager (copy), Linear (copy), OutExpo (copy), default (copy), GameSound (copy)
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("scythe_spawn"):Connect(function() -- line: 98
                -- upvalues: p8 (copy), clone (copy), BedWarsAudioBuses (copy), AudioManager (copy), Linear (copy), default (copy), GameSound (copy)
                p8:GiveTask(AudioManager:playAudio(GameSound.SCYTHE_PULL_1, {
                    bus = BedWarsAudioBuses.EMOTE_MUSIC
                }))
                default(1, Linear, function(p11) -- line: 102
                    -- upvalues: clone (copy)
                    for v10, descendant in (clone:GetDescendants()) do
                        local _ = v10 - 1

                        if descendant:IsA("BasePart") then
                            descendant.Transparency = p11
                        end
                    end
                end, 1, 0)
                p8:GiveTask(clone)
            end))
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("scythe_hide"):Connect(function() -- line: 120
                -- upvalues: p8 (copy), clone (copy), clone2 (ref), BedWarsAudioBuses (copy), AudioManager (copy), Linear (copy), OutExpo (copy), default (copy), GameSound (copy)
                p8:GiveTask(AudioManager:playAudio(GameSound.SCYTHE_PULL_2, {
                    bus = BedWarsAudioBuses.EMOTE_MUSIC
                }))
                default(0.3, OutExpo, function(p12) -- line: 124
                    -- upvalues: clone (copy)
                    for v12, descendant in (clone:GetDescendants()) do
                        local _ = v12 - 1

                        if descendant:IsA("BasePart") then
                            descendant.Transparency = p12
                        end
                    end
                end, 0, 1)
                default(1, Linear, function(p13) -- line: 135
                    -- upvalues: clone2 (ref)
                    for v13, descendant in (clone2:GetDescendants()) do
                        local _ = v13 - 1

                        if not descendant:IsA("BasePart") or descendant.Transparency == 1 then
                            if descendant:IsA("TextLabel") then
                                descendant.TextTransparency = p13
                            end
                        else
                            descendant.Transparency = p13
                        end
                    end
                end, 0, 1)
            end))
        end))

        local CFrame = p6.PrimaryPart.CFrame
        local v14 = p6.PrimaryPart.CFrame.RightVector * 5
        local v15 = p6.PrimaryPart.CFrame.LookVector * 1.2
        local v17 = Vector3.new(0, -Humanoid.HipHeight + 0.5, 0)
        local v18 = CFrame + v14 - v15 + v17
        local v19 = v18 - Vector3.new(0, BLOCK_SIZE, 0)

        clone2 = ReplicatedStorage.Assets.Misc.Gravestone:Clone()
        clone2:PivotTo(v19)

        local PrimaryPartPosition = p6.PrimaryPart.Position
        local v20 = WorldUtil.getPlayersInFrontWithAngle({
            maxAngle = 25,
            position = p6.PrimaryPart.Position,
            direction = p6.PrimaryPart.CFrame.LookVector,
            maxDistance = BLOCK_SIZE * 30
        })

        local function v21(p14, p15) -- line: 170
            -- upvalues: PrimaryPartPosition (copy)
            local Character = p14.Character

            if Character ~= nil then
                Character = Character:GetPivot()
            end

            if not Character then
                local Character2 = p15.Character

                if Character2 ~= nil then
                    Character2 = Character2:GetPivot()
                end

                Character = not Character2
            end

            if Character then
                return false
            end

            return (PrimaryPartPosition - p14.Character:GetPivot().Position).Magnitude > (PrimaryPartPosition - p15.Character:GetPivot().Position).Magnitude
        end

        table.sort(v20, v21)

        local t7 = {}
        local n1 = 0

        for v22, v23 in v20 do
            local _ = v22 - 1

            if v23 ~= Players:GetPlayerByUserId(p5) == true then
                n1 += 1
                t7[n1] = v23
            end
        end

        local v24 = TableUtil.Reverse(t7)
        local GravestoneText = clone2.Root.GravestoneModel.Gravestone.SurfaceGui.GravestoneText

        GravestoneText.RichText = true

        local t8 = {
            "Forever Missed",
            "RIP",
            "Here Lies",
            "Sleep Well",
            "Farewell"
        }
        local v25 = t8[math.random(0, #t8 - 1) + 1]

        if #v24 > 0 then
            GravestoneText.Text = v25 .. "\n" .. GamePlayerUtil.getGamePlayer(v24[1]):getDisplayName()
        else
            GravestoneText.Text = v25 .. "\nYou"
        end

        clone2.Parent = Workspace
        p8:GiveTask(clone2)
        default(1, Linear, function(p16) -- line: 218
            -- upvalues: clone2 (ref)
            for v26, descendant in (clone2:GetDescendants()) do
                local _ = v26 - 1

                if descendant:IsA("BasePart") and descendant.Transparency ~= 1 then
                    descendant.Transparency = p16
                end
            end
        end, 1, 0)

        local n2 = 0

        p8:GiveTask(RunService.Heartbeat:Connect(function(p17) -- line: 230
            -- upvalues: n2 (ref)
            n2 += p17
        end))

        local v27 = AudioManager:playAudio(GameSound.ROCK_RUMBLE, {
            playbackSpeedMultiplier = 0.5,
            position = clone2:GetPivot().Position,
            bus = BedWarsAudioBuses.EMOTE_MUSIC
        })

        p8:GiveTask(v27)
        default(1.5, Linear, function(p18) -- line: 239
            -- upvalues: v27 (copy)
            local v28 = v27:getAudioPlayer()

            if not v28 then
                return nil
            end

            v28.Volume = p18
        end, 1, 0)
        default(2, OutCirc, function(p19) -- line: 246
            -- upvalues: clone2 (ref), n2 (ref)
            local clone = clone2

            clone:PivotTo(p19 + Vector3.new((math.sin(n2 * 60) - 1) / 20, (math.sin(n2 * 70) - 1) / 20, (math.cos(n2 * 80) - 1) / 20))
        end, v19, v18)
    end

    function self.onDisable(_, _, _, _) -- line: 253
    end

    EmoteHandlerController:registerHandler(DEAD_TO_ME, self)
end

KnitClient.CreateController(self.new())

return nil
