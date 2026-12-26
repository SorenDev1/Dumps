-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local getOwlTargetCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "owl", "owl-target").getOwlTargetCharacter
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, GameQueryUtil = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.GameQueryUtil
local MobileButton, MobileTouchType, PressMode, RandomUtil = out.MobileButton, out.MobileTouchType, out.PressMode, out.RandomUtil
local AudioManager, AutoSizedText, TooltipContainer = out.AudioManager, out.AutoSizedText, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, TweenService = services.CollectionService, services.Players, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-controller").ProjectileController
local ProjectileHandler = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-handler").ProjectileHandler
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local OwlBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "owl-balance-file").OwlBalance
local ProjectileUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "projectile-util").ProjectileUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local OwlStatus = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "owl", "owl-status").OwlStatus
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local OwlUtil = RuntimeLib.import(script, script.Parent, "owl-util").OwlUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "OwlProjectileController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 60
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "OwlProjectileController"
    p1.activate = false
    p1.shots = {}
    p1.maid = Maid.new()
    p1.startHoldingTime = 0
    p1.targetingMaid = Maid.new()
    p1.isHolding = false
    p1.bulletType = "owl_projectile"
    p1.projectileReadyTime = -1
    p1.uiMaid = Maid.new()
    p1.mobileConfirmMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 74
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), OwlStatus (copy), default2 (copy), OwlUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.OwlNewTarget:connect(function(p3) -- line: 76
        -- upvalues: p2 (copy), Players (copy), OwlUtil (copy)
        if p3.target then
            p2.target = p3.target
            p2.activate = true

            local v3 = OwlUtil:getOwlClientModelByUser(Players.LocalPlayer)

            p2.owl = if v3 ~= nil then v3.PrimaryPart else v3
            p2:onActive()
        else
            p2.target = nil
            p2.activate = false
            p2.isHolding = false
            p2:onDeactive()
        end
    end)
    default2.Client:Get("FireOwlProjectile"):Connect(function(p4, p5, p6, p7) -- line: 93
        -- upvalues: p2 (copy), AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), OwlStatus (copy), OwlUtil (copy)
        local v4 = OwlUtil:getOwlClientModelByUser(p4)
        local v5 = if v4 == nil then v4 else v4.PrimaryPart
        local v6 = if v5 == nil then v5 else v5:FindFirstChild("bulletOrigin")
        local v7 = not v4 or not v5

        if not v7 then
            v7 = not (if v6 == nil then v6 else v6:IsA("Attachment"))
        end

        if v7 then
            return nil
        end

        local WorldPosition = v6.WorldPosition

        if v4:IsDescendantOf(Workspace) then
            local v8 = p2.shots[v4]

            p2.shots[v4] = nil

            if v8 ~= nil then
                v8:Stop(0)
            end

            local v9 = AnimationUtil:playAnimation(v4, GameAnimationUtil:getAssetId(AnimationType.OWL_SHOOT), {
                looped = false
            })

            if v9 then
                p2.shots[v4] = v9
                v4:SetAttribute("Status", OwlStatus.SHOOTING)

                local connection = v4.Destroying:Once(function() -- line: 130
                    -- upvalues: v4 (copy), p2 (copy)
                    local v10 = p2.shots[v4] ~= nil

                    p2.shots[v4] = nil

                    return v10
                end)

                v9.Stopped:Once(function() -- line: 137
                    -- upvalues: v4 (copy), v9 (copy), connection (copy), p2 (copy), OwlStatus (copy)
                    connection:Disconnect()

                    if p2.shots[v4] ~= v9 then
                        return nil
                    end

                    p2.shots[v4] = nil

                    if not v4.Parent or v4:GetAttribute("Status") ~= OwlStatus.SHOOTING then
                        return nil
                    end

                    v4:SetAttribute("Status", OwlStatus.DEFAULT)
                end)
            end
        end

        local v11 = TweenInfo.new(0.3)
        local Position, Position2 = v5.Position, v5.Position
        local Unit = p6.Unit
        local t4 = { CFrame.new(Position, Position2 + Unit):ToOrientation() }

        TweenService:Create(v5, v11, {
            Orientation = Vector3.new(math.deg(t4[1]), math.deg(t4[2]), (math.deg(t4[3])))
        }):Play()

        local v16 = AudioManager:playAudio(RandomUtil.fromList(unpack(OwlUtil:getOwlShootSound(p4))), {
            rollOffMaxDistance = 220,
            position = v5.Position,
            category = AudioCategory.EFFECTS
        })
        local v17 = v16:getAudioPlayer()

        if v17 then
            v16:getMaid():GiveTask(make("PitchShiftSoundEffect", {
                Parent = v17,
                Octave = 0.92 + math.random() * 0.16
            }))
        end

        if p4 == Players.LocalPlayer then
            return nil
        end

        local v18 = p2:getKitSkinData(p4.Character)

        if (if v18 == nil then v18 else v18.projectileModel) and p7 then
            p7.projectileModel = v18.projectileModel
        end

        ClientSyncEvents.FireClientProjectile:fire(nil, nil, "owl_projectile", WorldPosition, p5, p6, {}, p7)
    end)
