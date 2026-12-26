-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, ConstraintType, IndicatorUIType, StringUtil = out.AudioManager, out.ConstraintType, out.IndicatorUIType, out.StringUtil
local WatchCharacter = out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local PingGuiObject = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "ping", "ui", "ping-gui-object").PingGuiObject
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BountyHunterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "bountyhunter", "bounty-hunter-util").BountyHunterUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local BountyExpBar = RuntimeLib.import(script, script.Parent, "ui", "bounty-hunter-exp-bar").BountyExpBar
local BountyHunterTitle = RuntimeLib.import(script, script.Parent, "ui", "bounty-hunter-title").BountyHunterTitle
local BountyHunterPosterWrapper = RuntimeLib.import(script, script.Parent, "ui", "bountyhunter-poster").BountyHunterPosterWrapper
local TargetMarkerWrapper = RuntimeLib.import(script, script.Parent, "ui", "target-marker").TargetMarkerWrapper
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "BountyhunterController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 54
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BOUNTY_HUNTER)
    p1.Name = "BountyhunterController"
    p1.maid = Maid.new()
    p1.abilityMaid = Maid.new()
    p1.isTracking = false
    p1.abilityButtonMaid = Maid.new()
    p1.effectMap = {}
end

function self.KnitStart(p2) -- line: 63
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitReplicationActivated(p3, p4) -- line: 66
    -- upvalues: Flamework (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), default (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), CreateRoduxApp (copy), ClientStore (copy), BedwarsKit (copy), BountyHunterUtil (copy), default2 (copy), GameSound (copy), StatusEffectType (copy), isUsingKit (copy), BountyHunterTitle (copy), TargetMarkerWrapper (copy)
    p4:GiveTask(default2.Client:Get("BountyHunterTargetChanged"):Connect(function(p5) -- line: 67
        -- upvalues: p3 (copy), Players (copy), ClientStore (copy)
        if p5.hunter ~= Players.LocalPlayer then
            return
        end

        ClientStore:dispatch({
            type = "KitBountyHunterSetTarget",
            bountyHunterTarget = p5.target
        })
        ClientStore:dispatch({
            type = "KitBountyHunterSetReward",
            bountyHunterReward = p5.reward
        })

        if p3.isTracking then
            p3:disableAbility()
            p3:activeAbility()
        end
    end))
    default2.Client:OnEvent("BountyHunterTracksTarget", function(p6) -- line: 83
        -- upvalues: p3 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            message = "You Are being Hunted!"
        })

        local v3 = p3:pingHunter(p6.hunter)

        task.delay(15, function() -- line: 88
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end)
    default2.Client:WaitFor("GetBountyHunterTarget"):andThen(function(p7) -- line: 93
        -- upvalues: ClientStore (copy)
        p7:CallServerAsync():andThen(function(p8) -- line: 95
            -- upvalues: ClientStore (copy)
            ClientStore:dispatch({
                type = "KitBountyHunterSetTarget",
                bountyHunterTarget = p8
            })
        end)
    end)
    default2.Client:OnEvent("BountyHunterRewardClaimed", function(_) -- line: 104
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.BOUNTY_CLAIMED)
    end)
    default2.Client:OnEvent("BountyHunterLevelUp", function(_) -- line: 107
        -- upvalues: p3 (copy), Players (copy)
        p3:playMatchLevelUpgradeEffect(Players.LocalPlayer)
    end)

    local v4 = ClientStore.changed:connect(function(p11, p12) -- line: 110
        -- upvalues: p3 (copy), AudioManager (copy), KnitClient (copy), default (copy), Maid (copy), src (copy), Workspace (copy), CreateRoduxApp (copy), ClientStore (copy), BountyHunterUtil (copy), GameSound (copy), TargetMarkerWrapper (copy)
        local bountyHunterTarget = p11.Kit.bountyHunterTarget

        if bountyHunterTarget == p12.Kit.bountyHunterTarget then
            return nil
        end

        p3.maid:DoCleaning()

        if bountyHunterTarget == nil then
            return nil
        end

        AudioManager:playAudio(GameSound.BOUNTY_ASSIGNED)

        local function v5(p13) -- line: 121
            -- upvalues: bountyHunterTarget (copy), KnitClient (copy), default (copy), Maid (copy), src (copy), Workspace (copy), CreateRoduxApp (copy), ClientStore (copy), BountyHunterUtil (copy), TargetMarkerWrapper (copy)
            local v6 = Maid.new()
            local v7 = p13:WaitForChild("HumanoidRootPart", 5)

            if v7 then
                if ClientStore:getState().Kit.bountyHunterTarget == bountyHunterTarget then
                    local v8 = CreateRoduxApp("TargetMarker", TargetMarkerWrapper, {
                        adornee = v7,
                        player = bountyHunterTarget
                    })

                    v6:GiveTask(function() -- line: 138
                        -- upvalues: v8 (copy), src (copy)
                        src.unmount(v8)
                    end)

                    if bountyHunterTarget:IsA("Player") then
                        v6:GiveTask(bountyHunterTarget.CharacterRemoving:Connect(function() -- line: 142
                            -- upvalues: v6 (copy)
                            return v6:DoCleaning()
                        end))
                    end

                    v6:GiveTask(p13.Destroying:Connect(function() -- line: 146
                        -- upvalues: v6 (copy)
                        v6:DoCleaning()
                    end))
                    v6:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p14) -- line: 149
                        -- upvalues: p13 (copy), v6 (copy)
                        if p14.entityInstance == p13 then
                            v6:DoCleaning()
                        end
                    end))
                end
            elseif BountyHunterUtil.getTargetCharacter(bountyHunterTarget) == p13 and p13:IsDescendantOf(Workspace) then
                default.Warn("Timed out waiting for " .. p13:GetFullName() .. ".HumanoidRootPart")
            end

            return v6
        end

        if bountyHunterTarget:IsA("Player") then
            p3.maid:GiveTask(bountyHunterTarget.CharacterAdded:Connect(function(p15) -- line: 157
                -- upvalues: v5 (copy), p3 (copy)
                p3.maid:GiveTask((v5(p15)))
            end))
        end

        task.spawn(function() -- line: 161
            -- upvalues: bountyHunterTarget (copy), v5 (copy), p3 (copy), BountyHunterUtil (copy)
            local v9 = BountyHunterUtil.getTargetCharacter(bountyHunterTarget)

            if v9 then
                p3.maid:GiveTask((v5(v9)))
            end
        end)
    end)

    p4:GiveTask(function() -- line: 168
        -- upvalues: v4 (copy)
        return v4:disconnect()
    end)
    WatchCharacter(function(p16, p17, p18) -- line: 172
        -- upvalues: src (copy), BedwarsKit (copy), isUsingKit (copy), BountyHunterTitle (copy)
        if not isUsingKit(p16, BedwarsKit.BOUNTY_HUNTER) then
            return nil
        end

        local v10 = p17:WaitForChild("Head", 3)

        if not v10 then
            return nil
        end

        local v11 = src.mount(src.createElement("BillboardGui", {
            AlwaysOnTop = true,
            MaxDistance = 40,
            StudsOffset = Vector3.new(0, 2.5, 0),
            Size = UDim2.fromScale(5, 2.5)
        }, {
            src.createElement(BountyHunterTitle, {
                player = p16
            })
        }), v10, "BountyHunterTitle")

        p18:GiveTask(function() -- line: 190
            -- upvalues: v11 (ref), src (copy)
            src.unmount(v11)
        end)
        p18:GiveTask(p16:GetAttributeChangedSignal("BountyHunterLevel"):Connect(function() -- line: 193
            -- upvalues: p16 (copy), v11 (ref), src (copy), BountyHunterTitle (copy)
            v11 = src.update(v11, src.createElement("BillboardGui", {
                AlwaysOnTop = true,
                MaxDistance = 40,
                StudsOffset = Vector3.new(0, 2.5, 0),
                Size = UDim2.fromScale(5, 2.5)
            }, {
                src.createElement(BountyHunterTitle, {
                    player = p16
                })
            }))
        end))
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p19) -- line: 206
        -- upvalues: p3 (copy), Players (copy), StatusEffectType (copy)
        if p19.statusEffect ~= StatusEffectType.BOUNTY_HUNTER then
            return
        end

        p19.entityInstance:SetAttribute("EnableFootstepParticles", true)

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p19.entityInstance)

        if PlayerFromCharacter then
            p3:enableHuntingEffect(PlayerFromCharacter)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p20) -- line: 215
        -- upvalues: p3 (copy), Players (copy), StatusEffectType (copy)
        if p20.statusEffect ~= StatusEffectType.BOUNTY_HUNTER then
            return
        end

        p20.entityInstance:SetAttribute("EnableFootstepParticles", false)

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p20.entityInstance)

        if PlayerFromCharacter then
            p3:removeHuntingEffect(PlayerFromCharacter)
        end
    end)
