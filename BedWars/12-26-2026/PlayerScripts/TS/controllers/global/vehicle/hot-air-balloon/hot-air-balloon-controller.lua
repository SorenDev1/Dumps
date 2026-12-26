-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager, WatchCollectionTag = out.GameQueryUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "HotAirBalloonController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HotAirBalloonController"
    p1.activeHotAirBalloonPilots = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: Flamework (copy), default (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KnitController (copy), AbilityId (copy), default2 (copy), GameSound (copy), PlaceUtil (copy), VehicleType (copy), images (copy)
    KnitController.KnitStart(p2)
    p2:watchHotAirBalloonVehicle(VehicleType.HOT_AIR_BALLOON)
    default2.Client:Get("HotAirBalloonPlayerMount"):Connect(function(p3) -- line: 45
        -- upvalues: p2 (copy), Flamework (copy), default (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AbilityId (copy), GameSound (copy), PlaceUtil (copy), images (copy)
        local player = p3.player
        local UserId = Players.LocalPlayer.UserId
        local v3 = Maid.new()

        if player.UserId ~= UserId then
            return nil
        end

        AudioManager:playAudio(GameSound.HOT_AIR_BALLOON_MOUNT, {
            volumeMultiplier = 0.7
        })

        if p2.activeHotAirBalloonPilots[p3.player.UserId] ~= nil then
            local v4 = p2.activeHotAirBalloonPilots[p3.player.UserId]

            if v4 ~= nil then
                v4:DoCleaning()
            end

            p2.activeHotAirBalloonPilots[p3.player.UserId] = nil
        end

        if not PlaceUtil.isLobbyServer() then
            v3:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HOT_AIR_BALLOON_TNT, {
                abilityType = "ItemPrimary",
                clickToTrigger = false,
                abilityButton = {
                    icon = images.vehicles.hot_air_balloon.hot_air_balloon_tnt_icon
                }
            }):expect())
        end

        local clone

        v3:GiveTask(function() -- line: 78
            -- upvalues: clone (ref)
            local clone2 = clone

            if clone2 ~= nil then
                clone2:Destroy()
            end
        end)
        v3:GiveTask(RunService.Heartbeat:Connect(function() -- line: 84
            -- upvalues: p3 (copy), clone (ref), default (copy), GameQueryUtil (copy), ReplicatedStorage (copy), Workspace (copy)
            local Root = p3.vehicle:FindFirstChild("Root")

            if Root ~= nil then
                Root = Root:FindFirstChild("Cannon")
            end

            if Root ~= nil then
                local v5 = RaycastParams.new()

                v5.FilterType = Enum.RaycastFilterType.Exclude
                v5.FilterDescendantsInstances = { p3.vehicle }

                local v6 = GameQueryUtil:raycast(Root.Position, Vector3.new(0, -1000, 0), v5)

                if if v6 == nil then v6 else v6.Instance then
                    if math.abs(v6.Position.Y - Root.Position.Y) < 10 then
                        local clone2 = clone

                        if clone2 ~= nil then
                            clone2:Destroy()
                        end

                        return nil
                    end

                    if not clone then
                        clone = ReplicatedStorage.Assets.Effects.TNTTarget:Clone()
                        clone.Parent = Workspace
                        clone.Transparency = 0.5

                        local v8 = clone:WaitForChild("Decal", 3)

                        if v8 then
                            v8.Transparency = 0.3
                        else
                            default.Warn("[HotAirBalloonController] Missing Decal on TNT drop indicator")
                        end
                    end

                    clone.Position = v6.Position

                    return
                end

                local clone2 = clone

                if clone2 ~= nil then
                    clone2:Destroy()
                end
            else
                local clone2 = clone

                if clone2 ~= nil then
                    clone2:Destroy()
                end
            end

            return nil
        end))
        p2.activeHotAirBalloonPilots[player.UserId] = v3
    end)
    default2.Client:Get("HotAirBalloonPlayerDismount"):Connect(function(p4) -- line: 136
        -- upvalues: p2 (copy)
        if p2.activeHotAirBalloonPilots[p4.player.UserId] == nil then
            return
        end

        local v9 = p2.activeHotAirBalloonPilots[p4.player.UserId]

        if v9 ~= nil then
            v9:DoCleaning()
        end

        p2.activeHotAirBalloonPilots[p4.player.UserId] = nil
    end)
end

function self.watchHotAirBalloonVehicle(_, p6) -- line: 152
    -- upvalues: WatchCollectionTag (copy)
    WatchCollectionTag(p6, function(p7) -- line: 153
        if not p7.PrimaryPart then
            p7:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
