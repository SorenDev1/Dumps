-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local CloudEnchantUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "cloud", "cloud-enchant-util").CloudEnchantUtil
local ArmorEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").ArmorEnchantType
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local ArmorAugmentController = RuntimeLib.import(script, script.Parent.Parent, "armor-augment-controller").ArmorAugmentController
local CloudEnergyComponent = RuntimeLib.import(script, script.Parent, "cloud-energy-component").CloudEnergyComponent
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "CloudEnchantController"
    end,
    __index = ArmorAugmentController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: Maid (copy), ArmorEnchantType (copy), StatusEffectType (copy), ArmorAugmentController (copy)
    ArmorAugmentController.constructor(p1, ArmorEnchantType.CLOUD, StatusEffectType.ENCHANT_CLOUD)
    p1.Name = "CloudEnchantController"
    p1.cloudMap = {}
    p1.uiMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: Flamework (copy), BlockEngine (copy), MapUtil (copy), GameQueryUtil (copy), Maid (copy), src (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), CloudEnchantUtil (copy), EntityUtil (copy), StatusEffectType (copy), GameWorldUtil (copy), ArmorAugmentController (copy), CloudEnergyComponent (copy)
    ArmorAugmentController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 48
        -- upvalues: p2 (copy), Flamework (copy), GameQueryUtil (copy), Maid (copy), src (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), StatusEffectType (copy), CloudEnergyComponent (copy)
        if p3.statusEffect ~= StatusEffectType.ENCHANT_CLOUD then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.Cloud:Clone()

        clone.Material = Enum.Material.Snow
        GameQueryUtil:setQueryIgnored(clone, true)
        clone.Parent = Workspace
        p2.cloudMap[p3.entityInstance] = {
            yPos = 0,
            cloudIsActive = false,
            heightLimit = nil,
            cloud = clone,
            cloudVisibleMaid = Maid.new()
        }

        if p3.entityInstance ~= Players.LocalPlayer.Character then
            return
        end

        p2.uiMaid:DoCleaning()
        p2.uiMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(CloudEnergyComponent, {
            character = p3.entityInstance
        }))
        p2.uiMaid:GiveTask(p3.entityInstance.AncestryChanged:Connect(function() -- line: 71
            -- upvalues: p2 (copy)
            p2.uiMaid:DoCleaning()
        end))
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 76
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.ENCHANT_CLOUD then
            return nil
        end

        if p4.entityInstance == Players.LocalPlayer.Character then
            p2.uiMaid:DoCleaning()
        end
    end)
    RunService.Heartbeat:Connect(function() -- line: 84
        -- upvalues: p2 (copy), BlockEngine (copy), MapUtil (copy), Players (copy), CloudEnchantUtil (copy), EntityUtil (copy), GameWorldUtil (copy)
        for _, v3 in MapUtil.entries(p2.cloudMap) do
            local v4 = v3[1]
            local v5 = v3[2]
            local cloud = v5.cloud
            local v6 = EntityUtil:getEntity(v4)
            local v7 = not v4:IsA("Model")

            if not v7 then
                v7 = not (if v4 == nil then v4 else v4.PrimaryPart) or not cloud.Parent or not v6
            end

            if v7 then
                v5.cloudVisibleMaid:DoCleaning()
                v5.cloud:Destroy()
                p2.cloudMap[v4] = nil
            else
                local yPos = v5.yPos
                local Position = v4:GetPrimaryPartCFrame().Position

                if Position then
                    local v8 = BlockEngine:getBlockPosition(Position) - Vector3.new(0, 1, 0)
                    local v10 = Position * Vector3.new(1, 0, 1) + Vector3.new(0, BlockEngine:getWorldPosition(v8).Y, 0)
                    local CloudEnergy = v4:GetAttribute("CloudEnergy")

                    if CloudEnergy == nil then
                        CloudEnergy = 0
                    end

                    local v11 = CloudEnergy > 0
                    local v12 = v4:GetAttribute("CloudActive") == true

                    if v4 == Players.LocalPlayer.Character then
                        v12 = CloudEnchantUtil:isAboveVoid(v6:getInstance()) and v11

                        local v13 = GameWorldUtil.raycastDownToClosestFloor(v4.PrimaryPart.Position)

                        if v13 and v13.Distance < 4 then
                            v5.heightLimit = nil
                        end
                    end

                    if v12 then
                        if yPos < v10.Y then
                            local v14 = Vector3.new(0, yPos, 0)

                            v10 = v10 * Vector3.new(1, 0, 1) + v14
                        end

                        cloud.Position = v10
                    end

                    v5.yPos = cloud.Position.Y

                    if not v12 then
                        v5.yPos = v10.Y
                    end

                    if v5.cloudIsActive ~= v12 then
                        if v4 == Players.LocalPlayer.Character and v12 and v5.heightLimit == nil then
                            v5.heightLimit = v4.PrimaryPart.Position.Y
                        end

                        if v4 ~= Players.LocalPlayer.Character or v5.heightLimit == nil then
                            p2:setCloudEnabled(v4, v12)
                        elseif not v12 or not (v4.PrimaryPart.Position.Y > v5.heightLimit) then
                            p2:setCloudEnabled(v4, v12)
                        end
                    end
                end
            end
        end
    end)
