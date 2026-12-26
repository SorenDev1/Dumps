-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, GameQueryUtil, MobileTouchType, AudioManager = out.AbilityState, out.GameQueryUtil, out.MobileTouchType, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Player = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "KnitClient").Player
local InOutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutExpo
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, ReplicatedStorage, RunService = services.ContextActionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local InfernalShieldBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "infernal-shield-balance").InfernalShieldBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local AbilityIndicatorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "ability-indicator", "ability-indicator-util").AbilityIndicatorUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local ShieldEnergyComponent = RuntimeLib.import(script, script.Parent, "shield-energy-component").ShieldEnergyComponent
local ShieldUltChargeComponent = RuntimeLib.import(script, script.Parent, "shield-ult-charge-component").ShieldUltChargeComponent
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "InfernalShieldController"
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
    -- upvalues: Maid (copy), Workspace (copy), HandKnitController (copy), default2 (copy)
    HandKnitController.constructor(p1)
    p1.Name = "InfernalShieldController"
    p1.camera = Workspace.CurrentCamera
    p1.infernalShieldState = default2.Client:Get("UseInfernalShield")
    p1.maid = Maid.new()
    p1.raisedMaid = Maid.new()
    p1.lastShieldRaised = 0
    p1.shieldRaised = false
    p1.uiMaid = Maid.new()
    p1.targetMarked = false
    p1.indicatorShown = false
    p1.launchMaid = Maid.new()
    p1.effectMaids = {}
    p1.initializedEnergyBar = false
end

function self.KnitStart(p2) -- line: 70
    -- upvalues: Flamework (copy), AbilityState (copy), AudioManager (copy), KnitClient (copy), Player (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), InfernalShieldBalance (copy), BedwarsKitSkinMeta (copy), MatchState (copy), default2 (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    p2.camera = Workspace.CurrentCamera
    default2.Client:OnEvent("ReflectProjectileEffects", function(p3) -- line: 73
        -- upvalues: p2 (copy)
        p2:playEffects(p3.player)
    end)
    default2.Client:OnEvent("ProjectileDeflected", function(p4) -- line: 76
        -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.SHIELD_BLOCKED, {
            position = if p4.deflector == Players.LocalPlayer then nil else p4.position
        })
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p5) -- line: 81
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy)
        if p5.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        if p5.ability == AbilityId.ACTIVE_SHIELDER_INDICATOR then
            if p2.indicator then
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character:SetAttribute("Transparency", 0)
                end

                p2:setIndicatorTransparency(1)
                p2:useUlt()
                p2:disableIndicator(true)
            else
                p2:activateIndicator()
            end
        end

        if p5.ability ~= AbilityId.SHIELDER_ULT then
            return
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character:SetAttribute("Transparency", 0)
        end

        p2:setIndicatorTransparency(1)
        p2:useUlt()
        p2:disableIndicator(true)
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("InfernalShieldUltCharge"):Connect(function() -- line: 108
        -- upvalues: Flamework (copy), AbilityState (copy), Player (copy), AbilityId (copy), InfernalShieldBalance (copy)
        local InfernalShieldUltCharge = Player:GetAttribute("InfernalShieldUltCharge")

        if InfernalShieldUltCharge == nil then
            InfernalShieldUltCharge = 0
        end

        local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ACTIVE_SHIELDER_INDICATOR)

        if not v3 then
            return nil
        end

        if InfernalShieldUltCharge < InfernalShieldBalance.SHIELD_ULT_CHARGE_REQ then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v3, AbilityState.DISABLED)
        else
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v3, AbilityState.READY)
        end
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p6) -- line: 124
        -- upvalues: KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy), MatchState (copy)
        if p6.matchState ~= MatchState.RUNNING then
            return
        end

        for _, player in Players:GetPlayers() do
            local Character = player.Character

            if Character then
                local v5 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)]
                local shielder = v5.shielder

                if shielder ~= nil then
                    shielder = shielder.sound
                end

                if shielder then
                    local PreloadController = KnitClient.Controllers.PreloadController
                    local shielder = v5.shielder

                    if shielder ~= nil then
                        shielder = shielder.sound.landingSound
                    end

                    local shielder2 = v5.shielder

                    if shielder2 ~= nil then
                        shielder2 = shielder2.sound.launchSound
                    end

                    local shielder3 = v5.shielder

                    if shielder3 ~= nil then
                        shielder3 = shielder3.sound.leapSound
                    end

                    PreloadController:runPreload({
                        sounds = { shielder, shielder2, shielder3 }
                    })

                    return
                end
            end
        end
    end)
end

function self.isRelevantItem(_, p8) -- line: 161
    -- upvalues: ItemType (copy)
    return p8.itemType == ItemType.INFERNAL_SHIELD
end

