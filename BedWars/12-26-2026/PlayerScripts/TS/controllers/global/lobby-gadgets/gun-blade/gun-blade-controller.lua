-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ColorUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.ColorUtil, out.AudioManager
local WatchCharacter = out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContentProvider, Players, ReplicatedStorage = services.CollectionService, services.ContentProvider, services.Players, services.ReplicatedStorage
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "gun-blade-balance")
local GunBladeBalance, GunBladeUtil = v1.GunBladeBalance, v1.GunBladeUtil
local KnockbackUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "knockback-util").KnockbackUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 42
        return "GunBladeController"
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
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GunBladeController"
    p1.modelMap = {}
    p1.maidMap = {}
    p1.animationMaid = Maid.new()
    p1.shotAnimationPreloaded = false
end

function self.KnitStart(p2) -- line: 60
    -- upvalues: AudioCategory (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GunBladeBalance (copy), GunBladeUtil (copy), BedwarsKit (copy), default (copy), SharedSyncEvents (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.KitController:watchKit(function(_, p4) -- line: 64
        -- upvalues: p2 (copy), KnitClient (copy), AnimationType (copy), BedwarsKit (copy)
        if p4 ~= BedwarsKit.GUN_BLADE or p2.shotAnimationPreloaded then
            return nil
        end

        p2.shotAnimationPreloaded = true
        KnitClient.Controllers.PreloadController:runPreload({
            animations = { AnimationType.GUN_BLADE_FIRE }
        })
    end)
    SharedSyncEvents.HandItemRendered:connect(function(p5) -- line: 74
        -- upvalues: p2 (copy), Players (copy), GunBladeUtil (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.entity)

        if not PlayerFromCharacter or PlayerFromCharacter == Players.LocalPlayer then
            return nil
        end

        if GunBladeUtil:isGunBlade(p5.itemType) then
            p2:equip(PlayerFromCharacter, p5.itemType)
        else
            p2:unequip(PlayerFromCharacter)
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p6) -- line: 87
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy)
        if p6.ability == AbilityId.HAND_GUN and p6.userCharacter == Players.LocalPlayer.Character then
            p2:fire()
        end
    end)
    default.Client:Get("HandGunFireEffect"):Connect(function(p7) -- line: 92
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local v4 = p2:getSkinMeta(p7.user)

        if p7.user ~= Players.LocalPlayer then
            local gunblade

            if v4 ~= nil then
                gunblade = v4.gunblade

                if gunblade ~= nil then
                    gunblade = gunblade.gunFireSound
                end
            else
                gunblade = v4
            end

            if gunblade == "" or not gunblade then
                gunblade = GameSound.GUN_BLADE_SHOT
            end

            AudioManager:playAudio(gunblade, {
                position = p7.position,
                category = AudioCategory.COSMETICS
            })
        end

        local GunFireEffect = ReplicatedStorage.Assets.Effects.GunFireEffect

        if v4 ~= nil then
            v4 = v4.gunblade

            if v4 ~= nil then
                v4 = v4.gunFireEffect
            end
        end

        local clone = (v4 or GunFireEffect):Clone()
        local position, position2 = p7.position, p7.position
        local v5 = p7.direction.Unit * 10

        clone:PivotTo(CFrame.new(position, position2 + v5))
        clone.Parent = Workspace

        local Descendants = clone:GetDescendants()

        local function v6(p8) -- line: 129
            if p8:IsA("ParticleEmitter") then
                p8:Emit(20)
            end
        end

        for v7, v8 in Descendants do
            local _ = v7 - 1

            if v8:IsA("ParticleEmitter") then
                v8:Emit(20)
            end
        end

        task.delay(0.5, function() -- line: 137
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    WatchCharacter(function(p9, p10) -- line: 141
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), GunBladeBalance (copy)
        p10:GetAttributeChangedSignal(tostring((math.abs(Players.LocalPlayer.UserId))) .. "HandGunMarked"):Connect(function() -- line: 142
            -- upvalues: p9 (copy), p10 (copy), p2 (copy), Players (copy)
            local Attribute = p10:GetAttribute(tostring((math.abs(Players.LocalPlayer.UserId))) .. "HandGunMarked")

            if Attribute ~= 0 and Attribute == Attribute and Attribute ~= "" and Attribute then
                p2:createMark(p9)
            else
                p2:clearMark(p9)
            end
        end)
        p10:GetAttributeChangedSignal("HandGunSpeed"):Connect(function() -- line: 150
            -- upvalues: p9 (copy), p10 (copy), p2 (copy), KnitClient (copy), Players (copy), GunBladeBalance (copy)
            if p10:GetAttribute("HandGunSpeed") ~= nil then
                if Players.LocalPlayer == p9 then
                    local speedMaid = p2.speedMaid

                    if speedMaid ~= nil then
                        speedMaid:Destroy()
                    end

                    p2.speedMaid = nil
                    p2.speedMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                        blockSprint = false,
                        moveSpeedMultiplier = GunBladeBalance.MARK_SPEED_MULTIPLIER
                    })
                end
            elseif Players.LocalPlayer == p9 and p2.speedMaid then
                p2.speedMaid:Destroy()
                p2.speedMaid = nil
            end
        end)
    end)