end

function self.onActive(p8) -- line: 189
    -- upvalues: Flamework (copy), MobileTouchType (copy), Maid (copy), RunService (copy), Workspace (copy)
    local v19
    local v20 = Maid.new()

    p8.maid:GiveTask(v20)

    local v25 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "owl-projectile-click",
        boundFunction = function(_, p10, p11) -- boundFunction | line: 197
            -- upvalues: p8 (copy), v19 (ref), RunService (copy), Workspace (copy)
            if p10 == Enum.UserInputState.Begin then
                if p8.isHolding then
                    return nil
                end

                if p11.UserInputType == Enum.UserInputType.Touch then
                    v19 = p11
                end

                local function v22() -- line: 205
                    -- upvalues: p11 (copy), p8 (copy), v19 (ref), RunService (copy)
                    if not p8.activate or p11.UserInputState == Enum.UserInputState.End or p11.UserInputState == Enum.UserInputState.Cancel or p8.isHolding then
                        return nil
                    end

                    if p11.UserInputType == Enum.UserInputType.Touch then
                        local n1 = 0

                        p8.mobileConfirmMaid:DoCleaning()
                        RunService:BindToRenderStep("owl-projectile-mobile-confirm", 250, function(p12) -- line: 219
                            -- upvalues: n1 (ref), p8 (copy), v19 (ref)
                            n1 += p12

                            if not (n1 >= 0.3) then
                                return
                            end

                            p8.mobileConfirmMaid:DoCleaning()
                            p8:startHolding(v19)
                        end)
                        p8.mobileConfirmMaid:GiveTask(function() -- line: 226
                            -- upvalues: RunService (copy)
                            RunService:UnbindFromRenderStep("owl-projectile-mobile-confirm")
                        end)

                        return nil
                    end

                    p8:startHolding()
                end

                if p8.projectileReadyTime > Workspace:GetServerTimeNow() then
                    return nil
                end

                v22()
            elseif p10 == Enum.UserInputState.End or p10 == Enum.UserInputState.Cancel then
                local projectileHandler = p8.projectileHandler

                if projectileHandler ~= nil then
                    projectileHandler = projectileHandler.inputInfo

                    if projectileHandler ~= nil then
                        projectileHandler = projectileHandler.inputObject
                    end
                end

                if projectileHandler == nil then
                    projectileHandler = v19
                end

                if projectileHandler and p11 ~= projectileHandler then
                    return nil
                end

                v19 = nil
                p8.mobileConfirmMaid:DoCleaning()

                if p8.isHolding then
                    p8:stopHolding(p10 == Enum.UserInputState.Cancel)
                end
            end
        end,
        mobile = {
            touchType = MobileTouchType.TouchBeginEnd
        },
        priority = Enum.ContextActionPriority.High.Value
    })

    p8.maid:GiveTask(v25)
    p8.uiMaid:DoCleaning()
    p8:displayMobileButton()
end

function self.onDeactive(p13) -- line: 269
    p13.projectileHandler = nil
    p13.mobileConfirmMaid:DoCleaning()
    p13.maid:DoCleaning()
    p13.targetingMaid:DoCleaning()
    p13.uiMaid:DoCleaning()
end

