-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, TweenService, Workspace = services.CollectionService, services.ReplicatedStorage, services.TweenService, services.Workspace
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "screen-shake", "screen-shake-util").ScreenShakeUtil
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local createCannonball = RuntimeLib.import(script, script.Parent, "modules", "create-cannonball").createCannonball
local getPirateShipTargetHealth = RuntimeLib.import(script, script.Parent, "modules", "target-health").getPirateShipTargetHealth

return {
    CannonsShootAtShip = {
        name = "cannons shoot at ship",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 21
            -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), CollectionService (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ScreenShakeUtil (copy), PirateSceneTimestamps (copy), GameSound (copy), EffectUtil (copy), createCannonball (copy), getPirateShipTargetHealth (copy)
            if p1.elapsedEventTime < PirateSceneTimestamps.PreparationEnds or p1.elapsedEventTime > PirateSceneTimestamps.ShipGetShotDown then
                return nil
            end

            local ships = p2:get("ships")

            if ships ~= nil then
                ships = ships.ship1
            end

            if ships == nil then
                return nil
            end

            local nextCannonFire = p2:get("nextCannonFire")

            if nextCannonFire == nil then
                nextCannonFire = {}
                p2:set("nextCannonFire", nextCannonFire)
            end

            for _, v1 in CollectionService:GetTagged("LobbyCannon") do
                if v1:IsA("Model") and v1.PrimaryPart then
                    local v2 = nextCannonFire[v1]

                    if v2 == nil then
                        v2 = os.clock() + math.random(1, 3)
                        nextCannonFire[v1] = v2
                    end

                    if v2 < os.clock() then
                        local _CFrame = v1.PrimaryPart.CFrame
                        local PrimaryPart = v1.PrimaryPart
                        local v3 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                        local CFramePosition = _CFrame.Position
                        local cframePosition = ships.cframe.Position
                        local v4 = Vector3.new(0, _CFrame.Position.Y, 0)

                        TweenService:Create(PrimaryPart, v3, {
                            CFrame = CFrame.new(CFramePosition, cframePosition * Vector3.new(1, 0, 1) + v4) * CFrame.Angles(0, -1.5707963267948966, 0)
                        }):Play()
                        nextCannonFire[v1] = os.clock() + math.random(1, 3)

                        local Position = (v1:GetPrimaryPartCFrame() * CFrame.new(-4, 3.5, 0)).Position
                        local clone = ReplicatedStorage.Assets.Effects.CannonShoot.Attachment:Clone()

                        clone.WorldPosition = Position
                        clone.Parent = Workspace.Terrain
                        EffectUtil:playEffects(clone:GetDescendants(), nil, {
                            destroyAfterSec = 3
                        })
                        task.delay(1, function() -- line: 78
                            -- upvalues: clone (copy)
                            return clone:Destroy()
                        end)

                        if (Workspace.CurrentCamera.CFrame.Position - Position).Magnitude < 20 then
                            local Position2 = ships.instance:GetPrimaryPartCFrame().Position

                            ScreenShakeUtil.shake(Position, (Position - Position2).Unit, {
                                magnitude = 1.2,
                                cycles = 5,
                                duration = 0.2
                            })
                        end

                        AudioManager:playAudio(RandomUtil.fromList(GameSound.PIRATE_CANNON_1, GameSound.PIRATE_CANNON_2, GameSound.PIRATE_CANNON_3), {
                            rollOffMaxDistance = 150,
                            position = clone.Position,
                            parent = clone
                        })

                        local v9 = select(2, ships.instance:GetBoundingBox()) * (Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 0.5)
                        local v10 = RaycastParams.new()

                        v10.FilterDescendantsInstances = { ships.instance }
                        v10.FilterType = Enum.RaycastFilterType.Whitelist

                        local v11 = Workspace:Raycast(Position, (ships.cframe.Position + v9 - Position) * 1.5, v10)

                        createCannonball({
                            duration = 1,
                            origin = Position,
                            goal = if v11 then v11.Position else ships.cframe.Position + v9
                        })
                        task.delay(1, function() -- line: 109
                            -- upvalues: p1 (copy), p2 (copy), KnitClient (copy), getPirateShipTargetHealth (copy)
                            local shipHealth = p2:get("shipHealth")

                            if shipHealth == nil then
                                shipHealth = 1000
                            end

                            local v12 = getPirateShipTargetHealth(p1.elapsedEventTime)

                            if shipHealth < v12 then
                                return nil
                            end

                            local v13 = shipHealth - (shipHealth - v12) / 3

                            p2:set("shipHealth", v13)
                            KnitClient.Controllers.BossBarController:updateHealth(v13)
                        end)
                    end
                end
            end

            p2:set("nextCannonFire", nextCannonFire)
        end
    }
}
