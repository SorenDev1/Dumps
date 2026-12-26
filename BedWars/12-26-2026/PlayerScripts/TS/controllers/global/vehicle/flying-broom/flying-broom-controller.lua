-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ExpireMap, AudioManager, WatchCollectionTag = out.ExpireMap, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FlyingBroomBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "flying-broom-balance-file").FlyingBroomBalance
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "FlyingBroomController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: ExpireMap (copy), KnitController (copy), FlyingBroomBalance (copy)
    KnitController.constructor(p1)
    p1.Name = "FlyingBroomController"
    p1.activePilots = {}
    p1.witchTrailMap = ExpireMap.new(FlyingBroomBalance.WITCH_TRAIL_DURATION)
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), FlyingBroomBalance (copy), GamePlayerUtil (copy), default (copy), GameSound (copy), VehicleType (copy)
    KnitController.KnitStart(p2)
    p2:watchBroomVehicle(VehicleType.FLYING_BROOM)
    default.Client:Get("FlyingBroomPilotMount"):Connect(function(p3) -- line: 43
        -- upvalues: p2 (copy), AudioManager (copy), Maid (copy), Players (copy), GameSound (copy)
        local player = p3.player
        local UserId = Players.LocalPlayer.UserId
        local v3 = Maid.new()

        if player.UserId ~= UserId then
            return nil
        end

        AudioManager:playAudio(GameSound.WITCH_BROOM_MOUNT, {
            volumeMultiplier = 0.7
        })

        if p2.activePilots[p3.player.UserId] ~= nil then
            local v4 = p2.activePilots[p3.player.UserId]

            if v4 ~= nil then
                v4:DoCleaning()
            end

            p2.activePilots[p3.player.UserId] = nil
        end

        p2.activePilots[player.UserId] = v3
    end)
    default.Client:Get("FlyingBroomPilotDismount"):Connect(function(p4) -- line: 71
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.WITCH_BROOM_DISMOUNT, {
            volumeMultiplier = 0.7
        })

        if p2.activePilots[p4.player.UserId] == nil then
            return
        end

        local v5 = p2.activePilots[p4.player.UserId]

        if v5 ~= nil then
            v5:DoCleaning()
        end

        p2.activePilots[p4.player.UserId] = nil
    end)
    default.Client:Get("FlyingBroomTrailPositionPlaced"):Connect(function(p5) -- line: 89
        -- upvalues: p2 (copy), AudioManager (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), FlyingBroomBalance (copy), GamePlayerUtil (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Effects.WitchTrail:Clone()
        local PrimaryPart = clone.PrimaryPart
        local trailTeamId = p5.trailTeamId

        p2.witchTrailMap:set(p5.trailPosition, {
            trailModel = clone,
            trailTeamId = trailTeamId
        })

        if PrimaryPart == nil then
            return
        end

        clone.Parent = Workspace
        clone.Name = "WitchTrail@" .. tostring(p5.trailPosition)
        clone:PivotTo(CFrame.new(p5.trailPosition))
        PrimaryPart.Anchored = true
        PrimaryPart.CanCollide = false
        PrimaryPart.CanTouch = false
        PrimaryPart.Position = p5.trailPosition
        AudioManager:playAudio(GameSound.WITCH_BROOM_TRAIL_LOOP, {
            rollOffMaxDistance = 120,
            rollOffMinDistance = 50,
            looped = true,
            volumeMultiplier = 0.8,
            parent = PrimaryPart,
            position = PrimaryPart.Position
        })

        if GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId() ~= trailTeamId then
            make("Highlight", {
                Name = "WitchTrailHighlight",
                FillTransparency = 0.7,
                OutlineTransparency = 0.2,
                FillColor = Color3.fromRGB(255, 61, 0),
                OutlineColor = Color3.fromRGB(255, 0, 0),
                Parent = clone
            }).Enabled = true
        end

        task.delay(FlyingBroomBalance.WITCH_TRAIL_DURATION, function() -- line: 126
            -- upvalues: PrimaryPart (copy)
            PrimaryPart:Destroy()
        end)
    end)
    default.Client:Get("FlyingBroomTrailDamageEvent"):Connect(function(p6) -- line: 131
        -- upvalues: p2 (copy)
        local v6 = p2.witchTrailMap:get(p6.trailPosition)

        if v6 ~= nil then
            v6 = v6.trailModel
        end

        local trailPosition, hitPlayer = p6.trailPosition, p6.hitPlayer

        if v6 == nil or trailPosition == nil or hitPlayer == nil then
            return nil
        end

        p2:trailDamageEffects(v6, trailPosition, hitPlayer)
    end)
end

function self.watchBroomVehicle(_, p8) -- line: 145
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), GameSound (copy)
    WatchCollectionTag(p8, function(p9) -- line: 146
        -- upvalues: AudioManager (copy), GameSound (copy)
        if not p9.PrimaryPart then
            p9:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        local WITCH_BROOM_SPAWN = GameSound.WITCH_BROOM_SPAWN
        local t4 = {
            volumeMultiplier = 1.4
        }
        local PrimaryPart = p9.PrimaryPart

        t4.position = if PrimaryPart ~= nil then PrimaryPart.Position else PrimaryPart
        AudioManager:playAudio(WITCH_BROOM_SPAWN, t4)
    end)
end

function self.trailDamageEffects(_, _, _, p13) -- line: 164
    local Character = p13.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end
end

KnitClient.CreateController(self.new())

return nil
