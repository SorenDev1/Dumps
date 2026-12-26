-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, RandomUtil, AudioManager = out.AudioCategory, out.AbilityState, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "target-selector", "target-selector-util")
local TargetSelector, TargetType = v1.TargetSelector, v1.TargetType
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local DragonSwordBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").DragonSwordBalance
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local DragonSwordUIDisplay = RuntimeLib.import(script, script.Parent, "ui", "dragon-sword-ui").DragonSwordUIDisplay
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    GameSound.DRAGON_SWORD_SHOOT_1,
    GameSound.DRAGON_SWORD_SHOOT_2,
    GameSound.DRAGON_SWORD_SHOOT_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "DragonSwordController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: make (copy), Workspace (copy), AnimationType (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy), t1 (copy)
    local DRAGON_SWORD = BedwarsKit.DRAGON_SWORD
    local t5 = {
        animations = {
            AnimationType.DRAGON_SWORD_FIRE,
            AnimationType.DRAGON_SWORD_ULT
        }
    }
    local t6 = {}
    local v4 = #t6
    local v5 = #t1

    table.move(t1, 1, v5, v4 + 1, t6)

    local v6 = v4 + v5

    t6[v6 + 1] = GameSound.DRAGON_SWORD_ULT_CAST
    t6[v6 + 2] = GameSound.DRAGON_SWORD_ULT_FALL
    t6[v6 + 3] = GameSound.DRAGON_SWORD_ULT_LAND
    t5.sounds = t6
    BaseKitController.constructor(p1, DRAGON_SWORD, t5)
    p1.Name = "DragonSwordController"
    p1.swordCount = 0
    p1.userMap = {}
    p1.swordModelFolder = make("Folder", {
        Name = "DragonSwords",
        Parent = Workspace
    })
end

function self.onKitLocalActivated(p2, p3) -- line: 75
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), ClientSyncEvents (copy), TargetSelector (copy), default2 (copy)
    p2:mountStacksUI(p3)
    p3:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("SwordCount"):Connect(function() -- line: 77
        -- upvalues: p2 (copy)
        p2:updateSwordCount()
    end))
    p3:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("NextSwordArrival"):Connect(function() -- line: 80
        -- upvalues: p2 (copy)
        p2:updateStacksUI()
    end))
    p3:GiveTask((default2.Client:Get("DragonSwordCountUpdate"):Connect(function(p4) -- line: 83
        -- upvalues: p2 (copy), Players (copy)
        if p4.player ~= Players.LocalPlayer then
            return nil
        end

        p2.swordCount = p4.after
        p2:updateSwordCount()
    end)))
    p3:GiveTask(ClientSyncEvents.NewSelectorTarget:connect(function(_) -- line: 91
        -- upvalues: p2 (copy), Flamework (copy), AbilityState (copy), TargetSelector (copy)
        if not p2.enabledAbility then
            return nil
        end

        local v7 = TargetSelector:getTargetEntity()

        if p2.target and v7 == nil then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.enabledAbility, AbilityState.DISABLED)
        end

        if not p2.target and v7 and p2.swordCount >= 1 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.enabledAbility, AbilityState.READY)
        end

        p2.target = v7
    end))
end

function self.onKitLocalDeactivated(_) -- line: 105
end

function self.onKitReplicationActivated(p7, p8) -- line: 107
    -- upvalues: KnitClient (copy), Players (copy), default2 (copy)
    p8:GiveTask(default2.Client:Get("DragonSwordCountUpdate"):Connect(function(p9) -- line: 108
        -- upvalues: p7 (copy)
        local v8 = p9.after - p9.before

        p7:createSwords(p9.player, v8)
    end))
    p8:GiveTask(default2.Client:Get("DragonSwordEffect"):Connect(function(p10) -- line: 112
        -- upvalues: p7 (copy)
        p7:swordFire(p10.player, p10.target)
    end))
    p8:GiveTask(default2.Client:Get("DragonSwordUltEffect"):Connect(function(p11) -- line: 115
        -- upvalues: p7 (copy)
        p7:swordUltEffect(p11.player, p11.positions)
    end))
    p8:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p12) -- line: 118
        -- upvalues: p7 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p12.entityInstance)

        if PlayerFromCharacter then
            local v9 = p7.userMap[PlayerFromCharacter]

            if v9 then
                p7.userMap[PlayerFromCharacter] = nil

                if v9 ~= nil then
                    local function v10(p13) -- line: 126
                        p13:Destroy()
                        p13.Parent = nil
                    end

                    for v11, v12 in v9 do
                        local _ = v11 - 1

                        v12:Destroy()
                        v12.Parent = nil
                    end
                end
            end
        end
    end))
    p8:GiveTask(Players.PlayerRemoving:Connect(function(p14) -- line: 138
        -- upvalues: p7 (copy)
        if p7.userMap[p14] == nil then
            return
        end

        local v13 = p7.userMap[p14]

        if v13 ~= nil then
            local function v14(p15) -- line: 147
                p15:Destroy()
                p15.Parent = nil
            end

            for v15, v16 in v13 do
                local _ = v15 - 1

                v16:Destroy()
                v16.Parent = nil
            end
        end

        p7.userMap[p14] = nil
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 161
end

function self.onInnateAbilityEnabled(p17, _, _) -- line: 163
    -- upvalues: Flamework (copy), AbilityId (copy)
    p17.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.DRAGON_SWORD)
    p17:enableTargetSelector()
    p17.enabledUltAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.DRAGON_SWORD_ULT)
