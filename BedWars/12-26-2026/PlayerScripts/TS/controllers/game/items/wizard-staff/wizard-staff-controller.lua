-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, getAbilityMeta = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.getAbilityMeta
local MobileButton, MobileTouchType, PressMode, AudioManager = out.MobileButton, out.MobileTouchType, out.PressMode, out.AudioManager
local WatchCharacter = out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, ReplicatedStorage, RunService = services.ContextActionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local AbilityIndicatorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "ability-indicator", "ability-indicator-util").AbilityIndicatorUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local WizardUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "wizard", "wizard-util").WizardUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WIZARD_LIGHTNING_STORM = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound.WIZARD_LIGHTNING_STORM
local clone = ReplicatedStorage.Assets.Effects.StormCloud:Clone()
local v1 = Color3.fromRGB(4, 175, 236)
local v2 = Color3.fromRGB(219, 184, 0)
local v3 = Color3.fromRGB(219, 97, 99)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 52
        return "WizardStaffController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 58
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 62
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WizardStaffController"
    p1.castAvailable = false
    p1.targetingMaid = Maid.new()
    p1.itemMaid = Maid.new()
    p1.shockwaveBound = false
end

function self.KnitStart(p2) -- line: 70
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), BedwarsKit (copy), MatchState (copy), default2 (copy), WIZARD_LIGHTNING_STORM (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.WIZARD_ABILITY_SWITCH,
            AnimationType.WIZARD_LIGHTNING_CAST,
            AnimationType.WIZARD_BALL_CAST,
            AnimationType.WIZARD_LIGHTNING_STRIKE_CAST
        }
    })
    ClientSyncEvents.CanUseLocalAbility:connect(function(p3) -- line: 76
        -- upvalues: p2 (copy), AbilityId (copy)
        local t4 = {
            AbilityId.LIGHTNING_STRIKE,
            AbilityId.LIGHTNING_STORM,
            AbilityId.SHOCKWAVE
        }
        local ability = p3.ability

        if table.find(t4, ability) == nil then
            return nil
        end

        if not p2:canCastAbility(p3.ability) then
            p3:setCancelled(true)
        end
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("WizardAbility"):Connect(function() -- line: 86
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy)
        p2.itemMaid:DoCleaning()

        local LocalPlayer = Players.LocalPlayer
        local WizardAbility = LocalPlayer:GetAttribute("WizardAbility")

        if not LocalPlayer then
            return nil
        end

        if WizardAbility == AbilityId.LIGHTNING_STRIKE then
            p2:toggleStormIndicator(false)
            p2:activateIndicator(AbilityId.LIGHTNING_STRIKE)
            p2:createShockwaveAction()
        elseif WizardAbility == AbilityId.LIGHTNING_STORM then
            p2:disableIndicator(AbilityId.LIGHTNING_STRIKE)
            p2:toggleStormIndicator(true)
            p2:createShockwaveAction()
        elseif WizardAbility == nil then
            p2.itemMaid:DoCleaning()
        end
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 112
        -- upvalues: KnitClient2 (copy), Players (copy), BedwarsKitSkin (copy), BedwarsKit (copy), MatchState (copy)
        if p4.matchState ~= MatchState.RUNNING then
            return nil
        end

        for _, player in Players:GetPlayers() do
            task.spawn(function() -- line: 117
                -- upvalues: player (copy), KnitClient2 (copy), BedwarsKitSkin (copy), BedwarsKit (copy)
                if not KnitClient2.Controllers.KitController:isUsingKit(player, BedwarsKit.WIZARD) then
                    return nil
                end

                local v6 = KnitClient2.Controllers.KitController:getKitSkin(player.Character)

                if not v6 then
                    return nil
                end

                if v6 == BedwarsKitSkin.EMERALD_VICTORIOUS_WIZARD or v6 == BedwarsKitSkin.NIGHTMARE_VICTORIOUS_WIZARD then
                    local Character = player.Character

                    if Character ~= nil then
                        local v7 = Character:WaitForChild("HumanoidRootPart", 5)

                        if v7 ~= nil then
                            local v8 = v7:WaitForChild("Summon", 5)

                            if v8 ~= nil then
                                local Children = v8:GetChildren()

                                local function v9(p5) -- line: 134
                                    if p5:IsA("ParticleEmitter") then
                                        p5.Enabled = false
                                    end
                                end

                                for v10, v11 in Children do
                                    local _ = v10 - 1

                                    if v11:IsA("ParticleEmitter") then
                                        v11.Enabled = false
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)
    default2.Client:OnEvent("WizardLightningStorm", function(p6) -- line: 149
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), BedwarsKitSkin (copy), WIZARD_LIGHTNING_STORM (copy)
        local target = p6.target
        local Character = Players.LocalPlayer.Character

        if not (target and Character) then
            return nil
        end

        task.spawn(function() -- line: 155
            -- upvalues: p6 (copy), KnitClient2 (copy), BedwarsKitSkin (copy)
            local v12 = KnitClient2.Controllers.KitController:getKitSkin(p6.caster.Character)

            if v12 == BedwarsKitSkin.EMERALD_VICTORIOUS_WIZARD or v12 == BedwarsKitSkin.NIGHTMARE_VICTORIOUS_WIZARD then
                local Character = p6.caster.Character

                if Character ~= nil then
                    local v13 = Character:WaitForChild("HumanoidRootPart", 5)

                    if v13 ~= nil then
                        local v14 = v13:WaitForChild("Summon", 5)

                        if v14 ~= nil then
                            local Children = v14:GetChildren()

                            local function v15(p7) -- line: 166
                                if not p7:IsA("ParticleEmitter") then
                                    return
                                end

                                p7.Enabled = true
                                task.delay(2, function() -- line: 169
                                    -- upvalues: p7 (copy)
                                    p7.Enabled = false
                                end)
                            end

                            for v16, v17 in Children do
                                local _ = v16 - 1

                                if v17:IsA("ParticleEmitter") then
                                    v17.Enabled = true
                                    task.delay(2, function() -- line: 169
                                        -- upvalues: v17 (copy)
                                        v17.Enabled = false
                                    end)
                                end
                            end
                        end
                    end
                end
            end
        end)
        AudioManager:playAudio(WIZARD_LIGHTNING_STORM, {
            rollOffMaxDistance = 200,
            rollOffMinDistance = 35,
            volumeMultiplier = 0.7,
            position = target,
            category = AudioCategory.EFFECTS
        })
        KnitClient.Controllers.WizardLightningStrikeController:playStrikeImpactEffects(target, p6.caster == Players.LocalPlayer, p6.caster)
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p8) -- line: 193
        -- upvalues: AnimationUtil (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p8.userCharacter)

        if not PlayerFromCharacter then
            return nil
        end

        if p8.ability == AbilityId.SHOCKWAVE then
            local v18 = AnimationUtil:playAnimation(PlayerFromCharacter, GameAnimationUtil:getAssetId(AnimationType.RAVEN_THROW))

            if v18 then
                v18:AdjustSpeed(2.5)
            end
        elseif p8.ability == AbilityId.LIGHTNING_STORM or p8.ability == AbilityId.LIGHTNING_STRIKE then
            AnimationUtil:playAnimation(PlayerFromCharacter, GameAnimationUtil:getAssetId(AnimationType.WIZARD_LIGHTNING_CAST))
        end
    end)
    WatchCharacter(function(p9, p10) -- line: 207
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
        if p9 ~= Players.LocalPlayer then
            return nil
        end

        p10:GetAttributeChangedSignal("WizardCastSlow"):Connect(function() -- line: 211
            -- upvalues: p10 (copy), p2 (copy), KnitClient (copy)
            if p10:GetAttribute("WizardCastSlow") ~= nil then
                p2.speedMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                    blockSprint = false,
                    moveSpeedMultiplier = p10:GetAttribute("WizardCastSlow")
                })

                return
            end

            local speedMaid = p2.speedMaid

            if speedMaid ~= nil then
                speedMaid:Destroy()
            end

            p2.speedMaid = nil
        end)
    end)
