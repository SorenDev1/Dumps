-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConfettiGroup, ConstraintType, IndicatorUIType, WatchCollectionTag = out.ConfettiGroup, out.ConstraintType, out.IndicatorUIType, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, TweenService, Workspace = services.CollectionService, services.Players, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local TutorialType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "tutorial-type").TutorialType
local BaseTutorialController = RuntimeLib.import(script, script.Parent, "base-tutorial-controller").BaseTutorialController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "BeginnerTutorialController"
    end,
    __index = BaseTutorialController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: TutorialType (copy), BaseTutorialController (copy)
    BaseTutorialController.constructor(p1, TutorialType.BEGINNER)
    p1.Name = "BeginnerTutorialController"
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: BaseTutorialController (copy)
    BaseTutorialController.KnitStart(p2)
end

function self.assignSectionGuides(p3, p4) -- line: 53
    -- upvalues: Flamework (copy), KnitClient (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), AbilityId (copy), GamePlayerUtil (copy)
    local v3 = Maid.new()
    local v4 = GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()

    if v4 == "" or not v4 then
        warn("Player has no team, cannot start tutorial.")
    elseif p4 == "generator" then
        local Tagged = CollectionService:GetTagged(v4 .. "_TeamOreGenerator")

        local function v5(p5) -- line: 64
            -- upvalues: p3 (copy), v3 (copy), make (copy)
            local PrimaryPart = p5.PrimaryPart

            if not PrimaryPart then
                warn("TeamOreGenerator model has no primary part")

                return nil
            end

            local v7 = p3:setupArrowBeam((make("Attachment", {
                Position = Vector3.new(0, -6, 0),
                Parent = PrimaryPart
            })))

            v3:GiveTask(function() -- line: 76
                -- upvalues: v7 (copy)
                v7:DoCleaning()
            end)
        end

        for v8, v9 in Tagged do
            v5(v9, v8 - 1, Tagged)
        end

        for v10, v11 in (CollectionService:GetTagged("team-ore-gen-drop:" .. v4)) do
            local _ = v10 - 1

            v3:GiveTask(p3:createHighlight(v11, {
                name = "ItemDropHighlight"
            }))
        end
    elseif p4 == "shop" then
        local v12 = KnitClient.Controllers.ShopkeeperController:getShopkeeperModel("item_shop", v4)

        if v12 then
            local v13 = p3:createHighlight(v12, {
                name = "ItemShopkeeperHighlight"
            })
            local v14 = p3:setupArrowBeam((make("Attachment", {
                Parent = v12.PrimaryPart
            })))

            v3:GiveTask(function() -- line: 105
                -- upvalues: v14 (copy)
                v14:DoCleaning()
            end)
            v3:GiveTask(function() -- line: 108
                -- upvalues: v13 (copy)
                v13:Destroy()
            end)
        end

        v3:GiveTask(function() -- line: 112
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.BEDWARS_ITEM_SHOP)
        end)
    elseif p4 == "block" then
        p3:highlightWoolHotbarSlot()

        local v15 = ClientStore.changed:connect(function(p6, p7) -- line: 119
            -- upvalues: p3 (copy)
            if p6.Inventory.observedInventory.hotbar ~= p7.Inventory.observedInventory.hotbar then
                p3:highlightWoolHotbarSlot()
            end
        end)

        v3:GiveTask(function() -- line: 124
            -- upvalues: v15 (copy), Players (copy)
            v15:disconnect()
            Players.LocalPlayer:SetAttribute("TutorialHighlightedSlot", nil)
        end)
    elseif p4 == "bed" then
        local Tagged = CollectionService:GetTagged("bed:" .. v4)

        local function v16(p8) -- line: 132
            -- upvalues: p3 (copy), v3 (copy), v4 (copy), make (copy)
            local v18 = p3:setupArrowBeam((make("Attachment", {
                Position = Vector3.new(0, 3, 0),
                Parent = p8
            })))

            v3:GiveTask(function() -- line: 139
                -- upvalues: v18 (copy)
                v18:DoCleaning()
            end)

            local v19 = p3:requestBedLayerPositions(v4)

            if not v19 then
                warn("No positions found for bed")

                return v3
            end

            for _, v20 in v19 do
                local v21 = p3:highlightBlockPosition(v20)

                if not v21 then
                    return v3
                end

                v3:GiveTask(function() -- line: 153
                    -- upvalues: v21 (copy)
                    v21:DoCleaning()
                end)
            end
        end

        for v22, v23 in Tagged do
            v16(v23, v22 - 1, Tagged)
        end
    elseif p4 == "team_upgrades" then
        local v24 = KnitClient.Controllers.ShopkeeperController:getShopkeeperModel("upgrade_shop", v4)

        if v24 then
            local v25 = p3:setupArrowBeam((make("Attachment", {
                Parent = v24.PrimaryPart
            })))

            v3:GiveTask(function() -- line: 170
                -- upvalues: v25 (copy)
                v25:DoCleaning()
            end)

            local v26 = p3:createHighlight(v24, {
                name = "UpgradeShopkeeperHighlight"
            })

            v3:GiveTask(function() -- line: 176
                -- upvalues: v26 (copy)
                v26:Destroy()
            end)

            return v3
        end
    else
        if p4 == "purchase_upgrade" then
            v3:GiveTask(function() -- line: 183
                -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.TEAM_UPGRADE)
            end)

            return v3
        end

        if p4 == "recall" then
            Players.LocalPlayer:SetAttribute("TutorialHighlightedAbility", AbilityId.RECALL)
            v3:GiveTask(function() -- line: 190
                -- upvalues: Players (copy)
                Players.LocalPlayer:SetAttribute("TutorialHighlightedAbility", nil)
            end)

            return v3
        end

        if p4 == "sprint" then
            Players.LocalPlayer:SetAttribute("SprintHighlighted", true)
            v3:GiveTask(function() -- line: 197
                -- upvalues: Players (copy)
                Players.LocalPlayer:SetAttribute("SprintHighlighted", nil)
            end)
        end
    end

    return v3
