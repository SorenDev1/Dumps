-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, AudioManager, WatchCharacter = out.AudioCategory, out.DeviceUtil, out.AudioManager, out.WatchCharacter
local WatchCollectionTag, WatchPlayerCharacter = out.WatchCollectionTag, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ManaAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").ManaAttr
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "mage", "mage-kit-util")
local MAGE_ELEMENT_CYCLE_INDEX, MageKitUtil, MAGE_SPELL_MANA_COST, MAGE_TOME_INTERACT_DISTANCE = v2.MAGE_ELEMENT_CYCLE_INDEX, v2.MageKitUtil, v2.MAGE_SPELL_MANA_COST, v2.MAGE_TOME_INTERACT_DISTANCE
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local MageManaBar = RuntimeLib.import(script, script.Parent, "ui", "mage-mana-bar").MageManaBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "MageController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: ReplicatedStorage (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.MAGE, {
        instances = { ReplicatedStorage.Assets.Effects.TomeGuidingBeam }
    })
    p1.Name = "MageController"
end

function self.onKitReplicationActivated(_, p3) -- line: 62
    -- upvalues: RuntimeLib (copy), WatchCharacter (copy), KnitClient (copy), SyncEventPriority (copy), Players (copy), ClientSyncEvents (copy), ManaAttr (copy), BalanceFile (copy), BedwarsKit (copy), MAGE_ELEMENT_CYCLE_INDEX (copy), MageKitUtil (copy), MAGE_SPELL_MANA_COST (copy), GetAttribute (copy)
    p3:GiveTask(WatchCharacter(function(p4, p5) -- line: 63
        -- upvalues: RuntimeLib (copy), KnitClient (copy), BalanceFile (copy), BedwarsKit (copy), MAGE_ELEMENT_CYCLE_INDEX (copy), MageKitUtil (copy)
        if KnitClient.Controllers.KitController:isUsingKit(p4, BedwarsKit.MAGE) then
            RuntimeLib.Promise.defer(function() -- line: 65
                -- upvalues: p4 (copy), p5 (copy), BalanceFile (copy), MAGE_ELEMENT_CYCLE_INDEX (copy), MageKitUtil (copy)
                local Attribute = p4:GetAttribute(MAGE_ELEMENT_CYCLE_INDEX)

                if Attribute == nil then
                    Attribute = 0
                end

                local v5 = BalanceFile.MAGE_ELEMENT_CYCLE[Attribute + 1]

                if not MageKitUtil.hasUnlockedMageElement(p4, v5) then
                    v5 = "BASE"
                end

                MageKitUtil.changeMageKitAppearance(p4, p5, v5)
            end)
        end
    end))
    p3:GiveTask(WatchCharacter(function(p6, p7) -- line: 77
        -- upvalues: KnitClient (copy), BalanceFile (copy), BedwarsKit (copy), MAGE_ELEMENT_CYCLE_INDEX (copy), MageKitUtil (copy)
        if KnitClient.Controllers.KitController:isUsingKit(p6, BedwarsKit.MAGE) then
            p6:GetAttributeChangedSignal(MAGE_ELEMENT_CYCLE_INDEX):Connect(function() -- line: 80
                -- upvalues: p6 (copy), p7 (copy), BalanceFile (copy), MAGE_ELEMENT_CYCLE_INDEX (copy), MageKitUtil (copy)
                local Attribute = p6:GetAttribute(MAGE_ELEMENT_CYCLE_INDEX)
                local v6 = BalanceFile.MAGE_ELEMENT_CYCLE[Attribute + 1]

                if not MageKitUtil.hasUnlockedMageElement(p6, v6) then
                    v6 = "BASE"
                end

                MageKitUtil.changeMageKitAppearance(p6, p7, v6)
            end)
        end
    end))
    p3:GiveTask(ClientSyncEvents.StartLaunchProjectile:setPriority(SyncEventPriority.HIGH):connect(function(p8) -- line: 88
        -- upvalues: Players (copy), ManaAttr (copy), MAGE_SPELL_MANA_COST (copy), GetAttribute (copy)
        local v7 = p8.projectileType == "mage_spell_base" or p8.projectileType == "mage_spell_nature" or p8.projectileType == "mage_spell_fire" or p8.projectileType == "mage_spell_ice"

        if v7 then
            local v8 = GetAttribute(Players.LocalPlayer, ManaAttr)

            if v8 == nil then
                v8 = 0
            end

            v7 = v8 < MAGE_SPELL_MANA_COST
        end

        if v7 then
            p8:setCancelled(true)
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 102
end

function self.onKitLocalActivated(p10, p11) -- line: 104
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), WatchPlayerCharacter (copy), Maid (copy), src (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), BalanceFile (copy), MAGE_ELEMENT_CYCLE_INDEX (copy), MageKitUtil (copy), default2 (copy), GameSound (copy), MageManaBar (copy)
    p10:registerTomeInteraction()
    p11:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function(p12) -- line: 106
        -- upvalues: Players (copy), BalanceFile (copy), MAGE_ELEMENT_CYCLE_INDEX (copy), MageKitUtil (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(MAGE_ELEMENT_CYCLE_INDEX)

        if Attribute == nil then
            Attribute = 0
        end

        local v9 = BalanceFile.MAGE_ELEMENT_CYCLE[Attribute + 1]

        if not MageKitUtil.hasUnlockedMageElement(Players.LocalPlayer, v9) then
            v9 = "BASE"
        end

        MageKitUtil.changeMageKitAppearance(Players.LocalPlayer, p12, v9)
    end))
    p11:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function(p13) -- line: 116
        -- upvalues: p10 (copy), CollectionService (copy)
        for _, v10 in CollectionService:GetTagged("ElementTome") do
            p10:enableTomeGuidingBeam(v10, p13)
        end
    end))
    default2.Client:OnEvent("SpawnElementTome", function(p14) -- line: 121
        -- upvalues: AudioCategory (copy), AudioManager (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Misc.ElementTome:Clone()

        clone.Parent = Workspace
        clone:SetAttribute("TomeSecret", p14.secret)
        clone:PivotTo(CFrame.new(p14.position))
        AudioManager:playAudio(GameSound.AERY_BUTTERFLY_SPAWN, {
            position = nil,
            category = AudioCategory.EFFECTS
        })
        CollectionService:AddTag(clone, "ElementTome")
    end)
    p11:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(MAGE_ELEMENT_CYCLE_INDEX):Connect(function() -- line: 133
        -- upvalues: Players (copy), BalanceFile (copy), MAGE_ELEMENT_CYCLE_INDEX (copy), MageKitUtil (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(MAGE_ELEMENT_CYCLE_INDEX)
        local v11 = BalanceFile.MAGE_ELEMENT_CYCLE[Attribute + 1]

        if not Players.LocalPlayer.Character then
            return nil
        end

        if not MageKitUtil.hasUnlockedMageElement(Players.LocalPlayer, v11) then
            v11 = "BASE"
        end

        MageKitUtil.changeMageKitAppearance(Players.LocalPlayer, Players.LocalPlayer.Character, v11)
    end))
    p11:GiveTask(WatchCollectionTag("ElementTome", function(p15) -- line: 142
        -- upvalues: p10 (copy), Maid (copy), Players (copy), RunService (copy)
        local v12 = Maid.new()
        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        p10:enableTomeGuidingBeam(p15, Character)

        local Position = p15:GetPivot().Position
        local n1 = 0

        v12:GiveTask(RunService.Heartbeat:Connect(function(p16) -- line: 152
            -- upvalues: p15 (copy), v12 (copy), Position (copy), n1 (ref)
            if p15.Parent == nil or p15.PrimaryPart == nil then
                v12:DoCleaning()

                return nil
            end

            n1 += p16

            local v15 = Vector3.new(0, math.sin(n1), 0)

            p15:PivotTo((CFrame.new(Position + v15)))
        end))
        v12:GiveTask(p15.AncestryChanged:Connect(function(_, p18) -- line: 169
            -- upvalues: v12 (copy)
            if p18 == nil then
                v12:DoCleaning()
            end
        end))
    end))
    p11:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        MageManaBar = src.createElement(MageManaBar)
    })))
