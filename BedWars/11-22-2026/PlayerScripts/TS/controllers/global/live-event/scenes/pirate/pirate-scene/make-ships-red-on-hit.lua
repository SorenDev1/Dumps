-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local SingleMotor, Spring = src.SingleMotor, src.Spring
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local useEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "useEvent").useEvent
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil

return {
    MakeShipsRedOnHit = {
        name = "make ships red on hit",
        event = "Heartbeat",
        func = function(_, p2, _) -- func | line: 21
            -- upvalues: RuntimeLib (copy), AudioManager (copy), KnitClient (copy), SingleMotor (copy), Spring (copy), src2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), PlayerEntity (copy), useEvent (copy), GameSound (copy), EffectUtil (copy)
            local ships = p2:get("ships")

            if ships == nil then
                return nil
            end

            local ship1 = ships.ship1

            if ship1 ~= nil then
                ship1 = ship1.instance
            end

            if ship1 == nil then
                return nil
            end

            local v1 = src2.useState(SingleMotor.new(1))

            src2.useEffect(function() -- line: 35
                -- upvalues: v1 (copy)
                return function() -- line: 36
                    -- upvalues: v1 (copy)
                    v1:destroy()
                end
            end)

            local v2 = src2.useState({})

            for v3, v4 in v2 do
                local timestamp = v4.timestamp

                if os.clock() - timestamp > 0.1 then
                    v2[v3] = nil
                end
            end

            for v5 in useEvent("projectile hit", ClientSyncEvents.ProjectileHit) do
                local v6 = v5[1]
                local v7 = RuntimeLib.instanceof(v6.shooter, PlayerEntity) and v6.shooter:getPlayer().UserId == Players.LocalPlayer.UserId

                if v7 then
                    local part = v6.hitData.part

                    if part ~= nil then
                        part = part.Parent
                    end

                    v7 = part == ship1 and not v6:isCancelled() and v2[v6.projectileRefId] == nil
                end

                if v7 then
                    local shipHealth = p2:get("shipHealth")

                    if shipHealth == nil then
                        shipHealth = 1000
                    end

                    local v8 = shipHealth - 6

                    p2:set("shipHealth", v8)
                    KnitClient.Controllers.BossBarController:updateHealth(v8)
                    v2[v6.projectileRefId] = {
                        timestamp = os.clock()
                    }

                    local clone = ReplicatedStorage.Assets.Effects.PirateShipHit:Clone()

                    clone.Position = v6.hitData.hitCFrame.Position
                    clone.Parent = Workspace
                    EffectUtil:playEffects({
                        clone
                    }, nil, {
                        destroyAfterSec = 3
                    })
                    AudioManager:playAudio(GameSound.PIRATE_SHIP_HIT)
                    v1:setGoal(Spring.new(0.5, {
                        dampingRatio = 0.75,
                        frequency = 6
                    }))
                    task.delay(0.15, function() -- line: 89
                        -- upvalues: v1 (copy), Spring (copy)
                        v1:setGoal(Spring.new(1, {
                            dampingRatio = 0.75,
                            frequency = 4
                        }))
                    end)
                end
            end
        end
    }
}
