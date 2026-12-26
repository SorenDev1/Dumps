-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local TeamController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "team", "team-controller").TeamController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local PingType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ping", "ping-type").PingType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CircleProgressBar = RuntimeLib.import(script, script.Parent, "ui", "circle-progress-bar").CircleProgressBar
local ScoreBoardWrapper = RuntimeLib.import(script, script.Parent, "ui", "point-capture-score-ui").ScoreBoardWrapper
local PointStatusUI = RuntimeLib.import(script, script.Parent, "ui", "point-status-ui").PointStatusUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "PointCaptureController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: GameKnitController (copy), GameType (copy), GameSound (copy)
    GameKnitController.constructor(p1, { GameType.CAPTURE_THE_POINTS })
    p1.Name = "PointCaptureController"
    p1.pointMap = {}
    p1.neutralColor = Color3.fromRGB(166, 163, 163)
    p1.capturePointAudioMaidMap = {}
    p1.captureProgressIncreaseSounds = {
        GameSound.DOMINATION_CAPTURING_1,
        GameSound.DOMINATION_CAPTURING_2,
        GameSound.DOMINATION_CAPTURING_3,
        GameSound.DOMINATION_CAPTURING_4,
        GameSound.DOMINATION_CAPTURING_5,
        GameSound.DOMINATION_CAPTURING_6,
        GameSound.DOMINATION_CAPTURING_7,
        GameSound.DOMINATION_CAPTURING_8,
        GameSound.DOMINATION_CAPTURING_9,
        GameSound.DOMINATION_CAPTURING_10,
        GameSound.DOMINATION_CAPTURING_10
    }
    p1.captureProgressIncreaseLoops = {
        GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_1_LOOP,
        GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_2_LOOP,
        GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_3_LOOP,
        GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_4_LOOP
    }
    p1.captureProgressDecreaseSounds = {
        GameSound.CAPTURE_POINT_PROGRESS_DECREASE_STAGE_1,
        GameSound.CAPTURE_POINT_PROGRESS_DECREASE_STAGE_2,
        GameSound.CAPTURE_POINT_PROGRESS_DECREASE_STAGE_3,
        GameSound.CAPTURE_POINT_PROGRESS_DECREASE_STAGE_4
    }
    p1.captureProgressDecreaseLoops = {
        GameSound.CAPTURE_POINT_PROGRESS_DECREASE_STAGE_1_LOOP,
        GameSound.CAPTURE_POINT_PROGRESS_DECREASE_STAGE_2_LOOP,
        GameSound.CAPTURE_POINT_PROGRESS_DECREASE_STAGE_3_LOOP,
        GameSound.CAPTURE_POINT_PROGRESS_DECREASE_STAGE_4_LOOP
    }
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: Maid (copy), src (copy), default (copy), Players (copy), GameKnitController (copy), ClientStore (copy), QueueType (copy), MatchState (copy), default2 (copy), ScoreBoardWrapper (copy), PointStatusUI (copy)
    GameKnitController.KnitStart(p2)

    local v3 = Maid.new()

    default2.Client:Get("CreateCapturePoint"):Connect(function(p3) -- line: 58
        -- upvalues: p2 (copy)
        p2:setupPoints(p3.position, p3.id)
    end)
    default2.Client:Get("ResourcePointProgressUpdate"):Connect(function(p4) -- line: 61
        -- upvalues: p2 (copy)
        p2:updateProgress(p4.resourcePoint)
    end)
    default2.Client:WaitFor("MatchStateEvent"):expect():Connect(function(p5, _, _) -- line: 64
        -- upvalues: v3 (copy), src (copy), default (copy), Players (copy), ClientStore (copy), QueueType (copy), MatchState (copy), ScoreBoardWrapper (copy)
        local queueType = ClientStore:getState().Game.queueType

        if p5 == MatchState.RUNNING and queueType == QueueType.CAPTURE_POINTS then
            local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v4 then
                default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

                return nil
            end

            local v5 = src.mount(ScoreBoardWrapper(), v4)

            v3:GiveTask(function() -- line: 73
                -- upvalues: v5 (copy), src (copy)
                src.unmount(v5)
            end)
        end

        if p5 == MatchState.POST then
            v3:DoCleaning()
        end
    end)
    default2.Client:Get("CapturePointSetUpComplete"):Connect(function(p8) -- line: 81
        -- upvalues: v3 (copy), src (copy), default (copy), Players (copy), PointStatusUI (copy)
        local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v6 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return nil
        end

        local v7 = src.mount(src.createElement(PointStatusUI, {
            points = p8.points
        }), v6)

        v3:GiveTask(function() -- line: 90
            -- upvalues: v7 (copy), src (copy)
            src.unmount(v7)
        end)
    end)
end

