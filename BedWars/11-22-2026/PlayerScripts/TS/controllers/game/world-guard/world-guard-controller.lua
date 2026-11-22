-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, OfflinePlayerUtil = out.DeviceUtil, out.OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2, Signal = src.KnitClient, src.KnitClient, src.Signal
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, Workspace = services.ContextActionService, services.Players, services.Workspace
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local RegionHighlight = RuntimeLib.import(script, script.Parent.Parent, "worldedit", "region-highlight").RegionHighlight
local WorldToolPositionHUD = RuntimeLib.import(script, script.Parent.Parent, "worldedit", "worldedit-position-hud").WorldToolPositionHUD
local WorldGuardRegionNametag = RuntimeLib.import(script, script.Parent, "world-guard-region-billboard").WorldGuardRegionNametag
local mouse_decal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images").ui.common.input.mouse_decal
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 42
        return "WorldGuardController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 48
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 52
    -- upvalues: Signal (copy), Maid (copy), HandKnitController (copy), default2 (copy)
    HandKnitController.constructor(p1)
    p1.Name = "WorldGuardController"
    p1.worldGuardRemotes = default2.Client:GetNamespace("WorldGuard")
    p1.contextActionMaid = Maid.new()
    p1.positionHudMaid = Maid.new()
    p1.positionHUDTree = nil
    p1.regionUpdateSignal = Signal.new()
    p1.modifyingPos1 = false
    p1.modifyingPos2 = false
    p1.modifyingRegionId = nil
    p1.pos1 = nil
    p1.temporaryPos1Highlight = nil
    p1.regionBlockCoordMap = {}
    p1.regionAllowListMap = {}
    p1.allRegionHighlightMap = {}
    p1.regionPartMap = {}
    p1.regionPromptMap = {}
    p1.regionNametagVisibilityMap = {}
end

function self.KnitStart(p2) -- line: 72
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
    p2.worldGuardRemotes:Get("RegionUpdate"):Connect(function(p3) -- line: 76
        -- upvalues: p2 (copy)
        if not p2.regionAllowListMap[p3.regionId] then
            p2.regionAllowListMap[p3.regionId] = {}
        end

        local t4 = {
            blockPos1 = p3.blockPos1,
            blockPos2 = p3.blockPos2
        }

        p2.regionBlockCoordMap[p3.regionId] = t4
        p2.regionUpdateSignal:Fire(p3.regionId, t4)
    end)
    p2.regionUpdateSignal:Connect(function(p4, p5) -- line: 93
        -- upvalues: p2 (copy)
        p2:updateRegionHighlights(p4, p5)
        p2:updatePromptAndNametag(p4, p5)

        if p2:isEnabled() then
            p2:displayPositionHUD(p4, p5)
        end
    end)
    p2.worldGuardRemotes:Get("BulkUpdateRegions"):Connect(function(p6) -- line: 104
        -- upvalues: p2 (copy)
        local function v4(p7) -- line: 106
            -- upvalues: p2 (copy)
            local t5 = {
                blockPos1 = Vector3.new(p7.blockPos1.x, p7.blockPos1.y, p7.blockPos1.z),
                blockPos2 = Vector3.new(p7.blockPos2.x, p7.blockPos2.y, p7.blockPos2.z)
            }

            p2.regionBlockCoordMap[p7.regionId] = t5

            local regionAllowListMap = p2.regionAllowListMap
            local regionId = p7.regionId
            local t6 = {}

            for _, v6 in p7.addedPlayers do
                t6[v6] = true
            end

            regionAllowListMap[regionId] = t6
            p2:updateRegionHighlights(p7.regionId, t5)
            p2:updatePromptAndNametag(p7.regionId, t5)
        end

        for v7, v8 in p6 do
            v4(v8, v7 - 1, p6)
        end
    end)
    p2.worldGuardRemotes:Get("RegionDeleted"):Connect(function(p8) -- line: 131
        -- upvalues: p2 (copy)
        p2:deleteRegion(p8.regionId)
    end)
    p2.worldGuardRemotes:Get("PlayerAdded"):Connect(function(p9) -- line: 136
        -- upvalues: p2 (copy)
        local regionId, userId = p9.regionId, p9.userId
        local v9 = p2.regionAllowListMap[regionId] or {}

        v9[userId] = true
        p2.regionAllowListMap[regionId] = v9
    end)
    p2.worldGuardRemotes:Get("PlayerRemoved"):Connect(function(p10) -- line: 143
        -- upvalues: p2 (copy)
        local regionId, userId = p10.regionId, p10.userId
        local v10 = p2.regionAllowListMap[regionId]

        if v10 ~= nil then
            v10[userId] = nil
        end
    end)
