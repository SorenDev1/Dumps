-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, MobileTouchType = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.MobileTouchType
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, TweenService, UserInputService = services.Players, services.RunService, services.TweenService, services.UserInputService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local WaterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "water-gun", "water-gun-util").WaterType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "water-guns", "water-gun-util")
local WATER_ATTRIBUTE, WATER_GUN_COST = v1.WATER_ATTRIBUTE, v1.WATER_GUN_COST
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WaterBar = RuntimeLib.import(script, script.Parent, "ui", "water-bar").WaterBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "RapidWaterGunController"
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
    -- upvalues: DeviceUtil (copy), Maid (copy), HandKnitController (copy), WaterType (copy)
    HandKnitController.constructor(p1)
    p1.Name = "RapidWaterGunController"
    p1.sprayingSpeedMaid = Maid.new()
    p1.sprayerModeMaid = Maid.new()
    p1.YTargetOffset = DeviceUtil.isMobileControls() and 0.25 or 0.05
    p1.userVisualEffectMap = {}
    p1.abilityUiMaid = Maid.new()
    p1.victimMap = {}
    p1.maid = Maid.new()
    p1.mobileConfirmMaid = Maid.new()
    p1.tickCount = 0
    p1.originalWaistPositions = {}
    p1.spraying = false
    p1.waterType = WaterType.DEFAULT
end

function self.isRelevantItem(_, p3) -- line: 66
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.AQUA_47
end

function self.KnitStart(p4) -- line: 69
    -- upvalues: Players (copy), ClientSyncEvents (copy), HandKnitController (copy), WaterType (copy), ItemType (copy)
    HandKnitController.KnitStart(p4)
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p5) -- line: 72
        -- upvalues: ItemType (copy)
        if p5.handItem.itemType ~= ItemType.AQUA_47 then
            return nil
        end

        p5:setCancelled(true)
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p6) -- line: 79
        if p6.projectileType == "water_bullet" or p6.projectileType == "slime_water_bullet" or p6.projectileType == "frost_water_bullet" then
            p6:setCancelled(true)
        end
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("WaterType"):Connect(function() -- line: 84
        -- upvalues: p4 (copy), Players (copy), WaterType (copy)
        local WaterType2 = Players.LocalPlayer:GetAttribute("WaterType")

        p4.waterType = if WaterType2 == nil then WaterType.DEFAULT else WaterType2
    end)
end

function self.onStartCharging(_) -- line: 93
end

function self.onStopCharging(_) -- line: 95
end

function self.onLaunch(_, _) -- line: 97
end

function self.onStartReload(_, _) -- line: 99
end

function self.onEnable(p13, _, p15) -- line: 101
    -- upvalues: Flamework (copy), src2 (copy), WaterBar (copy)
    p13.stillEnable = p15
    p13.maid:GiveTask(p13.sprayerModeMaid)
    p13.maid:GiveTask(p13.sprayingSpeedMaid)
    p13.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createFragment({
        WaterBar = src2.createElement(WaterBar)
    })))
    p13:enableRapidMode()
end

function self.onDisable(p16) -- line: 111
    p16:setupYield(function() -- line: 112
        -- upvalues: p16 (copy)
        p16:cleanUp()

        return function() -- line: 114
        end
    end)
    p16.stillEnable = nil
    p16.abilityUiMaid:DoCleaning()
    p16.maid:DoCleaning()
end

