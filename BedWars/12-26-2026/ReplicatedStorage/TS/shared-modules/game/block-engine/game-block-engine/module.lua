-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, BlockEngineServerSyncEvents, BreakBlockDamageType, PrefabBlockHandler = out.BlockEngine, out.BlockEngineServerSyncEvents, out.BreakBlockDamageType, out.PrefabBlockHandler
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService, Workspace = services.CollectionService, services.ReplicatedStorage, services.RunService, services.Workspace
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role")
local CustomMatchRole, CustomMatchRoleAttribute = v2.CustomMatchRole, v2.CustomMatchRoleAttribute
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta")
local getItemSkinMeta, getItemSkins = v3.getItemSkinMeta, v3.getItemSkins
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local isTrapperTrap = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-util").isTrapperTrap
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local getPlayerKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPlayerKitSkin
local BarrierBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "barrier-block-handler").BarrierBlockHandler
local BedBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "beds-block-handler").BedBlockHandler
local BeehiveBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "beehive-block-handler").BeehiveBlockHandler
local BedwarsGreedyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "bedwars-greedy-block-handler").BedwarsGreedyBlockHandler
local BlackMarketShopBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "black-market-shop-block-handler").BlackMarketShopBlockHandler
local CameraTurretBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "camera-turret-block-handler").CameraTurretBlockHandler
local CannonBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "cannon-block-handler").CannonBlockHandler
local CottonCandyMachineBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "cotton-candy-machine-block-handler").CottonCandyMachineBlockHandler
local CropBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "crop-block-handler").CropBlockHandler
local CursedCoffinHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "cursed-coffin-handler").CursedCoffinHandler
local DiamondCaptureBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "diamond-capture-block-handler").DiamondCaptureBlockHandler
local FireSheepStatueBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "fire-sheep-statue-block-handler").FireSheepStatueBlockHandler
local GargoyleStatueBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "gargoyle-statue-block-handler").GargoyleStatueBlockHandler
local GlassBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "glass-block-handler").GlassBlockHandler
local GraveTrapBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "grave-trap-block-handler").GraveTrapBlockHandler
local GumdropBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "gumdrop-block-handler").GumdropBlockHandler
local GrovePlantHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "grove-plant-handler").GrovePlantHandler
local HealingFountainBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "healing-fountain-block-handler").HealingFountainBlockHandler
local HugeLuckyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "huge-lucky-block-handler").HugeLuckyBlockHandler
local JumpPadBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "jump-pad-handler").JumpPadBlockHandler
local LightningCoilBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "lightning-coil-block-handler").LightningCoilBlockHandler
local MagicGlassHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "magic-glass-handler").MagicGlassHandler
local MerchantRegionBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "merchant-region-block-handler").MerchantRegionBlockHandler
local OgBedBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "ogbed-block-handler").OgBedBlockHandler
local PinataBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "pinata-block-handler").PinataBlockHandler
local RandomFoliageBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "random-foliage-block-handler").RandomFoliageBlockHandler
local RotatableGreedyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "rotatable-greedy-block-handler").RotatableGreedyBlockHandler
local SmokeBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "smoke-block-handler").SmokeBlockHandler
local SnowConeMachineBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "snow-cone-machine-block-handler").SnowConeMachineBlockHandler
local StonePlayerBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "stone-player-block-handler").StonePlayerBlockHandler
local TargetDummyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "target-dummy-block-handler").TargetDummyBlockHandler
local TeslaTrapBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "tesla-trap-block-handler").TeslaTrapBlockHandler
local TrapperBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "trapper-block-handler").TrapperBlockHandler
local ZiplineBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "zipline-block-handler").ZiplineBlockHandler
local ChimneyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "chimney-block-handler").ChimneyBlockHandler

