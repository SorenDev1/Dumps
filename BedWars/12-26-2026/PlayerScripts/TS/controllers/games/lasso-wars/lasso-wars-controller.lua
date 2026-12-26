-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, GameQueryUtil, AudioManager = out.AudioCategory, out.DeviceUtil, out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local LassoWarsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-util").LassoWarsUtil
local GrapplingHookConst = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "grappling-hook", "grappling-hook-util").GrapplingHookConst
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local LassoWarsDeathmatchHud = RuntimeLib.import(script, script.Parent, "ui", "lasso-wars-deathmatch-hud").LassoWarsDeathmatchHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "LassoWarsController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.LASSO_WARS })
    p1.Name = "LassoWarsController"
    p1.playerLassoModifierMap = {}
    p1.transitMaid = Maid.new()
    p1.FORCE_SCALAR = 400
    p1.RUNTIME_MULT = 0.12
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: Flamework (copy), MapUtil (copy), DeviceUtil (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), GameKnitController (copy), BedwarsAppIds (copy), default (copy), GameSound (copy), LassoWarsDeathmatchHud (copy)
    GameKnitController.KnitStart(p2)
    default.Client:Get("LassoWars_UpgradeComplete"):Connect(function(p3) -- line: 67
        -- upvalues: p2 (copy), MapUtil (copy)
        local v3 = MapUtil.getOrCreate(p2.playerLassoModifierMap, p3.player, function() -- line: 69
            return {}
        end)

        MapUtil.getOrCreate(v3, p3.upgradeType, function() -- line: 73
            -- upvalues: p3 (copy)
            return {
                level = 0,
                upgradeType = p3.upgradeType
            }
        end).level = p3.level
    end)
    default.Client:Get("LassoWars_LassoArmorBroken"):Connect(function(p4) -- line: 81
        -- upvalues: AudioManager (copy), GameSound (copy)
        local Character = p4.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        AudioManager:playAudio(GameSound.EMERALD_SHIELD_BREAK, {
            position = Character.Position
        })
    end)
    default.Client:Get("LassoWars_AddCurrency"):Connect(function(p5) -- line: 96
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
        local Character = p5.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        task.spawn(function() -- line: 106
            -- upvalues: Character (ref), AudioManager (copy), GameSound (copy)
            local COIN_FOUNTAIN_2 = GameSound.COIN_FOUNTAIN_2
            local v4 = Character

            if Character ~= nil then
                v4 = Character.Position
            end

            local t4 = {
                position = v4
            }

            t4.volumeMultiplier = 2
            AudioManager:playAudio(COIN_FOUNTAIN_2, t4)
            task.wait(0.1)

            local COIN_FOUNTAIN_1 = GameSound.COIN_FOUNTAIN_1
            local v5 = Character

            if Character ~= nil then
                v5 = Character.Position
            end

            local t5 = {
                position = v5
            }

            t5.volumeMultiplier = 2
            AudioManager:playAudio(COIN_FOUNTAIN_1, t5)
        end)
        p2:createCoin(Vector3.new(0, 4, 0), Character, true)
    end)
    default.Client:Get("LassoWars_SetupShops"):Connect(function(p6) -- line: 135
        -- upvalues: p2 (copy), Flamework (copy), DeviceUtil (copy), KnitClient2 (copy), BedwarsAppIds (copy)
        local shopParts = p6.shopParts

        local function v6(p7) -- line: 137
            -- upvalues: p2 (copy), Flamework (copy), DeviceUtil (copy), KnitClient2 (copy), BedwarsAppIds (copy)
            KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
                ObjectText = "Upgrades",
                ActionText = "Shop",
                AutoLocalize = false,
                RequiresLineOfSight = false,
                MaxActivationDistance = 10,
                ClickablePrompt = DeviceUtil.isMobileControls(),
                KeyboardKeyCode = Enum.KeyCode.F,
                Parent = p7
            }).Triggered:Connect(function() -- line: 149
                -- upvalues: p2 (copy), Flamework (copy), BedwarsAppIds (copy)
                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.LASSO_WARS_UPGRADE_SHOP_APP) then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.LASSO_WARS_UPGRADE_SHOP_APP)
                else
                    p2:openUpgradeShop()
                end
            end)
        end

        for v7, v8 in shopParts do
            v6(v8, v7 - 1, shopParts)
        end
    end)
    default.Client:Get("LassoGrapplingHookStartTransit"):Connect(function(p8) -- line: 162
        -- upvalues: p2 (copy), Players (copy)
        p2:transit(Players.LocalPlayer, p8.endGoal, p8.hitBasePart)
    end)
    default.Client:Get("LassoGrapplingHookCutLine"):Connect(function(_) -- line: 165
        -- upvalues: p2 (copy)
        p2.transitMaid:DoCleaning()
    end)
    default.Client:Get("LassoWars_OpenHUD"):Connect(function(_) -- line: 168
        -- upvalues: Flamework (copy), LassoWarsDeathmatchHud (copy)
        if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("LassoWarsDeathmatchHud") then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "LassoWarsDeathmatchHud",
                app = LassoWarsDeathmatchHud
            }, {})
        end
    end)