function self.stopHolding(p14, p15) -- line: 276
    -- upvalues: Players (copy), Workspace (copy), ClientSyncEvents (copy), ProjectileController (copy), OwlBalance (copy), ProjectileUtil (copy), default2 (copy)
    local v26 = p15 ~= nil and p15

    if not (p14.owl and p14.isHolding and p14.projectileHandler) then
        return nil
    end

    local projectileHandler = p14.projectileHandler

    p14.isHolding = false
    p14.projectileHandler = nil
    p14.mobileConfirmMaid:DoCleaning()
    p14.targetingMaid:DoCleaning()
    default2.Client:Get("OwlAiming"):SendToServer(false)

    if v26 then
        return nil
    end

    local bulletOrigin = p14.owl:FindFirstChild("bulletOrigin")

    if not (if bulletOrigin == nil then bulletOrigin else bulletOrigin:IsA("Attachment")) then
        return nil
    end

    local WorldPosition = bulletOrigin.WorldPosition

    p14:updateAimPoint(projectileHandler)

    local v27 = ProjectileController:calculateImportantLaunchValues(projectileHandler, true, nil, WorldPosition)

    if not v27 then
        return nil
    end

    local v28 = ProjectileUtil.generateRefId()
    local OwlFireProjectile = default2.Client:Get("OwlFireProjectile")
    local t7 = {
        fromPosition = WorldPosition
    }

    t7.direction = if v27 == nil then v27 else v27.initialVelocity
    t7.offset = nil
    t7.ProjectileRefId = v28
    t7.initialVelocity = if v27 == nil then v27 else v27.initialVelocity
    OwlFireProjectile:SendToServer(t7)

    if p14.projectileReadyTime > Workspace:GetServerTimeNow() then
        return nil
    end

    local cooldown = ClientSyncEvents.ProjectileCooldownModifierCheck:fire(OwlBalance.OWL_SHOOTING_COOLDOWN).cooldown

    p14.projectileReadyTime = Workspace:GetServerTimeNow() + cooldown

    local v29 = p14:getKitSkinData(Players.LocalPlayer.Character)
    local projectileModel = if if v29 == nil then v29 else v29.projectileModel then v29.projectileModel else nil
    local FireClientProjectile = ClientSyncEvents.FireClientProjectile

    if v27 ~= nil then
        v27 = v27.initialVelocity
    end

    FireClientProjectile:fire(nil, nil, "owl_projectile", WorldPosition, v28, v27, {}, {
        projectileModel = projectileModel,
        relativeOverride = {
            relX = 0.01,
            relY = 0.01,
            relZ = 0.01
        }
    })
end

function self.startHolding(p16, p17, p18) -- line: 355
    -- upvalues: getOwlTargetCharacter (copy), Players (copy), RunService (copy), Workspace (copy), ProjectileHandler (copy), OwlStatus (copy), default2 (copy), OwlUtil (copy)
    if p16.isHolding or not p16.owl or p16.projectileReadyTime > Workspace:GetServerTimeNow() then
        return false
    end

    local v30 = OwlUtil:getOwlClientModelByUser(Players.LocalPlayer)
    local v31

    if not v30 or v30:GetAttribute("Status") == OwlStatus.LIFTING then
        return false
    elseif p16.target then
        v31 = getOwlTargetCharacter(p16.target)

        if v31 ~= nil then
            v31 = v31.PrimaryPart

            if v31 ~= nil then
                v31 = v31.Position
            end
        end
    end

    local owlPosition = p16.owl.Position
    local CurrentCamera

    if not v31 or not owlPosition or (owlPosition - v31).Magnitude > 15 then
        return false
    else
        p16.mobileConfirmMaid:DoCleaning()
        p16.targetingMaid:DoCleaning()

        if p18 then
            CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.ViewportSize / 2 - Vector2.new(0, game:GetService("GuiService"):GetGuiInset().Y / 2)
            end
        end
    end

    local v34 = ProjectileHandler.new(1, 1, p16.bulletType, if p17 then {
        inputObject = p17,
        initialPosition = Vector2.new(p17.Position.X, p17.Position.Y)
    } else nil, nil, Vector3.new(0, 0, 0), nil, CurrentCamera)

    p16.projectileHandler = v34
    p16.startHoldingTime = Workspace:GetServerTimeNow()
    p16.isHolding = true

    local connection

    connection = RunService.Heartbeat:Connect(function(_) -- line: 407
        -- upvalues: p16 (copy), v34 (copy), connection (ref), Workspace (copy)
        if not p16.isHolding or p16.projectileHandler ~= v34 then
            connection:Disconnect()

            return nil
        end

        if Workspace:GetServerTimeNow() - p16.startHoldingTime >= 0.15 then
            p16:enablePredictor()
            connection:Disconnect()
        end
    end)
    p16.targetingMaid:GiveTask(connection)
    default2.Client:Get("OwlAiming"):SendToServer(true)

    return true