end

function self.assignTaskGuides(p9, p10) -- line: 204
    -- upvalues: Flamework (copy), ConstraintType (copy), IndicatorUIType (copy), WatchCollectionTag (copy), KnitClient2 (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), TweenService (copy), Workspace (copy), ClientStore (copy), getItemMeta (copy), ItemType (copy), MonsterType (copy), default (copy)
    local v27 = Maid.new()

    if p10 == "place_block" then
        local v28 = p9:getTutorialBlockPosition()

        if v28 then
            local v29 = p9:highlightBlockPosition(v28, true)

            v27:GiveTask(function() -- line: 214
                -- upvalues: v29 (copy)
                if v29 ~= nil then
                    v29:DoCleaning()
                end
            end)
        end
    elseif p10 == "break_block" then
        local v30 = p9:getTutorialBlockPosition()

        if v30 then
            local v31 = p9:highlightBlockPosition(v30, true)

            v27:GiveTask(function() -- line: 228
                -- upvalues: v31 (copy)
                if v31 ~= nil then
                    v31:DoCleaning()
                end
            end)
        end
    elseif p10 == "kill_enemy" then
        v27:GiveTask((WatchCollectionTag("Monster", function(p11) -- line: 237
            -- upvalues: p9 (copy), v27 (copy), make (copy), MonsterType (copy)
            if p11:GetAttribute("MonsterType") ~= MonsterType.PLAYER_DUMMY then
                return nil
            end

            v27:GiveTask((make("Highlight", {
                FillTransparency = 1,
                OutlineTransparency = 0,
                Parent = p11,
                OutlineColor = Color3.fromRGB(255, 69, 105),
                DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            })))

            local v33 = p9:setupArrowBeam(p11.UpperTorso.BodyFrontAttachment)

            v27:GiveTask(function() -- line: 250
                -- upvalues: v33 (copy)
                v33:DoCleaning()
            end)
        end)))
    elseif p10 == "final_kill" then
        v27:GiveTask((WatchCollectionTag("Monster", function(p12) -- line: 258
            -- upvalues: p9 (copy), v27 (copy), make (copy), MonsterType (copy)
            if p12:GetAttribute("MonsterType") ~= MonsterType.PLAYER_DUMMY then
                return nil
            end

            v27:GiveTask((make("Highlight", {
                FillTransparency = 1,
                OutlineTransparency = 0,
                Parent = p12,
                OutlineColor = Color3.fromRGB(255, 69, 105),
                DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            })))

            local v35 = p9:setupArrowBeam(p12.UpperTorso.BodyFrontAttachment)

            v27:GiveTask(function() -- line: 271
                -- upvalues: v35 (copy)
                v35:DoCleaning()
            end)
        end)))
    elseif p10 == "path_to_enemy_bed" then
        p9:highlightMobileAutoBridgeButton(v27)

        local v36 = KnitClient2.Controllers.BedwarsController:getTeamBed("2")

        if v36 then
            local v37 = p9:highlightBridgePath(p9:getGlobalOreGeneratorMidpoint(), v36.Position)

            v27:GiveTask(function() -- line: 283
                -- upvalues: v37 (copy)
                v37:DoCleaning()
            end)

            local v38 = p9:setupArrowBeam((make("Attachment", {
                Position = Vector3.new(0, 1, 0),
                Parent = v36
            })))

            v27:GiveTask(function() -- line: 291
                -- upvalues: v38 (copy)
                v38:DoCleaning()
            end)

            return v27
        end
    else
        if p10 == "equip_axe" then
            p9:highlightSlotWithItem(ItemType.WOOD_AXE)

            local v39 = ClientStore.changed:connect(function(p13, p14) -- line: 299
                -- upvalues: p9 (copy), ItemType (copy)
                if p13.Inventory.observedInventory.hotbar ~= p14.Inventory.observedInventory.hotbar then
                    p9:highlightSlotWithItem(ItemType.WOOD_AXE)
                end
            end)

            v27:GiveTask(function() -- line: 304
                -- upvalues: v39 (copy), Players (copy)
                v39:disconnect()
                Players.LocalPlayer:SetAttribute("TutorialHighlightedSlot", nil)
            end)

            return v27
        end

        if p10 == "equip_pickaxe" then
            p9:highlightSlotWithItem(ItemType.WOOD_PICKAXE)

            local v40 = ClientStore.changed:connect(function(p15, p16) -- line: 312
                -- upvalues: p9 (copy), ItemType (copy)
                if p15.Inventory.observedInventory.hotbar ~= p16.Inventory.observedInventory.hotbar then
                    p9:highlightSlotWithItem(ItemType.WOOD_PICKAXE)
                end
            end)

            v27:GiveTask(function() -- line: 317
                -- upvalues: v40 (copy), Players (copy)
                v40:disconnect()
                Players.LocalPlayer:SetAttribute("TutorialHighlightedSlot", nil)
            end)

            return v27
        end

        if p10 == "equip_sword" then
            p9:highlightSlotWithItem(ItemType.STONE_SWORD)

            local v41 = ClientStore.changed:connect(function(p17, p18) -- line: 325
                -- upvalues: p9 (copy), ItemType (copy)
                if p17.Inventory.observedInventory.hotbar ~= p18.Inventory.observedInventory.hotbar then
                    p9:highlightSlotWithItem(ItemType.STONE_SWORD)
                end
            end)

            v27:GiveTask(function() -- line: 330
                -- upvalues: v41 (copy), Players (copy)
                v41:disconnect()
                Players.LocalPlayer:SetAttribute("TutorialHighlightedSlot", nil)
            end)

            return v27
        end

        if p10 == "break_bed" then
            local v42 = KnitClient2.Controllers.BedwarsController:getTeamBed("2")
            local v43 = if v42 == nil then v42 else v42:WaitForChild("Covers", 3)

            if v43 then
                v27:GiveTask((make("Highlight", {
                    FillTransparency = 1,
                    OutlineTransparency = 0,
                    Parent = v43,
                    OutlineColor = Color3.fromRGB(255, 69, 105),
                    DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                })))
            end

            if v42 then
                local Position = v42:GetPivot().Position
                local v44 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController"):addIndicator({
                    uiType = IndicatorUIType.Custom,
                    uiConfig = {
                        distanceRelativeToPlayer = true,
                        scaleWithAlpha = true,
                        scaleOnFade = false,
                        easeOutOnAppoach = false,
                        color3 = Color3.new(255, 255, 255),
                        template = make("Frame", {
                            Name = "Container",
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromScale(1, 1),
                            Children = {
                                make("ImageLabel", {
                                    Name = "BedIcon",
                                    BackgroundTransparency = 1,
                                    AnchorPoint = Vector2.new(0.5, 1),
                                    Position = UDim2.fromScale(0.5, 0.85),
                                    Size = UDim2.fromScale(0.7, 0.7),
                                    Image = getItemMeta(ItemType.WOOD_AXE).image
                                })
                            }
                        }),
                        transparency = function(_, _, _) -- transparency | line: 377
                            return 0
                        end,
                        onEnterAnimation = function(p22) -- onEnterAnimation | line: 384
                            -- upvalues: TweenService (copy)
                            local PingIcon = p22:FindFirstChild("PingIcon")

                            if PingIcon ~= nil then
                                PingIcon = PingIcon:Clone()
                            end

                            if not PingIcon then
                                return nil
                            end

                            PingIcon.Parent = p22

                            local v45 = TweenService:Create(PingIcon, TweenInfo.new(0.15), {
                                ImageTransparency = 1,
                                Size = UDim2.fromScale(1.5, 1.5)
                            })

                            v45:Play()
                            v45.Completed:Connect(function() -- line: 399
                                -- upvalues: PingIcon (ref), v45 (copy)
                                v45:Destroy()
                                PingIcon:Destroy()
                            end)
                        end
                    },
                    creator = Players.LocalPlayer,
                    attachTo = Position,
                    constraintType = ConstraintType.Constrained
                })

                v27:GiveTask(function() -- line: 409
                    -- upvalues: v44 (copy)
                    v44:destroy()
                end)

                return v27
            end
        else
            if p10 == "collect_diamonds" then
                local Tagged = CollectionService:GetTagged(ItemType.DIAMOND .. "_OreGenerator")

                local function v46(p23) -- line: 417
                    -- upvalues: p9 (copy), v27 (copy), make (copy)
                    local PrimaryPart = p23.PrimaryPart

                    if not PrimaryPart then
                        warn("OreGenerator model has no primary part")

                        return nil
                    end

                    local v48 = p9:setupArrowBeam((make("Attachment", {
                        Position = Vector3.new(0, -6, 0),
                        Parent = PrimaryPart
                    })))

                    v27:GiveTask(function() -- line: 429
                        -- upvalues: v48 (copy)
                        v48:DoCleaning()
                    end)
                end

                for v49, v50 in Tagged do
                    v46(v50, v49 - 1, Tagged)
                end

                return v27
            end

            if p10 == "collect_emeralds" then
                local Tagged = CollectionService:GetTagged(ItemType.EMERALD .. "_OreGenerator")

                local function v51(p24) -- line: 440
                    -- upvalues: p9 (copy), v27 (copy), make (copy)
                    local PrimaryPart = p24.PrimaryPart

                    if not PrimaryPart then
                        warn("OreGenerator model has no primary part")

                        return nil
                    end

                    local v53 = p9:setupArrowBeam((make("Attachment", {
                        Position = Vector3.new(0, -6, 0),
                        Parent = PrimaryPart
                    })))

                    v27:GiveTask(function() -- line: 452
                        -- upvalues: v53 (copy)
                        v53:DoCleaning()
                    end)
                end

                for v54, v55 in Tagged do
                    v51(v55, v54 - 1, Tagged)
                end

                return v27
            end

            if p10 == "path_to_diamond_emerald_gen" then
                p9:highlightMobileAutoBridgeButton(v27)

                local v56 = p9:getGlobalOreGeneratorMidpoint()
                local v57 = make("Part", {
                    Name = "DiamondEmeraldGenMidpoint",
                    Size = Vector3.new(1, 1, 1),
                    Anchored = true,
                    CanCollide = false,
                    Transparency = 1,
                    CFrame = CFrame.new(v56),
                    Parent = Workspace
                })
                local v58 = p9:setupArrowBeam((make("Attachment", {
                    Position = Vector3.new(0, 1, 0),
                    Parent = v57
                })))

                v27:GiveTask(function() -- line: 478
                    -- upvalues: v58 (copy)
                    v58:DoCleaning()
                end)

                local v59 = KnitClient2.Controllers.BedwarsController:getTeamBed("1")

                if v59 then
                    local v60 = p9:highlightBridgePath(v59.Position, v56)

                    v27:GiveTask(function() -- line: 484
                        -- upvalues: v60 (copy)
                        v60:DoCleaning()
                    end)
                end

                v27:GiveTask(v57)

                return v27
            end

            if p10 == "purchase_upgrade" then
                local v61 = p9:highlightTeamUpgradeButton()

                v27:GiveTask(function() -- line: 493
                    -- upvalues: v61 (copy)
                    if v61 ~= nil then
                        v61:DoCleaning()
                    end
                end)

                return v27
            end

            if p10 == "sprint" then
                local function v62(p25) -- line: 502
                    -- upvalues: default (copy)
                    if p25 then
                        default.Client:Get("SprintStart"):SendToServer()
                    else
                        default.Client:Get("SprintStop"):SendToServer()
                    end
                end

                if Players.LocalPlayer:GetAttribute("Sprinting") then
                    default.Client:Get("SprintStart"):SendToServer()
                else
                    default.Client:Get("SprintStop"):SendToServer()
                end

                v27:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Sprinting"):Connect(function() -- line: 510
                    -- upvalues: Players (copy), default (copy)
                    if Players.LocalPlayer:GetAttribute("Sprinting") then
                        default.Client:Get("SprintStart"):SendToServer()
                    else
                        default.Client:Get("SprintStop"):SendToServer()
                    end
                end))
            end
        end
    end

    return v27
