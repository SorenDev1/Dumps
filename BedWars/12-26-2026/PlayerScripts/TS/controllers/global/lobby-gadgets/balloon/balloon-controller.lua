-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ActionButton, ConstantManager, DeviceUtil = out.AudioCategory, out.ActionButton, out.ConstantManager, out.DeviceUtil
local GameQueryUtil, GameTheme, GamepadAction, MobileButton = out.GameQueryUtil, out.GameTheme, out.GamepadAction, out.MobileButton
local RandomUtil, AudioManager, WatchCharacter = out.RandomUtil, out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local BalloonSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "balloon", "balloon-skin").BalloonSkin
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local v2 = ConstantManager.registerConstants(script, {
    DragConstant = 4.5
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "BalloonController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 60
    -- upvalues: Maid (copy), make (copy), Workspace (copy), HandKnitController (copy)
    HandKnitController.constructor(p1, ...)
    p1.Name = "BalloonController"
    p1.maid = Maid.new()
    p1.clientBalloonHookFolder = make("Folder", {
        Name = "ClientBalloonHooks",
        Parent = Workspace
    })
    p1.balloonPhysicsEnabled = false
    p1.balloonPhysicsMaid = Maid.new()
    p1.lastTntDrop = 0
    p1.clientBalloonAttachment = {}
    p1.playerBalloonHeartbeatMap = {}
end

function self.KnitStart(p2) -- line: 74
    -- upvalues: RuntimeLib (copy), Flamework (copy), default (copy), MapUtil (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), WatchCharacter (copy), CollectionService (copy), Players (copy), RunService (copy), TweenService (copy), Workspace (copy), HandKnitController (copy), BalloonSkin (copy), InventoryUtil (copy), ItemType (copy), default2 (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)

    local v5 = Workspace:WaitForChild("BalloonRoots", 10)

    if not (if v5 == nil then v5 else v5:IsA("Folder")) then
        default.Warn("[BalloonController] BalloonRoots folder was not available after 10 seconds.")

        return nil
    end

    p2.balloonRootsFolder = v5
    RunService.Heartbeat:Connect(function(_) -- line: 86
        -- upvalues: p2 (copy), MapUtil (copy)
        for _, v6 in MapUtil.keys(p2.clientBalloonAttachment) do
            local v7 = p2.clientBalloonAttachment[v6]

            if v7 then
                if v6.Parent then
                    v7.CFrame = v6.Balloon.CFrame
                else
                    v7:Destroy()
                    p2.clientBalloonAttachment[v6] = nil
                end
            end
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "drop-tnt",
        priority = 4000,
        boundFunction = function(_, p5, _) -- boundFunction | line: 104
            -- upvalues: p2 (copy), Players (copy), InventoryUtil (copy), ItemType (copy)
            if p5 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:GetAttribute("InflatedBalloons")
            end

            if Character == nil then
                Character = 0
            end

            if Character == 0 then
                return Enum.ContextActionResult.Pass
            end

            local v9 = InventoryUtil.getHandItem(Players.LocalPlayer)

            if v9 ~= nil then
                v9 = v9.itemType
            end

            if v9 ~= ItemType.TNT then
                return Enum.ContextActionResult.Pass
            end

            p2:dropTNT()

            return Enum.ContextActionResult.Sink
        end
    })
    default2.Client:WaitFor("BalloonPopped"):andThen(function(p7) -- line: 132
        -- upvalues: p2 (copy), RuntimeLib (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), TweenService (copy), BalloonSkin (copy), GameSound (copy)
        p7:Connect(function(p8) -- line: 133
            -- upvalues: p2 (copy), RuntimeLib (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), TweenService (copy), BalloonSkin (copy), GameSound (copy)
            local Balloon

            if p8 ~= nil then
                Balloon = p8:FindFirstChild("Balloon")

                if Balloon ~= nil then
                    Balloon = Balloon:FindFirstChild("PopEffect")
                end
            else
                Balloon = p8
            end

            if not Balloon then
                return nil
            end

            p8.Balloon.PopEffect:Emit(20)

            local Position = if p8:GetAttribute("BalloonOwner") == Players.LocalPlayer.UserId then nil else p8.Balloon.Position
            local BALLOON_POP = GameSound.BALLOON_POP

            if BalloonSkin.BALLOON_POP_SOUNDS and #BalloonSkin.BALLOON_POP_SOUNDS > 0 then
                BALLOON_POP = RandomUtil.fromList(unpack(BalloonSkin.BALLOON_POP_SOUNDS))
            end

            AudioManager:playAudio(BALLOON_POP, {
                position = Position,
                category = AudioCategory.COSMETICS
            })

            local Balloon2 = p8:FindFirstChild("Balloon")

            if Balloon2 then
                TweenService:Create(Balloon2, TweenInfo.new(0.3), {
                    Size = Vector3.new(0, 0, 0)
                }):Play()
                RuntimeLib.Promise.delay(0.1):andThen(function() -- line: 163
                    -- upvalues: Balloon2 (copy), TweenService (copy)
                    if not Balloon2.Parent then
                        return nil
                    end

                    TweenService:Create(Balloon2, TweenInfo.new(0.2), {
                        Transparency = 1
                    }):Play()
                end)
            end

            local RopeConstraint = p8:FindFirstChild("RopeConstraint")

            if RopeConstraint then
                TweenService:Create(RopeConstraint, TweenInfo.new(0.3), {
                    Thickness = 0
                }):Play()
            end

            local PlayerByUserId = Players:GetPlayerByUserId(p8:GetAttribute("BalloonOwner"))
            local Character

            if PlayerByUserId ~= nil then
                Character = PlayerByUserId.Character

                if Character ~= nil then
                    Character = Character:GetAttribute("InflatedBalloons")
                end
            else
                Character = PlayerByUserId
            end

            local v10 = Character == 1 and p8:GetAttribute("DeflatedBalloon")

            if v10 ~= 0 and v10 == v10 and v10 ~= "" and v10 then
                local v11 = p2.playerBalloonHeartbeatMap[PlayerByUserId]

                if v11 ~= nil then
                    v11:Disconnect()
                end

                p2.playerBalloonHeartbeatMap[PlayerByUserId] = nil
            end
        end)
    end)
    WatchCharacter(function(p9, p10, p11) -- line: 203
        -- upvalues: p2 (copy), AudioManager (copy), CollectionService (copy), Players (copy), GameSound (copy)
        p11:GiveTask(CollectionService:GetInstanceAddedSignal("InflatedBalloon:" .. p9.Name):Connect(function(p12) -- line: 204
            -- upvalues: p9 (copy), p10 (copy), p11 (copy), p2 (copy), AudioManager (copy), Players (copy), GameSound (copy)
            if not p2.playerBalloonHeartbeatMap[p9] then
                p11:GiveTask(p2:enableBalloonAttachment(p9, p10))
            end

            local v12 = p2:getBalloonAttachment(p9)

            if not v12 then
                return nil
            end

            p2:hookBalloon(p9, v12, p12)

            local Position = if p12:GetAttribute("BalloonOwner") == Players.LocalPlayer.UserId then nil else p12.Balloon.Position

            AudioManager:playAudio(GameSound.BALLOON_INFLATE, {
                position = Position
            })
        end))

        if p9 ~= Players.LocalPlayer then
            return
        end

        p10:GetAttributeChangedSignal("InflatedBalloons"):Connect(function() -- line: 225
            -- upvalues: p10 (copy), p2 (copy)
            local InflatedBalloons = p10:GetAttribute("InflatedBalloons")

            if not (InflatedBalloons > 0) or p2.balloonPhysicsEnabled then
                if InflatedBalloons == 0 and p2.balloonPhysicsEnabled then
                    p2.balloonPhysicsMaid:DoCleaning()
                end
            else
                p2:enableBalloonPhysics(p10)
            end
        end)
        p11:GiveTask(function() -- line: 233
            -- upvalues: p2 (copy)
            p2.balloonPhysicsMaid:DoCleaning()
        end)
    end)
end

function self.enableBalloonAttachment(p13, p14, p15) -- line: 245
    -- upvalues: default (copy), GameQueryUtil (copy), Maid (copy), RunService (copy)
    local v13 = Maid.new()
    local balloonRootsFolder = p13.balloonRootsFolder

    if balloonRootsFolder ~= nil then
        balloonRootsFolder = balloonRootsFolder:WaitForChild("BalloonRoot:" .. p14.Name, 5)
    end

    if not (if balloonRootsFolder == nil then balloonRootsFolder else balloonRootsFolder:IsA("BasePart")) then
        default.Warn("[BalloonController] Balloon root was not available for " .. p14.Name .. ".")

        return v13
    end

    GameQueryUtil:setQueryIgnored(balloonRootsFolder, true)

    local v14 = p13.playerBalloonHeartbeatMap[p14]

    if v14 then
        v14:Disconnect()
    end

    local UpperTorso

    if p15 ~= nil then
        UpperTorso = p15:FindFirstChild("UpperTorso")

        if UpperTorso ~= nil then
            UpperTorso = UpperTorso:FindFirstChild("BodyBackAttachment")
        end
    else
        UpperTorso = p15
    end

    local v15 = UpperTorso
    local Heartbeat = RunService.Heartbeat
    local balloonRootsFolder2 = balloonRootsFolder
    local connection = Heartbeat:Connect(function(_) -- line: 275
        -- upvalues: p15 (copy), v15 (ref), balloonRootsFolder2 (copy)
        if not v15 then
            local v16 = p15

            if p15 ~= nil then
                v16 = p15:FindFirstChild("UpperTorso")

                if v16 ~= nil then
                    v16 = v16:FindFirstChild("BodyBackAttachment")
                end
            end

            v15 = v16
        end

        if v15 then
            balloonRootsFolder2.CFrame = v15.WorldCFrame
        end
    end)

    p13.playerBalloonHeartbeatMap[p14] = connection

    if v13 ~= nil then
        v13:GiveTask(function() -- line: 296
            -- upvalues: p13 (copy), p14 (copy)
            local v17 = p13.playerBalloonHeartbeatMap[p14]

            if v17 then
                v17:Disconnect()
                p13.playerBalloonHeartbeatMap[p14] = nil
            end
        end)
    end

    return v13
end

function self.getBalloonAttachment(p17, p18) -- line: 310
    -- upvalues: default (copy)
    local balloonRootsFolder = p17.balloonRootsFolder

    if balloonRootsFolder ~= nil then
        balloonRootsFolder = balloonRootsFolder:WaitForChild("BalloonRoot:" .. p18.Name, 5)
    end

    if balloonRootsFolder ~= nil then
        balloonRootsFolder = balloonRootsFolder:WaitForChild("Attachment", 3)
    end

    if if balloonRootsFolder == nil then balloonRootsFolder else balloonRootsFolder:IsA("Attachment") then
        return balloonRootsFolder
    end

    default.Warn("[BalloonController] Balloon attachment was not available for " .. p18.Name .. ".")

    return nil
end

function self.hookBalloon(p19, p20, p21, p22) -- line: 331
    -- upvalues: default (copy), GameQueryUtil (copy), make (copy), Players (copy)
    local v18 = p22:WaitForChild("RopeConstraint", 3)

    if not (if v18 == nil then v18 else v18:IsA("RopeConstraint")) then
        default.Warn("[BalloonController] RopeConstraint was not available for " .. p22.Name .. ".")

        return nil
    end

    v18.Attachment0 = p21

    if p20 == Players.LocalPlayer then
        v18.Attachment1 = p22.Balloon.Attachment
    else
        local v19 = make("Part", {
            CanCollide = false,
            Anchored = true,
            Transparency = 1,
            Parent = p19.clientBalloonHookFolder
        })
        local v20 = make("Attachment", {
            Parent = v19
        })

        GameQueryUtil:setQueryIgnored(v19, true)
        p19.clientBalloonAttachment[p22] = v19
        v18.Attachment1 = v20
    end
end

function self.dropTNT(p23) -- line: 361
    -- upvalues: default2 (copy)
    if tick() < p23.lastTntDrop + 0.25 then
        return false
    end

    p23.lastTntDrop = tick()
    default2.Client:Get("DropTnt"):SendToServer()

    return true
end

function self.enableBalloonPhysics(p24, p25) -- line: 369
    -- upvalues: Flamework (copy), default (copy), ActionButton (copy), DeviceUtil (copy), GameTheme (copy), GamepadAction (copy), MobileButton (copy), KnitClient (copy), Maid (copy), make (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), BedwarsUI (copy), BedwarsImageId (copy), v2 (copy)
    p24.balloonPhysicsMaid:DoCleaning()

    local Humanoid = p25:FindFirstChild("Humanoid")

    p24.balloonPhysicsEnabled = true
    p24.balloonPhysicsMaid:GiveTask(function() -- line: 373
        -- upvalues: p24 (copy)
        p24.balloonPhysicsEnabled = false
    end)
    p24.balloonPhysicsMaid:GiveTask(function() -- line: 376
        -- upvalues: p25 (copy)
        if p25.Parent then
            local PrimaryPart = p25.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart:FindFirstChild("BalloonForce")
            end

            if PrimaryPart then
                PrimaryPart:Destroy()
            end
        end
    end)

    local v21 = Maid.new()

    p24.balloonPhysicsMaid:GiveTask(Humanoid.StateChanged:Connect(function(_, p27) -- line: 396
        -- upvalues: v21 (copy), KnitClient (copy)
        if p27 == Enum.HumanoidStateType.Freefall then
            v21:GiveTask((KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                constantSpeedMultiplier = 0.65
            })))
        else
            v21:DoCleaning()
        end
    end))

    if Humanoid:GetState() == Enum.HumanoidStateType.Freefall then
        v21:GiveTask((KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            constantSpeedMultiplier = 0.65
        })))
    end

    p24.balloonPhysicsMaid:GiveTask(function() -- line: 406
        -- upvalues: v21 (copy)
        v21:DoCleaning()
    end)

    local connection = RunService.Stepped:Connect(function(_) -- line: 409
        -- upvalues: p25 (copy), make (copy), Workspace (copy), v2 (copy)
        local v23 = p25

        if p25 ~= nil then
            v23 = p25.PrimaryPart
        end

        if not v23 then
            return nil
        end

        local InflatedBalloons = p25:GetAttribute("InflatedBalloons")
        local v24 = if InflatedBalloons >= 4 then 1.2
            elseif InflatedBalloons >= 3 then 1.1
            elseif InflatedBalloons >= 2 then 0.975
            else 0.85
        local v26 = math.pow((p25.PrimaryPart.AssemblyLinearVelocity * Vector3.new(0, 1, 0)).Magnitude, 2) / 2 * v2.DragConstant * math.sign(p25.PrimaryPart.AssemblyLinearVelocity.Y) / 13
        local AssemblyMass = p25.PrimaryPart.AssemblyMass
        local v29 = Vector3.new(0, math.max(0, (Workspace.Gravity * v24 - v26) * AssemblyMass), 0)
        local BalloonForce = p25.PrimaryPart:FindFirstChild("BalloonForce")

        if BalloonForce then
            BalloonForce.Force = v29
        else
            make("BodyForce", {
                Name = "BalloonForce",
                Force = v29,
                Parent = p25.PrimaryPart
            })
        end
    end)

    p24.balloonPhysicsMaid:GiveTask(function() -- line: 445
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)

    local BalloonPopDisabled = Players.LocalPlayer:GetAttribute("BalloonPopDisabled")

    if BalloonPopDisabled ~= 0 and BalloonPopDisabled == BalloonPopDisabled and BalloonPopDisabled ~= "" and BalloonPopDisabled then
        return
    end

    if DeviceUtil.isMobileControls() then
        local v30 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v30 then
            local t5 = {
                ResetOnSpawn = false
            }
            local t6 = {}
            local v31 = #t6
            local t7 = {
                Image = BedwarsImageId.DOWN_MOBILE
            }

            t7.Position = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0)

            t7.OnClick = function() -- line: 469
                -- upvalues: p24 (copy)
                p24:deflateBalloon()
            end

            t6[v31 + 1] = src.createElement(MobileButton, t7)

            local t8 = {
                Image = BedwarsImageId.EXPLODE_MOBILE
            }

            t8.Position = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.04, DeviceUtil.isSmallScreen() and 0.14 or 0.11)

            t8.OnClick = function() -- line: 479
                -- upvalues: p24 (copy)
                p24:dropTNT()
            end

            t6[v31 + 2] = src.createElement(MobileButton, t8)

            local v32 = src.mount(src.createElement("ScreenGui", t5, t6), v30)

            p24.balloonPhysicsMaid:GiveTask(function() -- line: 484
                -- upvalues: v32 (copy), src (copy)
                src.unmount(v32)
            end)

            return
        end

        default.Warn("[BalloonController] PlayerGui was not available after 5 seconds.")

        return nil
    end

    local v34 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(ActionButton, {
        actionName = "deflate-balloon",
        text = "Pop Balloon",
        interactionKey = Enum.KeyCode.X,
        gamepadInteractionKey = GamepadAction.CloseMenu,
        onActivated = function() -- onActivated | line: 492
            -- upvalues: p24 (copy)
            p24:deflateBalloon()
        end,
        LayoutOrder = GameTheme.abilityActionBarPriority
    }))

    p24.balloonPhysicsMaid:GiveTask(v34)
