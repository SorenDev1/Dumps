-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, UserInputService = services.CollectionService, services.Players, services.RunService, services.UserInputService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local TurretId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-id").TurretId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local VulcanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "vulcan", "vulcan-util").VulcanUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local EngineerCameraViewWrapper = RuntimeLib.import(script, script.Parent, "ui", "engineer-camera-view").EngineerCameraViewWrapper
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "EngineerTabletController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 50
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "EngineerTabletController"
    p1.nextAllowActivation = -1
    p1.maid = Maid.new()
    p1.isTabletSessionActive = false
    p1.areTabletAbilitiesEnabled = false
end

function self.KnitStart(p2) -- line: 58
    -- upvalues: HandKnitController (copy), ClientStore (copy), ItemType (copy)
    HandKnitController.KnitStart(p2)
    ClientStore.changed:connect(function(p3, p4) -- line: 60
        -- upvalues: ClientStore (copy), ItemType (copy)
        local selectedTurret = p3.Game.selectedTurret
        local selectedTurret2 = p4.Game.selectedTurret

        if selectedTurret == nil and selectedTurret ~= selectedTurret2 then
            local hand = p3.Inventory.observedInventory.inventory.hand

            if hand ~= nil then
                hand = hand.itemType
            end

            if hand == ItemType.TABLET then
                return nil
            end

            ClientStore:dispatch({
                type = "InventorySelectHotbarSlot",
                slot = 0
            })
        end
    end)
end

function self.closeTurretCameraView(p5) -- line: 79
    p5.maid:DoCleaning()
end

function self.getOwnedVulcanTurretCount(_) -- line: 82
    -- upvalues: CollectionService (copy), Players (copy), TurretId (copy)
    local Tagged = CollectionService:GetTagged(TurretId.VULCAN_TURRET)

    local function v3(p7) -- line: 84
        -- upvalues: Players (copy)
        return p7:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId
    end

    local t4 = {}
    local n1 = 0

    for v4, v5 in Tagged do
        local _ = v4 - 1

        if v5:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId == true then
            n1 += 1
            t4[n1] = v5
        end
    end

    return #t4
end