function self.setupPoints(p9, p10, p11) -- line: 95
    -- upvalues: default (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy)
    local clone = ReplicatedStorage.Assets.Effects.DominationPoint:Clone()

    clone:PivotTo(CFrame.new(p10 - Vector3.new(0, 1, 0)))
    clone.Parent = Workspace

    local v8 = clone:WaitForChild("top", 5)

    if not v8 then
        default.Warn("Timed out waiting for " .. clone:GetFullName() .. ".top")

        return nil
    end

    v8.Transparency = 1
    v8.Anchored = true
    v8.CanCollide = false
    v8.CanQuery = false
    v8.CanTouch = false
    v8.Position = p10 - Vector3.new(0, 5, 0)
    v8.Color = p9.neutralColor

    local v9 = p9:createSign(p10 + Vector3.new(0, 9, 0), p11)
    local pointMap = p9.pointMap
    local t4 = {
        worldPosition = p10
    }

    t4.startPosition = p10 - Vector3.new(0, 5, 0)
    t4.part = v8
    t4.progress = 0
    t4.id = p11
    t4.billboard = v9
    pointMap[p10] = t4
    ClientSyncEvents.PointSetup:fire(p11)
end

function self.createSign(_, p13, p14) -- line: 138
    -- upvalues: ColorUtil (copy), make (copy), src (copy), Workspace (copy), CircleProgressBar (copy)
    local v10 = make("Part", {
        Name = "POINT",
        Size = Vector3.new(1, 1, 1),
        Anchored = true,
        CanCollide = false,
        Transparency = 1,
        CFrame = CFrame.new(p13),
        Parent = Workspace
    })

    return (src.mount(src.createElement("BillboardGui", {
        StudsOffsetWorldSpace = Vector3.new(0, 4.5, 1.5),
        ResetOnSpawn = false,
        MaxDistance = 300,
        AlwaysOnTop = true,
        Adornee = v10,
        Size = UDim2.fromScale(6, 6)
    }, {
        src.createElement(CircleProgressBar, {
            progress = 0,
            color = ColorUtil.WHITE,
            id = p14
        })
    }), v10))
end

function self.updateProgress(p15, p16) -- line: 164
    -- upvalues: AudioManager (copy), TweenService (copy), ClientSyncEvents (copy), PingType (copy), GameSound (copy)
    local v11 = p15.pointMap[p16.worldPosition]

    if not v11 then
        return nil
    end

    local startPosition = v11.startPosition

    if startPosition ~= nil then
        startPosition += Vector3.new(0, p16.progress, 0)
    end

    if not (v11.part and startPosition) then
        return nil
    end

    p15:handleProgressAudio(p16, v11.part.Position.Y > startPosition.Y)

    local capturedByTeam = v11.capturedByTeam

    if capturedByTeam == "" then
        capturedByTeam = false
    end

    local v12 = not capturedByTeam

    if v12 then
        v12 = p16.capturedByTeam

        if v12 ~= "" then
            v12 = v12 and p16.progress >= 100
        end
    end

    if v12 ~= "" and v12 then
        if p15:isFriendlyTeam(p16.capturedByTeam) then
            AudioManager:playAudio(GameSound.DOMINATION_CAPTURED_BY_TEAM, {
                volumeMultiplier = 0.3
            })
        else
            AudioManager:playAudio(GameSound.DOMINATION_CAPTURED_BY_ENEMY, {
                volumeMultiplier = 0.3
            })
        end

        p15:createPing(if p15:isFriendlyTeam(p16.capturedByTeam) then PingType.POINT_CAPTURED_BY_TEAM else PingType.POINT_CAPTURED_BY_ENEMY, v11.worldPosition)
    end

    local capturingTeam = p16.capturingTeam

    if capturingTeam ~= "" and capturingTeam then
        if p16.capturedByTeam == nil and v11.capturingTeam ~= p16.capturingTeam then
            p15:changeColor(p16.capturingTeam, v11.part.Parent)
        end

        local capturingTeam = v11.capturingTeam

        if capturingTeam == "" then
            capturingTeam = false
        end

        if not capturingTeam and not p15:isFriendlyTeam(p16.capturingTeam) then
            local capturedByTeam = v11.capturedByTeam

            if capturedByTeam == "" then
                capturedByTeam = false
            end

            if not capturedByTeam or v11.capturedByTeam ~= p16.capturingTeam then
                p15:createPing(PingType.POINT_CAPTURING_BY_ENEMY, v11.worldPosition)
            end
        end
    end

    TweenService:Create(v11.part, TweenInfo.new(0.9), {
        Position = startPosition
    }):Play()

    local capturedByTeam2 = v11.capturedByTeam

    if capturedByTeam2 == "" then
        capturedByTeam2 = false
    end

    local v13 = not capturedByTeam2 and p16.capturedByTeam
    local capturedByTeam3, v14

    if v13 == "" then
        capturedByTeam3 = v11.capturedByTeam

        if capturedByTeam3 ~= "" and capturedByTeam3 then
            local capturedByTeam = p16.capturedByTeam

            if capturedByTeam == "" then
                capturedByTeam = false
            end

            capturedByTeam3 = not capturedByTeam
        end

        v14 = false
    elseif v13 then
        v14 = true
    else
        capturedByTeam3 = v11.capturedByTeam

        if capturedByTeam3 ~= "" and capturedByTeam3 then
            local capturedByTeam = p16.capturedByTeam

            if capturedByTeam == "" then
                capturedByTeam = false
            end

            capturedByTeam3 = not capturedByTeam
        end

        v14 = false
    end

    if v14 then
        ClientSyncEvents.PointCaptured:fire(v11.id, p16.capturedByTeam)
        p15:handleCapturedEffect(v11.part.Parent, true)
    elseif capturedByTeam3 ~= "" and capturedByTeam3 then
        ClientSyncEvents.PointCaptured:fire(v11.id, nil)
        p15:handleCapturedEffect(v11.part.Parent, false)
    end

    v11.capturedByTeam = p16.capturedByTeam
    v11.capturingTeam = p16.capturingTeam
    v11.progress = p16.progress