end

function self.onTaskStart(_, _) -- line: 517
end

function self.onTaskEnd(_, _) -- line: 519
end

function self.onSectionStart(_, p31) -- line: 521
    -- upvalues: KnitClient (copy)
    if p31 == "sprint" then
        KnitClient.Controllers.SprintController:stopSprinting(true, false)
    end
end

function self.onSectionEnd(_, _) -- line: 529
end

function self.onTutorialStart(_) -- line: 531
    -- upvalues: ClientSyncEvents (copy), default (copy)
    ClientSyncEvents.TeamUpgradeOpened:connect(function(_) -- line: 532
        -- upvalues: default (copy)
        default.Client:Get("TutorialTeamUpgradeOpened"):SendToServer({})
    end)
end

function self.onTutorialEnd(_) -- line: 536
    -- upvalues: ConfettiGroup (copy), KnitClient (copy), src2 (copy)
    src2.mount(src2.createElement(ConfettiGroup, {
        Lifetime = 20
    }))
    KnitClient.Controllers.SpectateUIController:setLobbyButtonsVisiblity(false)
end

function self.highlightWoolHotbarSlot(_) -- line: 542
    -- upvalues: Players (copy), ClientStore (copy), getItemMeta (copy)
    local hotbar = ClientStore:getState().Inventory.observedInventory.hotbar

    local function v63(p38) -- line: 545
        -- upvalues: getItemMeta (copy)
        local item = p38.item

        return if item then getItemMeta(item.itemType).block ~= nil else nil
    end

    local v64

    for v65, v66 in hotbar do
        local _ = v65 - 1
        local item = v66.item

        if (if item then getItemMeta(item.itemType).block ~= nil else nil) == true then
            v64 = v66
            break
        end

        v64 = nil
    end

    if not v64 then
        warn("No wool slot found")

        return nil
    end

    local v67 = (table.find(hotbar, v64) or 0) - 1

    Players.LocalPlayer:SetAttribute("TutorialHighlightedSlot", v67)