for _, v4 in v1.values(ItemType) do
    local v5 = getItemMeta(v4)

    if v5.block then
        local t1 = {
            createPlaceAudioPlayers = function() -- createPlaceAudioPlayers | line: 79
                -- upvalues: AudioManager (copy), GameSound (copy)
                return { AudioManager:createAudioPlayer(GameSound.GENERIC_BLOCK_PLACE) }
            end,
            createHitAudioPlayers = function() -- createHitAudioPlayers | line: 82
                -- upvalues: AudioManager (copy), GameSound (copy)
                return { AudioManager:createAudioPlayer(GameSound.GENERIC_BLOCK_HIT) }
            end,
            breakType = BreakBlockDamageType.WOOD
        }

        v5.block = v1.assign(t1, v5.block)

        if v5.block.pointLight and v5.block.greedyMesh then
            v5.block.greedyMesh.material = Enum.Material.Neon
        end

        if v4 == ItemType.GLASS then
            BlockEngine:getHandlerRegistry():registerHandler(GlassBlockHandler.new(v4, 1, v5.block))
        else
            local v6 = v4 == ItemType.PUMPKIN

            if v6 or v4 == ItemType.MELON then
                v6 = true
            end

            if v6 or v4 == ItemType.CHICKEN_EGG_BLOCK or v6 or v4 == ItemType.CARROT then
                BlockEngine:getHandlerRegistry():registerHandler(CropBlockHandler.new(v4, 1, v5.block))
            elseif v4 == ItemType.SMOKE_BLOCK then
                BlockEngine:getHandlerRegistry():registerHandler(SmokeBlockHandler.new(v4, 1, v5.block))
            elseif v4 == ItemType.STONE_PLAYER_BLOCK then
                BlockEngine:getHandlerRegistry():registerHandler(StonePlayerBlockHandler.new(v4, 1, v5.block))
            elseif v4 == ItemType.BARRIER then
                BlockEngine:getHandlerRegistry():registerHandler(BarrierBlockHandler.new(v4, 1, v5.block))
            elseif v4 == ItemType.MAGIC_GLASS then
                BlockEngine:getHandlerRegistry():registerHandler(MagicGlassHandler.new(v4, 1, v5.block))
            elseif v5.block.greedyMesh then
                if v5.block.greedyMesh.rotation then
                    BlockEngine:getHandlerRegistry():registerHandler(RotatableGreedyBlockHandler.new(v4, 1, v5.block))
                else
                    BlockEngine:getHandlerRegistry():registerHandler(BedwarsGreedyBlockHandler.new(v4, 1, v5.block))
                end
            end
        end
    end
end

if RunService:IsClient() then
    make("BoolValue", {
        Name = "BlockHandlersReady",
        Value = true,
        Parent = Workspace
    })
end