end

function self.onKitLocalActivated(p21, p22) -- line: 225
    -- upvalues: Flamework (copy), default (copy), src (copy), Players (copy), CreateRoduxApp (copy), AbilityId (copy), BountyHunterUtil (copy), BountyExpBar (copy), BountyHunterPosterWrapper (copy), images (copy)
    local v12 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v12 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v13 = CreateRoduxApp("BountyHunterPoster", BountyHunterPosterWrapper, {}, {
        Parent = v12
    })

    p22:GiveTask(function() -- line: 234
        -- upvalues: v13 (copy), src (copy)
        return src.unmount(v13)
    end)
    p22:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        BountyHunterBar = src.createElement(BountyExpBar)
    })))

    local function v14() -- line: 240
        -- upvalues: p21 (copy), Flamework (copy), Players (copy), AbilityId (copy), BountyHunterUtil (copy), images (copy)
        local v15 = BountyHunterUtil.getBountyHunterLevel(Players.LocalPlayer)

        p21.abilityButtonMaid:DoCleaning()

        local BOUNTY_HUNTER_1 = AbilityId.BOUNTY_HUNTER_1

        if v15 == 1 then
            BOUNTY_HUNTER_1 = AbilityId.BOUNTY_HUNTER_2
        elseif v15 == 2 then
            BOUNTY_HUNTER_1 = AbilityId.BOUNTY_HUNTER_3
        elseif v15 >= 3 then
            BOUNTY_HUNTER_1 = AbilityId.BOUNTY_HUNTER_4
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(BOUNTY_HUNTER_1, {
            abilityType = "KitSecondary",
            abilityButton = {
                icon = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon
            }
        }):andThen(function(p23) -- line: 257
            -- upvalues: p21 (copy)
            p21.abilityButtonMaid:GiveTask(p23)
        end)
    end

    v14()
    p22:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("BountyHunterLevel"):Connect(v14))
