-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, MobileTouchType, AudioManager, WatchCollectionTag = out.AbilityState, out.MobileTouchType, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "FlyingCloudController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FlyingCloudController"
    p1.activeCloudPilots = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: Flamework (copy), AbilityState (copy), MobileTouchType (copy), AudioManager (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), default (copy), GameSound (copy), VehicleType (copy), images (copy)
    KnitController.KnitStart(p2)
    p2:watchCloudVehicle(VehicleType.FLYING_CLOUD)
    ClientSyncEvents.AbilityEnabled:connect(function(p3) -- line: 44
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy)
        if p3.ability.abilityId ~= AbilityId.CLOUD_LIGHTNING_STRIKE then
            return nil
        end

        p3.ability.getExtraData = function() -- line: 48
            -- upvalues: p2 (copy), Players (copy)
            return p2:getCloudAbilityExtra(Players.LocalPlayer)
        end
    end)
    default.Client:Get("FlyingCloudPilotMount"):Connect(function(p4) -- line: 52
        -- upvalues: p2 (copy), Flamework (copy), AbilityState (copy), MobileTouchType (copy), AudioManager (copy), Maid (copy), Players (copy), AbilityId (copy), GameSound (copy), images (copy)
        local player = p4.player
        local UserId = Players.LocalPlayer.UserId
        local v3 = Maid.new()

        if player.UserId ~= UserId then
            return nil
        end

        AudioManager:playAudio(GameSound.FLYING_CLOUD_MOUNT, {
            volumeMultiplier = 0.7
        })

        if p2.activeCloudPilots[p4.player.UserId] ~= nil then
            local v4 = p2.activeCloudPilots[p4.player.UserId]

            if v4 ~= nil then
                v4:DoCleaning()
            end

            p2.activeCloudPilots[p4.player.UserId] = nil
        end

        v3:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CLOUD_LIGHTNING_STRIKE, {
            abilityType = "ItemPrimary",
            clickToTrigger = true,
            abilityButton = {
                icon = images.vehicles.flying_cloud.cloud_lightning_strike_icon,
                stateColors = {
                    [AbilityState.READY] = Color3.fromRGB(130, 168, 191)
                }
            }
        }):expect())
        v3:GiveTask((Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
            action = "Attack",
            actionId = "cloud_lightning_strike",
            boundFunction = function(_, p6, p7) -- boundFunction | line: 90
                -- upvalues: player (copy), p2 (copy), Flamework (copy), AbilityId (copy)
                if p6 ~= (if p7.UserInputType == Enum.UserInputType.Touch then Enum.UserInputState.End else Enum.UserInputState.Begin) then
                    return Enum.ContextActionResult.Pass
                end

                if player ~= nil then
                    local v6 = p2:getCloudAbilityExtra(player)

                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.CLOUD_LIGHTNING_STRIKE, p7, v6)
                end
            end,
            mobile = {
                touchType = MobileTouchType.TouchBeginEnd
            }
        })))
        p2.activeCloudPilots[player.UserId] = v3
    end)
    default.Client:Get("FlyingCloudPilotDismount"):Connect(function(p8) -- line: 113
        -- upvalues: p2 (copy)
        if p2.activeCloudPilots[p8.player.UserId] == nil then
            return
        end

        local v7 = p2.activeCloudPilots[p8.player.UserId]

        if v7 ~= nil then
            v7:DoCleaning()
        end

        p2.activeCloudPilots[p8.player.UserId] = nil
    end)
end

function self.watchCloudVehicle(_, p10) -- line: 132
    -- upvalues: WatchCollectionTag (copy)
    WatchCollectionTag(p10, function(p11) -- line: 133
        if not p11.PrimaryPart then
            p11:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end
    end)
end

function self.getCloudAbilityExtra(_, p13) -- line: 139
    -- upvalues: Workspace (copy), BalanceFile (copy)
    local Character = p13.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if Character == nil then
        return nil
    end

    local v9 = Workspace:Raycast(Character + Vector3.new(0, -5, 0), Vector3.new(0, -1, 0) * BalanceFile.FLYING_CLOUD_STRIKE_MAX_RANGE)

    if not v9 then
        return
    end

    if v9.Instance.Name == "Part" then
        return nil
    end

    local Position = v9.Position

    return if Position ~= nil then {
        target = Position
    } else nil
end

KnitClient.CreateController(self.new())

return nil
