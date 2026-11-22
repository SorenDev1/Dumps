-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, UserInputService, Workspace = services.Players, services.ReplicatedStorage, services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getNearbyBlockPositions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").getNearbyBlockPositions
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "defender", "defender-kit-balance")
local DefenderKitBalance, DefenderScannerMode, DefenderScannerUtil, DefenderSchematicColors = v1.DefenderKitBalance, v1.DefenderScannerMode, v1.DefenderScannerUtil, v1.DefenderSchematicColors
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local CpsConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-constants").CpsConstants
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local DefenderScannerModeBarBase = RuntimeLib.import(script, script.Parent, "ui", "defender-scanner-mode-bar-base").DefenderScannerModeBarBase
local v2 = 1 / CpsConstants.BLOCK_PLACE_CPS
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "DefenseScannerHandItemController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 54
    -- upvalues: Maid (copy), HandKnitController (copy), DefenderScannerMode (copy)
    HandKnitController.constructor(p1)
    p1.Name = "DefenseScannerHandItemController"
    p1.maid = Maid.new()
    p1.currentHighlightedPosition = Vector3.new()
    p1.currentHighlightedBlockType = nil
    p1.customBlockHighlights = {}
    p1.currentMode = DefenderScannerMode.PLACE
    p1.heldUpgradeSourceBlockType = nil
    p1.isHoldingActionInput = false
    p1.holdActionLoopId = 0
end

