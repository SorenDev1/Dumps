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
    -- upvalues: Flamework (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), default (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), CreateRoduxApp (copy), ClientStore (copy), AbilityId (copy), BedwarsKit (copy), BountyHunterUtil (copy), default2 (copy), GameSound (copy), StatusEffectType (copy), isUsingKit (copy), BountyHunterTitle (copy), TargetMarkerWrapper (copy), images (copy)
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
        -- upvalues: p3 (copy), Flamework (copy), src (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), isUsingKit (copy), BountyHunterTitle (copy), images (copy)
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
            -- upvalues: p16 (copy), v11 (ref), p3 (copy), Flamework (copy), src (copy), Players (copy), AbilityId (copy), BountyHunterTitle (copy), images (copy)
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

            if p16 ~= Players.LocalPlayer then
                return
            end

            local BountyHunterLevel = p16:GetAttribute("BountyHunterLevel")

            if BountyHunterLevel == nil then
                BountyHunterLevel = 0
            end

            p3.abilityButtonMaid:DoCleaning()

            local v12 = if BountyHunterLevel == 1 then AbilityId.BOUNTY_HUNTER_2
                elseif BountyHunterLevel == 2 then AbilityId.BOUNTY_HUNTER_3
                elseif BountyHunterLevel >= 3 then AbilityId.BOUNTY_HUNTER_4
                else nil

            if v12 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(v12, {
                    abilityType = "KitSecondary",
                    abilityButton = {
                        icon = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon
                    }
                }):andThen(function(p19) -- line: 226
                    -- upvalues: p3 (copy)
                    p3.abilityButtonMaid:GiveTask(p19)
                end)
            end
        end))
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p20) -- line: 234
        -- upvalues: p3 (copy), Players (copy), StatusEffectType (copy)
        if p20.statusEffect ~= StatusEffectType.BOUNTY_HUNTER then
            return
        end

        p20.entityInstance:SetAttribute("EnableFootstepParticles", true)

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p20.entityInstance)

        if PlayerFromCharacter then
            p3:enableHuntingEffect(PlayerFromCharacter)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p21) -- line: 243
        -- upvalues: p3 (copy), Players (copy), StatusEffectType (copy)
        if p21.statusEffect ~= StatusEffectType.BOUNTY_HUNTER then
            return
        end

        p21.entityInstance:SetAttribute("EnableFootstepParticles", false)

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p21.entityInstance)

        if PlayerFromCharacter then
            p3:removeHuntingEffect(PlayerFromCharacter)
        end
    end)
end

function self.onKitLocalActivated(p22, p23) -- line: 253
    -- upvalues: Flamework (copy), default (copy), src (copy), Players (copy), CreateRoduxApp (copy), AbilityId (copy), BountyExpBar (copy), BountyHunterPosterWrapper (copy), images (copy)
    local v13 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v13 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v14 = CreateRoduxApp("BountyHunterPoster", BountyHunterPosterWrapper, {}, {
        Parent = v13
    })

    p23:GiveTask(function() -- line: 262
        -- upvalues: v14 (copy), src (copy)
        return src.unmount(v14)
    end)
    p23:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        BountyHunterBar = src.createElement(BountyExpBar)
    })))
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.BOUNTY_HUNTER_1, {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon
        }
    }):andThen(function(p24) -- line: 274
        -- upvalues: p22 (copy)
        p22.abilityButtonMaid:GiveTask(p24)
    end)
end

function self.onKitLocalDeactivated(p25) -- line: 279
    -- upvalues: ClientStore (copy)
    p25.maid:DoCleaning()
    p25:disableAbility()
    p25.abilityButtonMaid:DoCleaning()
    ClientStore:dispatch({
        type = "KitBountyHunterSetTarget",
        bountyHunterTarget = nil
    })
end

function self.onKitReplicationDeactivated(_) -- line: 288
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 290
end

function self.onAbilityUsed(p30, p31, p32) -- line: 292
    -- upvalues: Players (copy), BountyHunterUtil (copy)
    if p31 ~= Players.LocalPlayer.Character or not BountyHunterUtil.isBountyHunterAbility(p32.ability) then
        return
    end

    p30:activeAbility()
    task.delay(15, function() -- line: 295
        -- upvalues: p30 (copy)
        p30:disableAbility()
    end)