end

function self.inflateBalloon(_) -- line: 502
    -- upvalues: Flamework (copy), KnitClient (copy), AnimationType (copy), CooldownId (copy), default2 (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.BALLOON) then
        return nil
    end

    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
    default2.Client:Get("InflateBalloon"):SendToServer()
end

function self.deflateBalloon(_) -- line: 509
    -- upvalues: KnitClient (copy), AnimationType (copy), default2 (copy)
    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
    default2.Client:Get("DeflateBalloon"):SendToServer()
end

function self.isRelevantItem(_, p32) -- line: 513
    -- upvalues: getItemMeta (copy)
    local balloon = getItemMeta(p32.itemType).balloon

    if balloon == nil then
        balloon = false
    end

    return balloon
end

function self.onEnable(p33, _) -- line: 521
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), src (copy), Players (copy), BedwarsUI (copy), BedwarsImageId (copy)
    local v36 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "inflate-balloon",
        boundFunction = function(_, p36, _) -- boundFunction | line: 527
            -- upvalues: p33 (copy)
            if p36 == Enum.UserInputState.Begin then
                p33:inflateBalloon()
            end
        end
    })

    p33.maid:GiveTask(v36)

    if DeviceUtil.isMobileControls() then
        p33:setupYield(function() -- line: 535
            -- upvalues: p33 (copy), default (copy), MobileButton (copy), src (copy), Players (copy), BedwarsUI (copy), BedwarsImageId (copy)
            local v37 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v37 then
                local v38 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(MobileButton, {
                        Image = BedwarsImageId.UP_MOBILE,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnClick = function() -- OnClick | line: 549
                            -- upvalues: p33 (copy)
                            p33:inflateBalloon()
                        end
                    })
                }), v37)

                return function() -- line: 554
                    -- upvalues: v38 (copy), src (copy)
                    src.unmount(v38)
                end
            end

            default.Warn("[BalloonController] PlayerGui was not available after 5 seconds.")

            return function() -- line: 539
                return nil
            end
        end)
    end
