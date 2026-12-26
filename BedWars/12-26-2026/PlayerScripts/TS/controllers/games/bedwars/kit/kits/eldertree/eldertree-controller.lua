-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, GameQueryUtil, RandomUtil = out.AudioCategory, out.DeviceUtil, out.GameQueryUtil, out.RandomUtil
local AudioManager, StringUtil, WatchCollectionTag, WatchPlayerCharacter = out.AudioManager, out.StringUtil, out.WatchCollectionTag, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local EldertreeBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "eldertree-balance").EldertreeBalance
local t1 = {
    BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
    BedwarsKitSkin.BIGMAN_VICTORIOUS_PLATINUM,
    BedwarsKitSkin.BIGMAN_VICTORIOUS_DIAMOND,
    BedwarsKitSkin.BIGMAN_VICTORIOUS_EMERALD,
    BedwarsKitSkin.BIGMAN_VICTORIOUS_NIGHTMARE
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "EldertreeController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BIGMAN)
    p1.Name = "EldertreeController"
    p1.orbSet = {}
end

function self.onKitLocalActivated(_, p3) -- line: 56
    -- upvalues: WatchPlayerCharacter (copy), KnitClient (copy), CollectionService (copy), Players (copy), BedwarsKitSkin (copy)
    p3:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function(p4, _) -- line: 58
        -- upvalues: KnitClient (copy), CollectionService (copy), BedwarsKitSkin (copy)
        if KnitClient.Controllers.KitController:getKitSkin(p4) ~= BedwarsKitSkin.BIGMAN_SPIRIT then
            return
        end

        local v4 = p4:WaitForChild("mesh/uppertorso_particle", 3)

        if v4 ~= nil then
            local Descendants = v4:GetDescendants()

            local function v5(p6) -- line: 63
                -- upvalues: CollectionService (copy)
                if p6:IsA("ParticleEmitter") then
                    CollectionService:AddTag(p6, "FirstPersonHidden")
                end
            end

            for v6, v7 in Descendants do
                local _ = v6 - 1

                if v7:IsA("ParticleEmitter") then
                    CollectionService:AddTag(v7, "FirstPersonHidden")
                end
            end
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 75
end

function self.onKitReplicationActivated(p8, p9) -- line: 77
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), StringUtil (copy), WatchCollectionTag (copy), KnitClient (copy), Maid (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), BedwarsKitSkin (copy), default3 (copy), GameSound (copy), EldertreeBalance (copy), t1 (copy)
    default3.Client:OnEvent("TreeOrbSpawn", function(p10) -- line: 78
        -- upvalues: p8 (copy), RuntimeLib (copy), GameQueryUtil (copy), StringUtil (copy), Maid (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default3 (copy), EldertreeBalance (copy)
        local v8 = string.split(p10.skin, "_")[#string.split(p10.skin, "_") - 1 + 1]
        local v9 = ReplicatedStorage.Assets.Misc:FindFirstChild(StringUtil.capitalizeFirstLetter(v8) .. "TreeOrb")
        local v10 = if v9 then v9.Name else "TreeOrb"
        local v11 = ReplicatedStorage:WaitForChild("Assets", 10)

        if not v11 then
            default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Assets")

            return nil
        end

        local v12 = v11:WaitForChild("Misc", 3)

        if not v12 then
            default.Warn("Timed out waiting for " .. v11:GetFullName() .. ".Misc")

            return nil
        end

        local v13 = v12:WaitForChild(v10, 10)

        if v13 then
            local clone = v13:Clone()

            clone:PivotTo(CFrame.new(p10.position))
            clone:SetAttribute("TreeOrbSecret", p10.treeOrbSecret)

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("BasePart") then
                    GameQueryUtil:setQueryIgnored(descendant, true)
                end
            end

            p8.orbSet[clone] = true
            clone.Parent = Workspace
            CollectionService:AddTag(clone, "treeOrb")

            local v14 = Maid.new()
            local TreeOrbSecret = clone:GetAttribute("TreeOrbSecret")

            v14:GiveTask(function() -- line: 115
                -- upvalues: clone (copy), p8 (copy)
                p8.orbSet[clone] = nil
            end)
            v14:GiveTask(task.spawn(function() -- line: 118
                -- upvalues: p10 (copy), clone (copy), v14 (copy), TreeOrbSecret (copy), p8 (copy), Players (copy), default3 (copy)
                while true do
                    local v15 = task.wait(0.2)

                    if v15 == 0 or v15 ~= v15 or not v15 then
                        break
                    end

                    local Character = Players.LocalPlayer.Character

                    if Character ~= nil then
                        Character = Character.PrimaryPart

                        if Character ~= nil then
                            Character = Character.Position
                        end
                    end

                    if Character and (Character - p10.position).Magnitude < 10 and default3.Client:Get("ConsumeTreeOrb"):CallServer({
                        treeOrbSecret = TreeOrbSecret
                    }) then
                        v14:DoCleaning()
                        p8:collectEffect(clone)
                    end
                end
            end))
            RuntimeLib.Promise.delay(EldertreeBalance.TREE_ORB_LIFETIME_SEC):andThen(function() -- line: 148
                -- upvalues: clone (copy), v14 (copy)
                clone:Destroy()
                v14:DoCleaning()
            end)

            return
        end

        default.Warn("Timed out waiting for " .. v12:GetFullName() .. "." .. v10)

        return nil
    end):andThen(function(p11) -- line: 153
        -- upvalues: p9 (copy)
        p9:GiveTask(p11)
    end)
    p9:GiveTask(WatchCollectionTag("treeOrb", function(p12) -- line: 156
        -- upvalues: p8 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), TweenService (copy), ClientSyncEvents (copy), BedwarsKitSkin (copy), GameSound (copy), t1 (copy)
        local v16 = Maid.new()

        RuntimeLib.Promise.defer(function() -- line: 158
            -- upvalues: p12 (copy), v16 (copy), p8 (copy), TweenService (copy), ClientSyncEvents (copy)
            local CFrameValue = Instance.new("CFrameValue")

            CFrameValue.Value = p12:GetPivot()
            CFrameValue.Changed:Connect(function(p13) -- line: 161
                -- upvalues: p12 (copy)
                if p12.PrimaryPart then
                    p12:PivotTo(p13)
                end
            end)

            local v17, v18

            v16:GiveTask(ClientSyncEvents.ElderTreeCollect:connect(function(p14) -- line: 168
                -- upvalues: v17 (ref), v18 (ref), p12 (copy), p8 (copy)
                if p14.orb ~= p12 then
                    return
                end

                p8.orbSet[p12] = nil

                local v19 = v17

                if v19 ~= nil then
                    v19:Cancel()
                end

                if v19 ~= nil then
                    v19:Destroy()
                end

                local v20 = v18

                if v20 ~= nil then
                    v20:Cancel()
                end

                if v20 ~= nil then
                    v20:Destroy()
                end
            end))

            while p12.PrimaryPart and p8.orbSet[p12] ~= nil and p8.orbSet[p12] ~= nil do
                v17 = TweenService:Create(CFrameValue, TweenInfo.new(2), {
                    Value = CFrameValue.Value + Vector3.new(0, 2, 0)
                })
                v17:Play()
                v17.Completed:Wait()

                if p8.orbSet[p12] == nil then
                    break
                end

                v18 = TweenService:Create(CFrameValue, TweenInfo.new(2), {
                    Value = CFrameValue.Value + Vector3.new(0, -2, 0)
                })
                v18:Play()
                v18.Completed:Wait()
            end
        end)

        local TREE_ORB_AMBIENT = GameSound.TREE_ORB_AMBIENT
        local Character = Players.LocalPlayer.Character
        local v23, v24

        if Character then
            local v25 = KnitClient.Controllers.KitController:getKitSkin(Character)

            if v25 == BedwarsKitSkin.BIGMAN_CHRISTMAS then
                TREE_ORB_AMBIENT = GameSound.CHRISTMAS_MUSIC
                v24 = 0.4
            elseif v25 == BedwarsKitSkin.BIGMAN_REEF then
                TREE_ORB_AMBIENT = GameSound.ELDERREEF_AMBIENT
                v24 = 0.4
            elseif table.find(t1, v25) ~= nil then
                TREE_ORB_AMBIENT = GameSound.LUCKY_BOX_SHIMMER
                v23 = 0.5
                v24 = 0.6
            else
                v24 = 0.4
            end
        else
            v24 = 0.4
        end

        if TREE_ORB_AMBIENT ~= "" then
            local v26 = AudioManager:playAudio(TREE_ORB_AMBIENT, {
                rollOffMaxDistance = 25,
                looped = true,
                position = p12:GetPivot().Position,
                volumeMultiplier = v24,
                playbackSpeedMultiplier = v23,
                category = AudioCategory.AMBIENCE
            })

            v16:GiveTask(function() -- line: 260
                -- upvalues: v26 (copy)
                if v26 ~= nil then
                    v26:Stop()
                end

                if v26 ~= nil then
                    v26:Destroy()
                end
            end)
        end

        v16:GiveTask(p12.AncestryChanged:Connect(function(_, p16) -- line: 271
            -- upvalues: v16 (copy)
            if p16 == nil then
                v16:DoCleaning()
            end
        end))
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 278
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 280
end

function self.onAbilityUsed(_, _, _) -- line: 282
end

function self.createTreeOrbInteraction(_) -- line: 284
    -- upvalues: DeviceUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), default3 (copy), GameSound (copy)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Consume",
        interactionObjectText = "Tree Orb",
        interactionTag = "treeOrb",
        holdDuration = 0.3,
        removePromptOnInteract = true,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(p25, p26, _) -- onInteracted | line: 294
            -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), default3 (copy), GameSound (copy)
            if p25 ~= Players.LocalPlayer then
                return nil
            end

            GameAnimationUtil:playAnimation(p25, AnimationType.PUNCH)
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)

            local CROP_HARVEST = GameSound.CROP_HARVEST
            local Character = p25.Character

            if Character then
                local v27 = KnitClient.Controllers.KitController:getKitSkin(Character)

                if v27 == BedwarsKitSkin.BIGMAN_CHRISTMAS then
                    local t7 = {
                        GameSound.CHRISTMAS_ELDERTREE_PICKUP,
                        GameSound.CHRISTMAS_ELDERTREE_PICKUP_2,
                        GameSound.CHRISTMAS_ELDERTREE_PICKUP_3,
                        GameSound.CHRISTMAS_ELDERTREE_PICKUP_4,
                        GameSound.CHRISTMAS_ELDERTREE_PICKUP_5
                    }

                    CROP_HARVEST = RandomUtil.randomArraySelectN(t7, 1)[1]
                elseif v27 == BedwarsKitSkin.BIGMAN_WITHERED then
                    CROP_HARVEST = GameSound.WITHERED_ELDERTREE_PICKUP
                elseif v27 == BedwarsKitSkin.BIGMAN_REEF then
                    CROP_HARVEST = GameSound.ELDERREEF_PICKUP
                elseif v27 == BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD then
                    CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_GOLD_PICKUP
                elseif v27 == BedwarsKitSkin.BIGMAN_VICTORIOUS_PLATINUM then
                    CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_PLATINUM_PICKUP
                elseif v27 == BedwarsKitSkin.BIGMAN_VICTORIOUS_DIAMOND then
                    CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_DIAMOND_PICKUP
                elseif v27 == BedwarsKitSkin.BIGMAN_VICTORIOUS_EMERALD then
                    CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_EMERALD_PICKUP
                elseif v27 == BedwarsKitSkin.BIGMAN_VICTORIOUS_NIGHTMARE then
                    CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_NIGHTMARE_PICKUP
                end
            end

            AudioManager:playAudio(CROP_HARVEST)

            local TreeOrbSecret = p26:GetAttribute("TreeOrbSecret")

            if default3.Client:Get("ConsumeTreeOrb"):CallServer({
                treeOrbSecret = TreeOrbSecret
            }) then
                p26:Destroy()
            end
        end
    })