function self.beginHolding(p17, p18) -- line: 127
    -- upvalues: AnimationUtil (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), WATER_ATTRIBUTE (copy), WATER_GUN_COST (copy)
    if p17.spraying then
        return nil
    end

    p17.spraying = true
    p17.sprayingSpeedMaid:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 0.5,
        blockSprint = true
    }))

    local v4 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HEADHUNTER_AIM))

    p17.sprayingSpeedMaid:GiveTask(task.spawn(function() -- line: 143
        -- upvalues: p17 (copy), p18 (copy), Players (copy), WATER_ATTRIBUTE (copy), WATER_GUN_COST (copy)
        while true do
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if p17.stillEnable then
                local Attribute = Players.LocalPlayer:GetAttribute(WATER_ATTRIBUTE)

                if Attribute == nil then
                    Attribute = 0
                end

                if Attribute < WATER_GUN_COST then
                    break
                else
                    p17:fireRapidBullet(p18)
                end
            end

            if Character then
                p17.tickCount += 1
            end

            local v5 = task.wait(0.12000000000000001)

            if v5 ~= 0 and v5 == v5 and v5 then
                continue
            end

            return
        end

        p17:cleanUp()
    end))
    p17.sprayingSpeedMaid:GiveTask(function() -- line: 172
        -- upvalues: v4 (copy)
        if v4 ~= nil then
            v4:Stop()
        end

        if v4 ~= nil then
            v4:Destroy()
        end
    end)

    local v6 = KnitClient.Controllers.ViewmodelController:getFirstPersonHandItem()

    if v6 ~= nil then
        v6 = v6:WaitForChild("Handle", 1)

        if v6 ~= nil then
            v6 = v6:WaitForChild("EffectParticle", 1)
        end
    end

    if not v6 then
        return
    end

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.LookVector
    end

    if CurrentCamera then
        local _ = (Players.LocalPlayer.Character:GetPrimaryPartCFrame().Position + CurrentCamera) * 15
    end
end

function self.fireRapidBullet(p19, p20) -- line: 207
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
    local v7 = EntityUtil:getLocalPlayerEntity()

    if v7 ~= nil then
        v7 = v7:getHandItemInstanceFromCharacter()
    end

    if not v7 then
        return nil
    end

    if KnitClient.Controllers.ViewmodelController:isVisible() then
        v7 = KnitClient.Controllers.ViewmodelController:getFirstPersonHandItem()
    end

    KnitClient.Controllers.QuickCastBulletController:fireLocalProjectile(p19:getBulletType(), v7, p20)
    AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HEADHUNTER_SHOOT))
    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.HEADHUNTER_SHOOT_FP)
    AudioManager:playAudio(RandomUtil.fromList(GameSound.WATER_SHOT_1, GameSound.WATER_SHOT_2, GameSound.WATER_SHOT_3, GameSound.WATER_SHOT_4), {
        category = AudioCategory.COSMETICS
    })
end

function self.cleanUp(p21) -- line: 225
    -- upvalues: Players (copy), TweenService (copy)
    p21.spraying = false
    p21.sprayingSpeedMaid:DoCleaning()
    p21.mobileConfirmMaid:DoCleaning()
    p21.tickCount = 0

    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    local UpperTorso = Character:FindFirstChild("UpperTorso")

    if not UpperTorso then
        return nil
    end

    local Waist = UpperTorso:FindFirstChild("Waist")

    if Waist and p21.originalWaistC0 then
        TweenService:Create(Waist, TweenInfo.new(0.085, Enum.EasingStyle.Linear), {
            Transform = p21.originalWaistC0
        }):Play()
    end
end