function self.KnitStart(p2) -- line: 66
    -- upvalues: BlockEngineClientEvents (copy), ClientSyncEvents (copy), HandKnitController (copy), EntityUtil (copy), ItemType (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.PlaceBlock:connect(function(p3) -- line: 69
        -- upvalues: p2 (copy), ItemType (copy)
        if p3:isCancelled() or p3.blockType ~= ItemType.DEFENSE_SCANNER_BLOCK_SNAPPING then
            return nil
        end

        p2:startHeldActionLoop()
        task.spawn(function() -- line: 77
            -- upvalues: p2 (copy)
            p2:tryPerformScannerAction()
        end)
        p3:setCancelled(true)
    end)
    BlockEngineClientEvents.BeforeHighlightBlock:connect(function(p4) -- line: 82
        -- upvalues: p2 (copy), EntityUtil (copy), ItemType (copy)
        local v5 = EntityUtil:getLocalPlayerEntity()

        if v5 then
            if v5 ~= nil then
                v5 = v5:getHandItemInstanceFromCharacter()
            end

            if v5 then
                if v5.Name == ItemType.DEFENSE_SCANNER then
                    p2:updateCustomVisualsFromMouseInfo(p4.mouseInfo)

                    return
                end

                p2:hideCustomVisuals()
            end
        end

        return nil
    end)
end

function self.refreshCurrentTarget(p5) -- line: 102
    -- upvalues: BlockSelectorMode (copy), ClientBlockEngine (copy), DefenderScannerMode (copy)
    local v6 = if p5.currentMode == DefenderScannerMode.PLACE then BlockSelectorMode.PLACE else BlockSelectorMode.SELECT
    local v7 = ClientBlockEngine:getBlockSelector():getMouseInfo(v6)

    if v7 then
        return p5:updateCustomVisualsFromMouseInfo(v7)
    end

    p5:hideCustomVisuals()

    return false
end

function self.updateCustomVisualsFromMouseInfo(p6, p7) -- line: 111
    -- upvalues: BlockEngine (copy), KnitClient2 (copy), Players (copy), DefenderScannerMode (copy), InventoryUtil (copy)
    if p7.target then
        local v8 = BlockEngine:snapPosition(BlockEngine:getBlockPosition(p7.target.blockInstance.Position))
        local v9 = BlockEngine:getWorldPosition(v8)

        if p6.currentMode == DefenderScannerMode.REFUND then
            if p6:isLocalTeamScannerBlock(p7.target.blockInstance) then
                local Name = p7.target.blockInstance.Name
                local v10 = KnitClient2.Controllers.DefenderKitController:getBlockRefundValueFromBlock(Name)

                if v10 then
                    p6:updateCustomVisuals(Name, v9, {
                        pricePrefix = "+",
                        canAfford = true,
                        price = v10.price,
                        currency = v10.currency,
                        backgroundColor3 = Color3.fromRGB(48, 150, 83),
                        refundProgress = {
                            progress = v10.progress,
                            blocksUntilNextRefund = v10.blocksUntilNextRefund
                        }
                    })

                    return true
                end
            end
        elseif p6.currentMode == DefenderScannerMode.UPGRADE then
            if p6:isLocalTeamScannerBlock(p7.target.blockInstance) then
                local v11 = p6.heldUpgradeSourceBlockType or p7.target.blockInstance.Name
                local v12 = KnitClient2.Controllers.DefenderKitController:getBlockUpgradeCostFromBlock(v11)

                if v12 then
                    local v13 = p6:getUpgradePreviewPositions(v8, v11, v12.targetBlock)

                    if #v13 ~= 0 then
                        local v14 = KnitClient2.Controllers.DefenderKitController:getBlockUpgradeCostFromBlock(v11, #v13)

                        if v14 then
                            local targetBlock = v14.targetBlock
                            local t4 = {
                                price = v14.price,
                                currency = v14.currency,
                                canAfford = InventoryUtil.hasEnough(Players.LocalPlayer, v14.currency, v14.price),
                                blockCount = #v13
                            }

                            local function v15(p8) -- line: 172
                                -- upvalues: BlockEngine (copy)
                                return BlockEngine:getWorldPosition(p8)
                            end

                            local v16 = table.create(#v13)

                            for v17, v18 in v13 do
                                local _ = v17 - 1

                                v16[v17] = BlockEngine:getWorldPosition(v18)
                            end

                            p6:updateCustomVisuals(targetBlock, v9, t4, v11, v16)

                            return true
                        end
                    end
                end
            end
        elseif KnitClient2.Controllers.DefenderKitController:isValidSchematicPosition(v8) then
            local v19 = KnitClient2.Controllers.DefenderKitController:getBlockForSchematicPosition(v8)

            if v19 then
                local v20 = KnitClient2.Controllers.DefenderKitController:getBlockCostFromBlock(v19)

                if v20 then
                    local blockCount = v20.blockCount

                    if blockCount == nil then
                        blockCount = 1
                    end

                    local v21 = p6:getPlacePreviewPositions(v8, v19, blockCount)

                    if #v21 == 0 then
                        p6:hideCustomVisuals()

                        return false
                    end

                    local t5 = {
                        price = v20.price,
                        currency = v20.currency,
                        canAfford = InventoryUtil.hasEnough(Players.LocalPlayer, v20.currency, v20.price),
                        blockCount = #v21
                    }

                    local function v22(p9) -- line: 215
                        -- upvalues: BlockEngine (copy)
                        return BlockEngine:getWorldPosition(p9)
                    end

                    local v23 = table.create(#v21)

                    for v24, v25 in v21 do
                        local _ = v24 - 1

                        v23[v24] = BlockEngine:getWorldPosition(v25)
                    end

                    p6:updateCustomVisuals(v19, v9, t5, nil, v23)

                    return true
                end
            end
        end
    end

    p6:hideCustomVisuals()

    return false
end

function self.getPlacePreviewPositions(_, p11, p12, p13) -- line: 227
    -- upvalues: BlockEngine (copy), KnitClient2 (copy), getNearbyBlockPositions (copy), DefenderKitBalance (copy), DefenderScannerUtil (copy)
    local v26 = DefenderScannerUtil.getShopBlockType(p12)
    local t6 = {}
    local v27 = if p13 > 1 then getNearbyBlockPositions(p11, DefenderKitBalance.ScannerNearbyUpgradeRadius) else { p11 }

    for _, v28 in v27 do
        if p13 <= #t6 then
            break
        end

        if not BlockEngine:getStore():getBlockAt(v28) then
            local v29 = KnitClient2.Controllers.DefenderKitController:getBlockForSchematicPosition(v28)

            if v29 ~= nil and DefenderScannerUtil.getShopBlockType(v29) == v26 then
                table.insert(t6, v28)
            end
        end
    end

    return t6
end

function self.getUpgradePreviewPositions(p14, p15, p16, p17) -- line: 249
    -- upvalues: BlockEngine (copy), getNearbyBlockPositions (copy), DefenderKitBalance (copy), DefenderScannerUtil (copy)
    local v30 = DefenderScannerUtil.getShopBlockType(p16)
    local t7 = {}

    for _, v31 in getNearbyBlockPositions(p15, DefenderKitBalance.ScannerNearbyUpgradeRadius) do
        if #t7 >= DefenderKitBalance.ScannerUpgradeBlockCount then
            break
        end

        local v32 = BlockEngine:getStore():getBlockAt(v31)

        if v32 and p14:canPreviewUpgradeBlock(v32, p17, v30) then
            table.insert(t7, v31)
        end
    end

    return t7
end

function self.canPreviewUpgradeBlock(p18, p19, p20, p21) -- line: 267
    -- upvalues: DefenderScannerUtil (copy)
    if p18:isLocalTeamScannerBlock(p19) and DefenderScannerUtil.getShopBlockType(p19.Name) == p21 then
        return DefenderScannerUtil.getNextUpgradeBlockType(p19.Name) == p20
    end

    return false
end

function self.isLocalTeamScannerBlock(_, p23) -- line: 276
    -- upvalues: ClientStore (copy)
    local PlacedByUserId = p23:GetAttribute("PlacedByUserId")

    if PlacedByUserId == nil or PlacedByUserId == 0 then
        return false
    end

    local myTeam = ClientStore:getState().Game.myTeam

    if not myTeam then
        return false
    end

    return myTeam.members[PlacedByUserId] ~= nil or myTeam.members[tostring(PlacedByUserId)] ~= nil
end

function self.tryPerformScannerAction(p24) -- line: 293
    -- upvalues: KnitClient2 (copy), DefenderScannerMode (copy), DefenderSchematicColors (copy)
    if p24.currentHighlightedBlockType == nil then
        return false
    end

    local v33 = p24:canPerformCurrentAction()

    KnitClient2.Controllers.DefenderKitController:changeSchematicBlockColor(p24.currentHighlightedPosition, if v33 then DefenderSchematicColors.click else DefenderSchematicColors.error)

    local currentMode = p24.currentMode

    if currentMode == DefenderScannerMode.UPGRADE and p24.heldUpgradeSourceBlockType == nil then
        p24.heldUpgradeSourceBlockType = p24.currentHighlightedBlockType
    end

    local v34 = KnitClient2.Controllers.DefenderKitController:requestScannerAction(p24.currentHighlightedPosition, currentMode, if currentMode == DefenderScannerMode.UPGRADE then p24.heldUpgradeSourceBlockType else nil)

    if v34 then
        p24:playScannerActionSound(currentMode)
        p24:hideCustomVisuals()
    end

    return v34
end

function self.playScannerActionSound(_, p26) -- line: 310
    -- upvalues: AudioManager (copy), DefenderScannerMode (copy), GameSound (copy)
    if p26 == DefenderScannerMode.REFUND then
        AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP)
    elseif p26 == DefenderScannerMode.UPGRADE then
        AudioManager:playAudio(GameSound.GENERIC_BLOCK_PLACE)
    end
end

function self.canPerformCurrentAction(p27) -- line: 317
    -- upvalues: KnitClient2 (copy), Players (copy), DefenderScannerMode (copy), InventoryUtil (copy)
    if p27.currentHighlightedBlockType == nil then
        return false
    end

    if p27.currentMode == DefenderScannerMode.PLACE then
        return KnitClient2.Controllers.DefenderKitController:canPlayerAffordBlockAtPosition(p27.currentHighlightedPosition)
    end

    if p27.currentMode ~= DefenderScannerMode.UPGRADE or p27.currentHighlightedBlockType == nil then
        if p27.currentMode == DefenderScannerMode.REFUND then
            return p27.currentHighlightedBlockType ~= nil
        end

        return false
    end

    if p27.currentActionCost then
        return InventoryUtil.hasEnough(Players.LocalPlayer, p27.currentActionCost.currency, p27.currentActionCost.price)
    end

    return false
end

function self.createTestPart(_, p29, p30) -- line: 332
    -- upvalues: make (copy), Workspace (copy)
    local v35 = make("Part", {
        Size = Vector3.new(1, 1, 1),
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Parent = Workspace,
        Color = p30,
        Material = Enum.Material.Neon,
        Position = p29
    })

    task.delay(2, function() -- line: 344
        -- upvalues: v35 (copy)
        v35:Destroy()
    end)
end

function self.updateCustomVisuals(p31, p32, p33, p34, p35, p36) -- line: 348
    -- upvalues: BlockEngine (copy), KnitClient2 (copy)
    p31:updateCustomBlockHighlights(p32, p36 or { p33 })
    KnitClient2.Controllers.DefenderPopupController:updatePopup(p32, p33, p34)
    p31.currentHighlightedPosition = BlockEngine:getBlockPosition(p33)
    p31.currentHighlightedBlockType = p35 or p32

    if (if p34 == nil then p34 else p34.price) ~= nil and p34.currency ~= nil then
        p31.currentActionCost = {
            price = p34.price,
            currency = p34.currency
        }
    else
        p31.currentActionCost = nil
    end
end

function self.hideCustomVisuals(p37) -- line: 366
    -- upvalues: KnitClient2 (copy)
    p37:hideCustomBlockHighlight()
    KnitClient2.Controllers.DefenderPopupController:hidePopup()
    p37.currentHighlightedPosition = Vector3.new()
    p37.currentHighlightedBlockType = nil
    p37.currentActionCost = nil
end

function self.onEnable(p38, _, _) -- line: 373
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), DefenderScannerMode (copy)
    local v36 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.PAINT_SHOTGUN_IDLE, {
        looped = true
    })

    p38.maid:GiveTask(function() -- line: 377
        -- upvalues: v36 (copy)
        if v36 ~= nil then
            v36:Stop()
        end
    end)
    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_HOLD, {
        looped = true,
        keepEnabledOnUnequipItem = false
    })
    p38:setMode(DefenderScannerMode.PLACE)
    p38:mountModeBar()
    p38:bindModeSwapAction()
    p38:updateSchematicModeView()
    p38:bindHeldActionLoop()
    p38.maid:GiveTask(function() -- line: 393
        -- upvalues: p38 (copy), Flamework (copy), KnitClient2 (copy)
        p38:stopHeldActionLoop()
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("DefenderScannerModeBar")
        KnitClient2.Controllers.DefenderKitController:setSchematicBlocksQueryable(false)
        KnitClient2.Controllers.DefenderKitController:setSchematicBlocksVisible(true)
    end)
