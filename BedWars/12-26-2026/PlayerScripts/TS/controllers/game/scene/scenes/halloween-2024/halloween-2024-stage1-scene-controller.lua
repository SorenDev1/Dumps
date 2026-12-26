-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, SoundService, Workspace = services.Players, services.SoundService, services.Workspace
local HalloweenStageConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-stage-config").HalloweenStageConfig
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseSceneController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-scene-controller").BaseSceneController
local HalloweenGuardAlertMarker = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "halloween-guard-alert-marker").HalloweenGuardAlertMarker
local HalloweenQuestTracker = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "halloween-quest-tracker").HalloweenQuestTracker
local STAGE_1_ENVIRONMENT = RuntimeLib.import(script, script.Parent, "environments", "stage-1-environment").STAGE_1_ENVIRONMENT
local _ = {
    fadeInDuration = 0.12,
    fadeOutDuration = 0.12,
    fadeWaitDuration = 0
}
local _ = {
    fadeInDuration = 0.5,
    fadeOutDuration = 0.5,
    fadeWaitDuration = 2
}
local t1 = {
    GameSound.SPEAR_STAB_1,
    GameSound.SPEAR_STAB_2,
    GameSound.SPEAR_STAB_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 43
        return "Halloween2024Stage1SceneController"
    end,
    __index = BaseSceneController
})

self.__index = self

function self.new(...) -- line: 49
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 53
    -- upvalues: Maid (copy), SceneKey (copy), BaseSceneController (copy)
    BaseSceneController.constructor(p1, SceneKey.HALLOWEEN_2024_STAGE_1)
    p1.Name = "Halloween2024Stage1Scene"
    p1.exitCutscenePoints = {
        playerPositions = {},
        cameraPos = CFrame.new(),
        cameraLookAt = CFrame.new()
    }
    p1.sceneMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 63
    -- upvalues: BaseSceneController (copy)
    BaseSceneController.KnitStart(p2)
end

function self.onSceneLoadingScreenStart(_) -- line: 66
end

function self.onSceneStart(p4) -- line: 68
    -- upvalues: default (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), Players (copy), Workspace (copy), HalloweenStageConfig (copy), default2 (copy), GameSound (copy), HalloweenQuestTracker (copy), t1 (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = t1
    })
    p4:setupEnvironment()
    p4:setupAmbientAudio()
    p4.sceneMaid:GiveTask(WatchCollectionTag("SpearGuard", function(p5) -- line: 74
        -- upvalues: p4 (copy), KnitClient2 (copy), GameSound (copy)
        if not p5:IsA("Model") then
            return nil
        end

        KnitClient2.Controllers.FootstepsController:hookCharacter(nil, p5, {
            volume = 3,
            rollOffMaxDistance = 100,
            walk = {
                GameSound.BLOCK_GRASS_FOOTSTEP_1,
                GameSound.BLOCK_GRASS_FOOTSTEP_2,
                GameSound.BLOCK_GRASS_FOOTSTEP_3,
                GameSound.BLOCK_GRASS_FOOTSTEP_4
            },
            run = {
                GameSound.BLOCK_GRASS_FOOTSTEP_1,
                GameSound.BLOCK_GRASS_FOOTSTEP_2,
                GameSound.BLOCK_GRASS_FOOTSTEP_3,
                GameSound.BLOCK_GRASS_FOOTSTEP_4
            }
        })
        p4:mountGuardAlertMarker(p5)
    end))
    p4.sceneMaid:GiveTask(default2.Client:GetNamespace("Halloween2024Remotes"):Get("Stage1StartExitCutscene"):Connect(function(_) -- line: 86
        -- upvalues: p4 (copy)
        p4:exitCutscene()
    end))
    p4.exitCutscenePoints.cameraLookAt = p4.sceneAssets.Assets.Cutscene.ExitCutscene.CameraLookAt.CFrame
    p4.exitCutscenePoints.cameraPos = p4.sceneAssets.Assets.Cutscene.ExitCutscene.CameraPos.CFrame

    for v3, child in (p4.sceneAssets.Assets.Cutscene.ExitCutscene.PlayerPositions:GetChildren()) do
        local _ = v3 - 1

        if child then
            table.insert(p4.exitCutscenePoints.playerPositions, child.CFrame)
        end
    end

    local t5 = {
        {
            completed = false,
            description = "Mine crystals to open the gate.",
            currentProgress = 0,
            totalProgress = HalloweenStageConfig.STAGE1_CRYSTAL_AMOUNT
        }
    }
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.ViewportSize.Y
    end

    if CurrentCamera == nil then
        CurrentCamera = 374
    end

    local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v4 then
        default.Warn("Halloween2024Stage1SceneController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local v5 = src2.mount(src2.createElement(HalloweenQuestTracker, {
        ProgressAttribute = "CrystalsBroken",
        CurrentTasks = t5,
        ScreenSizeY = CurrentCamera,
        ProgressInstance = p4.sceneAssets
    }), v4)

    p4.sceneMaid:GiveTask(function() -- line: 131
        -- upvalues: v5 (copy), src2 (copy)
        src2.unmount(v5)
    end)
end

function self.onSceneShutdown(p7) -- line: 135
    p7.sceneMaid:DoCleaning()
end

function self.mountGuardAlertMarker(p8, p9) -- line: 138
    -- upvalues: src2 (copy), HalloweenGuardAlertMarker (copy)
    local PrimaryPart = p9.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v6 = src2.mount(src2.createElement(HalloweenGuardAlertMarker, {
        Guard = p9
    }), PrimaryPart)
    local v7 = false

    local function v8() -- line: 147
        -- upvalues: v6 (copy), v7 (ref), src2 (copy)
        if v7 then
            return nil
        end

        v7 = true
        src2.unmount(v6)
    end

    p9.Destroying:Connect(v8)
    p8.sceneMaid:GiveTask(v8)
end

function self.setupEnvironment(_) -- line: 157
    -- upvalues: KnitClient (copy), STAGE_1_ENVIRONMENT (copy)
    KnitClient.Controllers.EnvironmentController:setupEnvironment(STAGE_1_ENVIRONMENT)
end

function self.setupAmbientAudio(p11) -- line: 160
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), SoundService (copy), GameSound (copy)
    local AmbientReverb = SoundService.AmbientReverb

    SoundService.AmbientReverb = Enum.ReverbType.Forest
    p11.sceneMaid:GiveTask(function() -- line: 163
        -- upvalues: AmbientReverb (copy), SoundService (copy)
        SoundService.AmbientReverb = AmbientReverb
    end)

    local v9 = AudioManager:playAudio(GameSound.GRAVEYARD_AMBIENCE_LOOP, {
        looped = true
    })

    p11.sceneMaid:GiveTask(function() -- line: 170
        -- upvalues: v9 (copy)
        if v9 ~= nil then
            v9:Stop()
        end

        if v9 ~= nil then
            v9:Destroy()
        end
    end)

    local v10 = AudioManager:playAudio(GameSound.GRAVEYARD_MUSIC_LOOP, {
        looped = true,
        bus = BedWarsAudioBuses.MATCH_MUSIC
    })

    p11.sceneMaid:GiveTask(function() -- line: 185
        -- upvalues: v10 (copy)
        if v10 ~= nil then
            v10:Stop()
        end

        if v10 ~= nil then
            v10:Destroy()
        end
    end)
end

function self.exitCutscene(_) -- line: 196
end

KnitClient.CreateController(self.new())

return nil