end

function self.onKitLocalDeactivated(p24) -- line: 265
    -- upvalues: ClientStore (copy)
    p24.maid:DoCleaning()
    p24:disableAbility()
    p24.abilityButtonMaid:DoCleaning()
    ClientStore:dispatch({
        type = "KitBountyHunterSetTarget",
        bountyHunterTarget = nil
    })
end

function self.onKitReplicationDeactivated(_) -- line: 274
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 276
end

function self.onAbilityUsed(p29, p30, p31) -- line: 278
    -- upvalues: Players (copy), BountyHunterUtil (copy)
    if p30 ~= Players.LocalPlayer.Character or not BountyHunterUtil.isBountyHunterAbility(p31.ability) then
        return
    end

    p29:activeAbility()
    task.delay(15, function() -- line: 281
        -- upvalues: p29 (copy)
        p29:disableAbility()
    end)
end

function self.activeAbility(p32) -- line: 286
    -- upvalues: Flamework (copy), AudioManager (copy), ConstraintType (copy), IndicatorUIType (copy), StringUtil (copy), KnitClient (copy), make (copy), Players (copy), RunService (copy), TweenService (copy), Workspace (copy), PingGuiObject (copy), ClientStore (copy), BountyHunterUtil (copy), BedwarsImageId (copy), GameSound (copy), images (copy)
    local bountyHunterTarget = ClientStore:getState().Kit.bountyHunterTarget
    local v16

    if bountyHunterTarget then
        local v17 = BountyHunterUtil.getTargetCharacter(bountyHunterTarget)

        if v17 ~= nil then
            v17 = v17.PrimaryPart
        end

        v16 = v17
    else
        v16 = bountyHunterTarget
    end

    if not (bountyHunterTarget and v16) then
        return nil
    end

    p32.isTracking = true

    local CurrentCamera = Workspace.CurrentCamera
    local v18 = make("ScreenGui", {
        IgnoreGuiInset = true,
        Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
    })
    local v19 = make("ImageLabel", {
        BackgroundTransparency = 1,
        ImageTransparency = 0.5,
        Parent = v18,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(1000, 1000),
        Image = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon,
        ImageColor3 = Color3.fromRGB(255, 0, 0)
    })
    local n1 = 0

    TweenService:Create(v19, TweenInfo.new(0.6, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
        ImageTransparency = 0,
        Size = UDim2.fromOffset(50, 50)
    }):Play()

    local v20 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

    if v20 ~= nil then
        v20 = v20.bountyHunter

        if v20 ~= nil then
            v20 = v20.trackingSound
        end
    end

    if v20 == nil then
        v20 = GameSound.BOUNTYHUNTER_TRACK
    end

    AudioManager:playAudio(v20, {
        playbackSpeedMultiplier = 1,
        volumeMultiplier = 1
    })

    local connection

    connection = RunService.RenderStepped:Connect(function(p33) -- line: 342
        -- upvalues: v16 (ref), CurrentCamera (copy), v18 (copy), v19 (copy), n1 (ref), connection (ref), TweenService (copy)
        n1 += p33

        local v22 = math.clamp(n1 / 0.6, 0, 1)
        local Value = TweenService:GetValue(v22, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
        local v23 = CurrentCamera:WorldToViewportPoint(v16.Position)
        local v24 = Vector2.new(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / 2):Lerp(Vector2.new(v23.X, v23.Y), Value)

        v19.Position = UDim2.fromOffset(v24.X, v24.Y)

        if not (v22 >= 1) then
            return
        end

        connection:Disconnect()

        local v25 = TweenService:Create(v19, TweenInfo.new(0.2), {
            ImageTransparency = 1
        })

        v25:Play()
        v25.Completed:Connect(function() -- line: 358
            -- upvalues: v18 (copy)
            return v18:Destroy()
        end)
    end)

    local v26 = make("BillboardGui", {
        ResetOnSpawn = false,
        AlwaysOnTop = true,
        Parent = v16,
        Size = UDim2.fromScale(3, 3),
        Children = {
            make("ImageLabel", {
                ImageTransparency = 0.25,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1.5, 0, 1.5, 0),
                Image = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon,
                ImageColor3 = Color3.fromRGB(255, 0, 0)
            })
        }
    })

    p32.abilityMaid:GiveTask(v26)

    local function v27(p34, _, _, p37, p38) -- line: 379
        -- upvalues: StringUtil (copy), Players (copy)
        local Container = p37:FindFirstChild("Container")

        if Container ~= nil then
            Container = Container:FindFirstChild("PingCreatorAvatar")
        end

        if Container and p38 then
            Container.Image = Players:GetUserThumbnailAsync(if p38 == nil then p38 else p38.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
        end

        local Container2 = p37:FindFirstChild("Container")

        if Container2 ~= nil then
            Container2 = Container2:FindFirstChild("DistanceTracker")
        end

        if Container2 then
            Container2.Text = "<b>" .. StringUtil.roundNumber(p34 / 3, 0) .. "m</b>"
        end
    end

    local v29 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController"):addIndicator({
        creator = nil,
        uiType = IndicatorUIType.Custom,
        uiConfig = {
            distanceRelativeToPlayer = true,
            scaleWithAlpha = false,
            scaleOnFade = false,
            easeOutOnAppoach = false,
            color3 = Color3.fromRGB(255, 0, 0),
            template = PingGuiObject(BedwarsImageId.SWORD_ICON, Color3.fromRGB(255, 0, 0)),
            transparency = function(p39, _, _) -- transparency | line: 407
                local Descendants = p39:GetDescendants()

                local function v30(p42) -- line: 410
                    if p42:IsA("TextLabel") then
                        p42.TextTransparency = 0
                    end

                    if p42:IsA("UIStroke") then
                        p42.Transparency = 0
                    end

                    if p42:IsA("ImageLabel") then
                        p42.ImageTransparency = 0
                    end
                end

                for v31, v32 in Descendants do
                    local _ = v31 - 1

                    if v32:IsA("TextLabel") then
                        v32.TextTransparency = 0
                    end

                    if v32:IsA("UIStroke") then
                        v32.Transparency = 0
                    end

                    if v32:IsA("ImageLabel") then
                        v32.ImageTransparency = 0
                    end
                end

                return 0
            end,
            onEnterAnimation = function(p43) -- onEnterAnimation | line: 430
                -- upvalues: TweenService (copy)
                local PingIcon = p43:FindFirstChild("PingIcon")

                if PingIcon ~= nil then
                    PingIcon = PingIcon:Clone()
                end

                if not PingIcon then
                    return nil
                end

                PingIcon.Parent = p43

                local v33 = TweenService:Create(PingIcon, TweenInfo.new(0.15), {
                    ImageTransparency = 1,
                    Size = UDim2.fromScale(1.5, 1.5)
                })

                v33:Play()
                v33.Completed:Connect(function() -- line: 445
                    -- upvalues: PingIcon (ref), v33 (copy)
                    v33:Destroy()
                    PingIcon:Destroy()
                end)
            end
        },
        attachTo = v16,
        constraintType = ConstraintType.Constrained,
        onUpdateProperties = v27
    })

    p32.abilityMaid:GiveTask(v29)