end

function self.createShockwaveAction(p11) -- line: 227
    -- upvalues: Flamework (copy), AbilityId (copy)
    if p11.shockwaveBound then
        return nil
    end

    local v20 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "ItemSecondary",
        actionId = "shockwave",
        boundFunction = function(_, p13, p14) -- boundFunction | line: 235
            -- upvalues: p11 (copy), Flamework (copy), AbilityId (copy)
            if p13 == Enum.UserInputState.Cancel then
                return Enum.ContextActionResult.Pass
            end

            if not p11:isStaffInHand() then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.SHOCKWAVE, p14, {
                target = Vector3.new()
            })
        end
    })

    p11.shockwaveBound = true
    p11.itemMaid:GiveTask(function() -- line: 252
        -- upvalues: p11 (copy), v20 (copy)
        v20:DoCleaning()
        p11.shockwaveBound = false
    end)
end

function self.canCastAbility(_, p16) -- line: 257
    -- upvalues: Flamework (copy), getAbilityMeta (copy), Players (copy), WizardUtil (copy), InventoryUtil (copy)
    local v21 = InventoryUtil.getHandItem(Players.LocalPlayer)

    if v21 ~= nil then
        v21 = v21.itemType
    end

    if v21 and WizardUtil:hasAbility(v21, p16) then
        local v22 = WizardUtil:getManaId(v21)

        if v22 ~= nil then
            local usableProgress = getAbilityMeta(v22).usableProgress

            if usableProgress ~= nil then
                usableProgress = usableProgress.progressNeededPerUse
            end

            local v23 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getProgress(v22)

            if usableProgress ~= nil and v23 ~= nil then
                local v24 = WizardUtil:getAbilityCost(p16)

                if v24 == nil or v23 < usableProgress * v24 then
                    return false
                end

                local v25 = getAbilityMeta(p16)

                return not (v25.cooldown and Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(v25.cooldown.id))
            end
        end
    end

    return false
