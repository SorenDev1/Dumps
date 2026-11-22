-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, AudioManager = out.DeviceUtil, out.AudioManager
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = Random.new()

return {
    ShipsFireTntBehavior = {
        name = "Ships fire tnt",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 18
            -- upvalues: DeviceUtil (copy), AudioManager (copy), InQuad (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), v1 (copy)
            local ships = p2:get("ships")

            if ships ~= nil then
                ships = ships.ship1
            end

            if ships == nil then
                return nil
            end

            local v3 = math.floor(p1.elapsedEventTime / 3600 * 1000) / 1000

            if not (v3 > 0) or v3 % 12 ~= 0 or DeviceUtil.isHoarceKat() or p2:get("tntFiredThisServer") == true then
                return
            end

            p2:set("tntFiredThisServer", true)
            task.spawn(function() -- line: 30
                -- upvalues: ships (ref), AudioManager (copy), InQuad (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), v1 (copy)
                local Character = Players.LocalPlayer.Character

                if Character == nil or Character.PrimaryPart == nil then
                    return nil
                end

                local Position = Character:GetPrimaryPartCFrame().Position
                local n1 = 0
                local v4 = false

                while true do
                    if v4 then
                        n1 += 1
                    else
                        v4 = true
                    end

                    if n1 < 3 then
                        local v6 = Position + Vector3.new(v1:NextNumber(-10, 10), 0, v1:NextNumber(-10, 10))
                        local v7 = make("Part", {
                            Size = Vector3.new(1, 1, 1),
                            Transparency = 1,
                            Anchored = true,
                            CanCollide = false,
                            Position = ships.cframe.Position,
                            Parent = Workspace
                        })

                        make("Trail", {
                            Attachment0 = make("Attachment", {
                                Position = Vector3.new(0, -1, 0),
                                Parent = v7
                            }),
                            Attachment1 = make("Attachment", {
                                Position = Vector3.new(0, 1, 0),
                                Parent = v7
                            }),
                            Parent = v7
                        })
                        default(3, InQuad, function(p4) -- line: 71
                            -- upvalues: v7 (copy)
                            v7.Position = p4
                        end, ships.cframe.Position, v6):Wait()
                        v7.Transparency = 1

                        local clone = ReplicatedStorage.Assets.Effects.GuidedMissileExplosion:Clone()

                        clone.Position = v6
                        clone.Parent = Workspace
                        clone.Debris1:Emit(5)
                        clone.Debris2:Emit(5)
                        clone.ExplosionFlames:Emit(50)
                        AudioManager:playAudio(GameSound.MINICOPTER_EXPLODE, {
                            rollOffMaxDistance = 160,
                            position = v6
                        })
                        task.delay(5, function() -- line: 85
                            -- upvalues: v7 (copy), clone (copy)
                            v7:Destroy()
                            clone:Destroy()
                        end)
                        continue
                    end

                    break
                end
            end)
        end
    }
}