end

function self.updateAimPoint(_, p21) -- line: 421
    -- upvalues: Workspace (copy)
    local inputInfo = p21.inputInfo

    if inputInfo then
        inputInfo.initialPosition = Vector2.new(inputInfo.inputObject.Position.X, inputInfo.inputObject.Position.Y)
    end

    local CurrentCamera = Workspace.CurrentCamera

    if p21.lockedAimPoint and CurrentCamera then
        p21.lockedAimPoint = CurrentCamera.ViewportSize / 2 - Vector2.new(0, game:GetService("GuiService"):GetGuiInset().Y / 2)
    end
end

function self.enablePredictor(p22) -- line: 433
    -- upvalues: GameQueryUtil (copy), make (copy), CollectionService (copy), RunService (copy), Workspace (copy), ProjectileController (copy)
    local projectileHandler = p22.projectileHandler

    if not p22.owl or not projectileHandler then
        return nil
    end

    local t8 = {
        Transparency = 1,
        CanCollide = false,
        Anchored = true,
        Parent = Workspace
    }
    local v35 = make("Part", t8)
    local v36 = make("Part", t8)

    GameQueryUtil:setQueryIgnored(v35, true)
    GameQueryUtil:setQueryIgnored(v36, true)
    p22.targetingMaid:GiveTask(v35)
    p22.targetingMaid:GiveTask(v36)

    local t9 = {
        FaceCamera = true,
        Segments = 300,
        Width0 = 0.08,
        Attachment0 = make("Attachment", {
            Parent = v35
        }),
        Attachment1 = make("Attachment", {
            Parent = v36
        }),
        Color = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
        Transparency = NumberSequence.new(0.2),
        Width1 = 0.08 + 2.22 * ((v35.Position - v36.Position).Magnitude / 100)
    }

    t9.Parent = Workspace

    local v37 = make("Beam", t9)

    CollectionService:AddTag(v37, "dragon-breath-preview-beam")
    p22.targetingMaid:GiveTask(v37)
    p22.targetingMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 473
        -- upvalues: p22 (copy), projectileHandler (copy), v35 (copy), v36 (copy), v37 (copy), ProjectileController (copy)
        local WorldPosition = p22.owl:FindFirstChild("bulletOrigin").WorldPosition

        v35.Position = WorldPosition
        p22:updateAimPoint(projectileHandler)

        local v38 = ProjectileController:calculateImportantLaunchValues(projectileHandler, true, nil, WorldPosition)

        if v38 then
            local initialVelocity, deltaT, gravitationalAcceleration = v38.initialVelocity, v38.deltaT, v38.gravitationalAcceleration
            local v39 = deltaT / 2
            local v40 = initialVelocity.X * v39 + WorldPosition.X
            local v41 = deltaT / 2
            local v42 = -0.5 * gravitationalAcceleration * v41 ^ 2 + initialVelocity.Y * v41 + WorldPosition.Y
            local v43 = deltaT / 2
            local v45 = Vector3.new(v40, v42, initialVelocity.Z * v43 + WorldPosition.Z)
            local v49 = Vector3.new(initialVelocity.X * deltaT + WorldPosition.X, -0.5 * gravitationalAcceleration * deltaT ^ 2 + initialVelocity.Y * deltaT + WorldPosition.Y, initialVelocity.Z * deltaT + WorldPosition.Z)
            local v50 = (v45 - WorldPosition * 0.25 - v49 * 0.25) * 2
            local v51 = v50 * 0.6666666666666666 + WorldPosition * 0.3333333333333333
            local v52 = v50 * 0.6666666666666666 + v49 * 0.3333333333333333

            v35.CFrame = CFrame.new(WorldPosition, v51) * CFrame.Angles(0, 1.5707963267948966, 0)
            v36.CFrame = CFrame.new(v49, v52) * CFrame.Angles(0, -1.5707963267948966, 0)
            v37.CurveSize0 = (v51 - v35.Position).Magnitude
            v37.CurveSize1 = (v52 - v36.Position).Magnitude
            v37.Width1 = 0.08 + 0.08 * ((v35.Position - v36.Position).Magnitude / 100)

            if p22.isHolding then
                return
            end

            v36:Destroy()
            v35:Destroy()
            v37:Destroy()
        end

        return nil
    end))