end

function self.handleProgressAudio(p17, p18, p19) -- line: 254
    -- upvalues: AudioManager (copy), Maid (copy)
    if p18.progress == 100 then
        return nil
    end

    local progress = p18.progress
    local v15 = p17.capturePointAudioMaidMap[p18.worldPosition]

    if v15 ~= nil then
        v15:DoCleaning()
    else
        v15 = Maid.new()
    end

    p17.capturePointAudioMaidMap[p18.worldPosition] = v15

    local v16 = if progress >= 10 and progress < 30 then 0
        elseif progress >= 30 and progress < 60 then 1
        elseif progress >= 60 and progress < 90 then 2
        elseif not (progress >= 90 and progress <= 100) then 0
        else 3
    local v17 = if progress >= 10 and progress < 30 then 0
        elseif progress >= 30 and progress < 60 then 1
        elseif progress >= 60 and progress < 90 then 2
        elseif not (progress >= 90 and progress <= 100) then 0
        else 3
    local v18 = AudioManager:playAudio(p17.captureProgressIncreaseLoops[v17 + 1], {
        rollOffMaxDistance = 120,
        volumeMultiplier = 0.5,
        position = p18.worldPosition
    })

    if p19 then
        AudioManager:playAudio(p17.captureProgressDecreaseSounds[v16 + 1], {
            rollOffMaxDistance = 120,
            volumeMultiplier = 0.5,
            position = p18.worldPosition
        })
        v18 = AudioManager:playAudio(p17.captureProgressDecreaseLoops[v17 + 1], {
            rollOffMaxDistance = 120,
            volumeMultiplier = 0.5,
            position = p18.worldPosition
        })
    else
        AudioManager:playAudio(p17.captureProgressIncreaseSounds[math.floor(progress / 10) + 1], {
            rollOffMaxDistance = 120,
            volumeMultiplier = 0.5,
            position = p18.worldPosition
        })
    end

    v15:GiveTask(function() -- line: 298
        -- upvalues: v18 (ref)
        local v20 = v18

        if v20 ~= nil then
            v20:Stop()
        end
    end)
end

function self.getPoints(p20) -- line: 305
    local t5 = {}

    for _, v21 in p20.pointMap do
        table.insert(t5, v21.id)
    end

    return t5
end

function self.isFriendlyTeam(_, p22) -- line: 317
    -- upvalues: Players (copy), TeamController (copy)
    local v22 = TeamController:getPlayerTeam(Players.LocalPlayer)

    if v22 ~= nil then
        v22 = v22.id
    end

    return p22 == v22
end

function self.createPing(_, p24, p25) -- line: 325
    -- upvalues: Flamework (copy)
    Flamework.resolveDependency("client/controllers/game/ping/ping-controller@PingController"):notificationPing(p25, p24)
end

function self.changeColor(p26, p27, p28) -- line: 329
    local v23 = if p26:isFriendlyTeam(p27) then Color3.fromRGB(0, 255, 0) else Color3.fromRGB(255, 0, 0)

    for v24, descendant in (p28:GetDescendants()) do
        local _ = v24 - 1

        if descendant:IsA("Beam") or descendant:IsA("ParticleEmitter") then
            descendant.Color = ColorSequence.new(v23, v23)
        end

        if descendant:IsA("ImageLabel") then
            descendant.ImageColor3 = v23
        end
    end
end

function self.handleCapturedEffect(_, p30, p31) -- line: 344
    for v25, descendant in (p30:GetDescendants()) do
        local _ = v25 - 1

        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p31
        end
    end
end

KnitClient.CreateController(self.new())

return nil