end

function self.activeAbility(p33) -- line: 300
    -- upvalues: Flamework (copy), AudioManager (copy), ConstraintType (copy), IndicatorUIType (copy), StringUtil (copy), KnitClient (copy), make (copy), Players (copy), RunService (copy), TweenService (copy), Workspace (copy), PingGuiObject (copy), ClientStore (copy), BountyHunterUtil (copy), BedwarsImageId (copy), GameSound (copy), images (copy)
    local bountyHunterTarget = ClientStore:getState().Kit.bountyHunterTarget
    local v15

    if bountyHunterTarget then
        local v16 = BountyHunterUtil.getTargetCharacter(bountyHunterTarget)

        if v16 ~= nil then
            v16 = v16.PrimaryPart
        end

        v15 = v16
    else
        v15 = bountyHunterTarget
    end

    if not (bountyHunterTarget and v15) then
        return nil
    end

    p33.isTracking = true

    local CurrentCamera = Workspace.CurrentCamera
    local v17 = make("ScreenGui", {
        IgnoreGuiInset = true,
        Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
    })
    local v18 = make("ImageLabel", {
        BackgroundTransparency = 1,
        ImageTransparency = 0.5,
        Parent = v17,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(1000, 1000),
        Image = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon,
        ImageColor3 = Color3.fromRGB(255, 0, 0)
    })
    local n1 = 0

    TweenService:Create(v18, TweenInfo.new(0.6, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
        ImageTransparency = 0,
        Size = UDim2.fromOffset(50, 50)
    }):Play()

    local v19 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

    if v19 ~= nil then
        v19 = v19.bountyHunter

        if v19 ~= nil then
            v19 = v19.trackingSound
        end
    end

    if v19 == nil then
        v19 = GameSound.BOUNTYHUNTER_TRACK
    end

    AudioManager:playAudio(v19, {
        playbackSpeedMultiplier = 1,
        volumeMultiplier = 1
    })

    local connection

    connection = RunService.RenderStepped:Connect(function(p34) -- line: 356
        -- upvalues: v15 (ref), CurrentCamera (copy), v17 (copy), v18 (copy), n1 (ref), connection (ref), TweenService (copy)
        n1 += p34

        local v21 = math.clamp(n1 / 0.6, 0, 1)
        local Value = TweenService:GetValue(v21, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
        local v22 = CurrentCamera:WorldToViewportPoint(v15.Position)
        local v23 = Vector2.new(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / 2):Lerp(Vector2.new(v22.X, v22.Y), Value)

        v18.Position = UDim2.fromOffset(v23.X, v23.Y)

        if not (v21 >= 1) then
            return
        end

        connection:Disconnect()

        local v24 = TweenService:Create(v18, TweenInfo.new(0.2), {
            ImageTransparency = 1
        })

        v24:Play()
        v24.Completed:Connect(function() -- line: 372
            -- upvalues: v17 (copy)
            return v17:Destroy()
        end)
    end)

    local v25 = make("BillboardGui", {
        ResetOnSpawn = false,
        AlwaysOnTop = true,
        Parent = v15,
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

    p33.abilityMaid:GiveTask(v25)

    local function v26(p35, _, _, p38, p39) -- line: 393
        -- upvalues: StringUtil (copy), Players (copy)
        local Container = p38:FindFirstChild("Container")

        if Container ~= nil then
            Container = Container:FindFirstChild("PingCreatorAvatar")
        end

        if Container and p39 then
            Container.Image = Players:GetUserThumbnailAsync(if p39 == nil then p39 else p39.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
        end

        local Container2 = p38:FindFirstChild("Container")

        if Container2 ~= nil then
            Container2 = Container2:FindFirstChild("DistanceTracker")
        end

        if Container2 then
            Container2.Text = "<b>" .. StringUtil.roundNumber(p35 / 3, 0) .. "m</b>"
        end
    end

    local v28 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController"):addIndicator({
        creator = nil,
        uiType = IndicatorUIType.Custom,
        uiConfig = {
            distanceRelativeToPlayer = true,
            scaleWithAlpha = false,
            scaleOnFade = false,
            easeOutOnAppoach = false,
            color3 = Color3.fromRGB(255, 0, 0),
            template = PingGuiObject(BedwarsImageId.SWORD_ICON, Color3.fromRGB(255, 0, 0)),
            transparency = function(p40, _, _) -- transparency | line: 421
                local Descendants = p40:GetDescendants()

                local function v29(p43) -- line: 424
                    if p43:IsA("TextLabel") then
                        p43.TextTransparency = 0
                    end

                    if p43:IsA("UIStroke") then
                        p43.Transparency = 0
                    end

                    if p43:IsA("ImageLabel") then
                        p43.ImageTransparency = 0
                    end
                end

                for v30, v31 in Descendants do
                    local _ = v30 - 1

                    if v31:IsA("TextLabel") then
                        v31.TextTransparency = 0
                    end

                    if v31:IsA("UIStroke") then
                        v31.Transparency = 0
                    end

                    if v31:IsA("ImageLabel") then
                        v31.ImageTransparency = 0
                    end
                end

                return 0
            end,
            onEnterAnimation = function(p44) -- onEnterAnimation | line: 444
                -- upvalues: TweenService (copy)
                local PingIcon = p44:FindFirstChild("PingIcon")

                if PingIcon ~= nil then
                    PingIcon = PingIcon:Clone()
                end

                if not PingIcon then
                    return nil
                end

                PingIcon.Parent = p44

                local v32 = TweenService:Create(PingIcon, TweenInfo.new(0.15), {
                    ImageTransparency = 1,
                    Size = UDim2.fromScale(1.5, 1.5)
                })

                v32:Play()
                v32.Completed:Connect(function() -- line: 459
                    -- upvalues: PingIcon (ref), v32 (copy)
                    v32:Destroy()
                    PingIcon:Destroy()
                end)
            end
        },
        attachTo = v15,
        constraintType = ConstraintType.Constrained,
        onUpdateProperties = v26
    })

    p33.abilityMaid:GiveTask(v28)
end

function self.playMatchLevelUpgradeEffect(_, p46) -- line: 472
    -- upvalues: AudioManager (copy), KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
    task.spawn(function() -- line: 473
        -- upvalues: p46 (copy), AudioManager (copy), KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
        if not p46.Character then
            return nil
        end

        local Position = p46.Character:GetPivot().Position

        if not Position then
            return nil
        end

        local v33 = Position - Vector3.new(0, 2, 0)

        if not v33 then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.MatchLevelUp:Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(v33 + Vector3.new(0, 0.75, 0)))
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

        local v34 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

        if v34 ~= nil then
            v34 = v34.bountyHunter

            if v34 ~= nil then
                v34 = v34.levelUpSound
            end
        end

        if v34 == nil then
            v34 = GameSound.BOUNTYHUNTER_LEVEL_UP
        end

        AudioManager:playAudio(v34, {
            playbackSpeedMultiplier = 1,
            volumeMultiplier = 1
        })

        local LowerTorso = p46.Character:WaitForChild("LowerTorso")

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
        task.delay(3, function() -- line: 552
            -- upvalues: clone (copy), Particles (copy)
            clone:Destroy()
            Particles:Destroy()
        end)
    end)
end

function self.disableAbility(p47) -- line: 558
    p47.abilityMaid:DoCleaning()
    p47.isTracking = false
end

function self.pingHunter(_, p49) -- line: 562
    -- upvalues: Flamework (copy), ConstraintType (copy), IndicatorUIType (copy), StringUtil (copy), Maid (copy), Players (copy), TweenService (copy), PingGuiObject (copy), BedwarsImageId (copy)
    local v35 = Maid.new()
    local Character

    if p49 ~= nil then
        Character = p49.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end
    else
        Character = p49
    end

    if Character then
        local function v36(p50, _, _, p53, p54) -- line: 575
            -- upvalues: StringUtil (copy), Players (copy)
            local Container = p53:FindFirstChild("Container")

            if Container ~= nil then
                Container = Container:FindFirstChild("PingCreatorAvatar")
            end

            if Container and p54 then
                Container.Image = Players:GetUserThumbnailAsync(if p54 == nil then p54 else p54.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
            end

            local Container2 = p53:FindFirstChild("Container")

            if Container2 ~= nil then
                Container2 = Container2:FindFirstChild("DistanceTracker")
            end

            if Container2 then
                Container2.Text = "<b>" .. StringUtil.roundNumber(p50 / 3, 0) .. "m</b>"
            end
        end

        v35:GiveTask((Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController"):addIndicator({
            creator = nil,
            uiType = IndicatorUIType.Custom,
            uiConfig = {
                distanceRelativeToPlayer = true,
                scaleWithAlpha = false,
                scaleOnFade = false,
                easeOutOnAppoach = false,
                color3 = Color3.fromRGB(255, 0, 0),
                template = PingGuiObject(BedwarsImageId.CROSSED_SWORDS, Color3.fromRGB(255, 0, 0)),
                transparency = function(p55, _, _) -- transparency | line: 603
                    local Descendants = p55:GetDescendants()

                    local function v38(p58) -- line: 606
                        if p58:IsA("TextLabel") then
                            p58.TextTransparency = 0
                        end

                        if p58:IsA("UIStroke") then
                            p58.Transparency = 0
                        end

                        if p58:IsA("ImageLabel") then
                            p58.ImageTransparency = 0
                        end
                    end

                    for v39, v40 in Descendants do
                        local _ = v39 - 1

                        if v40:IsA("TextLabel") then
                            v40.TextTransparency = 0
                        end

                        if v40:IsA("UIStroke") then
                            v40.Transparency = 0
                        end

                        if v40:IsA("ImageLabel") then
                            v40.ImageTransparency = 0
                        end
                    end

                    return 0
                end,
                onEnterAnimation = function(p59) -- onEnterAnimation | line: 626
                    -- upvalues: TweenService (copy)
                    local PingIcon = p59:FindFirstChild("PingIcon")

                    if PingIcon ~= nil then
                        PingIcon = PingIcon:Clone()
                    end

                    if not PingIcon then
                        return nil
                    end

                    PingIcon.Parent = p59

                    local v41 = TweenService:Create(PingIcon, TweenInfo.new(0.15), {
                        ImageTransparency = 1,
                        Size = UDim2.fromScale(1.5, 1.5)
                    })

                    v41:Play()
                    v41.Completed:Connect(function() -- line: 641
                        -- upvalues: PingIcon (ref), v41 (copy)
                        v41:Destroy()
                        PingIcon:Destroy()
                    end)
                end
            },
            attachTo = Character,
            constraintType = ConstraintType.Constrained,
            onUpdateProperties = v36
        })))
    end

    return v35