end

function self.getKitSkinData(_, p24) -- line: 526
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p24 then
        return nil
    end

    local v58 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p24)]

    if v58.owl then
        return v58.owl
    end
end

function self.displayDamageInfo(_, p26) -- line: 536
    -- upvalues: DeviceUtil (copy), AutoSizedText (copy), TooltipContainer (copy), src2 (copy), Players (copy), OwlBalance (copy), BedwarsImageId (copy), getItemMeta (copy), ItemType (copy)
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local t10 = {
        [OwlBalance.OWL_WOOD_DAMAGE] = ItemType.WOOD_SWORD,
        [OwlBalance.OWL_STONE_DAMAGE] = ItemType.STONE_SWORD,
        [OwlBalance.OWL_IRON_DAMAGE] = ItemType.IRON_SWORD,
        [OwlBalance.OWL_DIAMOND_DAMAGE] = ItemType.DIAMOND_SWORD,
        [OwlBalance.OWL_EMERALD_DAMAGE] = ItemType.EMERALD_SWORD
    }
    local createBinding = src2.createBinding
    local OwlProjectileDamage = LocalPlayer:GetAttribute("OwlProjectileDamage")

    if type(OwlProjectileDamage) ~= "number" then
        OwlProjectileDamage = OwlBalance.OWL_WOOD_DAMAGE
    end

    local v59, v60 = createBinding(OwlProjectileDamage)

    p26:GiveTask(LocalPlayer:GetAttributeChangedSignal("OwlProjectileDamage"):Connect(function() -- line: 554
        -- upvalues: LocalPlayer (copy), v60 (copy), OwlBalance (copy)
        local OwlProjectileDamage = LocalPlayer:GetAttribute("OwlProjectileDamage")

        if type(OwlProjectileDamage) ~= "number" then
            OwlProjectileDamage = OwlBalance.OWL_WOOD_DAMAGE
        end

        return v60(OwlProjectileDamage)
    end))

    local OwlDamageInfo = src2.mount(src2.createElement("ScreenGui", {
        ResetOnSpawn = false
    }, {
        src2.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.6, DeviceUtil.isSmallScreen() and 0.13 or 0.08),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.95 or 0.99)
        }, {
            src2.createElement("UIAspectRatioConstraint", {
                AspectRatio = 9
            }),
            src2.createElement("ImageButton", {
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, -1),
                Size = UDim2.fromOffset(56, 56),
                ScaleType = Enum.ScaleType.Fit,
                Image = BedwarsImageId.OWL_IMAGE
            }, {
                src2.createElement("UIScale", {
                    Scale = DeviceUtil.isSmallScreen() and 0.8 or 1
                }),
                src2.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromScale(0, 1),
                    Size = UDim2.fromOffset(28, 28),
                    ScaleType = Enum.ScaleType.Fit,
                    Image = v59:map(function(p27) -- line: 589
                        -- upvalues: t10 (copy), getItemMeta (copy), ItemType (copy)
                        local v63 = t10[p27]

                        if v63 == nil then
                            v63 = ItemType.WOOD_SWORD
                        end

                        local image = getItemMeta(v63).image

                        if image == nil then
                            image = ""
                        end

                        return image
                    end)
                }),
                src2.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextSize = 28,
                    TextStrokeTransparency = 0.1,
                    ZIndex = 3,
                    AnchorPoint = Vector2.new(1, 1),
                    Position = UDim2.fromScale(1, 1),
                    Size = UDim2.fromOffset(30, 28),
                    Font = Enum.Font.SourceSansBold,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                    Text = v59:map(function(p28) -- line: 613
                        return (tostring(p28))
                    end)
                }),
                src2.createElement(TooltipContainer, {}, {
                    src2.createElement(AutoSizedText, {
                        Text = "Owl projectile damage\nPurchase better swords from the Item Shop to increase damage. Armor reduces damage dealt.",
                        TextSize = 16,
                        Font = Enum.Font.SourceSans,
                        Limits = Vector2.new(260, 120)
                    })
                })
            })
        })
    }), PlayerGui, "OwlDamageInfo")

    p26:GiveTask(function() -- line: 628
        -- upvalues: OwlDamageInfo (copy), src2 (copy)
        return src2.unmount(OwlDamageInfo)
    end)