end

function self.playMatchLevelUpgradeEffect(_, p45) -- line: 458
    -- upvalues: AudioManager (copy), KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
    task.spawn(function() -- line: 459
        -- upvalues: p45 (copy), AudioManager (copy), KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
        if not p45.Character then
            return nil
        end

        local Position = p45.Character:GetPivot().Position

        if not Position then
            return nil
        end

        local v34 = Position - Vector3.new(0, 2, 0)

        if not v34 then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.MatchLevelUp:Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(v34 + Vector3.new(0, 0.75, 0)))
        clone:WaitForChild("FlatGround"):WaitForChild("Ground"):WaitForChild("Dust")
        clone:WaitForChild("FlatGround"):WaitForChild("Summon"):WaitForChild("SummonCircle")

        local Star = clone.Star.UI.Star

        Star.ImageTransparency = 1
        TweenService:Create(Star, TweenInfo.new(0.3), {
            ImageTransparency = 0
        }):Play()
        clone.FlatGround.Sparks.Enabled = true
        clone.FlatGround.Ground.Dust:Emit(40)
        clone.FlatGround.Ground.Shockwave:Emit(6)
        clone.FlatGround.Ground.Wind:Emit(4)
        clone.FlatGround.Ground.Wind2:Emit(6)
        clone.FlatGround.Smoke:Emit(10)
        clone.FlatGround.Smoke2:Emit(10)
        clone.FlatGround.Summon.SummonCircle:Emit(1)

        local v35 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

        if v35 ~= nil then
            v35 = v35.bountyHunter

            if v35 ~= nil then
                v35 = v35.levelUpSound
            end
        end

        if v35 == nil then
            v35 = GameSound.BOUNTYHUNTER_LEVEL_UP
        end

        AudioManager:playAudio(v35, {
            playbackSpeedMultiplier = 1,
            volumeMultiplier = 1
        })

        local LowerTorso = p45.Character:WaitForChild("LowerTorso")

        if not LowerTorso then
            return nil
        end

        local Particles = clone.Particles

        Particles.Parent = LowerTorso
        Particles.Position = LowerTorso.Position - Vector3.new(0, 3, 0)
        make("WeldConstraint", {
            Part0 = Particles,
            Part1 = LowerTorso,
            Parent = Particles
        })
        Particles.Anchored = false
        wait(1)
        AudioManager:playAudio(GameSound.MATCH_LEVEL_UP_2, {
            volumeMultiplier = 1.5,
            position = Position
        })
        TweenService:Create(Star, TweenInfo.new(1), {
            ImageTransparency = 1
        }):Play()
        Particles.Arrows:Emit(7)
        Particles.Drops:Emit(10)
        wait(0.3)
        clone.FlatGround.Sparks.Enabled = false
        Particles.Arrows:Emit(7)
        Particles.Drops:Emit(10)
        task.delay(3, function() -- line: 538
            -- upvalues: clone (copy), Particles (copy)
            clone:Destroy()
            Particles:Destroy()
        end)
    end)