end

function self.onDisable(p41) -- line: 400
    p41:hideCustomVisuals()
    p41.maid:DoCleaning()
end

function self.isRelevantItem(_, p43) -- line: 404
    -- upvalues: ItemType (copy)
    return p43.itemType == ItemType.DEFENSE_SCANNER
end

function self.mountModeBar(p44) -- line: 407
    -- upvalues: Flamework (copy), DefenderScannerUtil (copy), DefenderScannerModeBarBase (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "DefenderScannerModeBar",
        app = DefenderScannerModeBarBase
    }, {
        ChangeMode = function(p45) -- ChangeMode | line: 412
            -- upvalues: p44 (copy)
            return p44:changeMode(p45)
        end,
        ChangeNextMode = function() -- ChangeNextMode | line: 415
            -- upvalues: p44 (copy)
            return p44:changeNextMode()
        end,
        Modes = DefenderScannerUtil.ScannerModes
    })
end

function self.bindModeSwapAction(p46) -- line: 421
    -- upvalues: Flamework (copy)
    p46.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "ItemPrimary",
        actionId = "change-defender-scanner-mode",
        boundFunction = function(_, p48) -- boundFunction | line: 425
            -- upvalues: p46 (copy)
            if p48 == Enum.UserInputState.Begin then
                p46:changeNextMode()
            end
        end
    }))
