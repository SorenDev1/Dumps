-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnnouncementVariant, AudioManager = out.AnnouncementVariant, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, RunService = services.Lighting, services.Players, services.RunService
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "screen-space")
local CircleCountdownAnnouncement = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "components", "circle-countdown-announcement").CircleCountdownAnnouncement
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BattleRoyaleZoneMinimapGUI = RuntimeLib.import(script, script.Parent, "battle-royale-zone-minimap-gui").BattleRoyaleZoneMinimapGUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BattleRoyaleZoneController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.BATTLE_ROYALE })
    p1.Name = "BattleRoyaleZoneController"
    p1.worldSize = Vector3.new(0, 0, 0)
    p1.centerWorldPosition = Vector3.new(0, 0, 0)
    p1.nextZonePosition = Vector3.new(0, 0, 0)
    p1.nextZoneSize = Vector3.new(0, 0, 0)
    p1.cameraEffectsActive = false
    p1.instancesAlreadyHighlighted = {}
    p1.alreadyInitializedHighlightSystem = false
end

function self.KnitStart(p2) -- line: 47
    -- upvalues: GameKnitController (copy), default2 (copy)
    GameKnitController.KnitStart(p2)
    default2.Client:Get("BattleRoyaleSetupZoneFromServer"):Connect(function(p3) -- line: 50
        -- upvalues: p2 (copy)
        p2.zone = p3.zone
        p2.worldSize = p3.worldSize
        p2.centerWorldPosition = p3.centerWorldPosition
        p2:processZoneCameraEffects()
        task.spawn(function() -- line: 55
            -- upvalues: p2 (copy)
            p2:mountMinimapGui()
        end)
    end)
    default2.Client:Get("BattleRoyaleNextZoneFromServer"):Connect(function(p4) -- line: 59
        -- upvalues: p2 (copy)
        p2.nextZonePosition = p4.nextZonePosition
        p2.nextZoneSize = p4.nextZoneSize
    end)
end

function self.onGameInit(p5) -- line: 64
    -- upvalues: Flamework (copy), AnnouncementVariant (copy), KnitClient (copy), Players (copy), CircleCountdownAnnouncement (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/announcement/announcement-controller@AnnouncementController"):setDefaultUI(AnnouncementVariant.countdown.type, CircleCountdownAnnouncement)
    Players.LocalPlayer:GetAttributeChangedSignal("Team"):Connect(function() -- line: 68
        -- upvalues: p5 (copy), KnitClient (copy)
        if p5.alreadyInitializedHighlightSystem then
            return nil
        end

        p5.alreadyInitializedHighlightSystem = true
        KnitClient.Controllers.TeammateHighlightController:setupTeamHighlightSystem()
    end)
end

function self.mountMinimapGui(p6) -- line: 76
    -- upvalues: src (copy), default (copy), Players (copy), v1 (copy), BattleRoyaleZoneMinimapGUI (copy)
    local v5 = math.min(v1.ViewSizeX(), v1.ViewSizeY()) * 0.2
    local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v6 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    src.mount(src.createElement(BattleRoyaleZoneMinimapGUI, {
        WorldSize = p6.worldSize,
        CenterWorldPosition = p6.centerWorldPosition,
        MinimapWidth = v5,
        Zone = p6.zone
    }), v6, "BRZoneTree")
end

function self.processZoneCameraEffects(p7) -- line: 92
    -- upvalues: AudioManager (copy), make (copy), Lighting (copy), Players (copy), RunService (copy), GameSound (copy)
    RunService.Heartbeat:Connect(function() -- line: 93
        -- upvalues: p7 (copy), AudioManager (copy), make (copy), Lighting (copy), Players (copy), GameSound (copy)
        local CurrentCamera = game.Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame.Position
        end

        if CurrentCamera then
            if p7:isPositionInSafeZone(CurrentCamera) and p7.cameraEffectsActive then
                p7.cameraEffectsActive = false

                if p7.colorCorrectionEffect then
                    p7.colorCorrectionEffect:Destroy()
                end

                return nil
            end

            if p7:isPositionInSafeZone(CurrentCamera) or p7.cameraEffectsActive then
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = Character.Position
                    end
                end

                if Character then
                    local v7 = p7.zone.Size / 2
                    local v8 = p7.zone.Position.X - v7.X
                    local v9 = p7.zone.Position.X + v7.X
                    local v10 = p7.zone.Position.Z - v7.Z
                    local v11 = p7.zone.Position.Z + v7.Z
                    local v16 = math.min(math.abs(Character.X - v8), (math.abs(Character.X - v9)))
                    local v21 = math.min(math.abs(Character.Z - v10), (math.abs(Character.Z - v11)))
                    local v23 = math.min(math.min(1e999, v16), v21)

                    if p7.stormEdgeAudioPlayer == nil then
                        p7.stormEdgeAudioPlayer = AudioManager:playAudioPlayer(GameSound.STORM_EDGE, {
                            looped = true
                        })
                    end

                    local v25 = math.clamp(1 - v23 / 400, 0, 1) * 1

                    p7.stormEdgeAudioPlayer.Volume = v25

                    if p7:isPositionInSafeZone(Character) then
                        if p7.inStormAudioPlayer ~= nil then
                            p7.inStormAudioPlayer:Stop()

                            return
                        end
                    else
                        if p7.inStormAudioPlayer == nil then
                            p7.inStormAudioPlayer = AudioManager:playAudioPlayer(GameSound.STORM_INSIDE, {
                                looped = true,
                                volumeMultiplier = 1.5
                            })

                            return
                        end

                        p7.inStormAudioPlayer:Play()
                    end
                end

                return
            end

            p7.cameraEffectsActive = true
            p7.colorCorrectionEffect = make("ColorCorrectionEffect", {
                Name = "BattleRoyaleStormColorCorrectionEffect",
                Enabled = true,
                TintColor = Color3.fromRGB(186, 64, 71),
                Parent = Lighting
            })
        end

        return nil
    end)
end

function self.isPositionInSafeZone(p8, p9) -- line: 170
    local v26 = p8.zone.Size / 2
    local v27 = p8.zone.Position.X - v26.X
    local v28 = p8.zone.Position.X + v26.X
    local v29 = p8.zone.Position.Y - v26.Y
    local v30 = p8.zone.Position.Y + v26.Y
    local v31 = p8.zone.Position.Z - v26.Z
    local v32 = p8.zone.Position.Z + v26.Z

    if v27 <= p9.X and p9.X <= v28 and v29 <= p9.Y and p9.Y <= v30 and v31 <= p9.Z then
        return p9.Z <= v32
    end

    return false
end

KnitClient.CreateController(self.new())

return nil