end

function self.displayMobileButton(p29) -- line: 632
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), PressMode (copy), KnitClient2 (copy), Maid (copy), src2 (copy), Players (copy), BedwarsImageId (copy), Setting (copy)
    if not (KnitClient2.Controllers.SettingsController:getSetting(Setting.MOBILE_PROJECTILE_BUTTON) and DeviceUtil.isMobileControls()) then
        return
    end

    KnitClient2.Controllers.MobileLayoutLoadController:onMobileLayoutLoaded():await()

    local v65 = Maid.new()

    p29.uiMaid:GiveTask(v65)

    local v66 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v66 then
        default.Warn("OwlProjectileController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local v72 = src2.mount(src2.createElement("ScreenGui", {
        ResetOnSpawn = false
    }, {
        src2.createElement(MobileButton, {
            Image = BedwarsImageId.BOW_MOBILE,
            Position = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonPosition("FireProjectile"),
            Size = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonSize("FireProjectile"),
            PressMode = PressMode.FREE_MOVING_HOLD,
            OnPressDown = function(p30) -- OnPressDown | line: 651
                -- upvalues: p29 (copy), v65 (copy)
                if p29.projectileHandler then
                    return nil
                end

                (function() -- line: 655
                    -- upvalues: p30 (copy), p29 (copy), v65 (copy)
                    if p29.projectileHandler or not p29:canLaunch() or not p29:startHolding(p30, true) then
                        return nil
                    end

                    v65:DoCleaning()

                    local owl = p29.owl

                    if owl ~= nil then
                        owl = owl.Parent
                    end

                    if owl ~= nil then
                        owl:SetAttribute("TransparencyOverride", true)
                    end

                    local t19 = {}

                    if owl ~= nil then
                        for v68, descendant in (owl:GetDescendants()) do
                            local _ = v68 - 1

                            if descendant:IsA("MeshPart") or descendant:IsA("Decal") then
                                t19[descendant] = descendant.Transparency
                                descendant.Transparency = math.max(0.97, descendant.Transparency)
                            end
                        end
                    end

                    v65:GiveTask(function() -- line: 691
                        -- upvalues: owl (ref), t19 (copy)
                        local function v69(p31, p32) -- line: 692
                            p32.Transparency = p31
                        end

                        for v70, v71 in t19 do
                            v70.Transparency = v71
                        end

                        if owl ~= nil then
                            owl:SetAttribute("TransparencyOverride", nil)
                        end
                    end)
                end)()
            end,
            OnPressUp = function(p33) -- OnPressUp | line: 706
                -- upvalues: p29 (copy), v65 (copy)
                v65:DoCleaning()

                local projectileHandler = p29.projectileHandler

                if projectileHandler ~= nil then
                    projectileHandler = projectileHandler.inputInfo

                    if projectileHandler ~= nil then
                        projectileHandler = projectileHandler.inputObject
                    end
                end

                if projectileHandler == p33 then
                    p29:stopHolding()
                end
            end,
            OnPressCancel = function(p34) -- OnPressCancel | line: 719
                -- upvalues: p29 (copy), v65 (copy)
                v65:DoCleaning()

                local projectileHandler = p29.projectileHandler

                if projectileHandler ~= nil then
                    projectileHandler = projectileHandler.inputInfo

                    if projectileHandler ~= nil then
                        projectileHandler = projectileHandler.inputObject
                    end
                end

                if projectileHandler == p34 then
                    p29:stopHolding(true)
                end
            end
        })
    }), v66)

    p29.uiMaid:GiveTask(function() -- line: 734
        -- upvalues: v72 (copy), src2 (copy)
        src2.unmount(v72)
    end)
end

function self.canLaunch(_) -- line: 739
    return true
end

KnitClient.CreateController(self.new())

return nil