end

function self.requestBedLayerPositions(_, p40) -- line: 570
    -- upvalues: default (copy)
    return default.Client:Get("RequestBedLayerPositions"):CallServer(p40) or {}
end

function self.getGlobalOreGeneratorMidpoint(_) -- line: 573
    -- upvalues: CollectionService (copy), ItemType (copy)
    local v68 = Vector3.new(0, 0, 0)
    local v69 = Vector3.new(0, 0, 0)

    for v70, v71 in (CollectionService:GetTagged(ItemType.EMERALD .. "_OreGenerator")) do
        local _ = v70 - 1
        local PrimaryPart = v71.PrimaryPart

        if PrimaryPart then
            v68 = PrimaryPart.Position
        end
    end

    for v72, v73 in (CollectionService:GetTagged(ItemType.DIAMOND .. "_OreGenerator")) do
        local _ = v72 - 1
        local PrimaryPart = v73.PrimaryPart

        if PrimaryPart then
            v69 = PrimaryPart.Position
        end
    end

    return (v68 + v69) / 2 - Vector3.new(0, 9, 0)
end

function self.getTutorialBlockPosition(_) -- line: 605
    -- upvalues: BlockEngine (copy), KnitClient2 (copy)
    local v74 = KnitClient2.Controllers.BedwarsController:getTeamBed("1")

    return if v74 then BlockEngine:getBlockPosition(v74.Position) - Vector3.new(0, 0, 2) else nil