function self.onEnable(p9, _) -- line: 164
    -- upvalues: Flamework (copy), AbilityState (copy), Player (copy), src (copy), Players (copy), AbilityId (copy), InfernalShieldBalance (copy), ShieldEnergyComponent (copy), images (copy)
    p9:raiseShield()
    p9.uiMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ACTIVE_SHIELDER_INDICATOR, {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = images.kits.shielder.abilities.shield_ability_icon
        }
    }):expect())

    local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ACTIVE_SHIELDER_INDICATOR)
    local InfernalShieldUltCharge = Player:GetAttribute("InfernalShieldUltCharge")

    if InfernalShieldUltCharge == nil then
        InfernalShieldUltCharge = 0
    end

    if InfernalShieldUltCharge < InfernalShieldBalance.SHIELD_ULT_CHARGE_REQ and v6 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v6, AbilityState.DISABLED)
    end

    if p9.initializedEnergyBar then
        return
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(ShieldEnergyComponent, {
        player = Players.LocalPlayer
    }))
    p9.initializedEnergyBar = true
end

function self.onDisable(p11) -- line: 189
    p11:lowerShield()
    p11.maid:DoCleaning()
    p11:disableIndicator()
end

function self.raiseShield(p12) -- line: 194
    -- upvalues: Flamework (copy), KnitClient (copy), make (copy), src (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ShieldUltChargeComponent (copy)
    if p12.shieldRaised or os.clock() - p12.lastShieldRaised < 0.2 then
        return nil
    end

    p12.shieldRaised = true
    p12.lastShieldRaised = os.clock()
    p12.infernalShieldState:SendToServer({
        raised = true
    })
    p12.raisedMaid:GiveTask(function() -- line: 203
        -- upvalues: p12 (copy)
        p12.shieldRaised = false
        p12.infernalShieldState:SendToServer({
            raised = false
        })
    end)

    local v7 = make("Animation", {
        AnimationId = GameAnimationUtil:getAssetId(AnimationType.KNIGHT_SHIELD_RAISE_SHIELD)
    })
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("Humanoid")
    end

    local v8 = if Character == nil then Character else Character:FindFirstChild("Animator")

    if Character and v8 then
        local track = v8:LoadAnimation(v7)

        track.Looped = true
        track:Play()
        p12.raisedMaid:GiveTask(function() -- line: 226
            -- upvalues: track (copy)
            track:Stop()
            track:Destroy()
        end)

        local v9 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_SHIELD_USE, {
            looped = true
        })

        p12.raisedMaid:GiveTask(function() -- line: 233
            -- upvalues: v9 (copy)
            if v9 ~= nil then
                v9:Stop()
            end
        end)
        p12.uiMaid:DoCleaning()
        p12.uiMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(ShieldUltChargeComponent, {
            player = Players.LocalPlayer
        }))
    end
end

function self.lowerShield(p13) -- line: 245
    p13.raisedMaid:DoCleaning()
    p13.uiMaid:DoCleaning()
end

function self.playEffects(p14, p15) -- line: 249
    -- upvalues: GameQueryUtil (copy), InOutExpo (copy), default (copy), Maid (copy), scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy), ModelUtil (copy)
    local v10 = EntityUtil:getEntity(p15)

    if v10 == nil then
        return nil
    end

    local v11 = Maid.new()
    local v12 = p14.effectMaids[p15]

    if v12 ~= nil then
        v12:DoCleaning()
    end

    p14.effectMaids[p15] = v11

    local clone = ReplicatedStorage.Assets.Effects.InfernalShields:Clone()

    p14:changeShielderColor(p15, clone)
    clone:PivotTo(v10:getInstance():GetPivot())
    scaleModel(clone, 0.06)
    clone.Parent = Workspace

    for _, child in clone:GetChildren() do
        if child:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(child, true)
        end
    end

    ModelUtil.tweenModelSize(clone, 0, InOutExpo, 10)

    local n1 = 0
    local connection = RunService.Heartbeat:Connect(function(p16) -- line: 276
        -- upvalues: p14 (copy), v10 (copy), v11 (copy), clone (copy), n1 (ref), default (copy)
        local Pivot = v10:getInstance():GetPivot()
        local v13 = CFrame.new(Pivot.Position)
        local v14 = CFrame.Angles(0, n1 * 0.8, 0)

        clone.Shields.CFrame = (v13 + Vector3.new(0, -0.25, 0)) * v14

        if not p14:validPlayerConditions(v10) then
            v11:DoCleaning()

            return nil
        end

        n1 += p16

        if clone.PrimaryPart == nil then
            default.Error("Shield effect has no primary part")

            return nil
        end
    end)

    v11:GiveTask(function() -- line: 292
        -- upvalues: clone (copy), connection (copy)
        connection:Disconnect()
        clone:Destroy()
    end)
end

function self.validPlayerConditions(_, p18) -- line: 297
    -- upvalues: ItemType (copy)
    if not p18:isAlive() or p18:getInstance():GetAttribute("InfernalShieldRaised") ~= true then
        return false
    end

    local v15 = p18:getItemInHand()

    if v15 ~= nil then
        v15 = v15.Name
    end

    if v15 ~= ItemType.INFERNAL_SHIELD or p18:getInstance().PrimaryPart == nil then
        return false
    end

    local v16 = p18:getPlayer()

    if v16 ~= nil then
        v16 = v16:GetAttribute("InfernalShieldEnergy")
    end

    return not (v16 ~= nil and v16 <= 0)