end

function self.toggleStormIndicator(p17, p18) -- line: 298
    -- upvalues: Flamework (copy), MobileTouchType (copy), ContextActionService (copy), ReplicatedStorage (copy), Workspace (copy), AbilityId (copy)
    local wizardIndicator = p17.wizardIndicator

    if wizardIndicator ~= nil then
        wizardIndicator = wizardIndicator.Parent
    end

    if not wizardIndicator then
        p17.wizardIndicator = ReplicatedStorage.Assets.Misc.WizardIndicator:Clone()
        p17.wizardIndicator.Parent = Workspace
    end

    if not p18 then
        local wizardIndicator = p17.wizardIndicator

        if wizardIndicator ~= nil then
            wizardIndicator:Destroy()
        end

        p17.wizardIndicator = nil
        ContextActionService:UnbindAction("Lightning Storm")

        return nil
    end

    ContextActionService:UnbindAction("Lightning Strike")

    local v28 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Lightning Storm",
        boundFunction = function(_, p20, p21) -- boundFunction | line: 321
            -- upvalues: p17 (copy), Flamework (copy), AbilityId (copy)
            if p20 == Enum.UserInputState.Cancel or not p17.castAvailable or p21.UserInputType == Enum.UserInputType.Touch and p20 ~= Enum.UserInputState.End then
                return Enum.ContextActionResult.Pass
            end

            local v27 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local LIGHTNING_STORM = AbilityId.LIGHTNING_STORM
            local wizardIndicator = p17.wizardIndicator

            if wizardIndicator ~= nil then
                wizardIndicator = wizardIndicator.Position
            end

            v27:useAbility(LIGHTNING_STORM, p21, {
                target = wizardIndicator
            })
        end,
        mobile = {
            touchType = MobileTouchType.TouchBeginEnd
        }
    })

    p17.itemMaid:GiveTask(v28)
    p17:enableAbilityTargeting(AbilityId.LIGHTNING_STORM)
end