end

function self.isRelevantItem(_, p12) -- line: 152
    -- upvalues: ItemType (copy)
    return p12.itemType == ItemType.WORLD_GUARD_WAND
end

function self.onEnable(p13, _) -- line: 155
    -- upvalues: Flamework (copy), BlockEngine (copy), BlockSelectorMode (copy), KnitClient2 (copy), ContextActionService (copy), ClientBlockEngine (copy), BLOCK_SIZE (copy), RegionHighlight (copy)
    if not KnitClient2.Controllers.GamemodeController:isLocalPlayerInCreativeMode() then
        return nil
    end

    local allRegionHighlightMap = p13.allRegionHighlightMap

    local function v11(p15) -- line: 160
        p15.pos1:enable()
        p15.pos2:enable()
        p15.overall:enable()
    end

    for _, v12 in allRegionHighlightMap do
        v12.pos1:enable()
        v12.pos2:enable()
        v12.overall:enable()
    end

    local regionPromptMap = p13.regionPromptMap

    local function v13(p16) -- line: 169
        p16.Enabled = true

        return p16.Enabled
    end

    for _, v14 in regionPromptMap do
        v14.Enabled = true

        local _ = v14.Enabled
    end

    local regionNametagVisibilityMap = p13.regionNametagVisibilityMap

    local function v15(p17) -- line: 177
        return p17(true)
    end

    for _, v16 in regionNametagVisibilityMap do
        v16(true)
    end

    ContextActionService:BindActionAtPriority("world-guard-wand-left-click", function(_, p19, _) -- line: 183
        -- upvalues: p13 (copy), Flamework (copy), BlockEngine (copy), BlockSelectorMode (copy), ClientBlockEngine (copy), BLOCK_SIZE (copy), RegionHighlight (copy)
        if p19 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        local v17 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT)

        if if v17 == nil then v17 else v17.target then
            local target = v17.target

            if BlockEngine:getStore():getBlockAt(target.blockRef.blockPosition) then
                local blockPosition = target.blockRef.blockPosition
                local v18, v19

                if p13:isInAnyRegion(blockPosition) then
                    v18 = p13:isPos1CornerOfExistingRegion(blockPosition)
                    v19 = p13:isPos2CornerOfExistingRegion(blockPosition)
                end

                local v20 = p13.modifyingPos1 and p13.modifyingRegionId

                if v20 ~= "" and v20 then
                    p13.worldGuardRemotes:Get("SetPosition1"):CallServer(p13.modifyingRegionId, blockPosition)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                        message = "[WG]: POS1 of region " .. p13.modifyingRegionId .. " moved to " .. tostring(blockPosition)
                    })
                    p13.modifyingPos1 = false
                    p13.modifyingRegionId = nil

                    return nil
                end

                local v21 = p13.modifyingPos2 and p13.modifyingRegionId

                if v21 ~= "" and v21 then
                    p13.worldGuardRemotes:Get("SetPosition2"):CallServer(p13.modifyingRegionId, blockPosition)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                        message = "[WG]: POS2 of region " .. p13.modifyingRegionId .. " moved to " .. tostring(blockPosition)
                    })
                    p13.modifyingPos2 = false
                    p13.modifyingRegionId = nil

                    return nil
                end

                if v18 == "" or not v18 then
                    if v19 == "" or not v19 then
                        if p13.pos1 then
                            p13.worldGuardRemotes:Get("CreateRegion"):CallServer(p13.pos1, blockPosition)
                            p13.pos1 = nil

                            local temporaryPos1Highlight = p13.temporaryPos1Highlight

                            if temporaryPos1Highlight ~= nil then
                                temporaryPos1Highlight:destroy()
                            end

                            p13.temporaryPos1Highlight = nil
                        else
                            p13.pos1 = blockPosition
                            p13.temporaryPos1Highlight = RegionHighlight.new(BlockEngine:getWorldPosition(blockPosition), BlockEngine:getWorldPosition(blockPosition), {
                                name = "TempHighlightPos1",
                                selectionBox = {
                                    Transparency = 0,
                                    LineThickness = 0.06,
                                    Color3 = Color3.fromRGB(255, 227, 77),
                                    SurfaceColor3 = Color3.fromRGB(209, 186, 59)
                                },
                                extraSizeIncrement = BLOCK_SIZE + 0.01
                            })
                        end
                    else
                        p13.modifyingPos2 = true
                        p13.modifyingRegionId = v19
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                            message = "[WG]: Moving POS2 of region " .. p13.modifyingRegionId
                        })
                    end
                else
                    p13.modifyingPos1 = true
                    p13.modifyingRegionId = v18
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                        message = "[WG]: Moving POS1 of region " .. p13.modifyingRegionId
                    })
                end
            end

            return nil
        end

        return Enum.ContextActionResult.Pass
    end, false, 5000, Enum.UserInputType.MouseButton1, Enum.KeyCode.ButtonR2, Enum.UserInputType.Touch)
    p13.contextActionMaid:GiveTask(function() -- line: 282
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("world-guard-wand-left-click")
    end)
