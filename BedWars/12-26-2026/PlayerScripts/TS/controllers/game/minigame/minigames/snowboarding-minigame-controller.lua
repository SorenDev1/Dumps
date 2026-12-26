-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local MathExtras, AudioManager = out.MathExtras, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InOutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MinigameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta").MinigameType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SnowboardingMinigameCountdownGUI = RuntimeLib.import(script, script.Parent, "snowboarding-minigame-countdown-gui").SnowboardingMinigameCountdownGUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "SnowboardingMinigameController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SnowboardingMinigameController"
    p1.avalancheMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: AudioManager (copy), InOutQuad (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), MinigameType (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:WaitFor("MinigameStarted"):expect():Connect(function(p3) -- line: 49
        -- upvalues: p2 (copy), MinigameType (copy)
        if p3.minigame.type == MinigameType.SNOWBOARDING then
            p2:onMinigameStart()
        end
    end)
    default2.Client:WaitFor("MinigameEnded"):expect():Connect(function(p4) -- line: 55
        -- upvalues: p2 (copy), MinigameType (copy)
        if p4.minigame.type == MinigameType.SNOWBOARDING then
            p2:onMinigameEnded()
        end
    end)
    default2.Client:WaitFor("SnowboardingMinigameCountdown"):expect():Connect(function(p5) -- line: 60
        -- upvalues: p2 (copy), AudioManager (copy), InOutQuad (copy), Players (copy), Workspace (copy), default (copy), GameSound (copy)
        p2.raceStartTime = p5.endTime
        task.spawn(function() -- line: 62
            -- upvalues: p5 (copy), p2 (copy), AudioManager (copy), InOutQuad (copy), Players (copy), Workspace (copy), default (copy), GameSound (copy)
            local CameraType = Workspace.CurrentCamera.CameraType

            Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
            task.delay(5, function() -- line: 66
                -- upvalues: CameraType (copy), Workspace (copy)
                Workspace.CurrentCamera.CameraType = CameraType
            end)

            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer ~= nil then
                LocalPlayer = LocalPlayer.Character
            end

            if LocalPlayer ~= nil then
                LocalPlayer = LocalPlayer:GetPivot().Position + Vector3.new(0, 1, -12)
            end

            if LocalPlayer == nil then
                LocalPlayer = Workspace.CurrentCamera:GetPivot().Position
            end

            local v3 = CFrame.new((Vector3.new(0, 5020, 100))) * CFrame.Angles(0, 0, 0)

            Workspace.CurrentCamera:PivotTo(v3)

            local v4 = CFrame.new(LocalPlayer) * CFrame.Angles(0.3490658503988659, 3.141592653589793, 0)

            task.delay(2, function() -- line: 96
                -- upvalues: v3 (copy), v4 (copy), InOutQuad (copy), Workspace (copy), default (copy)
                default(3, InOutQuad, function(p6) -- line: 97
                    -- upvalues: v3 (copy), v4 (copy), Workspace (copy)
                    Workspace.CurrentCamera:PivotTo(v3:Lerp(v4, p6))
                end, 0, 1)
            end)

            local v5 = p5.endTime - Workspace:GetServerTimeNow()
            local v6 = os.time() + v5

            if v6 < os.time() then
                return nil
            end

            p2:showCountdownUI(v6)

            while os.time() < v6 do
                task.wait(0.1)
            end

            p2:hideCountdownUI()
            AudioManager:playAudio(GameSound.BRIDGE_DUEL_WHISTLE)
        end)
    end)
    CollectionService:GetInstanceAddedSignal("SnowboardingAvalanche"):Connect(function(p7) -- line: 118
        -- upvalues: p2 (copy)
        p2.avalanche = p7
    end)
    default2.Client:Get("SnowboardingMinigamePlayerFinishedRace"):Connect(function(p8) -- line: 122
        -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        if p8.player == Players.LocalPlayer then
        end

        AudioManager:playAudio(GameSound.CONFETTI)

        local clone = ReplicatedStorage.Assets.Effects.ConfettiBedBreakParticle:Clone()
        local Character = p8.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return
        end

        local v7 = Character.Position + Vector3.new(0, 3, 0)

        clone:PivotTo(CFrame.new(v7))
        clone.Parent = Workspace
        clone.ConfettiParticle:Emit(80)
        task.delay(5, function() -- line: 143
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

function self.onMinigameStart(p9) -- line: 149
    -- upvalues: MathExtras (copy), AudioManager (copy), KnitClient (copy), Players (copy), RunService (copy), GameSound (copy)
    KnitClient.Controllers.WinterEventController:setStaticWinterEffectStrength(0.35)
    task.delay(6, function() -- line: 152
        -- upvalues: p9 (copy), MathExtras (copy), AudioManager (copy), Players (copy), RunService (copy), GameSound (copy)
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil then
            LocalPlayer = LocalPlayer.Character
        end

        if LocalPlayer and p9.avalanche then
            local v8 = AudioManager:playAudioPlayer(GameSound.SNOWBOARD_AVALANCHE_LOOP, {
                looped = true
            })

            p9.avalancheMaid:GiveTask(function() -- line: 163
                -- upvalues: v8 (copy)
                v8:Stop()
                v8:Destroy()
            end)

            local n1 = 1e999
            local Pivot = p9.avalanche:FindFirstChild("Pivot")

            if Pivot ~= nil then
                Pivot = Pivot:FindFirstChild("DistancePart1")
            end

            local Pivot2 = p9.avalanche:FindFirstChild("Pivot")

            if Pivot2 ~= nil then
                Pivot2 = Pivot2:FindFirstChild("DistancePart2")
            end

            local Pivot3 = p9.avalanche:FindFirstChild("Pivot")

            if Pivot3 ~= nil then
                Pivot3 = Pivot3:FindFirstChild("DistancePart3")
            end

            local Pivot4 = p9.avalanche:FindFirstChild("Pivot")

            if Pivot4 ~= nil then
                Pivot4 = Pivot4:FindFirstChild("DistancePart4")
            end

            local Pivot5 = p9.avalanche:FindFirstChild("Pivot")

            if Pivot5 ~= nil then
                Pivot5 = Pivot5:FindFirstChild("DistancePart5")
            end

            local t4 = {
                Pivot,
                Pivot2,
                Pivot3,
                Pivot4,
                Pivot5
            }

            if not LocalPlayer then
                return
            end

            local connection

            connection = RunService.Heartbeat:Connect(function() -- line: 191
                -- upvalues: LocalPlayer (ref), v8 (copy), n1 (ref), t4 (copy), connection (ref), p9 (copy), MathExtras (copy)
                if not (p9.avalanche and LocalPlayer) then
                    connection:Disconnect()

                    return nil
                end

                n1 = 1e999

                for _, v9 in t4 do
                    local Magnitude = (LocalPlayer:GetPivot().Position - v9.Position).Magnitude

                    if Magnitude < n1 then
                        n1 = Magnitude
                    end
                end

                v8.Volume = MathExtras:rangeMap(math.clamp(MathExtras:rangeMap(n1, { 500, 20 }, { 0, 1 }), 0, 1), { 0, 1 }, { 0.3, 1 })
            end)
            p9.avalancheMaid:GiveTask(function() -- line: 210
                -- upvalues: connection (ref)
                connection:Disconnect()
            end)
        end
    end)
end

function self.onMinigameEnded(p10) -- line: 217
    -- upvalues: KnitClient (copy)
    p10.avalancheMaid:DoCleaning()
    KnitClient.Controllers.WinterEventController:disableStaticWinterEffectStrength()
end

function self.showCountdownUI(_, p12, p13) -- line: 221
    -- upvalues: Flamework (copy), SnowboardingMinigameCountdownGUI (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "SnowboardingMinigameCountdownGui",
        app = SnowboardingMinigameCountdownGUI
    }, {
        DisableSounds = false,
        EndTime = p12,
        FrameProps = {},
        AnnouncementText = p13
    })
end

function self.hideCountdownUI(_) -- line: 232
    -- upvalues: Flamework (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("SnowboardingMinigameCountdownGui") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("SnowboardingMinigameCountdownGui")
    end
end

KnitClient.CreateController(self.new())

return nil
