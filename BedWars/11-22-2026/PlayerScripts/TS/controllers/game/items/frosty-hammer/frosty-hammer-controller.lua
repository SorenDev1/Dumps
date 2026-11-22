-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local FrostyHammerUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "frosty-hammer", "frosty-hammer-upgrades").FrostyHammerUpgrade
local FrostyHammerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "frosty-hammer", "frosty-hammer-util").FrostyHammerUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "FrostyHammerController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "FrostyHammerController"
    p1.maid = Maid.new()
    p1.abilityMaid = Maid.new()
    p1.isPreloaded = false
end

function self.isRelevantItem(_, p3) -- line: 52
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.FROSTY_HAMMER
end

function self.onEnable(p4, _, _) -- line: 55
    -- upvalues: Flamework (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), FrostyHammerUpgrade (copy), FrostyHammerUtil (copy), images (copy)
    p4:setupYield(function() -- line: 56
        -- upvalues: p4 (copy), Flamework (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), images (copy)
        local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.FROST_HAMMER_MENU, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = images.kits.adetunde.adetunde_hammer_render
            }
        }):expect()
        local v4 = ClientSyncEvents.AbilityUsed:connect(function(p7) -- line: 63
            -- upvalues: p4 (copy), Players (copy), AbilityId (copy)
            if p7.userCharacter ~= Players.LocalPlayer.Character or p7.ability ~= AbilityId.FROST_HAMMER_MENU then
                return nil
            end

            p4:openUpgradeMenu()
        end)

        return function() -- line: 72
            -- upvalues: v3 (copy), v4 (copy)
            v3.Destroy()
            v4:Destroy()
        end
    end)

    local v5 = FrostyHammerUtil.getUpgradesFromHammer(Players.LocalPlayer)
    local v6 = v5[FrostyHammerUpgrade.STRENGTH]

    if v6 == nil then
        v6 = 0
    end

    local v7 = v5[FrostyHammerUpgrade.SHIELD]

    if v7 == nil then
        v7 = 0
    end

    if v7 >= 3 then
        p4:mountShieldAbility()
    end

    if v6 >= 3 then
        p4:mountSlamAbility()
    end
end

function self.onDisable(p8) -- line: 101
    p8:unmountAbility()
    p8.maid:DoCleaning()
end

function self.KnitStart(p9) -- line: 105
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), HandKnitController (copy), FrostyHammerUpgrade (copy), FrostyHammerUtil (copy), InventoryUtil (copy), ItemType (copy), default (copy), GameSound (copy)
    HandKnitController.KnitStart(p9)
    default.Client:Get("FrostyHammerUpgrade"):Connect(function(p10) -- line: 107
        -- upvalues: p9 (copy), Players (copy), FrostyHammerUpgrade (copy), FrostyHammerUtil (copy), InventoryUtil (copy), ItemType (copy)
        p9:upgradeEffect(p10.player)

        if p10.player ~= Players.LocalPlayer then
            return
        end

        local v8 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if v8 ~= nil then
            v8 = v8.itemType
        end

        if v8 ~= ItemType.FROSTY_HAMMER then
            return nil
        end

        local v9 = FrostyHammerUtil.getUpgradesFromHammer(p10.player)
        local v10 = v9[FrostyHammerUpgrade.STRENGTH]

        if v10 == nil then
            v10 = 0
        end

        local v11 = v9[FrostyHammerUpgrade.SHIELD]

        if v11 == nil then
            v11 = 0
        end

        p9:unmountAbility()

        if v11 >= 3 then
            p9:mountShieldAbility()
        end

        if v10 >= 3 then
            p9:mountSlamAbility()
        end
    end)
    default.Client:Get("CollectCrystalIce"):Connect(function(p11, p12) -- line: 142
        -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ItemType (copy), GameSound (copy)
        local Character = p11.Character

        RandomUtil.fromList({
            GameSound.ICICLE_BREAK_1,
            GameSound.ICICLE_BREAK_2
        })

        local v12 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p11)

        if v12 ~= nil then
            v12 = v12.adetunde

            if v12 ~= nil then
                v12 = v12.shieldSound
            end
        end

        if v12 == nil then
            v12 = GameSound.FROST_SHIELD_SUMMON
        end

        AudioManager:playAudio(v12, {
            rollOffMaxDistance = 220,
            position = p12,
            category = AudioCategory.EFFECTS
        })
        KnitClient.Controllers.ReceiveItemEffectController:playEffectForItems({
            {
                amount = 1,
                itemType = ItemType.FROST_CRYSTAL
            }
        }, p12, function() -- line: 165
            -- upvalues: p11 (copy), Character (copy)
            local Character2 = p11.Character

            if Character2 ~= Character then
                return nil
            end

            if Character2 ~= nil then
                Character2 = Character2.PrimaryPart

                if Character2 ~= nil then
                    Character2 = Character2.CFrame
                end
            end

            return Character2
        end, p11 == Players.LocalPlayer and "PlayLocally" or "PlayGlobally")
    end)
end

function self.openUpgradeMenu(_) -- line: 181
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.FROSTY_HAMMER_UPGRADES, {})
end

function self.mountShieldAbility(p14) -- line: 184
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local v13 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.FROST_SHIELD, AbilityMeta[AbilityId.FROST_SHIELD].triggerConfig):expect()

    p14.abilityMaid:GiveTask(function() -- line: 186
        -- upvalues: v13 (copy)
        v13.Destroy()
    end)
end