end

function self.onDisable(p21) -- line: 286
    p21.contextActionMaid:DoCleaning()
    p21.modifyingPos1 = false
    p21.modifyingPos2 = false
    p21.modifyingRegionId = nil
    p21.pos1 = nil

    local temporaryPos1Highlight = p21.temporaryPos1Highlight

    if temporaryPos1Highlight ~= nil then
        temporaryPos1Highlight:destroy()
    end

    p21.temporaryPos1Highlight = nil
    p21.positionHudMaid:DoCleaning()

    local allRegionHighlightMap = p21.allRegionHighlightMap

    local function v22(p22) -- line: 303
        p22.pos1:disable()
        p22.pos2:disable()
        p22.overall:disable()
    end

    for _, v23 in allRegionHighlightMap do
        v23.pos1:disable()
        v23.pos2:disable()
        v23.overall:disable()
    end

    local regionPromptMap = p21.regionPromptMap

    local function v24(p23) -- line: 312
        p23.Enabled = false

        return p23.Enabled
    end

    for _, v25 in regionPromptMap do
        v25.Enabled = false

        local _ = v25.Enabled
    end

    local regionNametagVisibilityMap = p21.regionNametagVisibilityMap

    local function v26(p24) -- line: 320
        return p24(false)
    end

    for _, v27 in regionNametagVisibilityMap do
        v27(false)
    end
end

function self.requestRenameRegion(p25, p26, p27) -- line: 327
    return (p25.worldGuardRemotes:Get("RequestRenameRegion"):CallServer(p26, p27))
end

function self.requestAddPlayer(p28, p29, p30) -- line: 331
    return (p28.worldGuardRemotes:Get("RequestAddPlayer"):CallServer(p29, p30))
end

function self.requestRemovePlayer(p31, p32, p33) -- line: 335
    return (p31.worldGuardRemotes:Get("RequestRemovePlayer"):CallServer(p32, p33))
end

function self.requestRegionDeletion(p34, p35) -- line: 339
    return (p34.worldGuardRemotes:Get("RequestDeleteRegion"):CallServer(p35))
end

function self.openRegionMenu(p36, p37) -- line: 343
    -- upvalues: Flamework (copy), OfflinePlayerUtil (copy), v1 (copy), BedwarsAppIds (copy)
    local v28 = p36.regionAllowListMap[p37]

    if v28 == nil then
        v28 = {}
    end

    local v29 = v1.keys(v28)

    if #v29 > 0 then
        OfflinePlayerUtil.getOfflinePlayersByUserIds(v29):andThen(function(p38) -- line: 354
            -- upvalues: p37 (copy), Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.WORLD_GUARD_MENU, {
                RegionId = p37,
                AddedOfflinePlayers = p38
            })
        end)
    else
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.WORLD_GUARD_MENU, {
            RegionId = p37,
            AddedOfflinePlayers = {}
        })
    end
end

function self.isInAnyRegion(p39, p40) -- line: 368
    -- upvalues: v1 (copy)
    local v30

    for v31, v32 in (v1.entries(p39.regionBlockCoordMap)) do
        local _ = v31 - 1

        if p39:isInRegion(v32[1], p40) == true then
            v30 = v32
            break
        end

        v30 = nil
    end

    return v30 ~= nil
end