end

function self.getEffectModel(_, _) -- line: 655
    -- upvalues: KnitClient (copy), Players (copy)
    local v42 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

    if v42 ~= nil then
        v42 = v42.bountyHunter

        if v42 ~= nil then
            v42 = v42.huntingEffect
        end
    end

    return v42
end

function self.enableHuntingEffect(p62, p63) -- line: 666
    -- upvalues: Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy)
    local Character = p63.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v43 = p62.effectMap[p63]

    if v43 == nil then
        v43 = Maid.new()
    end

    v43:DoCleaning()

    local clone = (p62:getEffectModel(p63) or ReplicatedStorage.Assets.Effects.BountyHunterEffect):Clone()

    clone.CFrame = Character.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
    clone.Parent = Workspace
    make("WeldConstraint", {
        Part0 = clone,
        Part1 = Character,
        Parent = clone
    })

    local Descendants = clone:GetDescendants()

    local function v44(p64) -- line: 695
        -- upvalues: CollectionService (copy)
        if p64:IsA("Beam") or p64:IsA("Trail") or p64:IsA("ParticleEmitter") then
            CollectionService:AddTag(p64, "FirstPersonHidden")
            p64:SetAttribute("FirstPersonVisible", false)
        end
    end

    for v45, v46 in Descendants do
        v44(v46, v45 - 1, Descendants)
    end

    v43:GiveTask(clone)
    p62.effectMap[p63] = v43
end

function self.removeHuntingEffect(p65, p66) -- line: 709
    local v47 = p65.effectMap[p66]

    if v47 ~= nil then
        v47:DoCleaning()
    end
end

KnitClient.CreateController(self.new())

return nil
