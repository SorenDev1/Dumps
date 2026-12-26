-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ConstantManager, GameQueryUtil, AudioManager = out.ColorUtil, out.ConstantManager, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InOutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutQuad
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local LuckyBlockSmelterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block-smelter", "lucky-block-smelter-util").LuckyBlockSmelterUtil
local LuckyBlockRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "lucky-block-drop-enums").LuckyBlockRarity
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

ConstantManager.registerConstants(script, {
    P1XRange = NumberRange.new(-30, 30),
    P1YRange = NumberRange.new(0, 15),
    P1ZRange = NumberRange.new(-15, 15)
})

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "SmelterController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: KnitController (copy), LuckyBlockRarity (copy)
    KnitController.constructor(p1)
    p1.Name = "SmelterController"
    p1.random = Random.new()
    p1.particleMap = {}
    p1.neonPartMap = {}
    p1.localSmelterChestFolder = nil
    p1.currentRarity = LuckyBlockRarity.COMMON
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: Flamework (copy), default (copy), Players (copy), KnitController (copy), BedwarsAppIds (copy), CollectionTagAdded (copy), InventoryEntity (copy), LuckyBlockSmelterUtil (copy), LuckyBlockRarity (copy), default3 (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("smelter-block", function(p3) -- line: 58
        -- upvalues: p2 (copy), default (copy), Players (copy), InventoryEntity (copy), LuckyBlockSmelterUtil (copy), LuckyBlockRarity (copy)
        local v3 = p3:WaitForChild("Smelter", 3)
        local v4 = if v3 == nil then v3 else v3:WaitForChild("FireAttachment", 3)

        if v3 ~= nil then
            v3 = v3:WaitForChild("SpiralAttachment", 3)
        end

        if not v4 or not v3 then
            default.Warn("[SmelterController] Particle attachments were not available for " .. p3.Name .. ".")

            return nil
        end

        local Children = v4:GetChildren()

        local function v5(p4) -- line: 75
            return p4:IsA("ParticleEmitter")
        end

        local t4 = {}
        local n1 = 0

        for v6, v7 in Children do
            local _ = v6 - 1

            if v7:IsA("ParticleEmitter") == true then
                n1 += 1
                t4[n1] = v7
            end
        end

        local Children2 = v3:GetChildren()

        local function v8(p5) -- line: 90
            return p5:IsA("ParticleEmitter")
        end

        local t5 = {}
        local n2 = 0

        for v9, v10 in Children2 do
            local _ = v9 - 1

            if v10:IsA("ParticleEmitter") == true then
                n2 += 1
                t5[n2] = v10
            end
        end

        local Team = p3:GetAttribute("Team")

        p2.neonPartMap[Team] = p3.Neon

        local particleMap = p2.particleMap
        local t6 = {}
        local v11 = #t6
        local v12 = #t4

        table.move(t4, 1, v12, v11 + 1, t6)

        local v13 = v11 + v12

        table.move(t5, 1, #t5, v13 + 1, t6)
        particleMap[Team] = t6
        p2:recolorSmelterRarityEffects(p2.currentRarity)

        if p2.localSmelterChestFolder ~= nil then
            return
        end

        local v14 = InventoryEntity:waitForLocalPrivateInventory()

        if not v14 then
            default.Warn("[SmelterController] Private inventory was not available after 10 seconds.")

            return nil
        end

        local v15 = v14:FindFirstChild(Players.LocalPlayer.Name .. "_smelter")

        if v15 then
            p2.localSmelterChestFolder = v15
            v15:GetAttributeChangedSignal("SmeltPoints"):Connect(function() -- line: 126
                -- upvalues: p2 (copy), LuckyBlockSmelterUtil (copy), LuckyBlockRarity (copy)
                local localSmelterChestFolder = p2.localSmelterChestFolder

                if localSmelterChestFolder ~= nil then
                    localSmelterChestFolder = localSmelterChestFolder:GetAttribute("SmeltPoints")
                end

                if localSmelterChestFolder == nil then
                    return nil
                end

                local v16 = LuckyBlockSmelterUtil.getGuaranteedLowestRarityFromSmeltPoints(localSmelterChestFolder)

                if v16 == nil then
                    p2.currentRarity = LuckyBlockRarity.COMMON
                    p2:recolorSmelterRarityEffects(LuckyBlockRarity.COMMON)

                    return nil
                end

                if v16 == p2.currentRarity then
                    return nil
                end

                p2.currentRarity = v16
                p2:recolorSmelterRarityEffects(v16)
            end)
        end
    end)
    default3.Client:OnEvent("ChestContentsSmelted", function(p6) -- line: 151
        -- upvalues: p2 (copy), Flamework (copy), Players (copy), BedwarsAppIds (copy), LuckyBlockRarity (copy)
        if p6.player == Players.LocalPlayer then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CHEST_INVENTORY)
        end

        local Character = p6.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.CFrame.Position
            end
        end

        if not Character then
            return nil
        end

        local v17 = p2:getNearestSmelter(Character)

        if v17 ~= nil then
            v17 = v17.CFrame
        end

        if not v17 then
            return nil
        end

        local v18 = v17.Position + Vector3.new(0, -0.5, 0)

        p2:playSounds(p6.guaranteedLowestRarity, p6.receivedItemRarity, v18)

        local v19 = CFrame.new(v18)

        p2:playEffects(p6.guaranteedLowestRarity, p6.receivedItemRarity, v19)
        p2:playGiveItemEffect(p6.itemSmelted, v19.Position, p6.player)
        p2.currentRarity = LuckyBlockRarity.COMMON
        p2:recolorSmelterRarityEffects(LuckyBlockRarity.COMMON)
    end)
end

function self.recolorSmelterRarityEffects(p7, p8) -- line: 185
    -- upvalues: ColorUtil (copy), LuckyBlockSmelterUtil (copy)
    local v20 = LuckyBlockSmelterUtil.RarityEffectColors[p8]

    if v20 then
        local particleMap = p7.particleMap

        local function v21(p9, _) -- line: 191
            -- upvalues: v20 (copy), ColorUtil (copy)
            for v22, v23 in p9 do
                local _ = v22 - 1

                if v23.Name == "TopFire" then
                    v23.Color = ColorSequence.new(ColorUtil.darken(v20, 0.4))
                else
                    v23.Color = ColorSequence.new(v20)
                end
            end
        end

        for v24, v25 in particleMap do
            v21(v25, v24, particleMap)
        end
    end

    local v26 = LuckyBlockSmelterUtil.NeonEffectColors[p8]

    if v26 then
        for _, v27 in p7.neonPartMap do
            v27.Color = v26
        end
    end
end

function self.playSounds(_, p12, p13, p14) -- line: 221
    -- upvalues: AudioManager (copy), LuckyBlockRarity (copy), GameSound (copy)
    local SMELTER_SMELTING_TIER_1, v28 = GameSound.SMELTER_SMELTING_TIER_1, GameSound.SMELTER_ITEM_REVEAL_TIER_1

    if p12 == LuckyBlockRarity.COMMON then
        SMELTER_SMELTING_TIER_1 = GameSound.SMELTER_SMELTING_TIER_1
    elseif p12 == LuckyBlockRarity.UNCOMMON then
        SMELTER_SMELTING_TIER_1 = GameSound.SMELTER_SMELTING_TIER_2
    elseif p12 == LuckyBlockRarity.RARE then
        SMELTER_SMELTING_TIER_1 = GameSound.SMELTER_SMELTING_TIER_3
    elseif p12 == LuckyBlockRarity.EPIC then
        SMELTER_SMELTING_TIER_1 = GameSound.SMELTER_SMELTING_TIER_4
    elseif p12 == LuckyBlockRarity.LEGENDARY then
        SMELTER_SMELTING_TIER_1 = GameSound.SMELTER_SMELTING_TIER_5
    end

    if p13 == LuckyBlockRarity.COMMON then
        v28 = GameSound.SMELTER_ITEM_REVEAL_TIER_1
    elseif p13 == LuckyBlockRarity.UNCOMMON then
        v28 = GameSound.SMELTER_ITEM_REVEAL_TIER_2
    elseif p13 == LuckyBlockRarity.RARE then
        v28 = GameSound.SMELTER_ITEM_REVEAL_TIER_3
    elseif p13 == LuckyBlockRarity.EPIC then
        v28 = GameSound.SMELTER_ITEM_REVEAL_TIER_4
    elseif p13 == LuckyBlockRarity.LEGENDARY then
        v28 = GameSound.SMELTER_ITEM_REVEAL_TIER_5
    end

    AudioManager:playAudio(SMELTER_SMELTING_TIER_1, {
        position = p14
    })
    task.delay(0.5, function() -- line: 271
        -- upvalues: p14 (copy), v28 (ref), AudioManager (copy)
        AudioManager:playAudio(v28, {
            position = p14
        })
    end)
end

function self.playEffects(_, _, p17, p18) -- line: 277
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), LuckyBlockRarity (copy)
    local clone = ReplicatedStorage.Assets.Effects.SmelterEffect:Clone()

    clone.Parent = Workspace
    clone.CFrame = p18

    local Specs = clone.ParticleTop.Specs

    clone.ParticleTop.EnergyImplosion:Emit(10)

    local SpecExplosion1, SpecExplosion2, OutlineExplosion, Stars = clone.ParticleTop.SpecExplosion1, clone.ParticleTop.SpecExplosion2, clone.ParticleTop.OutlineExplosion, clone.ParticleTop.Stars
    local TwinkleStars, Sparks = clone.ParticleTop.TwinkleStars, clone.ParticleTop.Sparks
    local n3 = 2
    local n4 = 4
    local n5 = 8
    local n6 = 20
    local v30 = ColorSequence.new(Color3.new(1, 1, 1))

    if p17 == LuckyBlockRarity.COMMON then
        v30 = ColorSequence.new(Color3.new(1, 1, 1))
        n3 = 2
        n4 = 4
        n5 = 8
        n6 = 20
    elseif p17 == LuckyBlockRarity.UNCOMMON then
        v30 = ColorSequence.new(Color3.new(0.25, 0.94, 0.22))
        n3 = 3
        n4 = 6
        n5 = 10
        n6 = 30
    elseif p17 == LuckyBlockRarity.RARE then
        v30 = ColorSequence.new(Color3.new(0.13, 0.61, 0.87))
        n3 = 4
        n4 = 8
        n5 = 15
        n6 = 40
    elseif p17 == LuckyBlockRarity.EPIC then
        v30 = ColorSequence.new(Color3.new(0.87, 0.24, 0.85))
        n3 = 7
        n4 = 15
        n5 = 20
        n6 = 70
    elseif p17 == LuckyBlockRarity.LEGENDARY then
        v30 = ColorSequence.new(Color3.new(0.85, 0.7, 0.09))
        n3 = 9
        n4 = 25
        n5 = 30
        n6 = 90
    end

    task.delay(0.5, function() -- line: 340
        -- upvalues: v30 (ref), Specs (copy), SpecExplosion1 (copy), SpecExplosion2 (copy), OutlineExplosion (copy), Stars (copy), TwinkleStars (copy), Sparks (copy), n3 (ref), n4 (ref), n5 (ref), n6 (ref)
        OutlineExplosion.Color = v30
        TwinkleStars.Color = v30
        Sparks.Color = v30
        Specs.Enabled = false

        local v31 = n6

        SpecExplosion1:Emit(v31)
        SpecExplosion2:Emit(v31)
        OutlineExplosion:Emit(1)
        TwinkleStars:Emit(n5)
        Sparks:Emit(n4)
        Stars:Emit(n3)
    end)
    task.delay(1.5, function() -- line: 352
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.getNearestSmelter(_, p20) -- line: 356
    -- upvalues: CollectionService (copy)
    local n7 = 1e999
    local v35

    for _, v36 in CollectionService:GetTagged("smelter-block") do
        local Magnitude = (v36.Position - p20).Magnitude

        if Magnitude < n7 then
            n7 = Magnitude
            v35 = v36
        end
    end

    return v35
end

function self.playGiveItemEffect(_, p22, p23, p24) -- line: 370
    -- upvalues: default (copy), GameQueryUtil (copy), InOutQuad (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), ItemUtil (copy)
    local Character = p24.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame.Position + Vector3.new(0, 6, 0)
        end
    end

    local v37 = if Character then CFrame.new(Character) else nil

    if v37 then
        local v38 = ReplicatedStorage:WaitForChild("Items", 10)

        if v38 ~= nil then
            v38 = v38:WaitForChild(p22, 3)
        end

        if v38 then
            local clone = ItemUtil.cloneItemIntoModel(v38):Clone()
            local Descendants = clone:GetDescendants()

            local function v39(p25) -- line: 400
                -- upvalues: GameQueryUtil (copy)
                return GameQueryUtil:setQueryIgnored(p25, true)
            end

            for v40, v41 in Descendants do
                local _ = v40 - 1

                GameQueryUtil:setQueryIgnored(v41, true)
            end

            clone.Parent = Workspace

            local AssemblyMass = clone.PrimaryPart.AssemblyMass

            make("BodyForce", {
                Name = "AntiGravity",
                Force = Vector3.new(0, Workspace.Gravity * AssemblyMass, 0),
                Parent = clone.PrimaryPart
            })
            default2(1, InOutQuad, function(p26) -- line: 413
                -- upvalues: p23 (copy), p24 (copy), v37 (copy), clone (copy)
                local Character = p24.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = Character.CFrame.Position + Vector3.new(0, 6, 0)
                    end
                end

                local v43 = if Character then CFrame.new(Character) else nil

                if v43 ~= nil then
                    v43 = v43.Position
                end

                if not v43 then
                    return nil
                end

                local v44 = p23:Lerp(v37.Position, p26):Lerp(v37.Position:Lerp(v43, p26), p26)

                clone:PivotTo(CFrame.new(v44) * CFrame.Angles(0, 6.283185307179586 * p26, 0))
            end, 0, 1):Wait()

            local Character = p24.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.CFrame
                end
            end

            task.delay(1.1, function() -- line: 441
                -- upvalues: p24 (copy), clone (copy), Character (ref), InOutQuad (copy), default2 (copy)
                local PrimaryPart = clone.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                if not (Character and PrimaryPart) then
                    return nil
                end

                default2(0.3, InOutQuad, function(p27) -- line: 450
                    -- upvalues: PrimaryPart (ref), p24 (copy), clone (copy), Character (ref)
                    local Character2 = p24.Character

                    if Character2 ~= nil then
                        Character2 = Character2.PrimaryPart

                        if Character2 ~= nil then
                            Character2 = Character2.CFrame
                        end
                    end

                    if Character2 ~= nil then
                        Character2 = Character2.Position
                    end

                    if not Character2 then
                        return nil
                    end

                    local v45 = PrimaryPart:Lerp(Character.Position, p27):Lerp(Character.Position:Lerp(Character2, p27), p27)

                    clone:PivotTo(CFrame.new(v45) * CFrame.Angles(0, 6.283185307179586 * p27, 0))
                end, 0, 1):Wait()
            end)
            task.delay(1.5, function() -- line: 468
                -- upvalues: clone (copy)
                clone:Destroy()
            end)

            return
        end

        default.Warn("[SmelterController] Item " .. p22 .. " was not available after waiting for it.")
    end

    return false
end

KnitClient.CreateController(self.new())

return nil