end

function self.activateIndicator(p19) -- line: 324
    -- upvalues: Flamework (copy), MobileTouchType (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AbilityId (copy), InfernalShieldBalance (copy), AbilityIndicatorUtil (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character:SetAttribute("Transparency", 0.9)
    end

    if p19.indicator then
        return nil
    end

    p19.indicator = ReplicatedStorage.Assets.Misc.ShieldIndicator:Clone()
    p19:changeIndicatorColor(Players.LocalPlayer, p19.indicator)
    p19.indicator.Parent = Workspace

    local v17 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Shield Ult",
        boundFunction = function(_, p21, _) -- boundFunction | line: 339
            -- upvalues: Flamework (copy), AbilityId (copy)
            if p21 ~= Enum.UserInputState.Begin then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.SHIELDER_ULT)
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 347
                -- upvalues: Flamework (copy), AbilityId (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.SHIELDER_ULT)
            end
        }
    })

    p19.maid:GiveTask(v17)

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 354
        -- upvalues: p19 (copy), connection (ref), Players (copy), InfernalShieldBalance (copy), AbilityIndicatorUtil (copy)
        if not p19.camera then
            return nil
        end

        if p19.indicator then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            local v18 = AbilityIndicatorUtil:calculateBlockTargetPoint(p19.camera.CFrame.Position, p19.camera.CFrame.LookVector.Unit, InfernalShieldBalance.SHIELD_ULT_RANGE, Character)

            if v18 then
                local v19 = Vector3.new(p19.camera.CFrame.Position.X, v18.Y, p19.camera.CFrame.Position.Z)

                p19.indicator:PivotTo(CFrame.lookAt(v18, v19) * CFrame.Angles(0, 3.141592653589793, 0))

                if not p19.indicatorShown then
                    p19:setIndicatorTransparency(0)
                    p19.indicatorShown = true
                end

                p19.targetMarked = true
            else
                if p19.indicatorShown then
                    p19:setIndicatorTransparency(1)
                    p19.indicatorShown = false
                end

                p19.targetMarked = false
            end

            return
        end

        connection:Disconnect()

        return nil
    end)
end

function self.disableIndicator(p23, p24) -- line: 391
    -- upvalues: ContextActionService (copy), Players (copy)
    local indicator = p23.indicator

    if indicator ~= nil then
        indicator:Destroy()
    end

    p23.launchMaid:DoCleaning()
    p23.indicator = nil
    ContextActionService:UnbindAction("Shield Ult")

    if p24 then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character:SetAttribute("Transparency", 0)
    end
end

function self.useUlt(p25) -- line: 407
    -- upvalues: default2 (copy)
    if p25.targetMarked and p25.indicator then
        local v20 = default2.Client:Get("ShieldUlt"):CallServer({
            target = p25.indicator.Position
        })

        if v20 == nil then
            v20 = false
        end

        return v20
    end

    return false
end

function self.setIndicatorTransparency(p26, p27) -- line: 420
    if not p26.indicator then
        return nil
    end

    for v21, child in (p26.indicator:GetChildren()) do
        local _ = v21 - 1

        if child:IsA("Part") or child:IsA("MeshPart") or child:IsA("UnionOperation") then
            child.Transparency = p27
        end
    end
end

function self.getKitSkinMeta(_, p29) -- line: 434
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    local Character = p29.Character

    return if Character then BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)] else nil
end

function self.changeShielderColor(p30, p31, p32) -- line: 443
    -- upvalues: Players (copy)
    if p31.Team ~= Players.LocalPlayer.Team then
        return nil
    end

    local v23 = p30:getKitSkinMeta(p31)

    if not v23 then
        return nil
    end

    local shielder = v23.shielder

    if shielder ~= nil then
        shielder = shielder.effectColor
    end

    if not shielder then
        return
    end

    for v24, descendant in (p32:GetDescendants()) do
        local _ = v24 - 1

        if descendant:IsA("MeshPart") then
            descendant.Color = shielder
        end

        if descendant:IsA("ImageLabel") then
            descendant.ImageColor3 = shielder
        end
    end
end

function self.changeIndicatorColor(p33, p34, p35) -- line: 471
    local v25 = p33:getKitSkinMeta(p34)

    if not v25 then
        return nil
    end

    if not (if v25 == nil then v25 else v25.shielder) then
        return
    end

    local bubbleColor, effectColor = v25.shielder.bubbleColor, v25.shielder.effectColor

    if bubbleColor then
        local v26 = p35:WaitForChild("DragonSymbol", 5)

        if not v26 then
            return nil
        end

        v26.Color = bubbleColor
    end

    if not effectColor then
        return
    end

    local v27 = p35:WaitForChild("Inner", 5)

    if not v27 then
        return nil
    end

    v27.Color = effectColor
end

KnitClient.CreateController(self.new())

return nil