end

function self.onAbilityUsed(p20, p21, p22) -- line: 168
    -- upvalues: Flamework (copy), AbilityState (copy), KnitClient (copy), Players (copy), TargetSelector (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy)
    if p21 ~= Players.LocalPlayer.Character then
        return nil
    end

    local ability = p22.ability
    local v17 = ability == AbilityId.DRAGON_SWORD
    local v18, v19, v20

    if v17 then
        local v21 = TargetSelector:getTargetEntity()

        if not v21 then
            p22:setCancelled(true)

            if p20.enabledAbility then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p20.enabledAbility, AbilityState.READY)
            end

            return nil
        end

        default2.Client:Get("DragonSwordFire"):SendToServer({
            target = v21:getInstance()
        })
        v18 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.DRAGON_SWORD_FIRE)

        local v22 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.DRAGON_SWORD_FIRE_FP)

        if v22 ~= nil then
            v22:AdjustSpeed(2)
        end

        v19 = v18 == nil
    else
        v20 = ability == AbilityId.DRAGON_SWORD_ULT
    end

    if (not v17 or not v19) and (v17 or v20) then
        if v17 then
            v18:AdjustSpeed(2)
        else
            default2.Client:Get("DragonSwordUlt"):SendToServer()
        end
    end
end

function self.enableTargetSelector(_) -- line: 204
    -- upvalues: TargetSelector (copy), TargetType (copy)
    TargetSelector:enableTargetSelector(TargetType.ENTITY, {
        requireSight = true,
        distance = 30
    })
end

function self.disableTargetSelector(p24) -- line: 210
    -- upvalues: TargetSelector (copy)
    TargetSelector:disableTargetSelector()
    p24.target = nil
end

function self.updateSwordCount(p25) -- line: 214
    -- upvalues: Flamework (copy), AbilityState (copy)
    p25:updateStacksUI()

    if p25.swordCount ~= 0 or not p25.enabledUltAbility then
        if p25.enabledUltAbility then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p25.enabledUltAbility, AbilityState.READY)
        end
    else
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p25.enabledUltAbility, AbilityState.DISABLED)
    end

    if p25.swordCount ~= 0 or not p25.enabledAbility then
        if p25.enabledAbility then
            p25:enableTargetSelector()

            if p25.target then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p25.enabledAbility, AbilityState.READY)
            end
        end
    else
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p25.enabledAbility, AbilityState.DISABLED)
        p25:disableTargetSelector()
    end
end

function self.updateStacksUI(p26) -- line: 231
    -- upvalues: src (copy), Players (copy), DragonSwordUIDisplay (copy), images (copy)
    if p26.uiTree then
        local dragon_sword_ability_icon = images.kits.dragon_sword.abilities.dragon_sword_ability_icon
        local v23 = p26:getKitSkinData(Players.LocalPlayer.Character)
        local v24 = if v23 == nil then v23 else v23.swordIcon

        if v24 ~= "" and v24 then
            dragon_sword_ability_icon = v23.swordIcon
        end

        local NextSwordArrival = Players.LocalPlayer:GetAttribute("NextSwordArrival")
        local v25, v26

        if NextSwordArrival == 0 then
            v26 = false
        elseif NextSwordArrival == NextSwordArrival and NextSwordArrival then
            v25 = NextSwordArrival
            v26 = true
        else
            v26 = false
        end

        if not v26 then
            v25 = -1
        end

        local uiTree, swordCount = p26.uiTree, p26.swordCount

        if swordCount == nil then
            swordCount = 0
        end

        local t7 = {
            count = swordCount,
            icon = dragon_sword_ability_icon,
            timer = v25
        }

        src.update(uiTree, src.createElement(DragonSwordUIDisplay, t7))
    end