BlockEngine:getBlockDamageHook():connect(function(p1) -- line: 145
    -- upvalues: BlockEngine (copy), Workspace (copy), BalanceFile (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy), getItemMeta (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    if p1.player.Character then
        if p1.player.Character:GetAttribute("AxolotlBreakSpeed") == true then
            p1.damage *= BalanceFile.AXOLOTL.AXOLOTL_BREAK_SPEED_MULT
        end

        local v7 = StatusEffectUtil:getStacks(p1.player.Character, StatusEffectType.SNOW_CONE)

        if BalanceFile.SNOW_CONE_BLOCK_COST <= v7 then
            p1.damage *= BalanceFile.SNOW_CONE_BLOCK_BASE_DMG + BalanceFile.SNOW_CONE_BLOCK_STACK_BONUS * v7
        end

        local v8 = BlockEngine:getStore():getBlockAt(p1.blockRef.blockPosition)

        if not v8 then
            return
        end

        local v9 = getItemMeta(v8.Name)
        local block = v9.block

        if block ~= nil then
            block = block.breakableOnlyByHosts
        end

        if block and p1.player:GetAttribute(CustomMatchRoleAttribute) ~= CustomMatchRole.HOST and p1.player:GetAttribute(CustomMatchRoleAttribute) ~= CustomMatchRole.COHOST then
            p1.damage = 0

            return nil
        end

        local block2 = v9.block

        if block2 ~= nil then
            block2 = block2.breakableOnlyByOwner
        end

        if block2 and v8:GetAttribute("PlacedByUserId") ~= p1.player.UserId then
            p1.damage = 0

            return nil
        end

        local BedShieldEndTime = v8:GetAttribute("BedShieldEndTime")

        if BedShieldEndTime ~= 0 and BedShieldEndTime == BedShieldEndTime then
            BedShieldEndTime = BedShieldEndTime and Workspace:GetServerTimeNow() < BedShieldEndTime
        end

        if BedShieldEndTime ~= 0 and BedShieldEndTime == BedShieldEndTime and BedShieldEndTime then
            p1.damage = 0

            return nil
        end
    end
end)
BlockEngineServerSyncEvents.PlaceBlock:connect(function(p2) -- line: 190
    -- upvalues: getItemSkinMeta (copy), getItemSkins (copy), BedwarsKitSkinMeta (copy), getItemMeta (copy), ItemType (copy), getPlayerKitSkin (copy)
    if p2:isCancelled() then
        return nil
    end

    local v10 = p2:getBlockType()
    local v11 = getItemMeta(v10)
    local v12 = getItemSkins(v10)

    if not (v11 and v11.block and v12) or v10 == ItemType.GUMDROP_BOUNCE_PAD then
        return nil
    end

    local v13 = p2:getPlayer()

    if v13 then
        local v14 = getPlayerKitSkin(v13)

        if v14 then
            local itemSkins = BedwarsKitSkinMeta[v14].itemSkins

            if itemSkins ~= nil then
                local function v15(p3) -- line: 213
                    -- upvalues: v10 (copy), v12 (copy), v14 (copy), getItemSkinMeta (copy)
                    local v16 = getItemSkinMeta(p3)
                    local v17 = v16.itemType == v10

                    if not v17 then
                        return v17
                    end

                    local v18 = v12

                    if v12 ~= nil then
                        v18 = table.find(v12, p3) ~= nil
                    end

                    if not v18 then
                        return v18
                    end

                    local skinTag = v16.skinTag

                    return string.find(v14, skinTag) ~= nil
                end

                local v19

                for v20, v21 in itemSkins do
                    if v15(v21, v20 - 1, itemSkins) == true then
                        v19 = v21
                        break
                    end
                end

                itemSkins = v19
            end

            if itemSkins then
                p2:setData((table.find(v12, itemSkins) or 0) - 1 + 1)
            end
        end
    end
end)
BlockEngineServerSyncEvents.PlaceBlockComplete:connect(function(p4) -- line: 249
    -- upvalues: CollectionService (copy), getItemMeta (copy)
    local v22 = getItemMeta(p4.blockType)

    if not v22.block then
        return nil
    end

    if v22.block.canReplace then
        p4.blockInstance:SetAttribute("BlockEngine_Select_IgnorePlaceMode", true)
    end

    if v22.block.ignoreProjectileCollision then
        p4.blockInstance:SetAttribute("IgnoreProjectileCollision", true)
    end

    if v22.block.ignoreSwordRaycast then
        CollectionService:AddTag(p4.blockInstance, "DontBlockSwordRaycast")
    end

    if v22.block.ignoreAbilityRaycast then
        CollectionService:AddTag(p4.blockInstance, "DontBlockAbilityRaycast")
    end
end)
BlockEngineServerSyncEvents.PlaceBlockComplete:connect(function(p5) -- line: 269
    -- upvalues: getItemSkinMeta (copy), getItemSkins (copy), BedwarsKitSkinMeta (copy), getItemMeta (copy), getPlayerKitSkin (copy)
    local blockType = p5.blockType
    local v23 = getItemMeta(blockType)
    local v24 = getItemSkins(blockType)

    if not v23.block or not v24 then
        return nil
    end

    local player = p5.player

    if player then
        local v25 = getPlayerKitSkin(player)

        if v25 then
            local itemSkins = BedwarsKitSkinMeta[v25].itemSkins

            if itemSkins ~= nil then
                local v26

                for v27, v28 in itemSkins do
                    local _ = v27 - 1
                    local v29 = getItemSkinMeta(v28).itemType == blockType and (if v24 ~= nil then table.find(v24, v28) ~= nil else v24)

                    if v29 == true then
                        v26 = v28
                        break
                    end

                    v26 = nil
                end

                itemSkins = v26
            end

            if itemSkins then
                p5.blockInstance:SetAttribute("ItemSkin", itemSkins)
            end
        end
    end
end)
BlockEngine:getBlockDamageHook():setPriority(SyncEventPriority.HIGH):connect(function(p6) -- line: 316
    -- upvalues: BlockEngine (copy), InventoryEntity (copy), EntityUtil (copy), getItemMeta (copy)
    local v30 = EntityUtil:getEntity(p6.player)

    if not v30 then
        return
    end

    local HandInvItem = InventoryEntity:findEquippedValue(v30:getInstance(), "HandInvItem")

    if HandInvItem ~= nil then
        HandInvItem = HandInvItem.Value
    end

    local v31, v32, block, v33

    if HandInvItem then
        local v34 = BlockEngine:getStore():getBlockAt(p6.blockRef.blockPosition)

        if v34 then
            v31 = getItemMeta(HandInvItem.Name)
            v32 = getItemMeta(v34.Name)
            block = v32.block

            if block ~= nil then
                block = block.breakType
            end

            v33 = false
        else
            v33 = true
        end
    else
        v33 = true
    end

    if v33 or not block then
        return
    end

    local breakBlock = v31.breakBlock

    if breakBlock ~= nil then
        breakBlock = breakBlock[v32.block.breakType]
    end

    if breakBlock ~= nil then
        p6.damage = breakBlock
    end
end)
BlockEngine:hookCreateSourceBlockHandler(function(p7, p8, p9) -- line: 347
    -- upvalues: PrefabBlockHandler (copy), isTrapperTrap (copy), getItemMeta (copy), ItemType (copy), BedBlockHandler (copy), BeehiveBlockHandler (copy), BlackMarketShopBlockHandler (copy), CameraTurretBlockHandler (copy), CannonBlockHandler (copy), CottonCandyMachineBlockHandler (copy), CursedCoffinHandler (copy), DiamondCaptureBlockHandler (copy), FireSheepStatueBlockHandler (copy), GargoyleStatueBlockHandler (copy), GraveTrapBlockHandler (copy), GumdropBlockHandler (copy), GrovePlantHandler (copy), HealingFountainBlockHandler (copy), HugeLuckyBlockHandler (copy), JumpPadBlockHandler (copy), LightningCoilBlockHandler (copy), MerchantRegionBlockHandler (copy), OgBedBlockHandler (copy), PinataBlockHandler (copy), RandomFoliageBlockHandler (copy), SnowConeMachineBlockHandler (copy), TargetDummyBlockHandler (copy), TeslaTrapBlockHandler (copy), TrapperBlockHandler (copy), ZiplineBlockHandler (copy), ChimneyBlockHandler (copy)
    local v35 = getItemMeta(p7)

    if v35 == nil then
        return nil
    end

    if v35.block == nil then
        warn("Failed to find block meta for source block: " .. p7)

        return nil
    end

    if p7 == ItemType.BED then
        return BedBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.OG_BED then
        return OgBedBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.BLACK_MARKET_SHOP then
        return BlackMarketShopBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.ZIPLINE_BASE then
        return ZiplineBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.TESLA_TRAP then
        return TeslaTrapBlockHandler.new(p7, p8, v35.block, p9)
    end

    if isTrapperTrap(p7) then
        return TrapperBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.CANNON then
    end

    if p7 == ItemType.GRAVE_TRAP then
        return GraveTrapBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.CANNON then
        return CannonBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.BEEHIVE then
        return BeehiveBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.CAMERA_TURRET then
        return CameraTurretBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.HUGE_LUCKY_BLOCK then
        return HugeLuckyBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.FLOWER_PURPLE then
        return RandomFoliageBlockHandler.new(p7, 1, v35.block, { "flower_purple", "flower_orange", "flower_pink", "flower_blue" })
    end

    if p7 == ItemType.SMALL_BUSH then
        return RandomFoliageBlockHandler.new(p7, 1, v35.block, { "small_bush" })
    end

    if p7 == ItemType.LARGE_BUSH then
        return RandomFoliageBlockHandler.new(p7, 1, v35.block, { "large_bush" })
    end

    if p7 == ItemType.COTTON_CANDY_MACHINE then
        return CottonCandyMachineBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.SNOW_CONE_MACHINE or p7 == ItemType.BROKEN_SNOW_CONE_MACHINE then
        return SnowConeMachineBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.PINATA then
        return PinataBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.FIRE_SHEEP_STATUE then
        return FireSheepStatueBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.MERCHANT_REGION then
        return MerchantRegionBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.CURSED_COFFIN then
        return CursedCoffinHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.LIGHTNING_COIL then
        return LightningCoilBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.SANTA_CHIMNEY then
        return ChimneyBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.HEALING_FOUNTAIN then
        return HealingFountainBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.TARGET_DUMMY_TIER_1 or p7 == ItemType.TARGET_DUMMY_TIER_2 or p7 == ItemType.TARGET_DUMMY_TIER_3 or p7 == ItemType.TARGET_DUMMY_TIER_4 then
        return TargetDummyBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.DIAMOND_CAPTURE_BLOCK then
        return DiamondCaptureBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.JUMP_PAD then
        return JumpPadBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.GUMDROP_BOUNCE_PAD then
        return GumdropBlockHandler.new(p7, p8, v35.block, p9)
    end

    if p7 == ItemType.SOULVINE_FLOWER or p7 == ItemType.CRYSTALHEART_FLOWER or p7 == ItemType.TEARBLOOM_FLOWER then
        return GrovePlantHandler.new(p7, 1, v35.block, p9)
    end

    if GargoyleStatueBlockHandler:isMultiSpaceStatue(p7) then
        return GargoyleStatueBlockHandler.new(p7, p8, v35.block, p9)
    end

    return PrefabBlockHandler.new(p7, p8, v35.block, p9)
end)

local v36 = ReplicatedStorage:WaitForChild("Assets", 10)

if v36 ~= nil then
    v36 = v36:WaitForChild("Blocks", 10)
end

if v36 then
    BlockEngine:watchSourceFolder(v36)
else
    default.Warn("[GameBlockEngine] Timed out waiting for ReplicatedStorage.Assets.Blocks")
end

return {}
