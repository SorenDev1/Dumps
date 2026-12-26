-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ExpireList, GameQueryUtil, RandomUtil = out.AudioCategory, out.ExpireList, out.GameQueryUtil, out.RandomUtil
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutExpo
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "partcache", "out")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "defender", "defender-kit-balance")
local DefenderKitBalance, DefenderScannerMode, DefenderScannerUtil, DefenderSchematicColors = v1.DefenderKitBalance, v1.DefenderScannerMode, v1.DefenderScannerUtil, v1.DefenderSchematicColors
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local t1 = {
    {
        name = "Top",
        textureIndex = 0,
        face = Enum.NormalId.Top
    },
    {
        name = "Bottom",
        textureIndex = 1,
        face = Enum.NormalId.Bottom
    },
    {
        name = "Left",
        textureIndex = 2,
        face = Enum.NormalId.Left
    },
    {
        name = "Front",
        textureIndex = 3,
        face = Enum.NormalId.Front
    },
    {
        name = "Right",
        textureIndex = 4,
        face = Enum.NormalId.Right
    },
    {
        name = "Back",
        textureIndex = 5,
        face = Enum.NormalId.Back
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 66
        return "DefenderKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 72
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 76
    -- upvalues: ExpireList (copy), BedwarsKit (copy), default2 (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.DEFENDER, {
        sounds = {
            GameSound.DEFENDER_UPGRADE_DEFENSE_01,
            GameSound.DEFENDER_UPGRADE_DEFENSE_02,
            GameSound.DEFENDER_UPGRADE_DEFENSE_03,
            GameSound.DEFENDER_UPGRADE_DEFENSE_04
        }
    })
    p1.Name = "DefenderKitController"
    p1.requestPlaceDefenderBlockRemote = default2.Client:Get("DefenderRequestPlaceBlock")
    p1.defenderBlockPlaced = default2.Client:Get("DefenderBlockPlaced")
    p1.currentSchematic = {}
    p1.schematicBlockMap = {}
    p1.schematicBlockDisplayState = {}
    p1.schematicBlockNormalColor = {}
    p1.schematicBlocksQueryable = false
    p1.schematicBlocksVisible = true
    p1.refundProgress = {}
    p1.placementProgress = {}
    p1.blockCreationEffectCaches = {}
    p1.blockCreationEffectCacheFolder = nil
    p1.localBlockCreationEffectPositions = ExpireList.new(3)
    p1.activeBlockCreationEffects = 0
    p1.spamClickPosition = ExpireList.new(0.4)
end

function self.KnitStart(p2) -- line: 97
    -- upvalues: default2 (copy), BaseKitController (copy)
    BaseKitController.KnitStart(p2)
    default2.Client:Get("UpdateDefenderSchematic"):Connect(function(p3) -- line: 99
        -- upvalues: p2 (copy)
        p2:handleSchematicChange((p2:fixVectorMap(p3)))
        p2:applySchematicBlockDisplayStates()
    end)
end

function self.fixVectorMap(_, p5) -- line: 105
    local t5 = {}

    for v5, v6 in p5 do
        local _ = v5 - 1

        t5[v6.ps] = v6.bl
    end

    return t5
end

function self.canPlayerAffordBlockAtPosition(p6, p7) -- line: 118
    -- upvalues: Players (copy), InventoryUtil (copy)
    local v7 = p6:getBlockCostFromPosition(p7)

    if not v7 then
        return false
    end

    local price, currency = v7.price, v7.currency

    return InventoryUtil.hasEnough(Players.LocalPlayer, currency, price)
end

function self.getBlockCostFromPosition(p8, p9) -- line: 128
    local v8 = p8:getBlockForSchematicPosition(p9)

    if v8 then
        return p8:getBlockCostFromBlock(v8)
    end

    return nil
end

function self.getBlockCostFromBlock(p10, p11) -- line: 135
    -- upvalues: Players (copy), DefenderKitBalance (copy), DefenderScannerUtil (copy), BedwarsShop (copy), ItemType (copy)
    local v9 = DefenderScannerUtil.getShopBlockType(p11)
    local v10 = BedwarsShop.getShopItem(v9, Players.LocalPlayer)

    if not v10 then
        return nil
    end

    if v9 == ItemType.WOOL_WHITE then
        local v11 = DefenderScannerUtil.getScaledPlacementValue(v10.price, v10.amount, DefenderKitBalance.ScannerWoolPlaceResourceAmount)

        return if not (v11 <= 0) then {
            price = DefenderKitBalance.ScannerWoolPlaceResourceAmount,
            currency = v10.currency,
            blockCount = math.max(1, DefenderScannerUtil.getPlacementBlockCount(p10:getPlacementProgress(v9), v11))
        } else nil
    end

    return {
        price = math.ceil(v10.price / v10.amount),
        currency = v10.currency
    }
end

function self.getBlockValueFromBlock(_, p13) -- line: 159
    -- upvalues: Players (copy), DefenderScannerUtil (copy), BedwarsShop (copy)
    local v14 = DefenderScannerUtil.getShopBlockType(p13)
    local v15 = BedwarsShop.getShopItem(v14, Players.LocalPlayer)

    return if v15 then {
        price = v15.price / v15.amount,
        currency = v15.currency
    } else nil
end

function self.getBlockRefundValueFromBlock(p14, p15) -- line: 170
    -- upvalues: Players (copy), DefenderScannerUtil (copy), BedwarsShop (copy)
    local v16 = DefenderScannerUtil.getShopBlockType(p15)
    local v17 = BedwarsShop.getShopItem(v16, Players.LocalPlayer)

    if not v17 then
        return nil
    end

    local v18 = DefenderScannerUtil.getScaledRefundValue(v17.price, v17.amount)

    if v18 <= 0 then
        return nil
    end

    local v19 = p14:getRefundProgress(v16)
    local v20 = DefenderScannerUtil.getRefundProgress(v19, v18)

    return {
        price = math.max(1, (DefenderScannerUtil.getRefundAmount(v19, v18))),
        currency = DefenderScannerUtil.getRefundCurrency(p15, v17.currency),
        progress = v20.current / v20.required,
        blocksUntilNextRefund = v20.blocksUntilNextRefund
    }
end

function self.getBlockUpgradeCostFromBlock(p16, p17, p18) -- line: 190
    -- upvalues: DefenderScannerUtil (copy)
    local v22 = if p18 == nil then 1 else p18
    local v23 = DefenderScannerUtil.getNextUpgradeBlockType(p17)

    if not v23 then
        return nil
    end

    local v24 = p16:getBlockValueFromBlock(v23)

    if not v24 then
        return nil
    end

    local v25 = p16:getBlockValueFromBlock(p17)
    local price = v24.price

    if v25 and v25.currency == v24.currency and v24.price > v25.price then
        price = v24.price - v25.price
    end

    return {
        targetBlock = v23,
        price = math.ceil(price * v22),
        currency = v24.currency
    }
end

function self.handleSchematicChange(p19, p20) -- line: 214
    for v27, _ in p19.currentSchematic do
        if p20[v27] == nil then
            local v28 = p19.schematicBlockMap[v27]

            if v28 then
                p19.schematicBlockDisplayState[v28] = nil
                p19.schematicBlockNormalColor[v28] = nil
                v28:Destroy()
            end

            p19.schematicBlockMap[v27] = nil
        end
    end

    for v29, v30 in p20 do
        if p19.currentSchematic[v29] == nil then
            p19:createSchematicBlockHighlight(v29, v30)
        end
    end

    p19.currentSchematic = p20
end

function self.onKitReplicationActivated(p21, p22) -- line: 251
    -- upvalues: Players (copy)
    p22:GiveTask(p21.defenderBlockPlaced:Connect(function(p23, p24, p25) -- line: 252
        -- upvalues: p21 (copy), Players (copy)
        if p23 == Players.LocalPlayer and p21.localBlockCreationEffectPositions:has(p24) then
            return nil
        end

        p21:onDefenderBlockPlaced(p23, p25, p24, false)
    end))
end

function self.onKitLocalActivated(_, _) -- line: 259
end

function self.onKitLocalDeactivated(_) -- line: 261
end

function self.onKitReplicationDeactivated(_) -- line: 263
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 265
end

function self.onAbilityUsed(_, _, _) -- line: 267
end

function self.setSchematicBlocksQueryable(p36, p37) -- line: 269
    p36.schematicBlocksQueryable = p37
    p36:applySchematicBlockDisplayStates()
end

function self.setSchematicBlocksVisible(p38, p39) -- line: 273
    p38.schematicBlocksVisible = p39
    p38:applySchematicBlockDisplayStates()
end

function self.onDefenderBlockPlaced(p40, p41, p42, p43, p44, p45, p46) -- line: 277
    -- upvalues: BlockEngine (copy)
    local v31 = if p45 == nil then 0 else p45
    local v32 = if p46 == nil then 1 else p46
    local v33 = p44 and v32 > 1 and v31 > 0

    p40:createBlockCreationEffect(p41, p42, BlockEngine:getWorldPosition(p43), {
        playSound = not v33,
        playFloorEffect = not v33,
        segmentCount = if v33 then 2 else nil
    })
end

function self.isValidSchematicPosition(p47, p48) -- line: 291
    if p47.currentSchematic then
        return p47.currentSchematic[p48] ~= nil
    end

    return false
end

function self.getBlockForSchematicPosition(p49, p50) -- line: 300
    return p49.currentSchematic[p50]
end

function self.requestPlaceDefenderBlock(p51, p52) -- line: 306
    -- upvalues: DefenderScannerMode (copy)
    return p51:requestScannerAction(p52, DefenderScannerMode.PLACE)
end

function self.requestScannerAction(p53, p54, p55, p56) -- line: 309
    -- upvalues: Players (copy), DefenderScannerMode (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if not Character or p55 == DefenderScannerMode.PLACE and not p53:isValidSchematicPosition(p54) or p53.spamClickPosition:has(p54) then
        return false
    end

    p53.spamClickPosition:add(p54)

    local v35 = p53.requestPlaceDefenderBlockRemote:CallServer({
        blockPos = p54,
        mode = p55,
        sourceBlockType = p56
    })

    if (if v35 == nil then v35 else v35.blockType) ~= nil and p55 ~= DefenderScannerMode.REFUND then
        local v36 = v35.blockPositions or { p54 }

        for v37, v38 in ipairs(v36) do
            p53.localBlockCreationEffectPositions:add(v38)
            p53:onDefenderBlockPlaced(Players.LocalPlayer, v35.blockType, v38, true, v37 - 1, #v36)
        end
    end

    if (if v35 == nil then v35 else v35.blockType) ~= nil and v35.refund ~= nil then
        p53:setRefundProgress(v35.blockType, v35.refund.progress.current)
    end

    local v39 = (if v35 == nil then v35 else v35.blockType) ~= nil

    if v39 then
        local cost = v35.cost

        if cost ~= nil then
            cost = cost.placementProgress
        end

        v39 = cost ~= nil
    end

    if v39 then
        p53:setPlacementProgress(v35.blockType, v35.cost.placementProgress)
    end

    return v35 ~= nil
end

function self.getRefundProgress(p57, p58) -- line: 373
    return p57:getScannerProgress(p57.refundProgress, p58)
end

function self.setRefundProgress(p59, p60, p61) -- line: 376
    p59:setScannerProgress(p59.refundProgress, p60, p61)
end

function self.getPlacementProgress(p62, p63) -- line: 379
    return p62:getScannerProgress(p62.placementProgress, p63)
end

function self.setPlacementProgress(p64, p65, p66) -- line: 382
    p64:setScannerProgress(p64.placementProgress, p65, p66)
end

function self.getScannerProgress(_, p68, p69) -- line: 385
    -- upvalues: DefenderScannerUtil (copy)
    local v40 = p68[DefenderScannerUtil.getShopBlockType(p69)]

    if v40 == nil then
        v40 = 0
    end

    return v40
end

function self.setScannerProgress(_, p71, p72, p73) -- line: 394
    -- upvalues: DefenderScannerUtil (copy)
    p71[DefenderScannerUtil.getShopBlockType(p72)] = p73
end

function self.createBlockCreationEffect(p74, p75, p76, p77, p78) -- line: 400
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), OutExpo (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), ClientSyncEvents (copy), DefenderKitBalance (copy), GameSound (copy)
    local v41 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p75)
    local marcel

    if v41 ~= nil then
        marcel = v41.marcel

        if marcel ~= nil then
            marcel = marcel.blockCreationEffect
        end
    else
        marcel = v41
    end

    if marcel == nil then
        marcel = ReplicatedStorage.Assets.Effects.BlockCreationEffect
    end

    local v42 = p74:getBlockCreationEffectCache(marcel)
    local cooldown = ClientSyncEvents.AbilityCooldownModifierCheck:fire(DefenderKitBalance.BlockCreationTime).cooldown
    local v43 = p74.activeBlockCreationEffects >= 1
    local v44 = if p78 == nil then p78 else p78.segmentCount

    if v44 == nil then
        v44 = if v43 then 2 else 4
    end

    local v45 = if p78 == nil then p78 else p78.playSound

    if v45 == nil then
        v45 = not v43
    end

    local v46 = if p78 == nil then p78 else p78.playFloorEffect

    if v46 == nil then
        v46 = not v43
    end

    p74.activeBlockCreationEffects += 1
    task.delay(2.8 + cooldown, function() -- line: 445
        -- upvalues: p74 (copy)
        p74.activeBlockCreationEffects = math.max(0, p74.activeBlockCreationEffects - 1)
    end)

    if v45 then
        task.spawn(function() -- line: 449
            -- upvalues: p77 (copy), v41 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
            local v48 = v41

            if v41 ~= nil then
                v48 = v41.marcel

                if v48 ~= nil then
                    v48 = v48.createBlockSound
                end
            end

            local v49

            if v48 then
                local v50 = v41

                if v41 ~= nil then
                    v50 = v41.marcel

                    if v50 ~= nil then
                        v50 = v50.createBlockSound
                    end
                end

                v49 = RandomUtil.fromList(unpack(v50))
            else
                v49 = RandomUtil.fromList(GameSound.DEFENDER_UPGRADE_DEFENSE_01, GameSound.DEFENDER_UPGRADE_DEFENSE_02, GameSound.DEFENDER_UPGRADE_DEFENSE_03, GameSound.DEFENDER_UPGRADE_DEFENSE_04)
            end

            AudioManager:playAudio(v49, {
                playbackSpeedMultiplier = 0.8,
                position = p77,
                category = AudioCategory.EFFECTS
            })
        end)
    end

    if v42 then
        p74:playCachedBlockCreationEffect(v42, p76, p77, cooldown, v44)
    end

    if not v46 then
        return nil
    end

    local marcel2

    if v41 ~= nil then
        marcel2 = v41.marcel

        if marcel2 ~= nil then
            marcel2 = marcel2.blockCreationFloorEffect
        end
    else
        marcel2 = v41
    end

    if marcel2 == nil then
        marcel2 = ReplicatedStorage.Assets.Effects.BlockCreationFloorEffect
    end

    local clone = marcel2:Clone()

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(p77 - Vector3.new(0, 1.5, 0)))
    task.delay(cooldown, function() -- line: 502
        -- upvalues: cooldown (copy), clone (copy), OutExpo (copy), default (copy)
        local Descendants = clone:GetDescendants()

        local function v51(p79) -- line: 504
            -- upvalues: OutExpo (copy), default (copy)
            if p79:IsA("ParticleEmitter") then
                p79.Enabled = false
            elseif p79:IsA("ImageLabel") then
                default(1, OutExpo, function(p80) -- line: 508
                    -- upvalues: p79 (copy)
                    p79.ImageTransparency = p80
                end, 0, 1):Play()
            end
        end

        for v52, v53 in Descendants do
            v51(v53, v52 - 1, Descendants)
        end

        task.wait(cooldown)
        clone:Destroy()
    end)
end

function self.getBlockCreationEffectCache(p81, p82) -- line: 520
    -- upvalues: GameQueryUtil (copy), make (copy), out2 (copy)
    local v54 = p81.blockCreationEffectCaches[p82]

    if v54 then
        return v54
    end

    local v55 = p81:getBlockCreationEffectSegments(p82)
    local v56 = v55[1]

    if v56 ~= nil then
        v56 = v56.cubes[1]
    end

    if not v56 then
        return nil
    end

    local v57 = make("Part", {
        Name = "DefenderBlockCreationCube",
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Transparency = 1,
        Size = v56.size,
        Color = v56.color,
        Material = v56.material
    })

    p81:getBlockCreationTextureInstances(v57)
    GameQueryUtil:setQueryIgnored(v57, true)

    local v58 = out2.new(v57, 128)

    v58:SetCacheParent(p81:getBlockCreationEffectCacheFolder())

    local t8 = {
        partCache = v58,
        segments = v55
    }

    p81.blockCreationEffectCaches[p82] = t8

    return t8
end

function self.getBlockCreationEffectSegments(_, p84) -- line: 560
    local Pivot = p84:GetPivot()
    local t9 = {}
    local n1 = 1e999
    local n2 = 1e999
    local n3 = 1e999
    local n4 = (-1e999)
    local n5 = (-1e999)
    local n6 = (-1e999)
    local n7 = 1
    local v59 = false

    while true do
        if v59 then
            n7 += 1
        else
            v59 = true
        end

        if n7 <= 9 then
            local v60 = p84:FindFirstChild(n7)
            local v61, v62, v63, v64, v65, v66

            if v60 then
                local n8 = 1
                local v67 = false

                while true do
                    if v67 then
                        n8 += 1
                    else
                        v67 = true
                    end

                    if not (n8 <= 3) then
                        v61 = n1
                        v62 = n2
                        v63 = n3
                        v64 = n4
                        v65 = n5
                        v66 = n6
                        break
                    end

                    local v68 = v60:FindFirstChild(n8)
                    local v69, v70, v71, v72, v73, v74

                    if v68 then
                        local v75 = Pivot:ToObjectSpace(v68:GetPivot())
                        local Position = v75.Position

                        v69 = math.min(n1, Position.X - v68.Size.X / 2)
                        v70 = math.min(n2, Position.Y - v68.Size.Y / 2)
                        v71 = math.min(n3, Position.Z - v68.Size.Z / 2)
                        v72 = math.max(n4, Position.X + v68.Size.X / 2)
                        v73 = math.max(n5, Position.Y + v68.Size.Y / 2)
                        v74 = math.max(n6, Position.Z + v68.Size.Z / 2)
                        table.insert(t9, {
                            relativeCFrame = v75,
                            size = v68.Size,
                            color = v68.Color,
                            material = v68.Material
                        })
                    else
                        v74 = n6
                        v69 = n1
                        v70 = n2
                        v71 = n3
                        v72 = n4
                        v73 = n5
                    end

                    n6 = v74
                    n1 = v69
                    n2 = v70
                    n3 = v71
                    n4 = v72
                    n5 = v73
                end
            else
                v66 = n6
                v61 = n1
                v62 = n2
                v63 = n3
                v64 = n4
                v65 = n5
            end

            n1 = v61
            n2 = v62
            n3 = v63
            n4 = v64
            n5 = v65
            n6 = v66
            continue
        end

        break
    end

    local v82 = t9[1]

    if not v82 then
        return {}
    end

    local v86 = Vector3.new((n4 - n1) / 2, (n5 - n2) / 2, (n6 - n3) / 2)
    local t11 = {}
    local v87 = false
    local n9 = 0

    while true do
        if v87 then
            n9 += 1
        else
            v87 = true
        end

        if n9 < 2 then
            local n10 = 0
            local v88 = false

            while true do
                if v88 then
                    n10 += 1
                else
                    v88 = true
                end

                if n10 < 2 then
                    local t12 = {}
                    local n11 = 0
                    local v89 = false

                    while true do
                        if v89 then
                            n11 += 1
                        else
                            v89 = true
                        end

                        if n11 < 2 then
                            table.insert(t12, {
                                relativeCFrame = CFrame.new(n1 + v86.X * (n9 + 0.5), n2 + v86.Y * (n11 + 0.5), n3 + v86.Z * (n10 + 0.5)),
                                size = v86,
                                color = v82.color,
                                material = v82.material
                            })
                            continue
                        end

                        break
                    end

                    table.insert(t11, {
                        cubes = t12
                    })
                    continue
                end

                break
            end

            continue
        end

        break
    end

    return t11
end

function self.getBlockCreationEffectCacheFolder(p85) -- line: 682
    -- upvalues: make (copy), Workspace (copy)
    if not p85.blockCreationEffectCacheFolder then
        p85.blockCreationEffectCacheFolder = make("Folder", {
            Name = "DefenderBlockCreationEffectCache",
            Parent = Workspace.Terrain
        })
    end

    return p85.blockCreationEffectCacheFolder
end

function self.playCachedBlockCreationEffect(p86, p87, p88, p89, p90, p91) -- line: 692
    -- upvalues: RandomUtil (copy), OutExpo (copy), default (copy)
    local v90 = CFrame.new(p89 + Vector3.new(0, 3.1, 0))

    for v91, v92 in (RandomUtil.shuffleArray(p87.segments)) do
        local v93 = v91 - 1

        if not (p91 <= v93) then
            task.delay(v93 * 0.1, function() -- line: 701
                -- upvalues: p86 (copy), p87 (copy), p88 (copy), p90 (copy), v90 (copy), v93 (copy), v92 (copy), OutExpo (copy), default (copy)
                local cubes = v92.cubes

                local function v95(p92, p93) -- line: 703
                    -- upvalues: p86 (copy), p87 (copy), p88 (copy), p90 (copy), v90 (copy), v93 (copy), v92 (copy), OutExpo (copy), default (copy)
                    local Part = p87.partCache:GetPart()
                    local v96 = p86:prepareCachedBlockCreationCube(Part, p92, p88, p93 + 1, v93 % 3, v90)

                    task.delay((#v92.cubes - (p93 + 1)) * 0.4, function() -- line: 706
                        -- upvalues: Part (copy), v96 (copy), p86 (copy), p87 (copy), p90 (copy), OutExpo (copy), default (copy)
                        local Pivot = Part:GetPivot()
                        local Size = Part.Size
                        local v97 = Part:GetPivot() - Vector3.new(0, 3, 0)

                        task.spawn(function() -- line: 712
                            -- upvalues: Pivot (copy), Size (copy), v97 (copy), Part (copy), p90 (copy), OutExpo (copy), default (copy)
                            Part:PivotTo(Pivot)
                            default(0.35 * p90, OutExpo, function(p94) -- line: 714
                                -- upvalues: Pivot (copy), Size (copy), v97 (copy), Part (copy)
                                Part:PivotTo(Pivot:Lerp(v97, p94))
                                Part.Size = (Size * 0.85):Lerp(Size, p94)
                            end, 0, 1):Play()
                        end)
                        task.spawn(function() -- line: 719
                            -- upvalues: Part (copy), p90 (copy), OutExpo (copy), default (copy)
                            Part.Transparency = 1
                            default(0.15 * p90, OutExpo, function(p95) -- line: 721
                                -- upvalues: Part (copy)
                                Part.Transparency = p95
                            end, 1, 0):Play()
                        end)
                        task.delay(0.75, function() -- line: 725
                            -- upvalues: v96 (copy), p90 (copy), OutExpo (copy), default (copy)
                            default(0.25 * p90, OutExpo, function(p96) -- line: 726
                                -- upvalues: v96 (copy)
                                for v98, v99 in v96 do
                                    local _ = v98 - 1

                                    v99.Transparency = p96

                                    local _ = v99.Transparency
                                end
                            end, 1, 0):Play()
                        end)
                        task.delay(2, function() -- line: 736
                            -- upvalues: Part (copy), v96 (copy), p90 (copy), OutExpo (copy), default (copy)
                            default(0.5 * p90, OutExpo, function(p97) -- line: 737
                                -- upvalues: Part (copy), v96 (copy)
                                Part.Transparency = p97

                                for v100, v101 in v96 do
                                    local _ = v100 - 1

                                    v101.Transparency = p97

                                    local _ = v101.Transparency
                                end
                            end, 0, 1):Play()
                        end)
                        task.delay(2 + 0.5 * p90, function() -- line: 748
                            -- upvalues: Part (copy), v96 (copy), p86 (copy), p87 (copy)
                            p86:returnCachedBlockCreationCube(p87, Part, v96)
                        end)
                    end)
                end

                for v102, v103 in cubes do
                    v95(v103, v102 - 1, cubes)
                end
            end)
        end
    end
end

function self.prepareCachedBlockCreationCube(p98, p99, p100, p101, p102, p103, p104) -- line: 762
    -- upvalues: GameQueryUtil (copy)
    p99.Anchored = true
    p99.CanCollide = false
    p99.CanQuery = false
    p99.CanTouch = false
    p99.Size = p100.size
    p99.Color = p100.color
    p99.Material = p100.material
    p99.Transparency = 1
    p99:PivotTo(p104:ToWorldSpace(p100.relativeCFrame))
    GameQueryUtil:setQueryIgnored(p99, true)

    return p98:applyBlockTexturesToPart(p99, p101, p102, p103)
end

function self.returnCachedBlockCreationCube(_, p106, p107, p108) -- line: 775
    p107.Transparency = 1

    local function v104(p109) -- line: 778
        p109.Transparency = 1

        return p109.Transparency
    end

    for v105, v106 in p108 do
        local _ = v105 - 1

        v106.Transparency = 1

        local _ = v106.Transparency
    end

    p106.partCache:ReturnPart(p107)
end

function self.getBlockCreationTextureInstances(_, p111) -- line: 787
    -- upvalues: make (copy), t1 (copy)
    local v108 = table.create(#t1)

    for v109, v110 in t1 do
        local _ = v109 - 1

        v108[v109] = p111:FindFirstChild(v110.name) or make("Texture", {
            Name = v110.name,
            Face = v110.face,
            Parent = p111
        })
    end

    return v108
end

function self.applyBlockTexturesToPart(p112, p113, p114, p115, p116) -- line: 807
    -- upvalues: getItemMeta (copy)
    local block = getItemMeta(p114).block

    if block ~= nil then
        block = block.greedyMesh

        if block ~= nil then
            block = block.textures
        end
    end

    local v111 = p112:getBlockCreationTextureInstances(p113)

    for v112, v113 in v111 do
        local v114 = v112 - 1
        local v115

        if block then
            if #block == 1 then
                v115 = block[1]
            else
                v115 = block[v114 + 1]

                if v115 == nil then
                    v115 = block[1]
                end
            end
        else
            v115 = ""
        end

        v113.Texture = v115
        v113.StudsPerTileU = 3
        v113.StudsPerTileV = 3
        v113.OffsetStudsV = p116
        v113.OffsetStudsU = p115
        v113.Transparency = 1
    end

    return v111
end

function self.changeSchematicBlockColor(p117, p118, p119) -- line: 847
    -- upvalues: DefenderSchematicColors (copy)
    local v116 = p117.schematicBlockMap[p118]

    if not v116 then
        return nil
    end

    local v117 = p117:getSchematicBlockColorPart(v116)

    if not v117 then
        return nil
    end

    v117.Color = p119
    task.delay(1, function() -- line: 859
        -- upvalues: p117 (copy), v116 (copy), v117 (copy), DefenderSchematicColors (copy)
        if not v117.Parent then
            return nil
        end

        v117.Color = p117.schematicBlockNormalColor[v116] or DefenderSchematicColors.normal
    end)
end

function self.createSchematicBlockHighlight(p120, p121, p122) -- line: 866
    -- upvalues: BlockEngine (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), getItemMeta (copy)
    local v118 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)
    local v119 = p120.schematicBlockMap[p121]

    if v119 then
        p120.schematicBlockDisplayState[v119] = nil
        p120.schematicBlockNormalColor[v119] = nil
        v119:Destroy()
    end

    if v118 ~= nil then
        v118 = v118.marcel

        if v118 ~= nil then
            v118 = v118.defenderSchematicBlock
        end
    end

    if v118 == nil then
        v118 = ReplicatedStorage.Assets.Effects.DefenderSchematicBlock
    end

    local clone = v118:Clone()

    clone.Parent = Workspace

    local v120 = p120:getSchematicBlockColorPart(clone)

    if v120 then
        p120.schematicBlockNormalColor[clone] = v120.Color
    end

    local v121 = BlockEngine:getWorldPosition(p121)

    clone:PivotTo(CFrame.new(v121))

    local image = getItemMeta(p122).image

    if image == nil then
        image = ""
    end

    clone.Billboard.BlockIcon.Image = image
    clone:SetAttribute("Block", true)

    local t16 = {}
    local t15 = {}

    t15[clone] = clone.Transparency

    for v122, descendant in (clone:GetDescendants()) do
        local _ = v122 - 1

        if descendant:IsA("BasePart") then
            t15[descendant] = descendant.Transparency
        elseif descendant:IsA("BillboardGui") then
            t16[descendant] = descendant.Enabled
        end
    end

    p120.schematicBlockDisplayState[clone] = {
        partTransparency = t15,
        billboardEnabled = t16
    }
    p120.schematicBlockMap[p121] = clone
    p120:applySchematicBlockDisplayState(clone)
end

function self.getSchematicBlockColorPart(_, p124) -- line: 935
    local Grid = p124:FindFirstChild("Grid")

    if if Grid == nil then Grid else Grid:IsA("BasePart") then
        return Grid
    end

    return p124
end

function self.applySchematicBlockDisplayStates(p125) -- line: 946
    for _, v123 in p125.schematicBlockMap do
        p125:applySchematicBlockDisplayState(v123)
    end
end

function self.applySchematicBlockDisplayState(p126, p127) -- line: 955
    -- upvalues: GameQueryUtil (copy)
    local v124 = p126.schematicBlocksVisible and p126.schematicBlocksQueryable
    local v125 = p126.schematicBlockDisplayState[p127]

    if not v125 then
        p127.CanQuery = v124
        GameQueryUtil:setQueryIgnored(p127, not v124)

        return nil
    end

    for v126, v127 in v125.partTransparency do
        v126.CanQuery = v124

        if p126.schematicBlocksVisible then
            v126.Transparency = v127
        else
            v126.Transparency = 1
        end

        GameQueryUtil:setQueryIgnored(v126, not v124)
    end

    for v128, v129 in v125.billboardEnabled do
        if p126.schematicBlocksVisible then
            v128.Enabled = v129
        else
            v128.Enabled = false
        end
    end
end

function self.createHighlight(_, p129, p130) -- line: 982
    -- upvalues: make (copy)
    local v130 = if p130 == nil then p130 else p130.name

    if v130 == nil then
        v130 = "Highlight"
    end

    local t17 = {}

    t17.Name = v130
    t17.Parent = p129

    local v131 = if p130 == nil then p130 else p130.color

    t17.OutlineColor = if v131 == nil then Color3.fromRGB(10, 179, 217) else v131
    t17.FillTransparency = 1
    t17.OutlineTransparency = 0
    t17.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    return make("Highlight", t17)
end

KnitClient.CreateController(self.new())

return nil