function self.isInRegion(p41, p42, p43) -- line: 385
    local v33 = p41.regionBlockCoordMap[p42]

    if not v33 then
        return false
    end

    local blockPos1, blockPos2 = v33.blockPos1, v33.blockPos2
    local v34 = math.min(blockPos1.X, blockPos2.X)
    local v35 = math.max(blockPos1.X, blockPos2.X)
    local v36 = math.min(blockPos1.Y, blockPos2.Y)
    local v37 = math.max(blockPos1.Y, blockPos2.Y)
    local v38 = math.min(blockPos1.Z, blockPos2.Z)
    local v39 = math.max(blockPos1.Z, blockPos2.Z)
    local v40 = v34 <= p43.X
    local v41 = p43.X <= v35
    local v42 = v36 <= p43.Y
    local v43 = p43.Y <= v37
    local v44 = v38 <= p43.Z
    local v45 = p43.Z <= v39

    return v40 and v41 and v42 and v43 and v44 and v45
end

function self.isPos1CornerOfExistingRegion(p44, p45) -- line: 409
    -- upvalues: v1 (copy)
    local v46

    for v47, v48 in (v1.entries(p44.regionBlockCoordMap)) do
        local _ = v47 - 1
        local _ = v48[1]

        if v48[2].blockPos1 == p45 == true then
            v46 = v48
            break
        end

        v46 = nil
    end

    if v46 ~= nil then
        v46 = v46[1]
    end

    return v46
end

function self.isPos2CornerOfExistingRegion(p46, p47) -- line: 431
    -- upvalues: v1 (copy)
    local v49

    for v50, v51 in (v1.entries(p46.regionBlockCoordMap)) do
        local _ = v50 - 1
        local _ = v51[1]

        if v51[2].blockPos2 == p47 == true then
            v49 = v51
            break
        end

        v49 = nil
    end

    if v49 ~= nil then
        v49 = v49[1]
    end

    return v49
end

function self.getCenterPositionOfRegion(_, p49, p50) -- line: 453
    return (Vector3.new((p49.X + p50.X) / 2, (p49.Y + p50.Y) / 2, (p49.Z + p50.Z) / 2))
end

function self.deleteRegion(p51, p52) -- line: 456
    p51.regionBlockCoordMap[p52] = nil

    local v55 = p51.allRegionHighlightMap[p52]

    if v55 then
        v55.pos1:destroy()
        v55.pos2:destroy()
        v55.overall:destroy()
        p51.allRegionHighlightMap[p52] = nil
    end

    local v56 = p51.regionPartMap[p52]

    if v56 ~= nil then
        v56:Destroy()
    end

    p51.regionPartMap[p52] = nil
    p51.regionPromptMap[p52] = nil
    p51.regionNametagVisibilityMap[p52] = nil
    p51.positionHudMaid:DoCleaning()
    p51.regionAllowListMap[p52] = nil
end