end

function self.onKitLocalDeactivated(_) -- line: 179
end

function self.playLearnTomeEffect(_, p21, p22, p23) -- line: 181
    -- upvalues: default (copy), TweenService (copy), MageKitUtil (copy)
    task.spawn(function() -- line: 182
        -- upvalues: p21 (copy), p22 (copy), p23 (copy), default (copy), TweenService (copy), MageKitUtil (copy)
        if p21.Parent == nil then
            return
        end

        if not p21.Character then
            return nil
        end

        local v17 = TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)

        task.spawn(function() -- line: 188
            -- upvalues: v17 (copy), p22 (copy), p23 (copy), default (copy), TweenService (copy), MageKitUtil (copy)
            local v18 = p22:WaitForChild("Tome", 5)

            if not v18 then
                default.Warn("[MageController] Missing Tome child on " .. p22:GetFullName())

                return nil
            end

            local v19 = v18:WaitForChild("TomeText", 5)

            if not (if v19 == nil then v19 else v19:IsA("BasePart")) then
                default.Warn("[MageController] Missing TomeText BasePart on " .. p22:GetFullName())

                return nil
            end

            local Highlight = v19:FindFirstChild("Highlight")

            if if Highlight == nil then Highlight else Highlight:IsA("Highlight") then
                TweenService:Create(v19, v17, {
                    Color = MageKitUtil.MageElementMeta[p23].color
                }):Play()
                TweenService:Create(Highlight, v17, {
                    OutlineColor = MageKitUtil.MageElementMeta[p23].color
                }):Play()

                return
            end

            default.Warn("[MageController] Missing TomeText Highlight on " .. p22:GetFullName())

            return nil
        end)
    end)