function self.enableAbilityTargeting(p22, p23) -- line: 351
    -- upvalues: default (copy), DeviceUtil (copy), MobileButton (copy), PressMode (copy), src2 (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), BedwarsUI (copy), AbilityIndicatorUtil (copy), WizardUtil (copy), BedwarsImageId (copy), InventoryUtil (copy), v1 (copy), v2 (copy), v3 (copy)
    p22.targetingMaid:DoCleaning()
    p22.itemMaid:GiveTask(p22.targetingMaid)

    local wizardIndicator = p22.wizardIndicator

    if wizardIndicator ~= nil then
        wizardIndicator = wizardIndicator.Parent
    end

    if wizardIndicator then
        p22.targetingMaid:GiveTask(p22.wizardIndicator)
    end

    local v29 = false

    if DeviceUtil.isMobileControls() then
        local v30 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v30 then
            default.Warn("WizardStaffController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return nil
        end

        local t8 = {
            ResetOnSpawn = false
        }
        local t9 = {}
        local v31 = #t9
        local t10 = {
            Image = BedwarsImageId.BOW_MOBILE
        }

        t10.Position = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0)
        t10.PressMode = PressMode.FREE_MOVING_HOLD

        t10.OnPressDown = function() -- line: 394
            -- upvalues: v29 (ref)
            v29 = true
        end

        t10.OnPressUp = function() -- line: 397
            -- upvalues: v29 (ref)
            v29 = false
        end

        t9[v31 + 1] = src2.createElement(MobileButton, t10)

        local v32 = src2.mount(src2.createElement("ScreenGui", t8, t9), v30)

        p22.targetingMaid:GiveTask(function() -- line: 402
            -- upvalues: v32 (copy), src2 (copy)
            return src2.unmount(v32)
        end)
    end

    p22.targetingMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 406
        -- upvalues: p22 (copy), p23 (copy), v29 (ref), DeviceUtil (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AbilityIndicatorUtil (copy), WizardUtil (copy), InventoryUtil (copy), v1 (copy), v2 (copy), v3 (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if not Character then
            p22.targetingMaid:DoCleaning()

            return nil
        end

        local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
        local Unit, v33

        if not DeviceUtil.isMobileControls() or v29 then
            local CurrentCamera = Workspace.CurrentCamera

            if v29 and CurrentCamera then
                local v36 = CurrentCamera.ViewportSize / 2 - Vector2.new(0, game:GetService("GuiService"):GetGuiInset().Y / 2)

                Unit = CurrentCamera:ViewportPointToRay(v36.X, v36.Y).Unit
            else
                Unit = UnitRay
            end

            v33 = AbilityIndicatorUtil:calculatePlayerTargetPoint(Players.LocalPlayer, Unit.Origin, Unit.Direction, 300)
        end

        if v33 then
            local wizardIndicator = p22.wizardIndicator

            if wizardIndicator ~= nil then
                wizardIndicator = wizardIndicator.Parent
            end

            if not wizardIndicator then
                p22.wizardIndicator = ReplicatedStorage.Assets.Misc.WizardIndicator:Clone()
                p22.wizardIndicator.Parent = Workspace
                p22.targetingMaid:GiveTask(p22.wizardIndicator)
            end

            p22.wizardIndicator:PivotTo(CFrame.new(v33))
            p22.wizardIndicator.Position = v33
            p22.castAvailable = true

            local v37 = v1

            if not p22:canCastAbility(p23) then
                v37 = v2
            end

            local v38 = InventoryUtil.getHandItem(Players.LocalPlayer)

            if v38 ~= nil then
                v38 = v38.itemType
            end

            if (v33 - Character).Magnitude > WizardUtil:getCastRange(v38) then
                v37 = v3
                p22.castAvailable = false
            end

            for v39, child in (p22.wizardIndicator:GetChildren()) do
                local _ = v39 - 1

                if child:IsA("BasePart") then
                    child.Color = v37
                end
            end
        else
            p22.castAvailable = false

            local wizardIndicator = p22.wizardIndicator

            if wizardIndicator ~= nil then
                wizardIndicator = wizardIndicator.Parent
            end

            if wizardIndicator then
                local wizardIndicator = p22.wizardIndicator

                if wizardIndicator ~= nil then
                    wizardIndicator:Destroy()
                end
            end
        end
    end))
