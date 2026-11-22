-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, WatchCollectionTag = out.AnimationUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService = services.Players, services.ReplicatedStorage, services.RunService
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsArmorSet = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedwarsArmorSet
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local TrainingRoomHudSide = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "training-room", "ui", "training-room-hud-side").TrainingRoomHudSide
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "TrainingRoomEntityController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, {
        GameType.TRAINING_ROOM,
        GameType.CUSTOM_KIT_CREATOR
    })
    p1.Name = "TrainingRoomEntityController"
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 46
    -- upvalues: AnimationUtil (copy), WatchCollectionTag (copy), KnitClient (copy), v1 (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryEntity (copy), BedwarsArmorSet (copy), ArmorSlot (copy), getItemMeta (copy), default (copy), WeldUtil (copy)
    default.Client:Get("TrainingRoomLoad"):Connect(function(p4) -- line: 47
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy)
        if p4.player ~= Players.LocalPlayer then
            return nil
        end

        p3:mountTrainingRoomCommands()
        KnitClient.Controllers.KitController:getActiveKits(p4.player)
    end)
    WatchCollectionTag("trainingRoomDummy", function(p5) -- line: 58
        -- upvalues: p3 (copy), AnimationUtil (copy), v1 (copy), ReplicatedStorage (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryEntity (copy), BedwarsArmorSet (copy), ArmorSlot (copy), getItemMeta (copy), WeldUtil (copy)
        local TrainingRoomDummy = p5:GetAttribute("TrainingRoomDummy")

        if TrainingRoomDummy ~= 0 and TrainingRoomDummy == TrainingRoomDummy and TrainingRoomDummy ~= "" and TrainingRoomDummy then
            task.spawn(function() -- line: 61
                -- upvalues: p5 (copy), p3 (copy), AnimationUtil (copy), v1 (copy), ReplicatedStorage (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryEntity (copy), BedwarsArmorSet (copy), ArmorSlot (copy), getItemMeta (copy), WeldUtil (copy)
                local ArmorType = p5:GetAttribute("ArmorType")
                local v4 = if ArmorType == "LEATHER" then BedwarsArmorSet.LEATHER
                    elseif ArmorType == "IRON" then BedwarsArmorSet.IRON
                    elseif ArmorType == "DIAMOND" then BedwarsArmorSet.DIAMOND
                    elseif ArmorType == "EMERALD" then BedwarsArmorSet.EMERALD
                    elseif ArmorType == "VOID" then BedwarsArmorSet.VOID
                    else {}
                local n1 = 0
                local v5 = false

                while true do
                    local v6 = n1

                    if v5 then
                        n1 += 1
                        v6 = n1
                    else
                        v5 = true
                    end

                    if n1 < #v1.values(ArmorSlot) then
                        if not InventoryEntity.new(p5) then
                            return nil
                        end

                        if p5:WaitForChild("Humanoid", 5) then
                            (function() -- line: 116
                                -- upvalues: v4 (copy), v6 (ref), p5 (copy), ReplicatedStorage (copy), getItemMeta (copy), WeldUtil (copy)
                                local v8 = v4[v6 + 1]

                                if not getItemMeta(v8) then
                                    return nil
                                end

                                local v9 = ReplicatedStorage:WaitForChild("Assets", 10)

                                if not v9 then
                                    return nil
                                end

                                local v10 = v9:WaitForChild("Armor", 10)

                                if not v10 then
                                    return nil
                                end

                                local v11 = v10:WaitForChild(v8, 10)

                                if not v11 then
                                    return nil
                                end

                                local Children = v11:GetChildren()

                                if not Children then
                                    return nil
                                end

                                for v12, v13 in Children do
                                    local _ = v12 - 1
                                    local clone = v13:Clone()

                                    if clone then
                                        clone.Parent = p5
                                    end
                                end

                                WeldUtil:weldCharacterAccessories(p5)
                            end)()
                            n1 = v6
                        end

                        continue
                    end

                    break
                end

                local v14 = p5:WaitForChild("Humanoid", 5)

                if not v14 then
                    return nil
                end

                local v15 = v14:WaitForChild("Animator", 5)

                if not v15 then
                    return nil
                end

                AnimationUtil:playAnimation(v15, GameAnimationUtil:getAssetId(AnimationType.WARLOCK_IDLE))

                local v16 = nil
                local v17 = p3:setUpAnimationTrack(v14)

                if not v17 then
                    return nil
                end

                local n2 = -1
                local connection

                connection = RunService.Heartbeat:Connect(function() -- line: 175
                    -- upvalues: v16 (ref), v17 (copy), n2 (ref), connection (ref), p5 (copy)
                    p5.Destroying:Connect(function() -- line: 177
                        -- upvalues: connection (ref)
                        connection:Disconnect()
                    end)

                    local v18 = true

                    if p5.HumanoidRootPart.AssemblyLinearVelocity.Magnitude < 1 then
                        if v16 == v17.idle then
                        else
                            local v20 = v16

                            if v20 ~= nil then
                                v20:Stop()
                            end

                            v18 = false
                        end
                    end

                    if not v18 then
                        v17.idle:Play()
                        v16 = v17.idle
                        n2 = time() + math.random(6, 12)
                    else
                        local v21 = true

                        if p5.HumanoidRootPart.AssemblyLinearVelocity.Magnitude > 1 then
                            if v16 == v17.walk then
                            else
                                local v23 = v16

                                if v23 ~= nil then
                                    v23:Stop()
                                end

                                v21 = false
                            end
                        end

                        if not v21 then
                            local walk = v17.walk

                            if walk ~= nil then
                                walk:Play()
                            end

                            v16 = v17.walk
                            n2 = -1
                        else
                            local v25 = v16 == v17.idle

                            if v25 then
                                local v26 = n2 > 0

                                v26 = v26 and n2 < time()
                                v25 = v26
                            end

                            if v25 then
                                n2 = time() + math.random(10, 20)
                            end
                        end
                    end
                end)
            end)
        end
    end)
end

function self.setUpAnimationTrack(_, p7) -- line: 207
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local v28 = p7:WaitForChild("Animator", 5)

    if not v28 then
        return nil
    end

    local track = v28:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.WARLOCK_WALK))

    track.Priority = Enum.AnimationPriority.Action

    local track2 = v28:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.WARLOCK_IDLE))

    track2.Priority = Enum.AnimationPriority.Action

    return {
        walk = track,
        idle = track2
    }
end

function self.mountTrainingRoomCommands(_) -- line: 222
    -- upvalues: Flamework (copy), KnitClient (copy), QueueType (copy), TrainingRoomHudSide (copy)
    if KnitClient.Controllers.MatchController:getQueueType() == QueueType.CUSTOM_KIT_CREATION or Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("TrainingRoomHudSide") then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "TrainingRoomHudSide",
        app = TrainingRoomHudSide
    }, {})
end

function self.showWarningPopup(_) -- line: 234
end

KnitClient.CreateController(self.new())

return nil