end

function self.fadeOutTome(_, p25) -- line: 222
    -- upvalues: TweenService (copy)
    task.spawn(function() -- line: 223
        -- upvalues: p25 (copy), TweenService (copy)
        local v20 = TweenInfo.new(0.75, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)

        for _, descendant in p25:GetDescendants() do
            task.spawn(function() -- line: 226
                -- upvalues: v20 (copy), descendant (copy), TweenService (copy)
                if descendant:IsA("BasePart") then
                    TweenService:Create(descendant, v20, {
                        Transparency = 1
                    }):Play()
                end
            end)
        end

        task.wait(1)
        p25:Destroy()
    end)
end

function self.enableTomeGuidingBeam(_, p27, p28) -- line: 238
    -- upvalues: default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy)
    task.spawn(function() -- line: 239
        -- upvalues: p27 (copy), p28 (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy)
        local v21 = p28:WaitForChild("UpperTorso", 5)

        if v21 then
            local v22 = v21:WaitForChild("BodyFrontAttachment", 3)

            if if v22 == nil then v22 else v22:IsA("Attachment") then
                local v23 = p27:WaitForChild("Tome", 5)

                if v23 then
                    local v24 = v23:WaitForChild("CenterAttachment", 5)

                    if if v24 == nil then v24 else v24:IsA("Attachment") then
                        for _, child in ReplicatedStorage.Assets.Effects.TomeGuidingBeam:Clone():GetChildren() do
                            if child:IsA("Beam") then
                                child.Attachment0 = v22
                                child.Attachment1 = v24
                                child.Parent = v24
                                CollectionService:AddTag(child, "TomeGuidingBeam")
                            end
                        end

                        return
                    end

                    default.Warn("[MageController] Missing CenterAttachment on " .. p27:GetFullName())
                else
                    default.Warn("[MageController] Missing Tome child on " .. p27:GetFullName())
                end
            elseif Players.LocalPlayer.Character == p28 and p28:IsDescendantOf(Workspace) then
                default.Warn("[MageController] Missing BodyFrontAttachment on " .. p28:GetFullName())
            end
        elseif Players.LocalPlayer.Character == p28 and p28:IsDescendantOf(Workspace) then
            default.Warn("[MageController] Missing UpperTorso on " .. p28:GetFullName())
        end

        return nil
    end)
end

function self.destroyTomeGuidingBeam(_) -- line: 285
    -- upvalues: CollectionService (copy)
    local TomeGuidingBeam = CollectionService:GetTagged("TomeGuidingBeam")

    local function v25(p30) -- line: 287
        p30:Destroy()
    end

    for v26, v27 in TomeGuidingBeam do
        local _ = v26 - 1

        v27:Destroy()
    end
end

function self.registerTomeInteraction(p31) -- line: 294
    -- upvalues: AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), InteractionCategory (copy), InteractionPriority (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), MageKitUtil (copy), MAGE_TOME_INTERACT_DISTANCE (copy), default2 (copy)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Learn New Element",
        interactionObjectText = "Tome of the Elements",
        interactionTag = "ElementTome",
        holdDuration = 0.3,
        maxActivationDistance = MAGE_TOME_INTERACT_DISTANCE,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(p32, p33, p34) -- onInteracted | line: 304
            -- upvalues: p31 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), MageKitUtil (copy), default2 (copy)
            p31:destroyTomeGuidingBeam()
            GameAnimationUtil:playAnimation(p32, AnimationType.PUNCH)
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)

            local TomeSecret = p33:GetAttribute("TomeSecret")
            local v28 = default2.Client:Get("LearnElementTome"):CallServer({
                secret = TomeSecret
            })

            if not (if v28 == nil then v28 else v28.success) or not v28.element then
                return
            end

            p34:Destroy()
            p31:playLearnTomeEffect(p32, p33, v28.element)

            local learnSound = MageKitUtil.MageElementMeta[v28.element].learnSound

            if learnSound ~= "" and learnSound then
                AudioManager:playAudio(learnSound, {
                    category = AudioCategory.EFFECTS
                })
            end

            task.delay(BalanceFile.LEARN_TOME_DURATION, function() -- line: 332
                -- upvalues: p32 (copy), p33 (copy), v28 (copy), p31 (copy), MageKitUtil (copy)
                p31:fadeOutTome(p33)

                if p32.Parent and p32.Character and v28.element then
                    MageKitUtil.changeMageKitAppearance(p32, p32.Character, v28.element)
                end
            end)
        end
    })
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 344
end

function self.onAbilityUsed(_, _, _) -- line: 346
end

KnitClient.CreateController(self.new())

return nil