end

function self.changeMode(p49, p50) -- line: 432
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p50 == p49.currentMode then
        return nil
    end

    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.WIZARD_ABILITY_SWITCH)
    p49:setMode(p50)
end

function self.changeNextMode(p51) -- line: 439
    -- upvalues: DefenderScannerUtil (copy)
    p51:changeMode(DefenderScannerUtil.getNextMode(p51.currentMode))
end

function self.setMode(p52, p53) -- line: 442
    -- upvalues: ClientStore (copy)
    p52.currentMode = p53
    p52.heldUpgradeSourceBlockType = nil
    p52:hideCustomVisuals()
    p52:updateSchematicModeView()
    ClientStore:dispatch({
        type = "KitDefenderScannerSetMode",
        mode = p53
    })
    task.defer(function() -- line: 451
        -- upvalues: p52 (copy)
        if p52:isEnabled() then
            p52:refreshCurrentTarget()
        end
    end)
end

function self.bindHeldActionLoop(p54) -- line: 457
    -- upvalues: UserInputService (copy)
    p54.maid:GiveTask(UserInputService.InputBegan:Connect(function(p55) -- line: 458
        -- upvalues: p54 (copy)
        if not p54:isInputAttackEquivalent(p55) then
            return nil
        end

        p54:startHeldActionLoop()
    end))
    p54.maid:GiveTask(UserInputService.InputEnded:Connect(function(p56) -- line: 464
        -- upvalues: p54 (copy)
        if not p54:isInputAttackEquivalent(p56) then
            return nil
        end

        p54:stopHeldActionLoop()
    end))
