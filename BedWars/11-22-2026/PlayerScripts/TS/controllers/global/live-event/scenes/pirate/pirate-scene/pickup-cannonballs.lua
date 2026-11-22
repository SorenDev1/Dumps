-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src")
local create = src.create
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps

return {
    PickupCannonballs = {
        name = "pickup cannonballs",
        event = "Heartbeat",
        func = function(p1, _, _) -- func | line: 16
            -- upvalues: src (copy), create (copy), CollectionService (copy), Players (copy), ClientStore (copy), ItemType (copy), default (copy), PirateSceneTimestamps (copy)
            if p1.elapsedEventTime < PirateSceneTimestamps.ShipReappears then
                return nil
            end

            for _, v1 in CollectionService:GetTagged("CannonballSource") do
                if v1:IsA("Model") and v1.PrimaryPart then
                    src.portal(v1.PrimaryPart, function() -- line: 22
                        -- upvalues: v1 (copy), src (copy), create (copy), Players (copy), default (copy)
                        src.useInstance(function(p4) -- line: 23
                            -- upvalues: v1 (copy), create (copy), Players (copy), default (copy)
                            local v2 = create("ProximityPrompt", {
                                ActionText = "Collect",
                                ObjectText = "",
                                HoldDuration = 1,
                                RequiresLineOfSight = false,
                                Enabled = true,
                                MaxActivationDistance = 8,
                                Triggered = function(p5) -- Triggered | line: 31
                                    -- upvalues: v1 (copy), Players (copy), default (copy)
                                    if p5 == Players.LocalPlayer then
                                        default.Client:GetNamespace("PirateSceneRemotes"):Get("PickupCannonball"):SendToServer({
                                            model = v1
                                        })
                                    end
                                end
                            })

                            p4.instance = v2

                            return v2
                        end)
                    end)
                end
            end

            local hand = ClientStore:getState().Inventory.observedInventory.inventory.hand

            if hand ~= nil then
                hand = hand.itemType
            end

            if hand == ItemType.CANNON_BALL then
                for _, v3 in CollectionService:GetTagged("LobbyCannon") do
                    if v3:IsA("Model") and v3.PrimaryPart then
                        src.portal(v3.PrimaryPart, function() -- line: 53
                            -- upvalues: v3 (copy), src (copy), create (copy), Players (copy), default (copy)
                            src.useInstance(function(p6) -- line: 54
                                -- upvalues: v3 (copy), create (copy), Players (copy), default (copy)
                                local v4 = create("ProximityPrompt", {
                                    ActionText = "Insert",
                                    ObjectText = "",
                                    HoldDuration = 1,
                                    RequiresLineOfSight = false,
                                    Enabled = true,
                                    MaxActivationDistance = 8,
                                    Triggered = function(p7) -- Triggered | line: 62
                                        -- upvalues: v3 (copy), Players (copy), default (copy)
                                        if p7 == Players.LocalPlayer then
                                            default.Client:GetNamespace("PirateSceneRemotes"):Get("InsertCannonball"):SendToServer({
                                                cannon = v3
                                            })
                                        end
                                    end
                                })

                                p6.instance = v4

                                return v4
                            end)
                        end)
                    end
                end
            end
        end
    }
}