end

function self.onGameInit(_) -- line: 177
    -- upvalues: KnitClient (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.COIN_FOUNTAIN_2,
            GameSound.COIN_FOUNTAIN_1,
            GameSound.EMERALD_SHIELD_BREAK
        }
    })
end

function self.createCoin(_, p13, p14, p15) -- line: 190
    -- upvalues: ReplicatedStorage (copy), RunService (copy), Workspace (copy), CFrameUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.LassoCoin:Clone()

    if p14 then
        clone.Parent = p14

        local Position = p14.Position

        clone:PivotTo(CFrame.new(Position + p13))
    else
        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(p13))
    end

    local SpinPivot = clone.Pivot.SpinPivot
    local n1 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p16) -- line: 210
        -- upvalues: p13 (copy), p14 (copy), p15 (copy), clone (copy), SpinPivot (copy), n1 (ref), connection (ref), CFrameUtil (copy)
        n1 += p16

        local v9 = 100 * p16

        CFrameUtil.rotateLocalDegrees(SpinPivot, Vector3.new(0, 1, 0) * v9)

        if p14 then
            local Position = p14.Position

            CFrameUtil.setPosition(clone, Position + p13)
        end

        if p15 and n1 > 1 then
            local v10 = n1 - 1

            if v10 >= 1 then
                clone:Destroy()

                if connection then
                    connection:Disconnect()
                end
            else
                clone.Pivot.SpinPivot.GoldCoin.Transparency = v10
            end
        end
    end)
    clone.Destroying:Connect(function() -- line: 240
        -- upvalues: connection (ref)
        if connection then
            connection:Disconnect()
        end
    end)

    return clone
end

function self.requestLassoUpgrade(_, p18) -- line: 247
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), LassoWarsUtil (copy), default (copy), GameSound (copy)
    local v11 = default.Client:Get("LassoWars_RequestUpgrade"):CallServer({
        upgradeType = p18
    })

    if v11 ~= 0 and v11 == v11 and v11 then
        LassoWarsUtil.setUpgradeLevelForPlayer(Players.LocalPlayer, p18, v11)
        AudioManager:playAudio(GameSound.BEDWARS_PURCHASE_ITEM, {
            category = AudioCategory.UI
        })

        return v11
    end

    AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)

    return v11
end

function self.openUpgradeShop(_) -- line: 266
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.LASSO_WARS_UPGRADE_SHOP_APP) then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.LASSO_WARS_UPGRADE_SHOP_APP)
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.LASSO_WARS_UPGRADE_SHOP_APP, {})
end