end

function self.startHeldActionLoop(p57) -- line: 471
    -- upvalues: v2 (copy)
    if p57.isHoldingActionInput then
        return nil
    end

    p57.isHoldingActionInput = true
    p57.holdActionLoopId += 1

    local holdActionLoopId = p57.holdActionLoopId

    task.spawn(function() -- line: 478
        -- upvalues: p57 (copy), holdActionLoopId (copy), v2 (copy)
        task.wait(0.5)

        while p57.isHoldingActionInput and p57.holdActionLoopId == holdActionLoopId and p57:isEnabled() do
            if p57:refreshCurrentTarget() then
                p57:tryPerformScannerAction()
            end

            task.wait(v2)
        end
    end)
end

function self.stopHeldActionLoop(p58) -- line: 488
    p58.isHoldingActionInput = false
    p58.holdActionLoopId += 1
    p58.heldUpgradeSourceBlockType = nil
end

function self.updateSchematicModeView(p59) -- line: 493
    -- upvalues: KnitClient2 (copy), DefenderScannerMode (copy)
    local v39 = p59.currentMode == DefenderScannerMode.PLACE

    KnitClient2.Controllers.DefenderKitController:setSchematicBlocksVisible(v39)
    KnitClient2.Controllers.DefenderKitController:setSchematicBlocksQueryable(v39)
end

function self.updateCustomBlockHighlights(p60, p61, p62) -- line: 498
    -- upvalues: KnitClient2 (copy), Players (copy), Workspace (copy), BedwarsShop (copy), getItemMeta (copy), ItemType (copy)
    local v40
    local v41 = p61

    if p61 == ItemType.WOOL_WHITE then
        local v42 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v42 then
            v40 = BedwarsShop.getTeamWoolById(v42.id) or ItemType.WOOL_WHITE
            v41 = v40
        end
    end

    local block = getItemMeta(v41).block

    if block ~= nil then
        block = block.greedyMesh

        if block ~= nil then
            block = block.textures
        end
    end

    if not block then
        p60:hideCustomBlockHighlight()

        return nil
    end

    local n1 = 0
    local v43 = false

    while true do
        if v43 then
            n1 += 1
        else
            v43 = true
        end

        if n1 < #p62 then
            local v44 = p60:getCustomBlockHighlight(n1)

            p60:applyCustomBlockHighlightTextures(v44, block)
            v44:PivotTo(CFrame.new(p62[n1 + 1]))
            continue
        end

        break
    end

    local v45 = #p62
    local v46 = false

    while true do
        if v46 then
            v45 += 1
        else
            v46 = true
        end

        if v45 < #p60.customBlockHighlights then
            p60.customBlockHighlights[v45 + 1]:PivotTo(Workspace:GetPivot())
            continue
        end

        break
    end
end

function self.getCustomBlockHighlight(p63, p64) -- line: 550
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    while #p63.customBlockHighlights <= p64 do
        local clone = ReplicatedStorage.Assets.Misc.DefenderCustomBlockHighlight:Clone()

        clone.Parent = Workspace
        table.insert(p63.customBlockHighlights, clone)
    end

    return p63.customBlockHighlights[p64 + 1]
end

function self.applyCustomBlockHighlightTextures(_, p66, p67) -- line: 558
    if #p67 == 1 then
        p66.Top.Texture = p67[1]
        p66.Bottom.Texture = p67[1]
        p66.Left.Texture = p67[1]
        p66.Front.Texture = p67[1]
        p66.Right.Texture = p67[1]
        p66.Back.Texture = p67[1]
    else
        p66.Top.Texture = p67[1]
        p66.Bottom.Texture = p67[2]
        p66.Left.Texture = p67[3]
        p66.Front.Texture = p67[4]
        p66.Right.Texture = p67[5]
        p66.Back.Texture = p67[6]
    end
end

function self.hideCustomBlockHighlight(p68) -- line: 575
    -- upvalues: Workspace (copy)
    local customBlockHighlights = p68.customBlockHighlights

    local function v47(p69) -- line: 577
        -- upvalues: Workspace (copy)
        p69:PivotTo(Workspace:GetPivot())
    end

    for v48, v49 in customBlockHighlights do
        local _ = v48 - 1

        v49:PivotTo(Workspace:GetPivot())
    end
end

KnitClient.CreateController(self.new())

return nil
