-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CapturePointBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "capture-point-balance").CapturePointBalance
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TeamController = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "team", "team-controller").TeamController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "GenCaptureController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: KnitController (copy), CapturePointBalance (copy), GameSound (copy)
    KnitController.constructor(p1)
    p1.Name = "GenCaptureController"
    p1.capturePoints = {}
    p1.capturePointRange = Vector3.new(CapturePointBalance.CAPTURE_POINT_RANGE, 0, CapturePointBalance.CAPTURE_POINT_RANGE)
    p1.capturePointsDisabled = true
    p1.neutralColor = Color3.fromRGB(166, 163, 163)
    p1.diamondGenBlockOffset = Vector3.new(0, -9, 0)
    p1.capturePointAudioMaidMap = {}
    p1.globalDiamondGenBlocks = {}
    p1.captureProgressIncreaseSounds = {
        GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_1,
        GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_2,
        GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_3,
        GameSound.CAPTURE_POINT_PROGRESS_INCREASE_STAGE_4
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

function self.KnitStart(p2) -- line: 50
    -- upvalues: BlockEngine (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), TweenService (copy), KnitController (copy), CapturePointBalance (copy), FireworkType (copy), ItemType (copy), GamePlayerUtil (copy), default (copy), GameSound (copy), TeamController (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("CapturePointProgressUpdate", function(p3) -- line: 52
        -- upvalues: p2 (copy)
        local capturePoint = p3.capturePoint
        local v3 = p2.capturePoints[capturePoint.worldPosition]

        if v3 ~= nil then
            if capturePoint.progress > (if v3 == nil then v3 else v3.progress) then
                p2:handleProgressAudio(capturePoint, false)
            elseif capturePoint.progress < (if v3 == nil then v3 else v3.progress) then
                p2:handleProgressAudio(capturePoint, true)
            end

            v3.progress = capturePoint.progress
        end

        p2:updateCapturePointIndicatorPosition(capturePoint)
    end)
    default.Client:OnEvent("InitializeCapturePoint", function(p4) -- line: 79
        -- upvalues: p2 (copy), BlockEngine (copy), ItemType (copy)
        p2.capturePointsDisabled = false

        local capturePoint = p4.capturePoint
        local worldPosition = capturePoint.worldPosition
        local v4 = BlockEngine:getBlockPosition(worldPosition + p2.diamondGenBlockOffset)
        local v5 = BlockEngine:getStore():getBlockAt(v4)

        if v5 ~= nil and v5.Name == ItemType.DIAMOND_BLOCK then
            if p2.globalDiamondGenBlocks[v4] ~= nil then
                return nil
            end

            p2.globalDiamondGenBlocks[v4] = v5
        end

        if p2.capturePoints[worldPosition] ~= nil then
            return nil
        end

        p2:setupCapturePoint(capturePoint)
        p2.capturePoints[worldPosition] = capturePoint
    end)
    default.Client:OnEvent("RemoveCapturePoints", function() -- line: 100
        -- upvalues: p2 (copy), Maid (copy)
        p2.capturePointsDisabled = true

        local capturePoints = p2.capturePoints

        local function v6(p5) -- line: 103
            -- upvalues: p2 (copy), Maid (copy)
            local capturePointLock = p5.capturePointLock

            if capturePointLock ~= nil then
                capturePointLock:Destroy()
            end

            local capturePointProgressIndicator = p5.capturePointProgressIndicator

            if capturePointProgressIndicator ~= nil then
                capturePointProgressIndicator:Destroy()
            end

            p2.capturePoints[p5.worldPosition] = nil

            local v7 = p2.capturePointAudioMaidMap[p5.worldPosition]

            if v7 ~= nil then
                v7:DoCleaning()
            else
                Maid.new()
            end
        end

        for v8, v9 in capturePoints do
            v6(v9, v8, capturePoints)
        end
    end)
    default.Client:OnEvent("CapturePointCaptured", function(p6) -- line: 129
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), TweenService (copy), CapturePointBalance (copy), FireworkType (copy), GamePlayerUtil (copy), GameSound (copy), TeamController (copy)
        if p6.capturePoint.capturedByTeam ~= nil then
            KnitClient.Controllers.FireworkController:playFireworkEffect(p6.capturePoint.worldPosition + Vector3.new(0, -7, 0), FireworkType.NEW_YEARS, {
                sizeMultiplier = 0.4,
                volumeMultiplier = 0
            })
            AudioManager:playAudio(GameSound.CAPTURE_POINT_GOAL_REACHED, {
                volumeMultiplier = 0.3,
                rollOffMaxDistance = 240,
                position = p6.capturePoint.worldPosition
            })
        end

        local v10 = p2.capturePoints[p6.capturePoint.worldPosition]

        if v10 ~= nil then
            v10 = v10.capturePointProgressIndicator
        end

        local v11 = p2.capturePoints[p6.capturePoint.worldPosition]

        if v11 ~= nil then
            v11 = v11.capturePointLock
        end

        if v10 == nil or v11 == nil then
            return nil
        end

        local v12 = GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()
        local capturedByTeam = p6.capturePoint.capturedByTeam

        if capturedByTeam == nil then
            return nil
        end

        local v13 = TeamController:getTeamById(capturedByTeam)

        if v13 ~= nil then
            v13 = v13.color
        end

        if v13 == nil then
            return nil
        end

        if capturedByTeam == nil then
            v13 = p2.neutralColor
        end

        v10.Color = v13

        if v12 == capturedByTeam then
            return
        end

        v11.Transparency = 0
        v10.Transparency = 0.5
        task.delay(CapturePointBalance.CAPTURE_POINT_COOLDOWN_DURATION - 1.5, function() -- line: 184
            -- upvalues: v10 (ref), v11 (ref), TweenService (copy)
            local v14 = TweenService:Create(v10, TweenInfo.new(1.5), {
                Transparency = 0
            })
            local v15 = TweenService:Create(v11, TweenInfo.new(1.5), {
                Transparency = 1
            })

            v14:Play()
            v15:Play()
        end)
    end)
end

function self.setupCapturePoint(p7, p8) -- line: 198
    -- upvalues: BlockEngine (copy), ReplicatedStorage (copy), Workspace (copy)
    local worldPosition, capturePointProgressStart = p8.worldPosition, p8.capturePointProgressStart
    local clone = ReplicatedStorage.Assets.Effects.CapturePointProgressIndicator:Clone()

    clone.Anchored = true
    clone.CanCollide = false
    clone.CanQuery = false
    clone.CanTouch = false
    clone.Position = capturePointProgressStart
    clone.Parent = Workspace
    clone.Color = p7.neutralColor

    local CapturePointLock = clone:FindFirstChild("CapturePointLock")

    p8.capturePointProgressIndicator = clone

    if CapturePointLock ~= nil then
        CapturePointLock.Transparency = 1
        p8.capturePointLock = CapturePointLock
    end

    local v16 = BlockEngine:getBlockPosition(worldPosition + p7.diamondGenBlockOffset)
    local v17 = p7.globalDiamondGenBlocks[v16]

    if v17 ~= nil then
        if not p7.capturePointsDisabled then
            v17.Transparency = 1
        else
            v17.Transparency = 0
        end
    end
end

function self.updateCapturePointIndicatorPosition(p9, p10) -- line: 228
    -- upvalues: Maid (copy), Players (copy), RunService (copy), CapturePointBalance (copy), GamePlayerUtil (copy)
    local progress, capturePointProgressStart = p10.progress, p10.capturePointProgressStart

    if capturePointProgressStart == nil then
        return nil
    end

    local v18 = p9.capturePoints[p10.worldPosition]

    if v18 ~= nil then
        v18 = v18.capturePointProgressIndicator
    end

    if v18 == nil then
        return nil
    end

    if GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId() == p10.capturedByTeam then
        progress = CapturePointBalance.CAPTURE_POINT_GOAL - progress
    end

    local v19 = capturePointProgressStart - Vector3.new(0, progress, 0)
    local v20 = Maid.new()
    local n1 = 0
    local n2 = 1
    local v21 = CFrame.new(v18.Position)
    local v22 = CFrame.new(v19)

    v20:GiveTask(RunService.Heartbeat:Connect(function(p11) -- line: 255
        -- upvalues: p9 (copy), p10 (copy), progress (ref), v18 (ref), v20 (copy), n1 (ref), n2 (ref), v21 (copy), v22 (copy), CapturePointBalance (copy)
        if v18.Parent == nil then
            v20:DoCleaning()

            return nil
        end

        n1 += p11
        n2 = if progress == CapturePointBalance.CAPTURE_POINT_GOAL - 1 then 0.45 elseif progress == CapturePointBalance.CAPTURE_POINT_GOAL then 0.1 else 1

        local v23 = n1 / n2

        if v23 >= 1 then
            v20:DoCleaning()

            return nil
        end

        local v24 = v21:Lerp(v22, v23)
        local _ = v24 * CFrame.Angles(0, 0, 0)

        v18:PivotTo(v24)
        p9:updateCapturePointColors(p10)
    end))
end

function self.updateCapturePointColors(p12, p13) -- line: 283
    -- upvalues: Players (copy), CapturePointBalance (copy), GamePlayerUtil (copy), TeamController (copy)
    GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()

    local v25 = p12.capturePoints[p13.worldPosition]

    if v25 ~= nil then
        v25 = v25.capturePointProgressIndicator
    end

    if v25 == nil then
        return nil
    end

    local capturedByTeam = p13.capturedByTeam

    if capturedByTeam == nil then
        return nil
    end

    local v26 = TeamController:getTeamById(capturedByTeam)

    if v26 ~= nil then
        v26 = v26.color
    end

    if v26 == nil then
        return nil
    end

    if capturedByTeam == nil then
        v26 = p12.neutralColor
    end

    local v27 = p13.progress / CapturePointBalance.CAPTURE_POINT_GOAL

    v25.Color = Color3.new(p12:colorLerp(v26.R, p12.neutralColor.R, v27), p12:colorLerp(v26.G, p12.neutralColor.G, v27), p12:colorLerp(v26.B, p12.neutralColor.B, v27))
end

function self.colorLerp(_, p15, p16, p17) -- line: 312
    return p15 * (1 - p17) + p16 * p17
end

function self.handleProgressAudio(p18, p19, p20) -- line: 315
    -- upvalues: AudioManager (copy), Maid (copy), CapturePointBalance (copy)
    local progress = p19.progress
    local v28 = p18.capturePointAudioMaidMap[p19.worldPosition]

    if v28 ~= nil then
        v28:DoCleaning()
    else
        v28 = Maid.new()
    end

    p18.capturePointAudioMaidMap[p19.worldPosition] = v28

    local v29 = if progress >= 1 and progress < 3 then 0
        elseif progress >= 3 and progress < 6 then 1
        elseif progress >= 6 and progress < 9 then 2
        elseif not (progress >= 9 and progress <= CapturePointBalance.CAPTURE_POINT_GOAL) then 0
        else 3
    local v30 = if progress >= 1 and progress < 3 then 0
        elseif progress >= 3 and progress < 6 then 1
        elseif progress >= 6 and progress < 9 then 2
        elseif not (progress >= 9 and progress <= CapturePointBalance.CAPTURE_POINT_GOAL) then 0
        else 3
    local v31 = AudioManager:playAudio(p18.captureProgressIncreaseLoops[v30 + 1], {
        rollOffMaxDistance = 120,
        volumeMultiplier = 0.5,
        position = p19.worldPosition
    })

    if p20 then
        AudioManager:playAudio(p18.captureProgressDecreaseSounds[v29 + 1], {
            rollOffMaxDistance = 120,
            volumeMultiplier = 0.5,
            position = p19.worldPosition
        })
        v31 = AudioManager:playAudio(p18.captureProgressDecreaseLoops[v30 + 1], {
            rollOffMaxDistance = 120,
            volumeMultiplier = 0.5,
            position = p19.worldPosition
        })
    else
        AudioManager:playAudio(p18.captureProgressIncreaseSounds[v29 + 1], {
            rollOffMaxDistance = 120,
            volumeMultiplier = 0.5,
            position = p19.worldPosition
        })
    end

    v28:GiveTask(function() -- line: 356
        -- upvalues: v31 (ref)
        local v32 = v31

        if v32 ~= nil then
            v32:Stop()
        end
    end)
end

function self.updateCapturePointBaseBlocks(p21, p22) -- line: 363
    -- upvalues: BlockEngine (copy)
    local v33 = p22 - p21.capturePointRange * 0.5
    local v34 = p22 + p21.capturePointRange * 0.5

    p21:getBlocksInRegion3((Region3.new(BlockEngine:getBlockPosition(v33), BlockEngine:getBlockPosition(v34))))

    local v35 = BlockEngine:getStore():getBlockAt(BlockEngine:getBlockPosition(p22 + Vector3.new(2, -8, 2)))

    if v35 == nil then
        return nil
    end

    v35.Color = Color3.fromRGB(0, 0, 0)
end

function self.getBlocksInRegion3(_, p24) -- line: 382
    -- upvalues: BlockEngine (copy)
    return (BlockEngine:getStore():getBlocksInRegion3(p24))
end

KnitClient.CreateController(self.new())

return nil
