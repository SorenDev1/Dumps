-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, CollectionTagAdded, DeviceUtil = out.AudioCategory, out.AnimationUtil, out.CollectionTagAdded, out.DeviceUtil
local ExpireList, AudioManager, WatchCharacterAnimation, WatchCollectionTag = out.ExpireList, out.AudioManager, out.WatchCharacterAnimation, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContentProvider, HttpService, Players = services.CollectionService, services.ContentProvider, services.HttpService, services.Players
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-meta")
local ArmorEnchantMeta, EnchantMeta, ToolEnchantMeta = v1.ArmorEnchantMeta, v1.EnchantMeta, v1.ToolEnchantMeta
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local TeamUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-util").TeamUpgradeUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EnchantPopUp = RuntimeLib.import(script, script.Parent, "ui", "enchant-pop-up", "enchant-pop-up").EnchantPopUp
local EnchantTableUIUtil = RuntimeLib.import(script, script.Parent, "ui", "enchant-table-ui-util").EnchantTableUIUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 54
        return "EnchantTableController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 60
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 64
    -- upvalues: ExpireList (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EnchantTableController"
    p1.upgradeCooldowns = ExpireList.new(2)
    p1.learnedEnchants = {}
    p1.preloaded = false
end

function self.KnitStart(p2) -- line: 71
    -- upvalues: Flamework (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), CollectionTagAdded (copy), DeviceUtil (copy), AudioManager (copy), WatchCharacterAnimation (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), make (copy), src2 (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), AnimationType (copy), GameAnimationUtil (copy), ArmorEnchantMeta (copy), EnchantMeta (copy), ToolEnchantMeta (copy), EnchantBalance (copy), EntityUtil (copy), TeamUpgradeUtil (copy), InventoryUtil (copy), ItemType (copy), default2 (copy), GameSound (copy), Theme (copy), EffectUtil (copy), WeldUtil (copy), EnchantPopUp (copy), EnchantTableUIUtil (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("broken-enchant-table", function(p3) -- line: 73
        -- upvalues: Flamework (copy), DeviceUtil (copy), Maid (copy), make (copy), Players (copy), ClientSyncEvents (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), TeamUpgradeUtil (copy), InventoryUtil (copy), ItemType (copy), default2 (copy), Theme (copy)
        local v4 = make("ProximityPrompt", {
            ObjectText = "Repair Enchant Table",
            RequiresLineOfSight = false,
            MaxActivationDistance = 6,
            HoldDuration = 3.68,
            Parent = p3,
            ActionText = tostring(TeamUpgradeUtil.ENCHANT_TABLE_COST) .. " Diamonds",
            KeyboardKeyCode = Theme.promptKeyboardKey,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        v4.PromptButtonHoldBegan:Connect(function(p4) -- line: 84
            -- upvalues: p3 (copy), v4 (copy), Flamework (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), TeamUpgradeUtil (copy), InventoryUtil (copy), ItemType (copy)
            if ClientSyncEvents.StartEnchantRepair:fire(p3):isCancelled() then
                v4:InputHoldEnd()
            else
                local Team = p3:GetAttribute("Team")
                local myTeam = ClientStore:getState().Game.myTeam

                if myTeam ~= nil then
                    myTeam = myTeam.id
                end

                if Team == myTeam then
                    if InventoryUtil.hasEnough(p4, ItemType.DIAMOND, TeamUpgradeUtil.ENCHANT_TABLE_COST) then
                        local v5 = Maid.new()
                        local v6 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.REPAIR_ENCHANT_TABLE)

                        v5:GiveTask(function() -- line: 111
                            -- upvalues: v6 (copy)
                            if v6 ~= nil then
                                v6:Stop()
                            end

                            if v6 ~= nil then
                                v6:Destroy()
                            end
                        end)
                        v4.PromptButtonHoldEnded:Connect(function() -- line: 121
                            -- upvalues: v5 (copy)
                            v5:DoCleaning()
                        end)

                        return
                    end

                    v4:InputHoldEnd()
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = "You need " .. tostring(TeamUpgradeUtil.ENCHANT_TABLE_COST) .. " diamonds to repair the Enchant Table."
                    })
                else
                    v4:InputHoldEnd()
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = "You can only repair your team's Enchant Table."
                    })
                end
            end

            return nil
        end)
        v4.Triggered:Connect(function(_) -- line: 125
            -- upvalues: p3 (copy), default2 (copy)
            default2.Client:Get("RepairEnchantTable"):CallServer(p3)
        end)
    end)
    WatchCollectionTag("enchant-table", function(p6) -- line: 129
        -- upvalues: p2 (copy), Flamework (copy), default (copy), AnimationUtil (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), AnimationType (copy), GameAnimationUtil (copy), EnchantBalance (copy), ItemType (copy), EffectUtil (copy)
        local v8 = p6.Name == ItemType.ENCHANT_TABLE_GLITCHED

        p2:preloadAssets()
        task.spawn(function() -- line: 132
            -- upvalues: p6 (copy), default (copy), EffectUtil (copy)
            local SpawnEffect = p6:FindFirstChild("SpawnEffect")

            if SpawnEffect then
                for _, v9 in { "Main", "Outline", "Outline1", "Specs" } do
                    if not SpawnEffect:WaitForChild(v9, if v9 == "Main" then 5 else 3) then
                        default.Warn("EnchantTableController: \"" .. v9 .. "\" did not appear under " .. SpawnEffect:GetFullName())

                        return nil
                    end
                end

                EffectUtil:playEffects(p6.SpawnEffect:GetChildren(), nil)
            end
        end)

        local v10 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Open",
            ObjectText = "Enchant Table",
            RequiresLineOfSight = false,
            MaxActivationDistance = 6,
            Parent = p6,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        if not EnchantBalance.USE_ENCHANT_TABLE_ANY_TEAM then
            local v11 = ClientStore:getState().Game.myTeam ~= nil

            if v11 then
                local myTeam = ClientStore:getState().Game.myTeam

                if myTeam ~= nil then
                    myTeam = myTeam.id
                end

                v11 = myTeam ~= p6:GetAttribute("Team")
            end

            if v11 then
                v10.Enabled = false
            end

            ClientStore.changed:connect(function(p7, p8) -- line: 164
                -- upvalues: p6 (copy), v10 (copy)
                if p7 == p8 or not p7.Game.myTeam then
                    return nil
                end

                local myTeam = p7.Game.myTeam

                if myTeam ~= nil then
                    myTeam = myTeam.id
                end

                if myTeam == p6:GetAttribute("Team") then
                    v10.Enabled = true
                else
                    v10.Enabled = false
                end
            end)
        end

        v10.Triggered:Connect(function(p9) -- line: 182
            -- upvalues: p6 (copy), Flamework (copy), Players (copy), BedwarsAppIds (copy)
            if p9 ~= Players.LocalPlayer then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.ENCHANT_TABLE, {
                EnchantTableType = p6.Name
            })
        end)
        task.spawn(function() -- line: 191
            -- upvalues: p6 (copy), v8 (copy), default (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
            local v12 = p6:WaitForChild("Rig", 5)

            if not v12 then
                default.Warn("EnchantTableController: \"Rig\" did not appear under " .. p6:GetFullName())

                return nil
            end

            local v13 = v12:WaitForChild("AnimationController", 5)

            if not v13 then
                default.Warn("EnchantTableController: \"AnimationController\" did not appear under " .. v12:GetFullName())

                return nil
            end

            local v14 = v13:WaitForChild("Animator", 5)

            if v14 then
                if v8 then
                    AnimationUtil:playAnimation(v14, GameAnimationUtil:getAssetId(AnimationType.ENCHANT_TABLE_GLITCHED_IDLE), {
                        looped = true
                    })
                else
                    AnimationUtil:playAnimation(v14, GameAnimationUtil:getAssetId(AnimationType.ENCHANT_TABLE_LOOP), {
                        looped = true
                    })
                end

                return
            end

            default.Warn("EnchantTableController: \"Animator\" did not appear under " .. v13:GetFullName())

            return nil
        end)
    end)
    WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.REPAIR_ENCHANT_TABLE) }, function(p10, p11) -- line: 219
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
        local Character = p10.Character

        if not Character or p2.upgradeCooldowns:has(p10.UserId) and p10.UserId ~= Players.LocalPlayer.UserId then
            return nil
        end

        p2.upgradeCooldowns:add(p10.UserId)

        local v15 = EntityUtil:getEntity(p10)
        local PrimaryPart = Character.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return nil
        end

        local v16 = p2:getClosestBrokenEnchantTable(PrimaryPart)

        if not v16 then
            return nil
        end

        local v17 = Maid.new()

        if v15 ~= nil then
            v15 = v15:getItemInHandClient()
        end

        if v15 then
            for _, descendant in v15:GetDescendants() do
                if descendant:IsA("BasePart") then
                    local Transparency = descendant.Transparency

                    descendant.Transparency = 1
                    v17:GiveTask(function() -- line: 252
                        -- upvalues: descendant (copy), Transparency (copy)
                        descendant.Transparency = Transparency
                    end)
                end
            end
        end

        local v18 = Character == Players.LocalPlayer.Character
        local clone = ReplicatedStorage.Assets.Effects.RepairEnchantTableHammer:Clone()

        clone.Parent = Character
        WeldUtil:weldCharacterAccessories(Character)

        local t7 = {
            GameSound.ENCHANT_TABLE_REPAIR_HAMMER_1,
            GameSound.ENCHANT_TABLE_REPAIR_HAMMER_2,
            GameSound.ENCHANT_TABLE_REPAIR_HAMMER_3,
            GameSound.ENCHANT_TABLE_REPAIR_HAMMER_4
        }
        local HammerEffect = v16:FindFirstChild("HammerEffect")

        if not (if HammerEffect == nil then HammerEffect else HammerEffect:IsA("Attachment")) then
            HammerEffect = nil
        end

        local connection

        connection = p11:GetMarkerReachedSignal("hammer_1"):Connect(function() -- line: 279
            -- upvalues: Character (copy), t7 (copy), HammerEffect (ref), connection (ref), v18 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy)
            local v19 = HammerEffect

            if HammerEffect ~= nil then
                v19 = HammerEffect.Parent
            end

            if v19 then
                EffectUtil:playEffects(HammerEffect:GetChildren(), nil)
            end

            local v20 = t7[1]
            local PrimaryPart

            if not v18 then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            end

            local t8 = {
                position = PrimaryPart
            }

            t8.category = AudioCategory.EFFECTS
            AudioManager:playAudio(v20, t8)
            connection:Disconnect()
        end)

        local connection2

        connection2 = p11:GetMarkerReachedSignal("hammer_2"):Connect(function() -- line: 301
            -- upvalues: Character (copy), t7 (copy), HammerEffect (ref), connection2 (ref), v18 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy)
            local v21 = HammerEffect

            if HammerEffect ~= nil then
                v21 = HammerEffect.Parent
            end

            if v21 then
                EffectUtil:playEffects(HammerEffect:GetChildren(), nil)
            end

            local v22 = t7[2]
            local PrimaryPart

            if not v18 then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            end

            local t9 = {
                position = PrimaryPart
            }

            t9.category = AudioCategory.EFFECTS
            AudioManager:playAudio(v22, t9)
            connection2:Disconnect()
        end)

        local connection3

        connection3 = p11:GetMarkerReachedSignal("hammer_3"):Connect(function() -- line: 323
            -- upvalues: Character (copy), t7 (copy), HammerEffect (ref), connection3 (ref), v18 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy)
            local v23 = HammerEffect

            if HammerEffect ~= nil then
                v23 = HammerEffect.Parent
            end

            if v23 then
                EffectUtil:playEffects(HammerEffect:GetChildren(), nil)
            end

            local v24 = t7[3]
            local PrimaryPart

            if not v18 then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            end

            local t10 = {
                position = PrimaryPart
            }

            t10.category = AudioCategory.EFFECTS
            AudioManager:playAudio(v24, t10)
            connection3:Disconnect()
        end)

        local connection4

        connection4 = p11:GetMarkerReachedSignal("hammer_4"):Connect(function() -- line: 345
            -- upvalues: Character (copy), t7 (copy), HammerEffect (ref), connection4 (ref), v18 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy)
            local v25 = HammerEffect

            if HammerEffect ~= nil then
                v25 = HammerEffect.Parent
            end

            if v25 then
                EffectUtil:playEffects(HammerEffect:GetChildren(), nil)
            end

            local v26 = t7[4]
            local PrimaryPart

            if not v18 then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            end

            local t11 = {
                position = PrimaryPart
            }

            t11.category = AudioCategory.EFFECTS
            AudioManager:playAudio(v26, t11)
            connection4:Disconnect()
        end)
        p11.Stopped:Connect(function() -- line: 366
            -- upvalues: v17 (copy), clone (copy)
            clone:Destroy()
            v17:DoCleaning()
        end)
        p11.Destroying:Connect(function() -- line: 370
            -- upvalues: v17 (copy), clone (copy)
            clone:Destroy()
            v17:DoCleaning()
        end)
    end)
    default2.Client:OnEvent("EnchantTableResearch", function(p12) -- line: 376
        -- upvalues: p2 (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), src2 (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EnchantMeta (copy), ItemType (copy), GameSound (copy), EffectUtil (copy), EnchantPopUp (copy), EnchantTableUIUtil (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p12.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local v27 = KnitClient.Controllers.TeamController:getPlayerTeam(PlayerFromCharacter)
        local v28 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v28 and v27 == v28 then
            p2.learnedEnchants[p12.enchant] = true
        end

        local PrimaryPart = p12.entityInstance.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if p12.enchantTable then
            PrimaryPart = p12.enchantTable.Position
        end

        if p12.orbOriginPosition then
            PrimaryPart = p12.orbOriginPosition
        end

        if not PrimaryPart then
            return nil
        end

        local t12 = {
            implosion = GameSound.ENCHANT_TABLE_RESEARCH_IMPLODE,
            research = GameSound.ENCHANT_TABLE_RESEARCH_CONSUME
        }
        local enchantTable = p12.enchantTable

        if enchantTable ~= nil then
            enchantTable = enchantTable.Name
        end

        local v29 = enchantTable == ItemType.ENCHANT_TABLE_GLITCHED

        if v29 and p12.enchantTable then
            t12.implosion = GameSound.GLITCH_ETABLE_IMPLOSION
            t12.research = GameSound.GLITCH_ETABLE_ORB_CONSUME
            task.spawn(function() -- line: 416
                -- upvalues: p12 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
                local enchantTable = p12.enchantTable

                if enchantTable ~= nil then
                    enchantTable = enchantTable:FindFirstChild("Rig")

                    if enchantTable ~= nil then
                        enchantTable = enchantTable:WaitForChild("AnimationController", 5)

                        if enchantTable ~= nil then
                            enchantTable = enchantTable:WaitForChild("Animator", 5)
                        end
                    end
                end

                if not enchantTable then
                    return nil
                end

                AnimationUtil:playAnimation(enchantTable, GameAnimationUtil:getAssetId(AnimationType.ENCHANT_TABLE_GLITCHED_ACTION), {
                    looped = false
                })
            end)
        end

        AudioManager:playAudio(t12.implosion, {
            rollOffMaxDistance = 120,
            position = PrimaryPart,
            category = AudioCategory.EFFECTS
        })

        if p12.enchantTable then
            EffectUtil:playEffects(p12.enchantTable.Implosion:GetChildren(), nil)
        end

        local EnchantResearchOrb = ReplicatedStorage.Assets.Effects.EnchantResearchOrb

        if v29 then
            EnchantResearchOrb = ReplicatedStorage.Assets.Effects.EnchantResearchOrbGlitched
        end

        local clone = EnchantResearchOrb:Clone()

        clone.Parent = Workspace

        if p12.enchantTable then
            clone:PivotTo(CFrame.new(p12.enchantTable.OrbAttachment.WorldPosition))
        else
            clone:PivotTo(CFrame.new(PrimaryPart))
        end

        local v30 = Maid.new()

        v30:GiveTask(function() -- line: 456
            -- upvalues: clone (copy)
            clone:Destroy()
        end)

        local n1 = 0
        local UpperTorso = p12.entityInstance:FindFirstChild("UpperTorso")

        if UpperTorso == nil then
            return nil
        end

        local v33 = Vector3.new(math.random(-2, 2), math.random(3, 4), math.random(-2, 2))
        local v34 = HttpService:GenerateGUID(false)

        RunService:BindToRenderStep(v34, Enum.RenderPriority.Last.Value, function(p13) -- line: 470
            -- upvalues: clone (copy), n1 (ref), UpperTorso (copy), v33 (copy)
            if UpperTorso.Parent == nil or clone.PrimaryPart == nil then
                return nil
            end

            n1 += p13

            local v36 = math.clamp(n1 / 1.2, 0, 1)
            local v37 = clone.PrimaryPart.Position:Lerp(UpperTorso.Position, (math.sqrt(v36)))
            local v39 = math.sin(v36 * 3.141592653589793)
            local v40 = v37 + v33 * Vector3.new(v39, v39, v39)
            local v41 = CFrame.Angles(6.283185307179586 * (n1 % 2), 6.283185307179586 * (n1 % 3), 6.283185307179586 * (n1 % 1.5))

            clone:PivotTo(CFrame.new(v40) * v41)
        end)
        v30:GiveTask(function() -- line: 491
            -- upvalues: v34 (copy), RunService (copy)
            RunService:UnbindFromRenderStep(v34)
        end)

        local v43 = p12.entityInstance == Players.LocalPlayer.Character

        task.delay(1.2, function() -- line: 495
            -- upvalues: p12 (copy), t12 (copy), v30 (copy), v43 (copy), AudioCategory (copy), AudioManager (copy)
            v30:DoCleaning()

            if p12.entityInstance.PrimaryPart then
                AudioManager:playAudio(t12.research, {
                    position = if v43 then nil else p12.entityInstance.PrimaryPart.Position,
                    category = AudioCategory.EFFECTS
                })
            end
        end)

        if p12.entityInstance == Players.LocalPlayer.Character then
            task.delay(1.2, function() -- line: 505
                -- upvalues: p12 (copy), p2 (copy), default (copy), src2 (copy), Players (copy), EnchantMeta (copy), EnchantPopUp (copy), EnchantTableUIUtil (copy)
                if p2.enchantPopupTree then
                    src2.unmount(p2.enchantPopupTree)
                end

                local v44 = EnchantMeta[p12.enchant]
                local v45 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

                if not v45 then
                    default.Warn("EnchantTableController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

                    return nil
                end

                local t14 = {
                    EnchantName = v44.name,
                    EnchantImage = v44.image
                }
                local enchantTable = p12.enchantTable

                t14.EnchantTableType = if enchantTable ~= nil then enchantTable.Name else enchantTable

                local enchantTable2 = p12.enchantTable

                if enchantTable2 ~= nil then
                    enchantTable2 = enchantTable2.Name
                end

                t14.ThemeColor = EnchantTableUIUtil.getThemeColor(enchantTable2)
                p2.enchantPopupTree = src2.mount(src2.createElement(EnchantPopUp, t14), v45)
            end)
        end
    end)
    default2.Client:OnEvent("ArmorEnchantResearch", function(p14) -- line: 540
        -- upvalues: p2 (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Maid (copy), src2 (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ArmorEnchantMeta (copy), ItemType (copy), GameSound (copy), EffectUtil (copy), EnchantPopUp (copy), EnchantTableUIUtil (copy)
        if not Players:GetPlayerFromCharacter(p14.entityInstance) then
            return nil
        end

        local PrimaryPart = p14.entityInstance.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if p14.enchantTable then
            PrimaryPart = p14.enchantTable.Position
        end

        if p14.orbOriginPosition then
            PrimaryPart = p14.orbOriginPosition
        end

        if not PrimaryPart then
            return nil
        end

        local t15 = {
            implosion = GameSound.ENCHANT_TABLE_RESEARCH_IMPLODE,
            research = GameSound.ENCHANT_TABLE_RESEARCH_CONSUME
        }
        local enchantTable = p14.enchantTable

        if enchantTable ~= nil then
            enchantTable = enchantTable.Name
        end

        local v46 = enchantTable == ItemType.ENCHANT_TABLE_GLITCHED

        if v46 and p14.enchantTable then
            t15.implosion = GameSound.GLITCH_ETABLE_IMPLOSION
            t15.research = GameSound.GLITCH_ETABLE_ORB_CONSUME
            task.spawn(function() -- line: 572
                -- upvalues: p14 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
                local enchantTable = p14.enchantTable

                if enchantTable ~= nil then
                    enchantTable = enchantTable:FindFirstChild("Rig")

                    if enchantTable ~= nil then
                        enchantTable = enchantTable:WaitForChild("AnimationController", 5)

                        if enchantTable ~= nil then
                            enchantTable = enchantTable:WaitForChild("Animator", 5)
                        end
                    end
                end

                if not enchantTable then
                    return nil
                end

                AnimationUtil:playAnimation(enchantTable, GameAnimationUtil:getAssetId(AnimationType.ENCHANT_TABLE_GLITCHED_ACTION), {
                    looped = false
                })
            end)
        end

        AudioManager:playAudio(t15.implosion, {
            rollOffMaxDistance = 120,
            position = PrimaryPart,
            category = AudioCategory.EFFECTS
        })

        if p14.enchantTable then
            EffectUtil:playEffects(p14.enchantTable.Implosion:GetChildren(), nil)
        end

        local ArmorEnchantResearchOrb = ReplicatedStorage.Assets.Effects.ArmorEnchantResearchOrb

        if v46 then
            ArmorEnchantResearchOrb = ReplicatedStorage.Assets.Effects.EnchantResearchOrbGlitched
        end

        local clone = ArmorEnchantResearchOrb:Clone()

        clone.Parent = Workspace

        if p14.enchantTable then
            clone:PivotTo(CFrame.new(p14.enchantTable.OrbAttachment.WorldPosition))
        else
            clone:PivotTo(CFrame.new(PrimaryPart))
        end

        local v47 = Maid.new()

        v47:GiveTask(function() -- line: 612
            -- upvalues: clone (copy)
            clone:Destroy()
        end)

        local n2 = 0
        local UpperTorso = p14.entityInstance:FindFirstChild("UpperTorso")

        if UpperTorso == nil then
            return nil
        end

        local v50 = Vector3.new(math.random(-2, 2), math.random(3, 4), math.random(-2, 2))
        local v51 = HttpService:GenerateGUID(false)

        RunService:BindToRenderStep(v51, Enum.RenderPriority.Last.Value, function(p15) -- line: 626
            -- upvalues: clone (copy), n2 (ref), UpperTorso (copy), v50 (copy)
            if UpperTorso.Parent == nil or clone.PrimaryPart == nil then
                return nil
            end

            n2 += p15

            local v53 = math.clamp(n2 / 1.2, 0, 1)
            local v54 = clone.PrimaryPart.Position:Lerp(UpperTorso.Position, (math.sqrt(v53)))
            local v56 = math.sin(v53 * 3.141592653589793)
            local v57 = v54 + v50 * Vector3.new(v56, v56, v56)
            local v58 = CFrame.Angles(6.283185307179586 * (n2 % 2), 6.283185307179586 * (n2 % 3), 6.283185307179586 * (n2 % 1.5))

            clone:PivotTo(CFrame.new(v57) * v58)
        end)
        v47:GiveTask(function() -- line: 647
            -- upvalues: v51 (copy), RunService (copy)
            RunService:UnbindFromRenderStep(v51)
        end)

        local v60 = p14.entityInstance == Players.LocalPlayer.Character

        task.delay(1.2, function() -- line: 651
            -- upvalues: p14 (copy), t15 (copy), v47 (copy), v60 (copy), AudioCategory (copy), AudioManager (copy)
            v47:DoCleaning()

            if p14.entityInstance.PrimaryPart then
                AudioManager:playAudio(t15.research, {
                    position = if v60 then nil else p14.entityInstance.PrimaryPart.Position,
                    category = AudioCategory.EFFECTS
                })
            end
        end)

        if p14.entityInstance == Players.LocalPlayer.Character then
            task.delay(1.2, function() -- line: 661
                -- upvalues: p14 (copy), p2 (copy), default (copy), src2 (copy), Players (copy), ArmorEnchantMeta (copy), EnchantPopUp (copy), EnchantTableUIUtil (copy)
                if p2.enchantPopupTree then
                    src2.unmount(p2.enchantPopupTree)
                end

                local v61 = ArmorEnchantMeta[p14.enchant]
                local v62 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

                if not v62 then
                    default.Warn("EnchantTableController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

                    return nil
                end

                local t17 = {
                    EnchantName = v61.name,
                    EnchantImage = v61.image
                }
                local enchantTable = p14.enchantTable

                t17.EnchantTableType = if enchantTable ~= nil then enchantTable.Name else enchantTable

                local enchantTable2 = p14.enchantTable

                if enchantTable2 ~= nil then
                    enchantTable2 = enchantTable2.Name
                end

                t17.ThemeColor = EnchantTableUIUtil.getThemeColor(enchantTable2)
                p2.enchantPopupTree = src2.mount(src2.createElement(EnchantPopUp, t17), v62)
            end)
        end
    end)
    default2.Client:OnEvent("ToolEnchantResearch", function(p16) -- line: 696
        -- upvalues: p2 (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Maid (copy), src2 (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ToolEnchantMeta (copy), ItemType (copy), GameSound (copy), EffectUtil (copy), EnchantPopUp (copy), EnchantTableUIUtil (copy)
        if not Players:GetPlayerFromCharacter(p16.entityInstance) then
            return nil
        end

        local PrimaryPart = p16.entityInstance.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if p16.enchantTable then
            PrimaryPart = p16.enchantTable.Position
        end

        if p16.orbOriginPosition then
            PrimaryPart = p16.orbOriginPosition
        end

        if not PrimaryPart then
            return nil
        end

        local t18 = {
            implosion = GameSound.ENCHANT_TABLE_RESEARCH_IMPLODE,
            research = GameSound.ENCHANT_TABLE_RESEARCH_CONSUME
        }
        local enchantTable = p16.enchantTable

        if enchantTable ~= nil then
            enchantTable = enchantTable.Name
        end

        local v63 = enchantTable == ItemType.ENCHANT_TABLE_GLITCHED

        if v63 and p16.enchantTable then
            t18.implosion = GameSound.GLITCH_ETABLE_IMPLOSION
            t18.research = GameSound.GLITCH_ETABLE_ORB_CONSUME
            task.spawn(function() -- line: 728
                -- upvalues: p16 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
                local enchantTable = p16.enchantTable

                if enchantTable ~= nil then
                    enchantTable = enchantTable:FindFirstChild("Rig")

                    if enchantTable ~= nil then
                        enchantTable = enchantTable:WaitForChild("AnimationController", 5)

                        if enchantTable ~= nil then
                            enchantTable = enchantTable:WaitForChild("Animator", 5)
                        end
                    end
                end

                if not enchantTable then
                    return nil
                end

                AnimationUtil:playAnimation(enchantTable, GameAnimationUtil:getAssetId(AnimationType.ENCHANT_TABLE_GLITCHED_ACTION), {
                    looped = false
                })
            end)
        end

        AudioManager:playAudio(t18.implosion, {
            rollOffMaxDistance = 120,
            position = PrimaryPart,
            category = AudioCategory.EFFECTS
        })

        if p16.enchantTable then
            EffectUtil:playEffects(p16.enchantTable.Implosion:GetChildren(), nil)
        end

        local ArmorEnchantResearchOrb = ReplicatedStorage.Assets.Effects.ArmorEnchantResearchOrb

        if v63 then
            ArmorEnchantResearchOrb = ReplicatedStorage.Assets.Effects.EnchantResearchOrbGlitched
        end

        local clone = ArmorEnchantResearchOrb:Clone()

        clone.Parent = Workspace

        if p16.enchantTable then
            clone:PivotTo(CFrame.new(p16.enchantTable.OrbAttachment.WorldPosition))
        else
            clone:PivotTo(CFrame.new(PrimaryPart))
        end

        local v64 = Maid.new()

        v64:GiveTask(function() -- line: 768
            -- upvalues: clone (copy)
            clone:Destroy()
        end)

        local n3 = 0
        local UpperTorso = p16.entityInstance:FindFirstChild("UpperTorso")

        if UpperTorso == nil then
            return nil
        end

        local v67 = Vector3.new(math.random(-2, 2), math.random(3, 4), math.random(-2, 2))
        local v68 = HttpService:GenerateGUID(false)

        RunService:BindToRenderStep(v68, Enum.RenderPriority.Last.Value, function(p17) -- line: 782
            -- upvalues: clone (copy), n3 (ref), UpperTorso (copy), v67 (copy)
            if UpperTorso.Parent == nil or clone.PrimaryPart == nil then
                return nil
            end

            n3 += p17

            local v70 = math.clamp(n3 / 1.2, 0, 1)
            local v71 = clone.PrimaryPart.Position:Lerp(UpperTorso.Position, (math.sqrt(v70)))
            local v73 = math.sin(v70 * 3.141592653589793)
            local v74 = v71 + v67 * Vector3.new(v73, v73, v73)
            local v75 = CFrame.Angles(6.283185307179586 * (n3 % 2), 6.283185307179586 * (n3 % 3), 6.283185307179586 * (n3 % 1.5))

            clone:PivotTo(CFrame.new(v74) * v75)
        end)
        v64:GiveTask(function() -- line: 803
            -- upvalues: v68 (copy), RunService (copy)
            RunService:UnbindFromRenderStep(v68)
        end)

        local v77 = p16.entityInstance == Players.LocalPlayer.Character

        task.delay(1.2, function() -- line: 807
            -- upvalues: p16 (copy), t18 (copy), v64 (copy), v77 (copy), AudioCategory (copy), AudioManager (copy)
            v64:DoCleaning()

            if p16.entityInstance.PrimaryPart then
                AudioManager:playAudio(t18.research, {
                    position = if v77 then nil else p16.entityInstance.PrimaryPart.Position,
                    category = AudioCategory.EFFECTS
                })
            end
        end)

        if p16.entityInstance == Players.LocalPlayer.Character then
            task.delay(1.2, function() -- line: 817
                -- upvalues: p16 (copy), p2 (copy), default (copy), src2 (copy), Players (copy), ToolEnchantMeta (copy), EnchantPopUp (copy), EnchantTableUIUtil (copy)
                if p2.enchantPopupTree then
                    src2.unmount(p2.enchantPopupTree)
                end

                local v78 = ToolEnchantMeta[p16.enchant]
                local v79 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

                if not v79 then
                    default.Warn("EnchantTableController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

                    return nil
                end

                local t20 = {
                    EnchantName = v78.name,
                    EnchantImage = v78.image
                }
                local enchantTable = p16.enchantTable

                t20.EnchantTableType = if enchantTable ~= nil then enchantTable.Name else enchantTable

                local enchantTable2 = p16.enchantTable

                if enchantTable2 ~= nil then
                    enchantTable2 = enchantTable2.Name
                end

                t20.ThemeColor = EnchantTableUIUtil.getThemeColor(enchantTable2)
                p2.enchantPopupTree = src2.mount(src2.createElement(EnchantPopUp, t20), v79)
            end)
        end
    end)
end

function self.preloadAssets(p18) -- line: 852
    -- upvalues: make (copy), ContentProvider (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p18.preloaded then
        return nil
    end

    p18.preloaded = true
    task.spawn(function() -- line: 857
        -- upvalues: make (copy), ContentProvider (copy), AnimationType (copy), GameAnimationUtil (copy)
        ContentProvider:PreloadAsync({
            make("Animation", {
                AnimationId = GameAnimationUtil:getAssetId(AnimationType.REPAIR_ENCHANT_TABLE)
            })
        })
    end)
end

function self.getClosestBrokenEnchantTable(_, p20) -- line: 863
    -- upvalues: CollectionService (copy)
    local Tagged = CollectionService:GetTagged("broken-enchant-table")

    local function v80(p21, p22) -- line: 865
        -- upvalues: p20 (copy)
        return (p21.Position - p20).Magnitude < (p22.Position - p20).Magnitude
    end

    table.sort(Tagged, v80)

    local function v81(_) -- line: 874
        return true
    end

    local v82

    for v83, v84 in Tagged do
        local _ = v83 - 1

        v82 = v84
        break
    end

    return v82
end

function self.getClosestEnchantTable(_, p25) -- line: 889
    -- upvalues: CollectionService (copy)
    local Tagged = CollectionService:GetTagged("enchant-table")

    local function v85(p26, p27) -- line: 891
        -- upvalues: p25 (copy)
        return (p26.Position - p25).Magnitude < (p27.Position - p25).Magnitude
    end

    table.sort(Tagged, v85)

    local function v86(_) -- line: 900
        return true
    end

    local v87

    for v88, v89 in Tagged do
        local _ = v88 - 1

        v87 = v89
        break
    end

    return v87
end

function self.researchEnchant(p29) -- line: 915
    -- upvalues: Flamework (copy), Players (copy), BedwarsAppIds (copy), default2 (copy)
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

    local v90 = p29:getClosestEnchantTable(Character)

    if not v90 then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.ENCHANT_TABLE)
    default2.Client:Get("ResearchEnchant"):CallServer({
        enchantTable = v90
    })
end

function self.researchArmorEnchant(p30) -- line: 937
    -- upvalues: Flamework (copy), Players (copy), BedwarsAppIds (copy), default2 (copy)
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

    local v91 = p30:getClosestEnchantTable(Character)

    if not v91 then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.ENCHANT_TABLE)
    default2.Client:Get("ResearchArmorEnchant"):CallServer({
        enchantTable = v91
    })
end

function self.researchToolEnchant(p31) -- line: 959
    -- upvalues: Flamework (copy), Players (copy), BedwarsAppIds (copy), default2 (copy)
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

    local v92 = p31:getClosestEnchantTable(Character)

    if not v92 then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.ENCHANT_TABLE)
    default2.Client:Get("ResearchToolEnchant"):CallServer({
        enchantTable = v92
    })
end

function self.unmountEnchantPopup(p32) -- line: 981
    -- upvalues: src2 (copy)
    if p32.enchantPopupTree then
        src2.unmount(p32.enchantPopupTree)
        p32.enchantPopupTree = nil
    end
end

KnitClient.CreateController(self.new())

return nil