function self.displayPositionHUD(p53, p54, p55) -- line: 491
    -- upvalues: default (copy), src2 (copy), Players (copy), WorldToolPositionHUD (copy)
    local blockPos1, blockPos2 = p55.blockPos1, p55.blockPos2
    local v63 = Vector3.new(math.abs(blockPos1.X - blockPos2.X), math.abs(blockPos1.Y - blockPos2.Y), (math.abs(blockPos1.Z - blockPos2.Z)))

    if p53.positionHUDTree then
        src2.update(p53.positionHUDTree, src2.createElement(WorldToolPositionHUD, {
            Label = "[World Guard] Region " .. p54,
            Pos1Color = Color3.fromRGB(255, 227, 77),
            Pos2Color = Color3.fromRGB(66, 201, 219),
            SizeColor = Color3.fromRGB(255, 115, 176),
            Pos1 = blockPos1,
            Pos2 = blockPos2,
            Size = v63
        }))
    else
        local v64 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v64 then
            default.Warn("WorldGuardController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return nil
        end

        p53.positionHUDTree = src2.mount(src2.createElement(WorldToolPositionHUD, {
            Label = "[World Guard] Region " .. p54,
            Pos1Color = Color3.fromRGB(255, 227, 77),
            Pos2Color = Color3.fromRGB(66, 201, 219),
            SizeColor = Color3.fromRGB(255, 115, 176),
            Pos1 = blockPos1,
            Pos2 = blockPos2,
            Size = v63
        }), v64)
        p53.positionHudMaid:GiveTask(function() -- line: 521
            -- upvalues: p53 (copy), src2 (copy)
            if p53.positionHUDTree then
                src2.unmount(p53.positionHUDTree)
                p53.positionHUDTree = nil
            end
        end)
    end
end

function self.updateRegionHighlights(p56, p57, p58) -- line: 529
    -- upvalues: BlockEngine (copy), BLOCK_SIZE (copy), RegionHighlight (copy), mouse_decal (copy)
    local v65 = BlockEngine:getWorldPosition(p58.blockPos1)
    local v66 = BlockEngine:getWorldPosition(p58.blockPos2)
    local v67 = p56.allRegionHighlightMap[p57]

    if v67 then
        v67.pos1:updateRegion(v65, v65)
        v67.pos2:updateRegion(v66, v66)
        v67.overall:updateRegion(v65, v66)
    else
        local v68 = RegionHighlight.new(v65, v65, {
            selectionBox = {
                Transparency = 0,
                LineThickness = 0.06,
                Color3 = Color3.fromRGB(255, 227, 77),
                SurfaceColor3 = Color3.fromRGB(209, 186, 59)
            },
            decalTexture = mouse_decal,
            extraSizeIncrement = BLOCK_SIZE + 0.01,
            name = "WorldGuardHighlightPos1_" .. p57
        })
        local v69 = RegionHighlight.new(v66, v66, {
            selectionBox = {
                Transparency = 0,
                LineThickness = 0.06,
                Color3 = Color3.fromRGB(66, 201, 219),
                SurfaceColor3 = Color3.fromRGB(48, 150, 163)
            },
            decalTexture = mouse_decal,
            extraSizeIncrement = BLOCK_SIZE + 0.01,
            name = "WorldGuardHighlightPos2_" .. p57
        })
        local v70 = RegionHighlight.new(v65, v66, {
            selectionBox = {
                Transparency = 0,
                LineThickness = 0.06,
                Color3 = Color3.fromRGB(255, 115, 176),
                SurfaceColor3 = Color3.fromRGB(189, 74, 122)
            },
            extraSizeIncrement = BLOCK_SIZE,
            name = "WorldGuardHighlightRegion_" .. p57
        })

        if p56:isEnabled() then
            v68:enable()
            v69:enable()
            v70:enable()
        else
            v68:disable()
            v69:disable()
            v70:disable()
        end

        p56.allRegionHighlightMap[p57] = {
            pos1 = v68,
            pos2 = v69,
            overall = v70
        }
    end
end

function self.updatePromptAndNametag(p59, p60, p61) -- line: 592
    -- upvalues: BlockEngine (copy), DeviceUtil (copy), KnitClient2 (copy), make (copy), src2 (copy), Players (copy), Workspace (copy), WorldGuardRegionNametag (copy)
    local v71 = p59:getCenterPositionOfRegion(BlockEngine:getWorldPosition(p61.blockPos1), (BlockEngine:getWorldPosition(p61.blockPos2)))
    local v72 = p59.regionPartMap[p60]

    if v72 then
        v72:PivotTo(CFrame.new(v71))
    else
        local v73 = make("Part", {
            Size = Vector3.new(1, 1, 1),
            Anchored = true,
            CanCollide = false,
            CanTouch = false,
            CanQuery = false,
            Transparency = 1,
            Name = "WorldGuardRegion_" .. p60,
            Color = Color3.fromRGB(255, 115, 176),
            CFrame = CFrame.new(v71),
            Parent = Workspace
        })

        p59.regionPartMap[p60] = v73

        local v74 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Configure Region",
            HoldDuration = 0,
            RequiresLineOfSight = false,
            MaxActivationDistance = 14,
            ObjectText = "ID: " .. p60,
            Parent = v73,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        v74.Triggered:Connect(function(p62) -- line: 626
            -- upvalues: p59 (copy), p60 (copy), Players (copy)
            if p62 ~= Players.LocalPlayer then
                return nil
            end

            p59:openRegionMenu(p60)
        end)
        v74.Enabled = p59:isEnabled()
        p59.regionPromptMap[p60] = v74

        local v75, v76 = src2.createBinding(p59:isEnabled())

        src2.mount(src2.createElement(WorldGuardRegionNametag, {
            regionId = p60,
            adornee = v73,
            visible = v75
        }), v73)
        p59.regionNametagVisibilityMap[p60] = v76
        v74.PromptHidden:Connect(function() -- line: 647
            -- upvalues: p59 (copy), v76 (copy)
            v76(p59:isEnabled())
        end)
        v74.PromptShown:Connect(function() -- line: 651
            -- upvalues: v76 (copy)
            v76(false)
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