end

function self.collectEffect(_, p29) -- line: 335
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), Players (copy), default2 (copy), ClientSyncEvents (copy), BedwarsKitSkin (copy), GameSound (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    ClientSyncEvents.ElderTreeCollect:fire(p29)

    local Character2 = Players.LocalPlayer.Character
    local CROP_HARVEST = GameSound.CROP_HARVEST

    if Character2 then
        local v28 = KnitClient.Controllers.KitController:getKitSkin(Character2)

        if v28 == BedwarsKitSkin.BIGMAN_CHRISTMAS then
            local t8 = {
                GameSound.CHRISTMAS_ELDERTREE_PICKUP,
                GameSound.CHRISTMAS_ELDERTREE_PICKUP_2,
                GameSound.CHRISTMAS_ELDERTREE_PICKUP_3,
                GameSound.CHRISTMAS_ELDERTREE_PICKUP_4,
                GameSound.CHRISTMAS_ELDERTREE_PICKUP_5
            }

            CROP_HARVEST = RandomUtil.randomArraySelectN(t8, 1)[1]
        elseif v28 == BedwarsKitSkin.BIGMAN_WITHERED then
            CROP_HARVEST = GameSound.WITHERED_ELDERTREE_PICKUP
        elseif v28 == BedwarsKitSkin.BIGMAN_REEF then
            CROP_HARVEST = GameSound.ELDERREEF_PICKUP
        elseif v28 == BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD then
            CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_GOLD_PICKUP
        elseif v28 == BedwarsKitSkin.BIGMAN_VICTORIOUS_PLATINUM then
            CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_PLATINUM_PICKUP
        elseif v28 == BedwarsKitSkin.BIGMAN_VICTORIOUS_DIAMOND then
            CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_DIAMOND_PICKUP
        elseif v28 == BedwarsKitSkin.BIGMAN_VICTORIOUS_EMERALD then
            CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_EMERALD_PICKUP
        elseif v28 == BedwarsKitSkin.BIGMAN_VICTORIOUS_NIGHTMARE then
            CROP_HARVEST = GameSound.ELDERTREE_VICTORIOUS_NIGHTMARE_PICKUP
        end
    end

    AudioManager:playAudio(CROP_HARVEST)
    default2(0.25, InQuad, function(p30) -- line: 372
        -- upvalues: p29 (copy)
        p29:PivotTo(p30)
    end, p29.PrimaryPart.CFrame, CFrame.new(Character)):Play()
    task.delay(0.25, function() -- line: 375
        -- upvalues: p29 (copy)
        p29:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