end

function self.highlightBridgePath(p43, p44, p45) -- line: 614
    -- upvalues: BlockEngine (copy), Maid (copy)
    local v75 = Maid.new()
    local v76 = BlockEngine:getBlockPosition(p44)
    local v77 = BlockEngine:getBlockPosition(p45)
    local v78 = v77.X - v76.X
    local v79 = v77.Z - v76.Z
    local v82 = math.max(math.abs(v78), (math.abs(v79)))

    if not (v82 < 1) then
        local t4 = {}
        local t5 = {}
        local v83, v84
        local n1 = 0
        local v85 = false

        while true do
            if v85 then
                n1 += 1
            else
                v85 = true
            end

            local v86, v87, v88

            if n1 <= v82 then
                local v89 = n1 / v82
                local v91 = math.round(v76.X + v78 * v89)
                local v93 = math.round(v76.Z + v79 * v89)
                local v94 = tostring(v91) .. ":" .. tostring(v93)

                if t5[v94] ~= nil then
                    v87 = v83
                    v86 = v84
                    v88 = false
                else
                    t5[v94] = true

                    local v95 = p43:getTopBlockY(v91, v93, v76.Y)

                    if v84 ~= nil then
                        if v95 ~= nil then
                            v88 = true
                        else
                            table.insert(t4, (Vector3.new(v91, v84, v93)))
                            v87 = v83
                            v86 = v84
                            v88 = false
                        end
                    else
                        v86 = v84

                        if v95 ~= nil then
                            v87 = v95
                        else
                            v87 = v83

                            if v83 ~= nil then
                                v86 = v83
                                table.insert(t4, (Vector3.new(v91, v83, v93)))
                            end
                        end

                        v88 = false
                    end
                end
            else
                v88 = true
            end

            if v88 then
                break
            end

            v84 = v86
            v83 = v87
        end

        for _, v98 in t4 do
            local v99 = p43:highlightBlockPosition(v98)

            if v99 then
                v75:GiveTask(function() -- line: 670
                    -- upvalues: v99 (copy)
                    v99:DoCleaning()
                end)
            end
        end
    end

    return v75
end

function self.getTopBlockY(_, p47, p48, p49) -- line: 676
    -- upvalues: BlockEngine (copy)
    local v100 = math.floor(p49) + 2
    local v101 = false

    while true do
        if v101 then
            v100 -= 1
        else
            v101 = true
        end

        if math.floor(p49) - 12 <= v100 then
            if BlockEngine:getStore():getBlockAt((Vector3.new(p47, v100, p48))) then
                break
            end

            continue
        end

        return
    end

    return v100
end

function self.highlightMobileAutoBridgeButton(_, p51) -- line: 695
    -- upvalues: Players (copy)
    Players.LocalPlayer:SetAttribute("TutorialHighlightedAutoBridge", true)
    p51:GiveTask(function() -- line: 697
        -- upvalues: Players (copy)
        Players.LocalPlayer:SetAttribute("TutorialHighlightedAutoBridge", nil)
    end)
end

KnitClient.CreateController(self.new())

return nil