end

function self.onDisable(p38) -- line: 560
    p38.maid:DoCleaning()
end

function self.inflateBalloonFromCharacter(_, p40) -- line: 563
    -- upvalues: default (copy), RandomUtil (copy), v1 (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), BalloonSkin (copy), PlaceUtil (copy)
    local v39 = Maid.new()

    if p40 then
        local v40 = make("Part", {
            Name = "BalloonRoot",
            Size = Vector3.new(0.2, 0.2, 0.2),
            Transparency = 1,
            Anchored = true,
            CanCollide = false,
            Position = p40:GetPivot().Position,
            Parent = p40,
            Children = {
                make("Attachment", {
                    Name = "Attachment"
                })
            }
        })

        v39:GiveTask(v40)

        local v41 = if PlaceUtil.isLobbyServer() then BalloonSkin.BALLOON_SKIN_MODELS_LOBBY else BalloonSkin.BALLOON_SKIN_MODELS
        local v42 = if v41 and #v41 > 0 then RandomUtil.fromList(unpack(v41)) else "InflatedBalloon"
        local v43 = ReplicatedStorage:WaitForChild("Assets", 10)

        if v43 ~= nil then
            v43 = v43:WaitForChild("Effects", 3)

            if v43 ~= nil then
                v43 = v43:WaitForChild(v42, 3)
            end
        end

        if v43 then
            local clone = v43:Clone()

            clone.Balloon:SetAttribute("IgnoreProjectileCollision", true)
            clone.Balloon.CFrame = p40:GetPivot()
            clone.Parent = Workspace

            local v44 = clone:WaitForChild("RopeConstraint", 3)

            if if v44 == nil then v44 else v44:IsA("RopeConstraint") then
                v44.Attachment0 = v40:FindFirstChild("Attachment")
                v44.Attachment1 = clone.Balloon.Attachment
                make("BodyForce", {
                    Name = "BodyForce",
                    Force = Vector3.new(0, Workspace.Gravity * clone.Balloon.Mass * 1.3, 0),
                    Parent = clone.Balloon
                })

                if v42 == "InflatedBalloon" then
                    make("BodyGyro", {
                        D = 0,
                        CFrame = clone.Balloon.CFrame,
                        Parent = clone.Balloon
                    })
                else
                    make("BodyGyro", {
                        D = 1000,
                        P = 10,
                        CFrame = clone.Balloon.CFrame,
                        Parent = clone.Balloon
                    })
                end

                local v46 = Color3.fromRGB(216, 50, 53)
                local v47 = v1.keys(BalloonSkin.BALLOON_SKIN_MODELS_COLORS)

                if table.find(v47, v42) ~= nil then
                    v46 = BalloonSkin.BALLOON_SKIN_MODELS_COLORS[v42]
                end

                clone.Balloon.Color = v46
                clone.Balloon.PopEffect.Color = ColorSequence.new(v46)
                v39:GiveTask(clone)
            else
                default.Warn("[BalloonController] RopeConstraint was not available for " .. clone.Name .. ".")
                clone:Destroy()
            end
        else
            default.Warn("[BalloonController] Balloon model " .. v42 .. " was not available.")
        end
    end

    return v39
end

KnitClient.CreateController(self.new())

return {
    Constants = v2
}
