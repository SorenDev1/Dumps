-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCollectionTag = out.AudioCategory, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local BedDefenseMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "no-build", "bed-defense-meta").BedDefenseMeta
local NoBuildUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "no-build", "no-build-util").NoBuildUtil
local GamePlayer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "game-player").GamePlayer
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "AutoBedDefenseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AutoBedDefenseController"
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: Flamework (copy), BlockEngine (copy), AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), InQuad (copy), Maid (copy), Players (copy), RunService (copy), Workspace (copy), default (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), getQueueMeta (copy), InventoryUtil (copy), getItemMeta (copy), BedDefenseMeta (copy), NoBuildUtil (copy), GamePlayer (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)

    if not getQueueMeta(KnitClient.Controllers.MatchController:getQueueTypeAsync():expect()).autoBedDefense then
        return nil
    end

    ClientSyncEvents.DamageBlock:connect(function(p3) -- line: 54
        -- upvalues: KnitClient (copy), Players (copy)
        local v3 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if not v3 then
            return nil
        end

        if p3.blockInstance:GetAttribute("BedDefenseForTeam") == v3.id then
            p3:setCancelled(true)
        end
    end)
    default2.Client:Get("UpgradeBedDefense"):Connect(function(p4, p5) -- line: 63
        -- upvalues: BlockEngine (copy), AudioCategory (copy), AudioManager (copy), InQuad (copy), Players (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy), getItemMeta (copy), GameSound (copy)
        if not p4 then
            return nil
        end

        local n1 = 0
        local v4 = false

        while true do
            if v4 then
                n1 += 1
            else
                v4 = true
            end

            if n1 < math.pow(#p5, 0.8) then
                local v7 = math.floor(math.random() * #p5)
                local v8 = table.remove(p5, v7 + 1)

                if v8 then
                    local blockType = v8.blockType
                    local v9 = BlockEngine:getHandlerRegistry():getHandler(blockType)

                    if v9 then
                        local v10 = v9:place(Vector3.new(0, 0, 0), v8.blockData)

                        v10.CanCollide = false
                        v10.CanQuery = false
                        v10.Anchored = true
                        v10.Name = "UpgradeEffectBlock"
                        v10.Parent = Workspace

                        local Character = p4.Character

                        if Character ~= nil then
                            Character = Character:GetPivot()
                        end

                        if not Character then
                            return nil
                        end

                        v10.CFrame = Character
                        v10.Size = Vector3.new(0.5, 0.5, 0.5)

                        local v11 = default(0.3, InQuad, function(p6) -- line: 107
                            -- upvalues: v8 (copy), v10 (copy), Character (ref), BLOCK_SIZE (copy)
                            v10.Size = (Vector3.new(0.5, 0.5, 0.5)):Lerp(Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE), p6)
                            v10.CFrame = Character:Lerp(CFrame.new(v8.worldPosition), p6)
                        end)

                        task.spawn(function() -- line: 111
                            -- upvalues: v8 (copy), blockType (copy), v10 (copy), v11 (copy), AudioCategory (copy), AudioManager (copy), getItemMeta (copy)
                            v11:Wait()
                            v10:Destroy()

                            local block = getItemMeta(blockType).block

                            if block ~= nil then
                                block = block.createPlaceAudioPlayers
                            end

                            if block then
                                AudioManager:playAudio(block()[1].Asset, {
                                    volumeMultiplier = 0.95 + 0.1 * math.random(),
                                    position = v8.worldPosition,
                                    category = AudioCategory.GAMEPLAY
                                })
                            end
                        end)
                        AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP, {
                            volumeMultiplier = 0.95 + 0.1 * math.random(),
                            position = if p4 == Players.LocalPlayer then nil else Character.Position
                        })
                        task.wait(0.05)
                    end

                    continue
                end

                break
            end

            return
        end

        return nil
    end)

    local v12 = GamePlayer.new(Players.LocalPlayer)

    WatchCollectionTag("UpgradeBedDefense", function(p7) -- line: 137
        -- upvalues: v12 (copy), Flamework (copy), Maid (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), getItemMeta (copy), BedDefenseMeta (copy), NoBuildUtil (copy), default2 (copy)
        local v13 = Maid.new()

        v13:GiveTask(p7.Destroying:Connect(function() -- line: 139
            -- upvalues: v13 (copy)
            v13:DoCleaning()
        end))

        local function v15(p8) -- line: 143
            -- upvalues: p7 (copy), NoBuildUtil (copy)
            local v16 = p8 == nil or p8
            local MissingBlocks = p7:GetAttribute("MissingBlocks")

            if MissingBlocks == nil then
                MissingBlocks = 0
            end

            if MissingBlocks == 0 then
                p7.HoldDuration = 1
            else
                p7.HoldDuration = MissingBlocks * NoBuildUtil.REPAIR_BLOCKS_PER_SECOND + 0.2
            end

            if v16 then
                p7:InputHoldEnd()
            end

            p7.Enabled = false
            task.delay(0.016666666666666666, function() -- line: 163
                -- upvalues: p7 (copy)
                p7.Enabled = true
            end)
        end

        local v18 = false
        local v19 = Maid.new()
        local v20 = Maid.new()

        v13:GiveTask(p7.PromptButtonHoldBegan:Connect(function() -- line: 170
            -- upvalues: p7 (copy), v18 (ref), v19 (copy), v20 (copy), Flamework (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), getItemMeta (copy), BedDefenseMeta (copy), NoBuildUtil (copy), default2 (copy)
            v18 = true
            v19:DoCleaning()

            local v21 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.OPEN_CRATE)

            v20:GiveTask(function() -- line: 175
                -- upvalues: v21 (copy)
                if v21 ~= nil then
                    v21:Stop()
                end

                if v21 ~= nil then
                    v21:Destroy()
                end
            end)

            local MissingBlocks = p7:GetAttribute("MissingBlocks")

            if MissingBlocks == nil then
                MissingBlocks = 0
            end

            if MissingBlocks == 0 then
                local DefenseLevel = p7:GetAttribute("DefenseLevel")

                if DefenseLevel == nil then
                    DefenseLevel = 0
                end

                if not (#BedDefenseMeta - 1 <= DefenseLevel) then
                    local v22 = BedDefenseMeta[DefenseLevel + 1 + 1]

                    if not InventoryUtil.hasEnough(Players.LocalPlayer, v22.cost.itemType, v22.cost.amount) then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                            message = "Upgrade requires " .. tostring(v22.cost.amount) .. "x " .. string.lower(getItemMeta(v22.cost.itemType).displayName)
                        })
                        p7:InputHoldEnd()
                    end
                end

                return nil
            end

            if not (MissingBlocks > 0) then
                return
            end

            local function v24() -- line: 213
                -- upvalues: Players (copy), InventoryUtil (copy), NoBuildUtil (copy)
                return InventoryUtil.hasEnough(Players.LocalPlayer, NoBuildUtil.REPAIR_RESOURCE, NoBuildUtil.REPAIR_COST)
            end

            local v25 = "Repair requires " .. tostring(NoBuildUtil.REPAIR_COST) .. "x " .. string.lower(getItemMeta(NoBuildUtil.REPAIR_RESOURCE).displayName)

            if not InventoryUtil.hasEnough(Players.LocalPlayer, NoBuildUtil.REPAIR_RESOURCE, NoBuildUtil.REPAIR_COST) then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = v25
                })
                p7:InputHoldEnd()

                return nil
            end

            default2.Client:Get("SetRepairingBedDefense"):SendToServer(true)
            v19:GiveTask(function() -- line: 227
                -- upvalues: default2 (copy)
                default2.Client:Get("SetRepairingBedDefense"):SendToServer(false)
            end)
            v19:GiveTask(RunService.Heartbeat:Connect(function() -- line: 231
                -- upvalues: v25 (copy), p7 (copy), v19 (copy), Flamework (copy), Players (copy), InventoryUtil (copy), NoBuildUtil (copy)
                if InventoryUtil.hasEnough(Players.LocalPlayer, NoBuildUtil.REPAIR_RESOURCE, NoBuildUtil.REPAIR_COST) then
                    return nil
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = v25
                })
                p7:InputHoldEnd()
                v19:DoCleaning()
            end))
        end))
        v13:GiveTask(p7.PromptButtonHoldEnded:Connect(function() -- line: 243
            -- upvalues: v15 (copy), v18 (ref), v19 (copy), v20 (copy)
            v20:DoCleaning()
            v19:DoCleaning()
            v18 = false
            v15(false)
        end))
        v13:GiveTask(p7:GetAttributeChangedSignal("MissingBlocks"):Connect(function() -- line: 249
            -- upvalues: p7 (copy), v15 (copy), v18 (ref)
            local MissingBlocks = p7:GetAttribute("MissingBlocks")

            if MissingBlocks == nil then
                MissingBlocks = 0
            end

            if MissingBlocks == 0 or not v18 then
                v15()
            end
        end))
        v13:GiveTask(v12:watchTeamId(function(p9) -- line: 261
            -- upvalues: p7 (copy)
            p7.Enabled = p7:GetAttribute("Team") == p9
        end))
    end)
end

KnitClient.CreateController(self.new())

return nil