end

function self.mountStacksUI(p27, p28) -- line: 259
    -- upvalues: KnitClient (copy), src (copy), Players (copy), DragonSwordUIDisplay (copy), images (copy)
    local warlock_staff_image = images.kits.warlock.warlock_staff_image
    local v27 = p27:getKitSkinData(Players.LocalPlayer.Character)
    local v28 = if v27 == nil then v27 else v27.swordIcon

    if v28 ~= "" and v28 then
        warlock_staff_image = v27.swordIcon
    end

    local WarlockEnergy = Players.LocalPlayer:GetAttribute("WarlockEnergy")
    local StatusInfoListController = KnitClient.Controllers.StatusInfoListController

    if WarlockEnergy == nil then
        WarlockEnergy = 0
    end

    local t8 = {
        count = WarlockEnergy,
        icon = warlock_staff_image
    }

    p27.uiTree = StatusInfoListController:waitForSetupAddElement(src.createElement(DragonSwordUIDisplay, t8))
    p28:GiveTask(function() -- line: 279
        -- upvalues: p27 (copy), src (copy)
        if p27.uiTree then
            src.unmount(p27.uiTree)
        end
    end)
end

function self.getKitSkinData(_, p30) -- line: 285
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p30 then
        return nil
    end

    local v30 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p30)]

    if v30.dragon_sword then
        return v30.dragon_sword
    end
end