end

function self.activateIndicator(p24, p25) -- line: 485
    -- upvalues: Flamework (copy), MobileTouchType (copy), ReplicatedStorage (copy), Workspace (copy), AbilityId (copy)
    local v40 = "Lightning Strike"

    if p25 == AbilityId.LIGHTNING_STRIKE then
        v40 = "Lightning Strike"
        p24.wizardIndicator = ReplicatedStorage.Assets.Misc.WizardIndicator:Clone()
    elseif p25 == AbilityId.LIGHTNING_STORM then
        v40 = "Lightning Storm"
        p24.wizardIndicator = ReplicatedStorage.Assets.Misc.WizardIndicator:Clone()
    end

    p24.wizardIndicator.Parent = Workspace

    local v43 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = v40,
        boundFunction = function(_, p27, p28) -- boundFunction | line: 503
            -- upvalues: p24 (copy), p25 (copy), Flamework (copy)
            if p27 == Enum.UserInputState.Cancel or not (p24.castAvailable and p24:isStaffInHand()) or p28.UserInputType == Enum.UserInputType.Touch and p27 ~= Enum.UserInputState.End then
                return Enum.ContextActionResult.Pass
            end

            local v42 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local wizardIndicator = p24.wizardIndicator

            if wizardIndicator ~= nil then
                wizardIndicator = wizardIndicator.Position
            end

            v42:useAbility(p25, p28, {
                target = wizardIndicator
            })
        end,
        mobile = {
            touchType = MobileTouchType.TouchBeginEnd
        }
    })

    p24.itemMaid:GiveTask(v43)
    p24:enableAbilityTargeting(AbilityId.LIGHTNING_STRIKE)
end

function self.disableIndicator(p29, p30) -- line: 533
    -- upvalues: ContextActionService (copy), AbilityId (copy)
    local wizardIndicator = p29.wizardIndicator

    if wizardIndicator ~= nil then
        wizardIndicator:Destroy()
    end

    p29.wizardIndicator = nil
    ContextActionService:UnbindAction(if p30 == AbilityId.LIGHTNING_STRIKE then "Lightning Strike" elseif p30 == AbilityId.LIGHTNING_STORM then "Lightning Storm" else "Lightning Strike")
end

function self.isStaffInHand(_) -- line: 551
    -- upvalues: Players (copy), InventoryUtil (copy), ItemType (copy)
    local v45 = InventoryUtil.getHandItem(Players.LocalPlayer)

    if not v45 then
        return false
    end

    local t13 = {
        ItemType.WIZARD_STAFF,
        ItemType.WIZARD_STAFF_2,
        ItemType.WIZARD_STAFF_3
    }
    local itemType = v45.itemType

    return table.find(t13, itemType) ~= nil
end

function self.createStormCloud(_, p33, p34) -- line: 560
    -- upvalues: Workspace (copy), clone (copy)
    local v46 = math.random(9, 12)
    local n1 = 0
    local v47 = false

    while true do
        if v47 then
            n1 += 1
        else
            v47 = true
        end

        if not (n1 <= v46) then
            break
        end

        local clone2 = clone:Clone()
        local v50 = p33 + Vector3.new(math.random(-20, 20), math.random(25, 33), math.random(-20, 20))
        local v52 = math.rad((math.random(0, 259)))
        local v53 = CFrame.Angles(0, v52, 0)

        clone2:PivotTo(CFrame.new(v50))

        local PrimaryPart = clone2.PrimaryPart

        if PrimaryPart then
            clone2:PivotTo(PrimaryPart.CFrame * v53)
        end

        clone2.Parent = Workspace
        task.delay(p34 + 1, function() -- line: 586
            -- upvalues: clone2 (copy)
            clone2:Destroy()
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