function self.mountSlamAbility(p15) -- line: 190
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local v14 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.FROST_HAMMER_SLAM, AbilityMeta[AbilityId.FROST_HAMMER_SLAM].triggerConfig):expect()

    p15.abilityMaid:GiveTask(function() -- line: 192
        -- upvalues: v14 (copy)
        v14.Destroy()
    end)
end

function self.unmountAbility(p16) -- line: 196
    p16.abilityMaid:DoCleaning()
end

function self.upgradeEffect(_, p18) -- line: 199
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
    local v15 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p18)

    if v15 ~= nil then
        v15 = v15.adetunde
    end

    if v15 ~= nil then
        v15 = v15.frostHammerUpgradeModel

        if v15 ~= nil then
            v15 = v15:Clone()
        end
    end

    if v15 == nil then
        v15 = ReplicatedStorage.Assets.Effects.FrostHammerUpgrade:Clone()
    end

    local Character = p18.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame()
    end

    if Character ~= nil then
        Character = Character + Character.LookVector.Unit * 3 - Vector3.new(0, 2, 0)
    end

    if not Character then
        return nil
    end

    v15:PivotTo(Character)
    v15.Parent = Workspace

    local v16 = p18 == Players.LocalPlayer
    local v17 = EntityUtil:getEntity(p18)

    if v17 ~= nil then
        v17 = v17:getHandItemInstanceFromCharacter()

        if v17 ~= nil then
            v17 = v17:FindFirstChild("Handle")
        end
    end

    if v17 then
        v17.Transparency = 1

        local Ice = v17:FindFirstChild("Ice")
        local Neon = v17:FindFirstChild("Neon")

        if Ice then
            Ice.Transparency = 1
        end

        if Neon then
            Neon.Transparency = 1
        end

        v17.Transparency = 1

        if Ice then
            local Children = Ice:GetChildren()

            local function v18(p19) -- line: 260
                if p19:IsA("Decal") then
                    p19.Transparency = 1
                end
            end

            for v19, v20 in Children do
                local _ = v19 - 1

                if v20:IsA("Decal") then
                    v20.Transparency = 1
                end
            end
        end
    end

    local clone = ReplicatedStorage.Assets.Effects.RepairEnchantTableHammer:Clone()

    clone.Parent = p18.Character
    WeldUtil:weldCharacterAccessories(p18.Character)

    local v21 = GameAnimationUtil:playAnimation(p18, AnimationType.FROSTY_HAMMER_UPGRADE)
    local HammerEffect = v15:FindFirstChild("Root"):FindFirstChild("HammerEffect")
    local v22

    if v21 ~= nil then
        local hammer_1 = v21:GetMarkerReachedSignal("hammer_1")
        local Character2 = Character

        v22 = hammer_1:Connect(function() -- line: 280
            -- upvalues: HammerEffect (copy), v22 (ref), Character2 (copy), v16 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy), EffectUtil (copy)
            if HammerEffect then
                EffectUtil:playEffects(HammerEffect:GetChildren(), nil)
            end

            local ENCHANT_TABLE_REPAIR_HAMMER_1 = GameSound.ENCHANT_TABLE_REPAIR_HAMMER_1
            local v23

            if not v16 then
                v23 = Character2

                if Character2 ~= nil then
                    v23 = Character2.Position
                end
            end

            local t4 = {
                position = v23
            }

            t4.category = AudioCategory.EFFECTS
            AudioManager:playAudio(ENCHANT_TABLE_REPAIR_HAMMER_1, t4)

            local v24 = v22

            if v24 ~= nil then
                v24:Disconnect()
            end
        end)
    else
        v22 = v21
    end

    local v25

    if v21 ~= nil then
        local hammer_2 = v21:GetMarkerReachedSignal("hammer_2")
        local Character2 = Character

        v25 = hammer_2:Connect(function() -- line: 311
            -- upvalues: HammerEffect (copy), v25 (ref), Character2 (copy), v16 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy), EffectUtil (copy)
            if HammerEffect then
                EffectUtil:playEffects(HammerEffect:GetChildren(), nil)
            end

            local ENCHANT_TABLE_REPAIR_HAMMER_2 = GameSound.ENCHANT_TABLE_REPAIR_HAMMER_2
            local v26

            if not v16 then
                v26 = Character2

                if Character2 ~= nil then
                    v26 = Character2.Position
                end
            end

            local t5 = {
                position = v26
            }

            t5.category = AudioCategory.EFFECTS
            AudioManager:playAudio(ENCHANT_TABLE_REPAIR_HAMMER_2, t5)

            local v27 = v25

            if v27 ~= nil then
                v27:Disconnect()
            end
        end)
    else
        v25 = v21
    end

    task.delay(2, function() -- line: 340
        -- upvalues: v15 (ref), v17 (ref), clone (copy), v21 (copy)
        if v21 ~= nil then
            v21:Stop()
        end

        if v21 ~= nil then
            v21:Destroy()
        end

        v15:Destroy()
        clone:Destroy()

        if not v17 then
            return
        end

        local Ice = v17:FindFirstChild("Ice")
        local Neon = v17:FindFirstChild("Neon")

        if Ice then
            Ice.Transparency = 0
        end

        if Neon then
            Neon.Transparency = 0
        end

        if v17 then
            v17.Transparency = 0
        end

        if not Ice then
            return
        end

        local Children = Ice:GetChildren()

        local function v28(p20) -- line: 365
            if p20:IsA("Decal") then
                p20.Transparency = 0
            end
        end

        for v29, v30 in Children do
            local _ = v29 - 1

            if v30:IsA("Decal") then
                v30.Transparency = 0
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