function self.transit(p20, p21, p22, _) -- line: 272
    -- upvalues: GameQueryUtil (copy), KnitClient (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), GrapplingHookConst (copy)
    local v12 = p22
    local v13 = p22 + Vector3.new(0, 1, 0)

    v12 = v13

    if p21 ~= Players.LocalPlayer then
        return nil
    end

    local Character, Character2 = p21.Character, p21.Character

    if Character2 ~= nil then
        Character2 = Character2:FindFirstChild("Humanoid")
    end

    if not (Character and Character2) then
        return nil
    end

    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart == nil then
        return nil
    end

    local AssemblyMass = PrimaryPart.AssemblyMass

    Character.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, 20, 0)

    if not GameQueryUtil:raycast(PrimaryPart.Position + Vector3.new(0, -5, 0), (Vector3.new(0, -100, 0))) and Character2:GetState() == Enum.HumanoidStateType.Freefall then
        Character.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, Workspace.Gravity / 3, 0)
    end

    local _ = (v13 - Character.PrimaryPart.Position).Magnitude
    local RootPart = Character2.RootPart

    if not RootPart then
        return nil
    end

    local v15 = RootPart:WaitForChild("RootRigAttachment", 3)

    if not v15 then
        return nil
    end

    local v16 = make("VectorForce", {
        Name = "LiftForce",
        Force = Vector3.new(0, 0, 0),
        ApplyAtCenterOfMass = true,
        Parent = RootPart,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = v15
    })
    local v17 = make("VectorForce", {
        Name = "SwivelForce",
        Force = Vector3.new(0, 0, 0),
        ApplyAtCenterOfMass = true,
        Parent = RootPart,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = v15
    })
    local v18 = make("BodyForce", {
        Name = "AntiGravity",
        Force = Vector3.new(0, 0, 0),
        Parent = PrimaryPart
    })
    local v19 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        constantSpeedMultiplier = GrapplingHookConst.SPEED
    })

    Character2:ChangeState(Enum.HumanoidStateType.Freefall)
    Character2.PlatformStand = true
    task.delay(0.1, function() -- line: 340
        -- upvalues: Character2 (ref)
        Character2.PlatformStand = false
    end)

    local n2 = 0.5
    local n3 = 0

    RunService:BindToRenderStep("LassoGrappleHook", Enum.RenderPriority.Last.Value, function(p24) -- line: 345
        -- upvalues: v12 (ref), p20 (copy), p21 (copy), Character (copy), Character2 (ref), PrimaryPart (copy), AssemblyMass (ref), v16 (copy), v17 (copy), v18 (copy), n2 (ref), n3 (ref), GrapplingHookConst (copy)
        n3 += p24

        local v21 = n2

        n2 = math.clamp(v21 - p24 / 0.5, 0, 0.5)

        local Character3 = p21.Character
        local v22 = if Character3 == nil then Character3 else Character3.PrimaryPart

        if Character3 ~= Character or not v22 or v22 ~= PrimaryPart then
            p20.transitMaid:DoCleaning()

            return nil
        end

        local Position = v22.Position
        local Unit = (v12 - Position).Unit

        AssemblyMass = v22.AssemblyMass
        v16.Force = Unit * p20.FORCE_SCALAR * AssemblyMass

        local MoveDirection = Character2.MoveDirection
        local v24 = (MoveDirection - Unit * MoveDirection:Dot(Unit)) * p20.FORCE_SCALAR
        local v25 = n2
        local AssemblyMass3 = AssemblyMass

        v17.Force = v24 * v25 * AssemblyMass3 * 1.2
        v18.Force = GrapplingHookConst.FORCE_ADDITIVE * AssemblyMass

        local AssemblyLinearVelocity = v22.AssemblyLinearVelocity
        local v26 = Unit * 20
        local v28 = n3

        v22.AssemblyLinearVelocity = AssemblyLinearVelocity:Lerp(v26, (math.clamp(v28 * p20.RUNTIME_MULT, 0, 1)))
    end)
    p20.transitMaid:GiveTask(function() -- line: 385
        -- upvalues: Character2 (ref), v16 (copy), v17 (copy), v18 (copy), v19 (copy), RunService (copy)
        RunService:UnbindFromRenderStep("LassoGrappleHook")
        v16:Destroy()
        v17:Destroy()
        v18:Destroy()
        v19.Destroy()
        Character2:ChangeState(Enum.HumanoidStateType.Landed)
    end)
end

function self.getLassoModifierMapForPlayer(p25, p26) -- line: 395
    -- upvalues: MapUtil (copy), Players (copy)
    if p26 ~= nil and p26 == Players.LocalPlayer then
        local v29 = MapUtil.getOrCreate(p25.playerLassoModifierMap, p26, function() -- line: 402
            return {}
        end)

        if p26 then
            return v29
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