end

function self.disableAbility(p46) -- line: 544
    p46.abilityMaid:DoCleaning()
    p46.isTracking = false
end

function self.pingHunter(_, p48) -- line: 548
    -- upvalues: Flamework (copy), ConstraintType (copy), IndicatorUIType (copy), StringUtil (copy), Maid (copy), Players (copy), TweenService (copy), PingGuiObject (copy), BedwarsImageId (copy)
    local v36 = Maid.new()
    local Character

    if p48 ~= nil then
        Character = p48.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end
    else
        Character = p48
    end

    if Character then
        local function v37(p49, _, _, p52, p53) -- line: 561
            -- upvalues: StringUtil (copy), Players (copy)
            local Container = p52:FindFirstChild("Container")

            if Container ~= nil then
                Container = Container:FindFirstChild("PingCreatorAvatar")
            end

            if Container and p53 then
                Container.Image = Players:GetUserThumbnailAsync(if p53 == nil then p53 else p53.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
            end

            local Container2 = p52:FindFirstChild("Container")

            if Container2 ~= nil then
                Container2 = Container2:FindFirstChild("DistanceTracker")
            end

            if Container2 then
                Container2.Text = "<b>" .. StringUtil.roundNumber(p49 / 3, 0) .. "m</b>"
            end
        end

        v36:GiveTask((Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController"):addIndicator({
            creator = nil,
            uiType = IndicatorUIType.Custom,
            uiConfig = {
                distanceRelativeToPlayer = true,
                scaleWithAlpha = false,
                scaleOnFade = false,
                easeOutOnAppoach = false,
                color3 = Color3.fromRGB(255, 0, 0),
                template = PingGuiObject(BedwarsImageId.CROSSED_SWORDS, Color3.fromRGB(255, 0, 0)),
                transparency = function(p54, _, _) -- transparency | line: 589
                    local Descendants = p54:GetDescendants()

                    local function v39(p57) -- line: 592
                        if p57:IsA("TextLabel") then
                            p57.TextTransparency = 0
                        end

                        if p57:IsA("UIStroke") then
                            p57.Transparency = 0
                        end

                        if p57:IsA("ImageLabel") then
                            p57.ImageTransparency = 0
                        end
                    end

                    for v40, v41 in Descendants do
                        local _ = v40 - 1

                        if v41:IsA("TextLabel") then
                            v41.TextTransparency = 0
                        end

                        if v41:IsA("UIStroke") then
                            v41.Transparency = 0
                        end

                        if v41:IsA("ImageLabel") then
                            v41.ImageTransparency = 0
                        end
                    end

                    return 0
                end,
                onEnterAnimation = function(p58) -- onEnterAnimation | line: 612
                    -- upvalues: TweenService (copy)
                    local PingIcon = p58:FindFirstChild("PingIcon")

                    if PingIcon ~= nil then
                        PingIcon = PingIcon:Clone()
                    end

                    if not PingIcon then
                        return nil
                    end

                    PingIcon.Parent = p58

                    local v42 = TweenService:Create(PingIcon, TweenInfo.new(0.15), {
                        ImageTransparency = 1,
                        Size = UDim2.fromScale(1.5, 1.5)
                    })

                    v42:Play()
                    v42.Completed:Connect(function() -- line: 627
                        -- upvalues: PingIcon (ref), v42 (copy)
                        v42:Destroy()
                        PingIcon:Destroy()
                    end)
                end
            },
            attachTo = Character,
            constraintType = ConstraintType.Constrained,
            onUpdateProperties = v37
        })))
    end

    return v36