end

function self.isRelevantItem(_, p12) -- line: 172
    -- upvalues: GunBladeUtil (copy)
    return GunBladeUtil:isGunBlade(p12.itemType)
end

function self.onEnable(p13, p14, p15) -- line: 175
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy)
    p13:equip(Players.LocalPlayer, p14.itemType)
    task.spawn(function() -- line: 177
        -- upvalues: p13 (copy), p15 (copy)
        return p13:setUpAnimation(p15)
    end)
    p13:setupDestroyableYield(function() -- line: 181
        -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HAND_GUN, AbilityMeta[AbilityId.HAND_GUN].triggerConfig):expect()
    end)
end

function self.onDisable(p16) -- line: 185
    -- upvalues: Players (copy)
    p16:unequip(Players.LocalPlayer)
    p16:cleanUpAnimation()
end

function self.equip(p17, p18, p19) -- line: 190
    -- upvalues: Maid (copy), ReplicatedStorage (copy), ItemType (copy), WeldUtil (copy)
    p17:unequip(p18)

    local WoodHandGun = ReplicatedStorage.Assets.Effects.WoodHandGun
    local v11 = p17:getSkinMeta(p18)
    local gunblade

    if v11 ~= nil then
        gunblade = v11.gunblade

        if gunblade ~= nil then
            gunblade = gunblade.handGunModel
        end
    else
        gunblade = v11
    end

    if gunblade then
        WoodHandGun = if p19 == ItemType.IRON_GUN_BLADE then v11.gunblade.handGunModel.iron
            elseif p19 == ItemType.STONE_GUN_BLADE then v11.gunblade.handGunModel.stone
            elseif p19 == ItemType.DIAMOND_GUN_BLADE then v11.gunblade.handGunModel.diamond
            elseif p19 == ItemType.EMERALD_GUN_BLADE then v11.gunblade.handGunModel.emerald
            else v11.gunblade.handGunModel.wood
    elseif p19 == ItemType.IRON_GUN_BLADE then
        WoodHandGun = ReplicatedStorage.Assets.Effects.IronHandGun
    elseif p19 == ItemType.STONE_GUN_BLADE then
        WoodHandGun = ReplicatedStorage.Assets.Effects.StoneHandGun
    elseif p19 == ItemType.DIAMOND_GUN_BLADE then
        WoodHandGun = ReplicatedStorage.Assets.Effects.DiamondHandGun
    elseif p19 == ItemType.EMERALD_GUN_BLADE then
        WoodHandGun = ReplicatedStorage.Assets.Effects.EmeraldHandGun
    end

    local clone = WoodHandGun:Clone()

    if clone and p18.Character then
        local Descendants = clone:GetDescendants()

        local function v12(p20) -- line: 228
            p20:SetAttribute("VisibleInViewmodel", true)
        end

        for v13, v14 in Descendants do
            local _ = v13 - 1

            v14:SetAttribute("VisibleInViewmodel", true)
        end

        clone.Parent = p18.Character
        WeldUtil:weldAccessory(p18.Character, clone)

        local v15 = Maid.new()

        v15:GiveTask(clone)
        p17.modelMap[p18] = v15
    end
end

function self.unequip(p21, p22) -- line: 246
    local v16 = p21.modelMap[p22]

    if v16 ~= nil then
        v16:DoCleaning()
    end
end

function self.fire(p23) -- line: 254
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), KnockbackUtil (copy), default (copy), GameSound (copy)
    local CurrentCamera = Workspace.CurrentCamera
    local v17 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.CFrame.LookVector.Unit

    if not v17 then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.GAUNTLETS_JAB_1ST)

    local v18 = default.Client:Get("HandGunFireRequest"):CallServer({
        lookVector = v17
    })
    local v19 = not v18

    if not v19 then
        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2.PrimaryPart
        end

        v19 = Character2 ~= Character
    end

    if v19 then
        return nil
    end

    local v20 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.GUN_BLADE_FIRE), {
        fadeSamePriorityTracks = false,
        looped = false
    })

    if v20 then
        v20.Priority = Enum.AnimationPriority.Action2
    end

    local v21 = p23:getSkinMeta(Players.LocalPlayer)

    if v21 ~= nil then
        v21 = v21.gunblade

        if v21 ~= nil then
            v21 = v21.gunFireSound
        end
    end

    if v21 == "" or not v21 then
        v21 = GameSound.GUN_BLADE_SHOT
    end

    AudioManager:playAudio(v21, {
        category = AudioCategory.COSMETICS
    })

    local CharacterPosition, CharacterPosition2 = Character.Position, Character.Position
    local LookVector = CurrentCamera.CFrame.LookVector

    Character.CFrame = CFrame.new(CharacterPosition, CharacterPosition2 + LookVector * Vector3.new(1, 0, 1))

    if v18.recoilImpulse then
        KnockbackUtil.applyKnockbackPlatformStand(Character)
        Character:ApplyImpulse(v18.recoilImpulse)
    end