function self.createSwords(p31, p32, p33) -- line: 295
    -- upvalues: DragonSwordBalance (copy)
    local v31 = p31.userMap[p32]
    local v32 = if v31 == nil then v31 else #v31

    if v32 == nil then
        v32 = 0
    end

    if v31 == nil then
        v31 = {}
    end

    local v34 = math.min(p33, DragonSwordBalance.MAX_SWORD - #v31)
    local n1 = 0
    local v35 = false

    while true do
        if v35 then
            n1 += 1
        else
            v35 = true
        end

        if not (n1 < v34) then
            break
        end

        local v36 = p31:createSword(p32, v32 + n1 - 1)

        if v36 then
            table.insert(v31, v36)
        end
    end

    p31.userMap[p32] = v31
end

function self.createSword(p34, p35, p36) -- line: 335
    -- upvalues: ReplicatedStorage (copy), RunService (copy)
    local Character = p35.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if not Character then
        return nil
    end

    local Character2 = p35.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart
    end

    if not Character2 then
        return nil
    end

    local v37 = 0.7853981633974483 * p36 + p35.Character.PrimaryPart.Rotation.Y
    local v38 = v37
    local v41 = Vector3.new(math.sin(v37) * 5, 0, math.cos(v37) * 5)
    local v42 = v41
    local v43 = Character + v41 + Vector3.new(0, 2, 0)
    local v44 = p34:getKitSkinData(p35.Character)
    local DragonSword = ReplicatedStorage.Assets.Effects.DragonSword

    if if v44 == nil then v44 else v44.swordModel then
        DragonSword = v44.swordModel
    end

    local clone = DragonSword:Clone()

    clone.Parent = p34.swordModelFolder
    clone:PivotTo(CFrame.new(v43))

    if Character and clone then
        local n2 = 0
        local connection

        connection = RunService.Heartbeat:Connect(function(p37) -- line: 378
            -- upvalues: p34 (copy), p35 (copy), p36 (copy), v38 (ref), v42 (ref), clone (copy), n2 (ref), connection (ref)
            if clone and clone.Parent == p34.swordModelFolder then
                local Character = p35.Character
                local v45 = if Character == nil then Character else Character.PrimaryPart

                if Character and v45 then
                    local Position = Character:GetPivot().Position
                    local v46 = p34.userMap[p35]

                    if v46 ~= nil then
                        v46 = #v46
                    end

                    if v46 == nil then
                        v46 = 0
                    end

                    if v46 ~= 0 and v46 == v46 and v46 then
                        n2 += p37
                        v38 = 0.6283185307179586 * p36 + math.rad(v45.Orientation.Y)
                        v42 = Vector3.new(math.sin(v38) * 5, 0, math.cos(v38) * 5)

                        local _ = math.sin(n2 * 2) * 1
                        local v53 = Position + v42
                        local v56 = Vector3.new(0, math.sin(n2 + p36) / 4 + 2, 0)

                        clone:PivotTo(CFrame.new(v53 + v56))

                        return
                    end

                    connection:Disconnect()

                    return nil
                end

                connection:Disconnect()

                return nil
            end

            connection:Disconnect()

            return nil
        end)
    end

    return clone
end

function self.swordFire(p38, p39, p40) -- line: 423
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), InQuad (copy), Workspace (copy), default (copy), t1 (copy)
    local v57 = p38.userMap[p39]
    local PrimaryPart

    if not v57 or #v57 == 0 then
        return nil
    else
        PrimaryPart = p40.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end
    end

    if not PrimaryPart then
        return nil
    end

    local v59 = #v57
    local v60 = v57[v59]

    v57[v59] = nil
    p38.userMap[p39] = v57

    if not v60 then
        return nil
    end

    v60.Parent = Workspace

    local v61 = v60:WaitForChild("Handle", 3)

    if v61 ~= nil then
        v61 = v61:WaitForChild("Trail3", 3)
    end

    if v61 then
        v61.Enabled = true
    end

    local Character = p39.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local Unit = (PrimaryPart - Character).Unit
    local v62 = v60.PrimaryPart.Position + Vector3.new(0, 6, 0)
    local v63 = t1
    local v64 = p38:getKitSkinData(p39.Character)

    if if v64 == nil then v64 else v64.swordShootSounds then
        v63 = v64.swordShootSounds
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(v63)), {
        position = v62,
        category = AudioCategory.GAMEPLAY
    })
    default(0.2, InQuad, function(p41) -- line: 488
        -- upvalues: v60 (copy)
        v60:PivotTo(p41)
    end, v60.PrimaryPart.CFrame, CFrame.new(v62, PrimaryPart) * CFrame.Angles(1.5707963267948966, 0, 0))
    task.delay(0.2, function() -- line: 495
        -- upvalues: PrimaryPart (ref), v60 (copy), Unit (copy), InQuad (copy), default (copy)
        default(0.1, InQuad, function(p42) -- line: 496
            -- upvalues: v60 (copy)
            v60:PivotTo(p42)
        end, v60.PrimaryPart.CFrame, CFrame.new(PrimaryPart, PrimaryPart + Unit) * CFrame.Angles(1.5707963267948966, 0, 0))
    end)
    task.delay(0.3, function() -- line: 504
        -- upvalues: v60 (copy)
        v60:Destroy()
    end)
end