function self.enableRapidMode(p22) -- line: 246
    -- upvalues: Flamework (copy), MobileTouchType (copy), Players (copy), RunService (copy), UserInputService (copy), CooldownId (copy)
    local v8

    p22.sprayerModeMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Water-Gun",
        boundFunction = function(_, p24, p25) -- boundFunction | line: 251
            -- upvalues: p22 (copy), v8 (ref), Flamework (copy), RunService (copy), CooldownId (copy)
            if p24 == Enum.UserInputState.Begin then
                if p25.UserInputType == Enum.UserInputType.Touch then
                    v8 = p25
                end

                local function v10() -- line: 256
                    -- upvalues: p25 (copy), p22 (copy), RunService (copy)
                    if not (p22.stillEnable and p22.stillEnable()) or p25.UserInputState == Enum.UserInputState.End or p25.UserInputState == Enum.UserInputState.Cancel then
                        return nil
                    end

                    if p25.UserInputType == Enum.UserInputType.Touch then
                        local n1 = 0

                        p22.mobileConfirmMaid:DoCleaning()
                        RunService:BindToRenderStep("water-gun-mobile-confirm", 250, function(p26) -- line: 267
                            -- upvalues: n1 (ref), p22 (copy)
                            n1 += p26

                            if not (n1 >= 0.3) then
                                return
                            end

                            p22.mobileConfirmMaid:DoCleaning()

                            if p22.spraying then
                                return nil
                            end

                            if p22.stillEnable then
                                p22:beginHolding(false)
                            end
                        end)
                        p22.mobileConfirmMaid:GiveTask(function() -- line: 279
                            -- upvalues: RunService (copy)
                            RunService:UnbindFromRenderStep("water-gun-mobile-confirm")
                        end)

                        return Enum.ContextActionResult.Pass
                    end

                    p22:beginHolding(false)
                end

                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.FROSTY_GUN) then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(CooldownId.FROSTY_GUN, "callback", function() -- line: 287
                        -- upvalues: v10 (copy)
                        v10()
                    end)
                end

                v10()
            elseif p24 == Enum.UserInputState.End then
                if v8 and p25 ~= v8 then
                    return nil
                end

                v8 = nil
                p22:cleanUp()
            end

            return Enum.ContextActionResult.Pass
        end,
        mobile = {
            touchType = MobileTouchType.TouchBeginEnd
        },
        priority = Enum.ContextActionPriority.Low.Value
    })
    p22.sprayerModeMaid:GiveTask(UserInputService.TouchMoved:Connect(function(p27, _) -- line: 307
        -- upvalues: p22 (copy), v8 (ref), Players (copy)
        if p27 ~= v8 then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildWhichIsA("Humanoid")

            if Character ~= nil then
                Character = Character.MoveDirection
            end
        end

        if Character ~= nil and Character ~= Vector3.new() then
            p22.mobileConfirmMaid:DoCleaning()
        end
    end))
end

function self.disableRapidMode(p29) -- line: 324
    p29.sprayerModeMaid:DoCleaning()
    p29:cleanUp()
end

function self.swap(p30) -- line: 328
    -- upvalues: Flamework (copy), AbilityId (copy)
    if not p30:isEnabled() then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.WATER_GUN_SWAP)
end

function self.isInFront(_, p32, p33, p34, _) -- line: 334
    return p33:Dot((p32 - p34).Unit) > 0
end

function self.getBulletType(p36) -- line: 347
    -- upvalues: WaterType (copy)
    if p36.waterType == WaterType.FROSTY then
        return "frost_water_bullet"
    end

    if p36.waterType == WaterType.SLIME then
        return "slime_water_bullet"
    end

    return "water_bullet"
end

local function calculateLookAtAngles(p37, p38) -- line: 358
    local v11 = p38 - p37.Position
    local v13 = -(math.atan(v11.Z / v11.X) + (if v11.X > 0 then 3.141592653589793 else 0)) + 1.5707963267948966
    local Position = p37.Position
    local v14 = (v13 - select(2, (p37 - Position):ToEulerAnglesYXZ()) + 1.5707963267948966) % 6.283185307179586 - 1.5707963267948966

    if math.abs(v14) > 1.7278759594743864 then
        return 0, 3.141592653589793
    end

    local v15 = math.clamp(v14, -1.288052987971815, 1.288052987971815) + 3.141592653589793
    local v18 = math.sqrt(math.pow(v11.X, 2) + math.pow(v11.Z, 2))

    return math.clamp(math.atan(v11.Y / v18) - (p37 - p37.Position):ToEulerAnglesYXZ(), -0.3141592653589793, 0.3141592653589793), v15
end

KnitClient.CreateController(self.new())

return nil