end

function self.getEffectModel(_, _) -- line: 641
    -- upvalues: KnitClient (copy), Players (copy)
    local v43 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

    if v43 ~= nil then
        v43 = v43.bountyHunter

        if v43 ~= nil then
            v43 = v43.huntingEffect
        end
    end

    return v43
end

function self.enableHuntingEffect(p61, p62) -- line: 652
    -- upvalues: Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy)
    local Character = p62.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v44 = p61.effectMap[p62]

    if v44 == nil then
        v44 = Maid.new()
    end

    v44:DoCleaning()

    local clone = (p61:getEffectModel(p62) or ReplicatedStorage.Assets.Effects.BountyHunterEffect):Clone()

    clone.CFrame = Character.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
    clone.Parent = Workspace
    make("WeldConstraint", {
        Part0 = clone,
        Part1 = Character,
        Parent = clone
    })

    local Descendants = clone:GetDescendants()

    local function v45(p63) -- line: 681
        -- upvalues: CollectionService (copy)
        if p63:IsA("Beam") or p63:IsA("Trail") or p63:IsA("ParticleEmitter") then
            CollectionService:AddTag(p63, "FirstPersonHidden")
            p63:SetAttribute("FirstPersonVisible", false)
        end
    end

    for v46, v47 in Descendants do
        v45(v47, v46 - 1, Descendants)
    end

    v44:GiveTask(clone)
    p61.effectMap[p62] = v44
end

function self.removeHuntingEffect(p64, p65) -- line: 695
    local v48 = p64.effectMap[p65]

    if v48 ~= nil then
        v48:DoCleaning()
    end
end

KnitClient.CreateController(self.new())

return nil
