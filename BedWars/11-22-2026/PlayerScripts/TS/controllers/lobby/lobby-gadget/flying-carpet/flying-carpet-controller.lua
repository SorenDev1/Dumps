-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "FlyingCarpetController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FlyingCarpetController"
    p1.animMap = {}
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: default (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), CollectionService (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), GameSound (copy), VehicleType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StartConsuming:connect(function(p3) -- line: 42
        -- upvalues: KnitClient (copy), Players (copy), ItemType (copy), GameSound (copy)
        if p3.itemType ~= ItemType.FLYING_CARPET_DEPLOY or p3:isCancelled() then
            return nil
        end

        KnitClient.Controllers.PreloadController:runPreload({
            sounds = {
                GameSound.FLYING_CARPET_DEPLOY,
                GameSound.FLYING_CARPET_IDLE
            }
        })

        if Players.LocalPlayer:GetAttribute("IsInVehicle") == true then
            p3:setCancelled(true)
        end
    end)
    CollectionService:GetInstanceAddedSignal(VehicleType.FLYING_CARPET):Connect(function(p4) -- line: 56
        -- upvalues: p2 (copy), default (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v3 = Maid.new()

        KnitClient.Controllers.PreloadController:runPreload({
            animations = {
                AnimationType.SIT_FLAT,
                AnimationType.FLYING_CARPET_IDLE
            }
        })
        p4.Destroying:Connect(function() -- line: 62
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
        task.spawn(function() -- line: 66
            -- upvalues: p4 (copy), default (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
            local v4 = p4:WaitForChild("AnimationController", 3)

            if not v4 then
                default.Warn("[FlyingCarpetController] Timed out waiting for " .. p4:GetFullName() .. ".AnimationController")

                return nil
            end

            local v5 = v4:WaitForChild("Animator", 5)

            if v5 then
                AnimationUtil:playAnimation(v5, GameAnimationUtil:getAssetId(AnimationType.FLYING_CARPET_IDLE), {
                    looped = true
                })

                return
            end

            default.Warn("[FlyingCarpetController] Timed out waiting for " .. v4:GetFullName() .. ".Animator")

            return nil
        end)
        task.spawn(function() -- line: 82
            -- upvalues: p4 (copy), default (copy), AudioManager (copy), GameSound (copy)
            local v6 = p4:WaitForChild("FlyingCarpet", 3)

            if not (if v6 == nil then v6 else v6:IsA("MeshPart")) then
                default.Warn("[FlyingCarpetController] Timed out waiting for " .. p4:GetFullName() .. ".FlyingCarpet")

                return nil
            end

            AudioManager:playAudio(GameSound.FLYING_CARPET_IDLE, {
                looped = true,
                parent = v6
            })
        end)
        task.spawn(function() -- line: 98
            -- upvalues: p4 (copy), v3 (copy), p2 (copy), default (copy), KnitClient2 (copy), Players (copy)
            local v7 = p4:WaitForChild("Passenger", 3)

            if not v7 then
                default.Warn("[FlyingCarpetController] Timed out waiting for " .. p4:GetFullName() .. ".Passenger")

                return nil
            end

            local v8 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
                Name = "FlyingCarpetPassengerPrompt",
                ActionText = "Passenger",
                ObjectText = "Flying Carpet",
                RequiresLineOfSight = false,
                MaxActivationDistance = 3,
                ClickablePrompt = true,
                HoldDuration = 0,
                Parent = v7
            })
            local FlyingCarpetPilot = Players.LocalPlayer:GetAttribute("FlyingCarpetPilot")

            if FlyingCarpetPilot ~= 0 and FlyingCarpetPilot == FlyingCarpetPilot and FlyingCarpetPilot ~= "" and FlyingCarpetPilot then
                v8.Enabled = false
            end

            local n1 = -1

            v8.Triggered:Connect(function(p5) -- line: 119
                -- upvalues: v7 (copy), v8 (copy), n1 (ref), p2 (copy)
                v8.Enabled = false
                p2:mountPassenger(p5, v7)
                n1 = p5.UserId
            end)
            v3:GiveTask(v7:GetPropertyChangedSignal("Occupant"):Connect(function() -- line: 124
                -- upvalues: v7 (copy), v8 (copy), n1 (ref), p2 (copy), Players (copy)
                if v7.Occupant then
                    return
                end

                local FlyingCarpetPilot = Players.LocalPlayer:GetAttribute("FlyingCarpetPilot")

                if FlyingCarpetPilot == 0 then
                    v8.Enabled = true
                elseif FlyingCarpetPilot ~= FlyingCarpetPilot or FlyingCarpetPilot == "" or not FlyingCarpetPilot then
                    v8.Enabled = true
                end

                local v9 = p2.animMap[n1]

                if v9 ~= nil then
                    v9:Stop()
                end

                if v9 ~= nil then
                    v9:Destroy()
                end

                n1 = -1
            end))
            v3:GiveTask(function() -- line: 144
                -- upvalues: n1 (ref), p2 (copy)
                local v10 = p2.animMap[n1]

                if v10 ~= nil then
                    v10:Stop()
                end

                if v10 ~= nil then
                    v10:Destroy()
                end

                n1 = -1
            end)
        end)
    end)
end

function self.mountPassenger(p6, p7, p8) -- line: 161
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local Character = p7.Character

    if Character ~= nil then
        Character = Character:FindFirstChildOfClass("Humanoid")
    end

    if Character then
        p8:Sit(Character)
    end

    local track = p7.Character.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SIT_FLAT))

    track.Priority = Enum.AnimationPriority.Movement
    track:Play()
    p6.animMap[p7.UserId] = track
end

KnitClient.CreateController(self.new())

return nil
