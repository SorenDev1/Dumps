-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "screen-shake", "screen-shake-util").ScreenShakeUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local v1 = Random.new()

return {
    HouseExplodes = {
        name = "house explodes",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 18
            -- upvalues: AudioManager (copy), src (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ScreenShakeUtil (copy), GameSound (copy), EffectUtil (copy), PirateSceneTimestamps (copy), v1 (copy)
            local ships = p2:get("ships")

            if ships == nil or p1.elapsedEventTime < PirateSceneTimestamps.HouseExplodes then
                return nil
            end

            local ship1 = ships.ship1
            local v2

            if ship1 then
                local animationTrack = ship1.animationTrack

                if animationTrack ~= nil then
                    animationTrack = animationTrack.IsPlaying
                end

                v2 = animationTrack
            else
                v2 = ship1
            end

            if v2 then
                local animationTrack = ship1.animationTrack

                if animationTrack ~= nil then
                    animationTrack:Stop()
                end
            end

            for _, v3 in CollectionService:GetTagged("delete-upon-ship-impact") do
                if v3:IsDescendantOf(Workspace) then
                    v3:Destroy()
                end
            end

            src.portal(Workspace, function() -- line: 46
                -- upvalues: ships (copy), AudioManager (copy), src (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ScreenShakeUtil (copy), GameSound (copy), EffectUtil (copy), v1 (copy)
                local v4 = src.useInstance(function(p4) -- line: 47
                    -- upvalues: ReplicatedStorage (copy)
                    local clone = ReplicatedStorage.Assets.Effects.FracturedHouse:Clone()

                    clone:PivotTo(CFrame.new(183.959, 345.427, 323.018) * CFrame.Angles(0, 3.141592653589793, 0))
                    p4.model = clone

                    return clone
                end)

                src.useEffect(function() -- line: 56
                    -- upvalues: v4 (copy), ships (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ScreenShakeUtil (copy), GameSound (copy), EffectUtil (copy), v1 (copy)
                    local ship1 = ships.ship1

                    if ship1 ~= nil then
                        ship1 = ship1.cframe
                    end

                    local PIRATE_EVENT_SHIP_CRASH = GameSound.PIRATE_EVENT_SHIP_CRASH
                    local t2 = {
                        position = if ship1 == nil then ship1 else ship1.Position,
                        rollOffMaxDistance = 500
                    }

                    t2.rollOffMinDistance = 300
                    AudioManager:playAudio(PIRATE_EVENT_SHIP_CRASH, t2)

                    local LocalPlayer = Players.LocalPlayer

                    if LocalPlayer ~= nil then
                        LocalPlayer = LocalPlayer.Character

                        if LocalPlayer ~= nil then
                            LocalPlayer = LocalPlayer:GetPrimaryPartCFrame()
                        end
                    end

                    if LocalPlayer == nil then
                        LocalPlayer = Workspace.CurrentCamera.CFrame
                    end

                    local clone = ReplicatedStorage.Assets.Effects.PirateShipCrash:Clone()
                    local v5 = if ship1 == nil then ship1 else ship1.Position

                    clone.Position = if v5 == nil then Vector3.new() else v5
                    clone.Parent = Workspace
                    EffectUtil:playEffects({
                        clone
                    }, nil, {
                        destroyAfterSec = 5
                    })

                    local Position, Position2 = v4.model:GetPrimaryPartCFrame().Position, v4.model:GetPrimaryPartCFrame().Position
                    local LocalPlayerPosition = LocalPlayer.Position

                    ScreenShakeUtil.shake(Position, (Position2 - LocalPlayerPosition).Unit, {
                        magnitude = 3,
                        duration = 0.46
                    })

                    for _, child in v4.model:GetChildren() do
                        if child:IsA("BasePart") then
                            child.Anchored = false

                            if ship1 then
                                local Position = child.Position
                                local ship1Position = ship1.Position
                                local v8 = Vector3.new(v1:NextNumber(-1, 1), v1:NextNumber(-1, 1), v1:NextNumber(-1, 1)) * 20

                                child:ApplyImpulse((Position - (ship1Position - Vector3.new(0, 10, 0)) + v8).Unit * (child.AssemblyMass * 150))
                                child:ApplyAngularImpulse(Vector3.new(v1:NextNumber(-1, 1), v1:NextNumber(-1, 1), v1:NextNumber(-1, 1)) * (child.AssemblyMass * 300))
                            end
                        end
                    end
                end)
            end)
        end
    }
}
