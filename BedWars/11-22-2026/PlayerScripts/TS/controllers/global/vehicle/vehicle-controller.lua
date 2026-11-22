-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getVehicleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-meta").getVehicleMeta
local VehicleUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-util").VehicleUtil
local HelicopterPilotClient = RuntimeLib.import(script, script.Parent, "helicopter", "helicopter-pilot-client").HelicopterPilotClient
local UfoPilotClient = RuntimeLib.import(script, script.Parent, "ufo", "ufo-pilot-client").UfoPilotClient
local FlyingCarpetPilot = RuntimeLib.import(script, script.Parent.Parent.Parent, "lobby", "lobby-gadget", "flying-carpet", "flying-carpet-pilot-client").FlyingCarpetPilot
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local FlyingBroomPilot = RuntimeLib.import(script, script.Parent, "flying-broom", "flying-broom-pilot-client").FlyingBroomPilot
local FlyingCloudPilot = RuntimeLib.import(script, script.Parent, "flying-cloud", "flying-cloud-pilot-client").FlyingCloudPilot
local HotAirBalloonPilot = RuntimeLib.import(script, script.Parent, "hot-air-balloon", "hot-air-balloon-pilot-client").HotAirBalloonPilot
local JellyfishMountPilot = RuntimeLib.import(script, script.Parent, "jellyfish-mount", "jellyfish-mount-pilot-client").JellyfishMountPilot
local SleighPilot = RuntimeLib.import(script, script.Parent, "sleigh", "sleigh-pilot-client").SleighPilot
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "VehicleController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VehicleController"
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: default (copy), WatchCollectionTag (copy), SyncEventPriority (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), getVehicleMeta (copy), VehicleUtil (copy), HelicopterPilotClient (copy), UfoPilotClient (copy), FlyingCarpetPilot (copy), VehicleType (copy), FlyingBroomPilot (copy), FlyingCloudPilot (copy), HotAirBalloonPilot (copy), JellyfishMountPilot (copy), SleighPilot (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("vehicle", function(p3) -- line: 45
        -- upvalues: default (copy), SyncEventPriority (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), getVehicleMeta (copy), VehicleUtil (copy), HelicopterPilotClient (copy), UfoPilotClient (copy), FlyingCarpetPilot (copy), VehicleType (copy), FlyingBroomPilot (copy), FlyingCloudPilot (copy), HotAirBalloonPilot (copy), JellyfishMountPilot (copy), SleighPilot (copy)
        local v3 = Maid.new()

        p3.Destroying:Connect(function() -- line: 47
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)

        local v4 = getVehicleMeta(p3.Name)
        local v5 = p3:WaitForChild("Driver", 3)

        if not v5 then
            default.Warn("[VehicleController] Missing Driver seat on vehicle " .. p3:GetFullName())

            return nil
        end

        if v4.checkOwner and p3:GetAttribute("PlacedByUserId") ~= Players.LocalPlayer.UserId then
            v5.Disabled = true
        end

        local function v6() -- line: 59
            -- upvalues: p3 (copy), v4 (copy), v5 (copy), HelicopterPilotClient (copy), UfoPilotClient (copy), FlyingCarpetPilot (copy), VehicleType (copy), FlyingBroomPilot (copy), FlyingCloudPilot (copy), HotAirBalloonPilot (copy), JellyfishMountPilot (copy), SleighPilot (copy)
            local v7

            if v4.helicopter then
                v7 = HelicopterPilotClient.new(p3, v4.helicopter.attack)
            elseif p3.Name == VehicleType.UFO then
                v7 = UfoPilotClient.new(p3)
            elseif p3.Name == VehicleType.FLYING_CLOUD then
                v7 = FlyingCloudPilot.new(p3)
            elseif p3.Name == VehicleType.HOT_AIR_BALLOON then
                v7 = HotAirBalloonPilot.new(p3)
            elseif p3.Name == VehicleType.FLYING_BROOM then
                v7 = FlyingBroomPilot.new(p3)
            elseif p3.Name == VehicleType.JELLYFISH_MOUNT then
                v7 = JellyfishMountPilot.new(p3)
            elseif p3.Name == VehicleType.FLYING_CARPET then
                v7 = FlyingCarpetPilot.new(p3)
            elseif p3.Name == VehicleType.SLEIGH then
                v7 = SleighPilot.new(p3)
            else
                error("Failed to find vehicle client: " .. p3.Name)
            end

            v7:enable(v5)
        end

        local function v8() -- line: 82
            -- upvalues: p3 (copy), v4 (copy), v5 (copy), v6 (copy), Players (copy), VehicleType (copy)
            local Occupant = v5.Occupant

            if Occupant then
                local Occupant2 = v5.Occupant
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character:FindFirstChild("Humanoid")
                end

                Occupant = Occupant2 == Character
            end

            if Occupant then
                if p3.Name == VehicleType.FLYING_CLOUD then
                    Players.LocalPlayer:SetAttribute("FlyingCloudPilot", true)
                end

                if not v4.checkOwner or p3:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId then
                    v6()
                end
            end
        end

        v3:GiveTask(v5:GetPropertyChangedSignal("Occupant"):Connect(function() -- line: 101
            -- upvalues: v8 (copy)
            v8()
        end))
        v8()
        v3:GiveTask(ClientSyncEvents.ProjectileHit:setPriority(SyncEventPriority.HIGH):connect(function(p4) -- line: 105
            -- upvalues: p3 (copy), VehicleUtil (copy)
            if p4:isCancelled() then
                return nil
            end

            local part = p4.hitData.part

            if part ~= nil then
                part = part:IsDescendantOf(p3)
            end

            if part and p4.shooter and VehicleUtil:isInVehicle(p4.shooter:getInstance(), p3) then
                p4:setCancelled(true)
            end
        end))
    end)
end

function self.getVehicleModel(_, p6) -- line: 121
    -- upvalues: CollectionService (copy), ReplicatedStorage (copy)
    local Vehicles = ReplicatedStorage:FindFirstChild("Vehicles")

    if Vehicles ~= nil then
        Vehicles = Vehicles:FindFirstChild(p6)
    end

    if not Vehicles then
        return nil
    end

    CollectionService:AddTag(Vehicles, "vehicle")
    CollectionService:AddTag(Vehicles, p6)

    return Vehicles:Clone()
end

KnitClient.CreateController(self.new())

return nil