end

function self.createMark(p24, p25) -- line: 319
    -- upvalues: ColorUtil (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), EntityUtil (copy), BedwarsImageId (copy)
    p24:clearMark(p25)

    local Character = p25.Character

    if not Character then
        return nil
    end

    local v22 = make("BillboardGui", {
        ResetOnSpawn = false,
        AlwaysOnTop = true,
        Parent = Character.PrimaryPart,
        Size = UDim2.fromScale(3, 3),
        Children = {
            make("ImageLabel", {
                ImageTransparency = 0.25,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1.5, 0, 1.5, 0),
                Image = BedwarsImageId.GUN_BLADE_MARK,
                ImageColor3 = ColorUtil.WHITE
            })
        }
    })
    local v23 = EntityUtil:getPlayerFromEntityInstance(Character)

    if v23 and v23 == Players.LocalPlayer then
        CollectionService:AddTag(v22, "FirstPersonHidden")
    end

    local v24 = Maid.new()

    v24:GiveTask(v22)
    p24.maidMap[p25] = v24
end

function self.clearMark(p26, p27) -- line: 350
    local v25 = p26.maidMap[p27]

    if v25 ~= nil then
        v25:DoCleaning()
    end
end

function self.getSkin(_, p29) -- line: 358
    -- upvalues: KnitClient (copy)
    return if p29.Character then KnitClient.Controllers.KitSkinController:getKitSkin(p29.Character) else nil
end

function self.getSkinMeta(p30, p31) -- line: 365
    -- upvalues: BedwarsKitSkinMeta (copy)
    local v26 = p30:getSkin(p31)

    return if v26 then BedwarsKitSkinMeta[v26] else nil
end

function self.setUpAnimation(p32, p33) -- line: 372
    -- upvalues: AnimationUtil (copy), ContentProvider (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character

    if not Character then
        return nil
    end

    local v27 = Character:WaitForChild("Humanoid", 5)

    if not (v27 and p33()) then
        return nil
    end

    local v28, v29

    local function v30() -- line: 395
        -- upvalues: v28 (ref), v29 (ref)
        v28 = nil

        local v31 = v29

        if v31 ~= nil then
            v31:Stop(v29.Length > 0 and 0.1 or 0)
        end

        local v32 = v29

        if v32 ~= nil then
            v32:Destroy()
        end

        v29 = nil
    end

    p32.animationMaid:GiveTask(v30)

    local function v33() -- line: 401
        -- upvalues: LocalPlayer (copy), v27 (copy), v28 (ref), v29 (ref), AnimationUtil (copy), ContentProvider (copy), AnimationType (copy), GameAnimationUtil (copy)
        if v27:GetState() ~= Enum.HumanoidStateType.Running then
            v28 = nil

            local v34 = v29

            if v34 ~= nil then
                v34:Stop(v29.Length > 0 and 0.1 or 0)
            end

            local v35 = v29

            if v35 ~= nil then
                v35:Destroy()
            end

            v29 = nil

            return nil
        end

        local v36 = if v27.MoveDirection.Magnitude > 0 then AnimationType.GUN_BLADE_RUN else AnimationType.GUN_BLADE_IDLE

        if v36 == v28 then
            return nil
        end

        v28 = v36

        local v37 = v29

        if v37 ~= nil then
            v37:Stop(v29.Length > 0 and 0.1 or 0)
        end

        local v38 = v29

        if v38 ~= nil then
            v38:Destroy()
        end

        v29 = nil

        local v39 = GameAnimationUtil:getAssetId(v36)

        if v36 == AnimationType.GUN_BLADE_IDLE and ContentProvider:GetAssetFetchStatus(v39) == Enum.AssetFetchStatus.Failure then
            return nil
        end

        v29 = AnimationUtil:playAnimation(LocalPlayer, v39, {
            fadeSamePriorityTracks = false
        })

        if v29 then
            local v40 = v29

            v40.Priority = Enum.AnimationPriority.Movement
        end
    end

    p32.animationMaid:GiveTask(v27:GetPropertyChangedSignal("MoveDirection"):Connect(v33))
    p32.animationMaid:GiveTask(v27.StateChanged:Connect(v33))
    v33()
end

function self.cleanUpAnimation(p34) -- line: 429
    p34.animationMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