end

function self.onArmorAugmentUpgraded(_, p6) -- line: 164
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.ArmorAugmentManagerController:playVoidifyEffect(p6)
end

function self.onArmorAugmentProced(_, _, _) -- line: 167
end

function self.onArmorEnchantRemoved(_, _) -- line: 169
end

function self.setCloudEnabled(p12, p13, p14) -- line: 171
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
    local v15 = p12.cloudMap[p13]

    if v15 then
        local cloud = v15.cloud

        if cloud:GetAttribute("Enabled") ~= p14 then
            cloud:SetAttribute("Enabled", p14)
            v15.cloudIsActive = p14

            local Children = cloud:GetChildren()

            local function v16(p15) -- line: 185
                return p15:IsA("ParticleEmitter")
            end

            local t4 = {}
            local n1 = 0

            for v17, v18 in Children do
                local _ = v17 - 1

                if v18:IsA("ParticleEmitter") == true then
                    n1 += 1
                    t4[n1] = v18
                end
            end

            local v19 = p13 == Players.LocalPlayer.Character

            if v19 or cloud.Position then
                AudioManager:playAudio(if p14 then GameSound.CLOUD_ENCHANT_SPAWN else GameSound.CLOUD_ENCHANT_DESPAWN, {
                    position = if v19 then nil else cloud.Position
                })
            end

            if p14 then
                local v21 = AudioManager:playAudio(GameSound.CLOUD_ENCHANT_LOOP, {
                    parent = if v19 then nil else cloud
                })

                v15.cloudVisibleMaid:GiveTask(function() -- line: 213
                    -- upvalues: v21 (copy)
                    if v21 ~= nil then
                        v21:Stop()
                    end

                    if v21 ~= nil then
                        v21:Destroy()
                    end
                end)
                cloud.CanCollide = v19

                local function v22(p16) -- line: 224
                    p16.Enabled = true

                    return p16.Enabled
                end

                for v23, v24 in t4 do
                    local _ = v23 - 1

                    v24.Enabled = true

                    local _ = v24.Enabled
                end

                v15.cloudVisibleMaid:GiveTask(function() -- line: 231
                    -- upvalues: cloud (copy), t4 (copy)
                    cloud.CanCollide = false

                    local function v25(p17) -- line: 233
                        p17.Enabled = false

                        return p17.Enabled
                    end

                    for v26, v27 in t4 do
                        local _ = v26 - 1

                        v27.Enabled = false

                        local _ = v27.Enabled
                    end
                end)

                if v19 then
                    v15.cloudVisibleMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                        moveSpeedMultiplier = 1.2
                    }))
                end

                return
            end

            v15.cloudVisibleMaid:DoCleaning()
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