function self.attemptToActivate(p8) -- line: 100
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), Players (copy), EntityDamageEventZap (copy), CreateRoduxApp (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), EngineerCameraViewWrapper (copy)
    if time() < p8.nextAllowActivation then
        return false
    end

    p8.nextAllowActivation = time() + 1

    if EntityUtil:getLocalPlayerEntity() == nil then
        warn("Could not find entity for localplayer")

        return false
    end

    if p8:getOwnedVulcanTurretCount() == 0 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "You do not have any turrets placed yet."
        })

        return false
    end

    local v6 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = true,
        moveSpeedMultiplier = 0
    })

    p8:setTabletAbilitiesEnabled(false)
    p8.maid:GiveTask(function() -- line: 122
        -- upvalues: p8 (copy), v6 (copy)
        if p8.isTabletSessionActive then
            p8:setTabletAbilitiesEnabled(true)
        end

        v6.Destroy()
    end)

    local v7 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.USE_TABLET, {
        looped = true
    })

    p8.maid:GiveTask(function() -- line: 131
        -- upvalues: v7 (copy)
        if v7 ~= nil then
            v7:Stop()
        end
    end)

    local v8 = KnitClient.Controllers.ViewmodelController:addDisabler()

    p8.maid:GiveTask(function() -- line: 138
        -- upvalues: v8 (copy), KnitClient (copy)
        KnitClient.Controllers.ViewmodelController:removeDisabler(v8)
    end)

    local v9 = CreateRoduxApp("EngineerCameraView", EngineerCameraViewWrapper)

    p8.maid:GiveTask(function() -- line: 142
        -- upvalues: v9 (copy), src2 (copy)
        src2.unmount(v9)
    end)

    local v10 = EntityDamageEventZap.On(function(p9, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 145
        -- upvalues: p8 (copy), Players (copy)
        if Players.LocalPlayer.Character and p9 == Players.LocalPlayer.Character then
            p8.maid:DoCleaning()
        end
    end)

    p8.maid:GiveTask(function() -- line: 150
        -- upvalues: v10 (copy)
        return v10()
    end)

    return true
end

function self.onEnable(p23, _, p25) -- line: 155
    -- upvalues: Flamework (copy), KnitClient (copy), Maid (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy), VulcanUtil (copy), BedwarsImageId (copy), getItemMeta (copy), ItemType (copy), default (copy), GameWorldUtil (copy), images (copy)
    p23:setupYield(function() -- line: 156
        -- upvalues: p23 (copy), p25 (copy), Flamework (copy), KnitClient (copy), Maid (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy), VulcanUtil (copy), BedwarsImageId (copy), getItemMeta (copy), ItemType (copy), default (copy), GameWorldUtil (copy), images (copy)
        local v11 = Maid.new()

        p23.isTabletSessionActive = true
        v11:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.VULCAN_ARTILLERY_MARK, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = BedwarsImageId.TURRET_CROSSHAIR
            }
        }):expect())
        p23.areTabletAbilitiesEnabled = true

        local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local VULCAN_TABLET_TURRET_CONTROL = AbilityId.VULCAN_TABLET_TURRET_CONTROL
        local image = getItemMeta(ItemType.TABLET).image

        if image == nil then
            image = ""
        end

        local t5 = {
            abilityButton = {
                icon = image
            }
        }

        t5.abilityType = "KitSecondary"
        v11:GiveTask(v12:enableAbility(VULCAN_TABLET_TURRET_CONTROL, t5):expect())
        v11:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p26) -- line: 181
            -- upvalues: p23 (copy), KnitClient (copy), Players (copy), AbilityId (copy), BedwarsKit (copy)
            if p26.ability ~= AbilityId.VULCAN_ARTILLERY_MARK and p26.ability ~= AbilityId.VULCAN_TABLET_TURRET_CONTROL or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.VULCAN) then
                return nil
            end

            if p26.ability == AbilityId.VULCAN_ARTILLERY_MARK then
                if not p23.target then
                    p26:setCancelled(true)
                end
            elseif p23:getOwnedVulcanTurretCount() == 0 then
                p26:setCancelled(true)
            end
        end))
        v11:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p27) -- line: 196
            -- upvalues: p23 (copy), KnitClient (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), default (copy)
            if p27.userCharacter ~= Players.LocalPlayer.Character or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.VULCAN) then
                return nil
            end

            if p27.ability == AbilityId.VULCAN_ARTILLERY_MARK then
                if not p23.target then
                    return nil
                end

                default.Client:Get("VulcanArtilleryMark"):CallServer(p23.target)
            elseif p27.ability == AbilityId.VULCAN_TABLET_TURRET_CONTROL then
                p23:attemptToActivate()
            end
        end))
        v11:GiveTask(RunService.Heartbeat:Connect(function() -- line: 212
            -- upvalues: p23 (copy), p25 (copy), make (copy), Workspace (copy), EntityUtil (copy), VulcanUtil (copy), GameWorldUtil (copy), images (copy)
            if not p25() then
                return nil
            end

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame
            end

            if CurrentCamera then
                local v13 = EntityUtil:getLocalPlayerEntity()

                if v13 then
                    local v14 = CurrentCamera * Vector3.new(0, 0, -20)
                    local v15 = GameWorldUtil.getEntitiesWithinRadius(v14, 20)
                    local Unit = Ray.new(CurrentCamera.Position, CurrentCamera.LookVector).Unit
                    local n2 = 1e999
                    local v16

                    for _, v17 in v15 do
                        if v13:canAttack(v17) and EntityUtil:entityReceivesDamageAsPlayer(v17) then
                            local Position = v17:getInstance():GetPrimaryPartCFrame().Position
                            local v18 = Unit:ClosestPoint(Position)
                            local Magnitude = (Position - v18).Magnitude

                            if not (Magnitude > 6) then
                                local v19 = Magnitude + (Unit.Origin - v18).Magnitude / 3

                                if v19 < n2 then
                                    n2 = v19
                                    v16 = v17:getInstance()
                                end
                            end
                        end
                    end

                    local PrimaryPart = v13:getInstance().PrimaryPart
                    local v20 = if v16 == nil then v16 else v16.PrimaryPart

                    if v16 and (not PrimaryPart or not v20 or (PrimaryPart.Position - v20.Position).Magnitude > VulcanUtil.NEARBY_TURRET_RANGE + 6) then
                        v16 = nil
                    end

                    if p23.target ~= v16 then
                        p23:removeTarget()

                        if v16 then
                            p23.targetIcon = make("BillboardGui", {
                                AlwaysOnTop = true,
                                Parent = v16.PrimaryPart,
                                Size = UDim2.new(0.8, 10, 0.8, 10),
                                Children = {
                                    make("ImageLabel", {
                                        BackgroundTransparency = 1,
                                        Image = images.ui.hud.world_indicator_icon,
                                        Size = UDim2.fromScale(1, 1),
                                        ScaleType = Enum.ScaleType.Fit,
                                        ImageColor3 = Color3.fromRGB(255, 37, 222)
                                    })
                                }
                            })
                        end
                    end

                    p23.target = v16

                    return
                end
            end

            p23:removeTarget()

            return nil
        end))

        return function() -- line: 294
            -- upvalues: v11 (copy), p23 (copy)
            p23.isTabletSessionActive = false
            p23.areTabletAbilitiesEnabled = false
            v11:DoCleaning()
            p23:removeTarget()
        end
    end)
end

function self.isRelevantItem(_, p29) -- line: 302
    -- upvalues: ItemType (copy)
    return p29.itemType == ItemType.TABLET
end

function self.onDisable(p30) -- line: 305
    -- upvalues: UserInputService (copy)
    p30.isTabletSessionActive = false
    p30.areTabletAbilitiesEnabled = false
    p30:removeTarget()
    p30.maid:DoCleaning()
    task.defer(function() -- line: 310
        -- upvalues: UserInputService (copy)
        UserInputService.MouseIconEnabled = true
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end)
end

function self.removeTarget(p31) -- line: 315
    p31.target = nil

    local targetIcon = p31.targetIcon

    if targetIcon ~= nil then
        targetIcon:Destroy()
    end

    p31.targetIcon = nil
end

function self.setTabletAbilitiesEnabled(p32, p33) -- line: 323
    -- upvalues: Flamework (copy), AbilityId (copy), BedwarsImageId (copy), getItemMeta (copy), ItemType (copy)
    if p32.areTabletAbilitiesEnabled == p33 then
        return nil
    end

    p32.areTabletAbilitiesEnabled = p33

    if p33 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.VULCAN_ARTILLERY_MARK, {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = BedwarsImageId.TURRET_CROSSHAIR
            }
        }):expect()

        local v21 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local VULCAN_TABLET_TURRET_CONTROL = AbilityId.VULCAN_TABLET_TURRET_CONTROL
        local image = getItemMeta(ItemType.TABLET).image

        if image == nil then
            image = ""
        end

        local t7 = {
            abilityButton = {
                icon = image
            }
        }

        t7.abilityType = "KitSecondary"
        v21:enableAbility(VULCAN_TABLET_TURRET_CONTROL, t7):expect()

        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.VULCAN_ARTILLERY_MARK)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.VULCAN_TABLET_TURRET_CONTROL)
end

return {
    EngineerTabletController = KnitClient.CreateController(self.new())
}