function self.swordUltEffect(p43, p44, p45) -- line: 508
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local v72 = p43.userMap[p44]
    local Character = p44.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not v72 or not Character or #p45 < 1 then
        return nil
    end

    p43.userMap[p44] = nil

    local n3 = 0
    local v73 = GameAnimationUtil:playAnimation(p44, AnimationType.DRAGON_SWORD_ULT)

    if p44 == Players.LocalPlayer then
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.DRAGON_SWORD_ULT_FP)
    end

    if v73 ~= nil then
        v73:AdjustSpeed(1.5)
    end

    local DRAGON_SWORD_ULT_CAST = GameSound.DRAGON_SWORD_ULT_CAST
    local v74 = p43:getKitSkinData(p44.Character)
    local v75 = if v74 == nil then v74 else v74.swordUltCastSound

    if v75 ~= "" and v75 then
        DRAGON_SWORD_ULT_CAST = v74.swordUltCastSound
    end

    AudioManager:playAudio(DRAGON_SWORD_ULT_CAST, {
        position = Character,
        category = AudioCategory.EFFECTS
    })

    if if v74 == nil then v74 else v74.swordDragonTransparentModel then
        local clone = v74.swordDragonTransparentModel:Clone()

        if not clone then
            return nil
        end

        AudioManager:playAudio(GameSound.DRAGON_ROAR, {
            fadeOutTime = 1,
            position = Character,
            category = AudioCategory.EFFECTS
        })
        clone:PivotTo(CFrame.new(Character + Vector3.new(0, 3, 0)))
        clone.Parent = Workspace

        local v76 = GameAnimationUtil:playAnimation(clone, AnimationType.DRAGON_SMASH_1)

        if v76 ~= nil then
            v76:AdjustSpeed(0.75)
        end

        task.delay(1.2, function() -- line: 576
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    local function v77(p46) -- line: 580
        -- upvalues: p45 (copy), n3 (ref), v74 (copy), AudioCategory (copy), AudioManager (copy), InQuad (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), GameSound (copy)
        p46.Parent = Workspace

        local v78 = p45[n3 + 1]
        local Descendants = p46:GetDescendants()

        local function v79(p47) -- line: 584
            if p47:IsA("ParticleEmitter") then
                p47.Enabled = true
            end
        end

        for v80, v81 in Descendants do
            local _ = v80 - 1

            if v81:IsA("ParticleEmitter") then
                v81.Enabled = true
            end
        end

        n3 += 1

        local v82 = v78 + Vector3.new(0, 10, 0)
        local v83 = v78 + Vector3.new(0, -1, 0)

        TweenService:Create(p46, TweenInfo.new(1.5), {
            WorldPivot = CFrame.new(v82)
        }):Play()
        default(0.9, InQuad, function(p48) -- line: 601
            -- upvalues: p46 (copy)
            p46:PivotTo(p48)
        end, p46.PrimaryPart.CFrame, CFrame.new(v82))

        local DragSwordCrack = ReplicatedStorage.Assets.Effects.DragSwordCrack
        local v84 = v74

        if v74 ~= nil then
            v84 = v74.swordCrackModel
        end

        if v84 then
            DragSwordCrack = v74.swordCrackModel:Clone()
        end

        local clone = DragSwordCrack:Clone()

        task.delay(0.9, function() -- line: 613
            -- upvalues: p46 (copy), v82 (copy), v83 (copy), clone (copy), v74 (copy), AudioCategory (copy), AudioManager (copy), InQuad (copy), Workspace (copy), default (copy), GameSound (copy)
            local DRAGON_SWORD_ULT_FALL = GameSound.DRAGON_SWORD_ULT_FALL
            local v85 = v74

            if v74 ~= nil then
                v85 = v74.swordUltFallSound
            end

            if v85 ~= "" and v85 then
                DRAGON_SWORD_ULT_FALL = v74.swordUltFallSound
            end

            AudioManager:playAudio(DRAGON_SWORD_ULT_FALL, {
                position = v82,
                category = AudioCategory.EFFECTS
            })
            task.delay(0.1, function() -- line: 626
                -- upvalues: v83 (copy), v74 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                local DRAGON_SWORD_ULT_LAND = GameSound.DRAGON_SWORD_ULT_LAND
                local v86 = v74

                if v74 ~= nil then
                    v86 = v74.swordUltLandSound
                end

                if v86 ~= "" and v86 then
                    DRAGON_SWORD_ULT_LAND = v74.swordUltLandSound
                end

                AudioManager:playAudio(DRAGON_SWORD_ULT_LAND, {
                    position = v83,
                    category = AudioCategory.EFFECTS
                })
            end)
            default(0.2, InQuad, function(p49) -- line: 640
                -- upvalues: p46 (copy)
                p46:PivotTo(p49)
            end, p46.PrimaryPart.CFrame, CFrame.new(v83))

            local Descendants = p46:GetDescendants()

            local function v87(p50) -- line: 644
                if p50:IsA("ParticleEmitter") then
                    p50.Rate *= 3
                end
            end

            for v88, v89 in Descendants do
                local _ = v88 - 1

                if v89:IsA("ParticleEmitter") then
                    v89.Rate *= 3
                end
            end

            clone:PivotTo(CFrame.new(v83 + Vector3.new(0, -1, 0)))
            clone.Parent = Workspace

            local Descendants2 = clone:GetDescendants()

            local function v90(p51) -- line: 657
                if p51:IsA("ParticleEmitter") then
                    p51:Emit(5)
                end
            end

            for v91, v92 in Descendants2 do
                local _ = v91 - 1

                if v92:IsA("ParticleEmitter") then
                    v92:Emit(5)
                end
            end
        end)
        task.delay(2, function() -- line: 666
            -- upvalues: p46 (copy), clone (copy)
            p46:Destroy()
            p46.Parent = nil
            clone:Destroy()
        end)
    end

    for v93, v94 in v72 do
        v77(v94, v93 - 1, v72)
    end
end

KnitClient.CreateController(self.new())

return nil
