-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CollectionTagAdded, ColorUtil, ConstraintType, DeviceUtil = out.CollectionTagAdded, out.ColorUtil, out.ConstraintType, out.DeviceUtil
local GameQueryUtil, GameTheme, IndicatorUIType, AudioManager = out.GameQueryUtil, out.GameTheme, out.IndicatorUIType, out.AudioManager
local StringUtil = out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local PingGuiObject = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "ping", "ui", "ping-gui-object").PingGuiObject
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ScoreBoardWrapper = RuntimeLib.import(script, script.Parent, "ui", "flag-capture-ui").ScoreBoardWrapper
local FlagTimerApp = RuntimeLib.import(script, script.Parent, "ui", "flag-timer-app").FlagTimerApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 48
        return "FlagCaptureController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 54
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 58
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FlagCaptureController"
    p1.rayMap = {}
    p1.flagMap = {}
    p1.flagLocation = {}
    p1.cooldown = 0
    p1.flagBaseCooldown = 0
    p1.slowMaid = Maid.new()
    p1.teamPosition = 0
end

function self.KnitStart(p2) -- line: 69
    -- upvalues: BedWarsAudioBuses (copy), CollectionTagAdded (copy), DeviceUtil (copy), GameTheme (copy), AudioManager (copy), KnitClient (copy), SyncEventPriority (copy), Maid (copy), make (copy), src2 (copy), default (copy), CollectionService (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), QueueType (copy), ItemType (copy), MatchState (copy), default2 (copy), GameSound (copy), Theme (copy), ScoreBoardWrapper (copy), FlagTimerApp (copy)
    KnitController.KnitStart(p2)

    local v3 = Maid.new()

    default2.Client:WaitFor("MatchStateEvent"):expect():Connect(function(p3, _, _) -- line: 72
        -- upvalues: v3 (copy), src2 (copy), default (copy), Players (copy), ClientStore (copy), QueueType (copy), MatchState (copy), ScoreBoardWrapper (copy)
        local queueType = ClientStore:getState().Game.queueType

        if p3 == MatchState.RUNNING and queueType == QueueType.FLAG_CAPTURE then
            local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v4 then
                default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

                return nil
            end

            local v5 = src2.mount(ScoreBoardWrapper(), v4)

            v3:GiveTask(function() -- line: 81
                -- upvalues: v5 (copy), src2 (copy)
                src2.unmount(v5)
            end)
        end

        if p3 == MatchState.POST then
            v3:DoCleaning()
        end
    end)
    ClientSyncEvents.StartLaunchProjectile:setPriority(SyncEventPriority.HIGHEST):connect(function(p6) -- line: 90
        -- upvalues: Players (copy)
        if p6:isCancelled() or p6.projectileType ~= "telepearl" or Players.LocalPlayer:GetAttribute("FlagHolder") ~= true then
            return nil
        end

        p6:setCancelled(true)
    end)
    ClientSyncEvents.BeginProjectileTargeting:setPriority(SyncEventPriority.HIGHEST):connect(function(p7) -- line: 102
        -- upvalues: BedWarsAudioBuses (copy), GameTheme (copy), AudioManager (copy), Players (copy), ItemType (copy)
        if p7:isCancelled() or p7.handItem.itemType ~= ItemType.TELEPEARL or Players.LocalPlayer:GetAttribute("FlagHolder") ~= true then
            return nil
        end

        AudioManager:playAudio(GameTheme.sound.uiDisabled, {
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })
        p7:setCancelled(true)
    end)
    ClientSyncEvents.ZiplineMount:setPriority(SyncEventPriority.HIGHEST):connect(function(p8) -- line: 117
        -- upvalues: BedWarsAudioBuses (copy), GameTheme (copy), AudioManager (copy), Players (copy)
        if p8:isCancelled() or Players.LocalPlayer:GetAttribute("FlagHolder") ~= true then
            return nil
        end

        AudioManager:playAudio(GameTheme.sound.uiDisabled, {
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })
        p8:setCancelled(true)
    end)
    default2.Client:Get("PlayerCaptureFlag"):Connect(function(p9) -- line: 129
        -- upvalues: p2 (copy), Players (copy)
        p2:addSlow(p9.player)

        local v6 = p2:createRay(p9.player, p9.neutral)

        if p9.player ~= Players.LocalPlayer then
            p2:createIndicatorOnPlayer(p9.player, v6)
        end
    end)
    default2.Client:Get("FlagHolderRemove"):Connect(function(p10) -- line: 137
        -- upvalues: p2 (copy)
        p2:removeSlow(p10.player)

        local v7 = p2.rayMap[p10.player]

        if v7 then
            v7:Destroy()
            p2.rayMap[p10.player] = nil
        end

        local v8 = p2.flagMap[p10.player]

        if v8 then
            v8:Destroy()
            p2.flagMap[p10.player] = nil
        end
    end)
    default2.Client:Get("FlagHolderUpdate"):Connect(function(p11) -- line: 159
        -- upvalues: AudioManager (copy), GameSound (copy)
        if not p11.teamFlag then
            AudioManager:playAudio(GameSound.FLAG_CAPTURE)
        end
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("FlagHolder"):Connect(function() -- line: 164
        -- upvalues: KnitClient (copy), Players (copy)
        local FlagHolder = Players.LocalPlayer:GetAttribute("FlagHolder")

        if FlagHolder ~= 0 and FlagHolder == FlagHolder and FlagHolder ~= "" and FlagHolder then
            KnitClient.Controllers.WormholeController:disableWormHoleAbility()
        else
            KnitClient.Controllers.WormholeController:enableWormholeAbility()
        end
    end)
    RunService.Heartbeat:Connect(function() -- line: 172
        -- upvalues: p2 (copy)
        local rayMap = p2.rayMap

        local function v9(p12, p13) -- line: 174
            local Character = p13.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if not Character then
                p12:Destroy()
            end

            if p12 and (if p13 == nil then p13 else p13.Character) then
                p12.Position = p13.Character:GetPrimaryPartCFrame().Position
            end
        end

        for v10, v11 in rayMap do
            local Character = v10.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if not Character then
                v11:Destroy()
            end

            if v11 and (if v10 == nil then v10 else v10.Character) then
                v11.Position = v10.Character:GetPrimaryPartCFrame().Position
            end
        end

        local flagMap = p2.flagMap

        local function v12(p14, p15) -- line: 198
            local Character = p15.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if not Character then
                p14:Destroy()
            end

            if not p14 or not (if p15 == nil then p15 else p15.Character) then
                return
            end

            local Character2 = p15.Character

            if Character2 ~= nil then
                local PrimaryPartCFrame = Character2:GetPrimaryPartCFrame()
                local v13 = CFrame.Angles(0, 1.5707963267948966, 0)

                Character2 = (PrimaryPartCFrame + Vector3.new(0, 8, 0)) * v13
            end

            p14:PivotTo(Character2)
        end

        for v14, v15 in flagMap do
            v12(v15, v14, flagMap)
        end
    end)
    CollectionTagAdded("flag", function(p16) -- line: 230
        -- upvalues: p2 (copy), DeviceUtil (copy), KnitClient (copy), make (copy), src2 (copy), Players (copy), RunService (copy), default2 (copy), Theme (copy), FlagTimerApp (copy)
        local Team = p16:GetAttribute("Team")
        local v16 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v16 ~= nil then
            v16 = v16.id
        end

        local OriginalPosition = p16:GetAttribute("OriginalPosition")

        if OriginalPosition == 0 then
            OriginalPosition = false
        elseif OriginalPosition ~= OriginalPosition or OriginalPosition == "" then
            OriginalPosition = false
        end

        if not OriginalPosition and Team ~= "Neutral" then
            local v17 = os.time()
            local v18 = v17 + 10 - os.time()
            local v19 = v18
            local v20 = src2.mount(src2.createElement("BillboardGui", {
                StudsOffsetWorldSpace = Vector3.new(0, 5.5, 0),
                MaxDistance = 110,
                ExtentsOffset = Vector3.new(0, 0, 2),
                Size = UDim2.fromScale(4.5, 1)
            }, {
                src2.createElement(FlagTimerApp, {
                    Countdown = v18
                })
            }), p16)

            task.spawn(function() -- line: 255
                -- upvalues: v17 (copy), v19 (ref), v20 (copy), src2 (copy), FlagTimerApp (copy)
                while true do
                    local v21 = task.wait(0.2)

                    if v21 ~= 0 and v21 == v21 and v21 then
                        if v19 <= 0 then
                            break
                        end

                        local v24 = math.max(0, (math.round(v17 + 10 - os.time())))

                        if v19 ~= v24 then
                            v19 = v24
                            src2.update(v20, src2.createElement("BillboardGui", {
                                StudsOffsetWorldSpace = Vector3.new(0, 5.5, 0),
                                MaxDistance = 110,
                                ExtentsOffset = Vector3.new(0, 0, 2),
                                Size = UDim2.fromScale(4.5, 1)
                            }, {
                                src2.createElement(FlagTimerApp, {
                                    Countdown = v19
                                })
                            }))
                        end

                        continue
                    end

                    return
                end

                return nil
            end)
        end

        if Team == v16 then
            local OriginalPosition = p16:GetAttribute("OriginalPosition")

            if OriginalPosition == 0 or OriginalPosition ~= OriginalPosition or OriginalPosition == "" or not OriginalPosition then
                make("ProximityPrompt", {
                    ActionText = "Return Flag",
                    RequiresLineOfSight = false,
                    MaxActivationDistance = 6,
                    HoldDuration = 1.5,
                    Parent = p16,
                    KeyboardKeyCode = Theme.promptKeyboardKey,
                    ClickablePrompt = DeviceUtil.isMobileControls()
                }).PromptButtonHoldEnded:Connect(function() -- line: 294
                    -- upvalues: p16 (copy), default2 (copy)
                    default2.Client:Get("PlayerReturnFlag"):SendToServer({
                        flag = p16
                    })
                end)
            end
        end

        local connection = RunService.Heartbeat:Connect(function(_) -- line: 314
            -- upvalues: p16 (copy), p2 (copy), Players (copy), default2 (copy)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if not Character then
                return nil
            end

            if not ((Character - p16.Position).Magnitude < 10) then
                return
            end

            if tick() < p2.cooldown then
                return nil
            end

            p2.cooldown = tick() + 0.2
            default2.Client:Get("TouchedBlock"):SendToServer({
                block = p16
            })
        end)

        p16.Destroying:Connect(function() -- line: 340
            -- upvalues: connection (copy)
            connection:Disconnect()
        end)

        if p2.flagLocation[p16] == nil then
            p2.flagLocation[p16] = p16.Position
        end

        p2:createIndicatorOnFlag(p16)
    end)
    CollectionTagAdded("FlagBase", function(p18) -- line: 353
        -- upvalues: p2 (copy), Players (copy), RunService (copy), default2 (copy)
        local TeamName = p18:GetAttribute("TeamName")
        local Team, v25

        if TeamName == "" then
            v25 = TeamName
        elseif TeamName then
            Team = Players.LocalPlayer.Team

            if Team ~= nil then
                Team = Team.Name
            end

            v25 = TeamName == Team
        else
            v25 = TeamName
        end

        if v25 == "" or not v25 then
            if TeamName ~= "" and TeamName then
                p2.enemyFlagOrigin = p18.Position
            end
        else
            p2.teamFlagOrigin = p18.Position
        end

        local connection = RunService.Heartbeat:Connect(function(_) -- line: 368
            -- upvalues: p18 (copy), TeamName (copy), p2 (copy), Players (copy), default2 (copy)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if not Character then
                return nil
            end

            if not ((Character - p18.Position).Magnitude < 10) then
                return
            end

            local v26 = TeamName

            if TeamName ~= "" and TeamName then
                local Team = Players.LocalPlayer.Team

                if Team ~= nil then
                    Team = Team.Name
                end

                v26 = TeamName == Team
            end

            if v26 ~= "" and v26 then
                if tick() < p2.flagBaseCooldown then
                    return nil
                end

                p2.flagBaseCooldown = tick() + 0.2
                default2.Client:Get("FlagDeliver"):SendToServer({
                    part = p18
                })
            end
        end)

        p18.Destroying:Connect(function() -- line: 402
            -- upvalues: connection (copy)
            connection:Disconnect()
        end)
    end)
    CollectionService:GetInstanceRemovedSignal("flag"):Connect(function(p20) -- line: 406
        -- upvalues: p2 (copy)
        p2.flagLocation[p20] = nil
    end)
end

function self.createRay(p21, p22, p23) -- line: 412
    -- upvalues: GameQueryUtil (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy)
    Color3.fromRGB(230, 255, 0)

    local v27 = if p22.Team == Players.LocalPlayer.Team then Color3.fromRGB(0, 255, 13) else Color3.fromRGB(255, 0, 0)
    local t4 = {
        Parent = Workspace
    }
    local Character = p22.Character

    t4.CFrame = if Character ~= nil then Character:GetPrimaryPartCFrame() else Character
    t4.Shape = Enum.PartType.Cylinder
    t4.Color = v27
    t4.Material = Enum.Material.ForceField
    t4.CastShadow = false
    t4.Size = Vector3.new(1200, 4, 4)
    t4.Orientation = Vector3.new(0, 0, 90)
    t4.Transparency = 0.25
    t4.Anchored = true
    t4.CanCollide = false
    t4.CanQuery = false
    t4.CanTouch = false

    local v28 = make("Part", t4)
    local Character2 = p22.Character

    if Character2 ~= nil then
        Character2 = Character2:GetPrimaryPartCFrame()
    end

    if Character2 then
        local clone = ReplicatedStorage.Assets.Effects.Flag:Clone()

        clone.Parent = Workspace

        local v29 = clone:WaitForChild("TeamIndicator1", 5)
        local v30 = clone:WaitForChild("TeamIndicator2", 5)
        local v31 = not (if v29 == nil then v29 else v29:IsA("MeshPart"))

        if not v31 then
            v31 = not (if v30 == nil then v30 else v30:IsA("MeshPart"))
        end

        if v31 then
            clone:Destroy()
            GameQueryUtil:setQueryIgnored(v28, true)
            p21.rayMap[p22] = v28

            return v28
        end

        local Team = p22.Team

        if Team ~= nil then
            Team = Team.Name
        end

        local v32 = if Team == "Blue" then Color3.fromRGB(230, 255, 0) else Color3.fromRGB(0, 120, 255)

        if p23 then
            v32 = Color3.fromRGB(204, 0, 255)
        end

        v29.Color = v32
        v30.Color = v32

        local Character = p22.Character

        if Character ~= nil then
            Character = Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0)
        end

        clone:PivotTo(Character)

        if p23 then
            clone:SetAttribute("Neutral", true)
        end

        p21.flagMap[p22] = clone
        GameQueryUtil:setQueryIgnored(clone, true)
    end

    GameQueryUtil:setQueryIgnored(v28, true)
    p21.rayMap[p22] = v28

    return v28
end

function self.addSlow(p24, p25) -- line: 505
    -- upvalues: KnitClient2 (copy), Players (copy)
    if p25 == Players.LocalPlayer then
        p24.slowMaid:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 0.8
        }))
    end
end

function self.removeSlow(p26, p27) -- line: 512
    -- upvalues: Players (copy)
    if p27 == Players.LocalPlayer then
        p26.slowMaid:DoCleaning()
    end
end

function self.createIndicator(_, p29, p30) -- line: 517
    -- upvalues: Flamework (copy), ConstraintType (copy), IndicatorUIType (copy), StringUtil (copy), Players (copy), TweenService (copy), PingGuiObject (copy)
    local function v33(p31, _, _, p34, p35) -- line: 518
        -- upvalues: StringUtil (copy), Players (copy)
        local Container = p34:FindFirstChild("Container")

        if Container ~= nil then
            Container = Container:FindFirstChild("PingCreatorAvatar")
        end

        if Container and p35 then
            Container.Image = Players:GetUserThumbnailAsync(if p35 == nil then p35 else p35.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
        end

        local Container2 = p34:FindFirstChild("Container")

        if Container2 ~= nil then
            Container2 = Container2:FindFirstChild("DistanceTracker")
        end

        if Container2 then
            Container2.Text = "<b>" .. StringUtil.roundNumber(p31 / 3, 0) .. "m</b>"
        end
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController"):addIndicator({
        creator = nil,
        uiType = IndicatorUIType.Custom,
        uiConfig = {
            distanceRelativeToPlayer = true,
            scaleWithAlpha = false,
            scaleOnFade = false,
            easeOutOnAppoach = false,
            color3 = p30.color,
            template = PingGuiObject(p30.icon, p30.color),
            transparency = function(p36, _, _) -- transparency | line: 546
                local Descendants = p36:GetDescendants()

                local function v35(p39) -- line: 549
                    if p39:IsA("TextLabel") then
                        p39.TextTransparency = 0
                    end

                    if p39:IsA("UIStroke") then
                        p39.Transparency = 0
                    end

                    if p39:IsA("ImageLabel") then
                        p39.ImageTransparency = 0
                    end
                end

                for v36, v37 in Descendants do
                    local _ = v36 - 1

                    if v37:IsA("TextLabel") then
                        v37.TextTransparency = 0
                    end

                    if v37:IsA("UIStroke") then
                        v37.Transparency = 0
                    end

                    if v37:IsA("ImageLabel") then
                        v37.ImageTransparency = 0
                    end
                end

                return 0
            end,
            onEnterAnimation = function(p40) -- onEnterAnimation | line: 569
                -- upvalues: TweenService (copy)
                local PingIcon = p40:FindFirstChild("PingIcon")

                if PingIcon ~= nil then
                    PingIcon = PingIcon:Clone()
                end

                if not PingIcon then
                    return nil
                end

                PingIcon.Parent = p40

                local v38 = TweenService:Create(PingIcon, TweenInfo.new(0.15), {
                    ImageTransparency = 1,
                    Size = UDim2.fromScale(1.5, 1.5)
                })

                v38:Play()
                v38.Completed:Connect(function() -- line: 584
                    -- upvalues: PingIcon (ref), v38 (copy)
                    v38:Destroy()
                    PingIcon:Destroy()
                end)
            end
        },
        attachTo = p29,
        constraintType = ConstraintType.Constrained,
        onUpdateProperties = v33
    })
end

function self.createIndicatorOnPlayer(p41, p42, p43) -- line: 596
    -- upvalues: ColorUtil (copy), Players (copy), TeamColorHex (copy), BedwarsImageId (copy)
    local FLAG_ICON = BedwarsImageId.FLAG_ICON
    local Team = p42.Team

    if Team ~= nil then
        local _ = Team.TeamColor.Color
    end

    local Team2 = p42.Team

    if Team2 ~= nil then
        Team2 = Team2.TeamColor.Color
    end

    if Team2 == nil then
        Color3.fromRGB(166, 255, 107)
    end

    local Team3 = p42.Team

    if Team3 ~= nil then
        Team3 = Team3.Name
    end

    local v39 = if Team3 == "Blue" then ColorUtil.hexColor(TeamColorHex.yellow) else ColorUtil.hexColor(TeamColorHex.lightBlue)

    if p42.Team ~= Players.LocalPlayer.Team then
        v39 = Color3.fromRGB(255, 148, 148)
    end

    p41:createIndicator(p43, {
        color = v39,
        icon = FLAG_ICON
    })
end

function self.createIndicatorOnFlag(p44, p45) -- line: 631
    -- upvalues: KnitClient (copy), Players (copy), BedwarsImageId (copy)
    local OriginalPosition = p45:GetAttribute("OriginalPosition")

    if OriginalPosition ~= 0 and OriginalPosition == OriginalPosition and OriginalPosition ~= "" then
        OriginalPosition = OriginalPosition and p45:GetAttribute("Team") ~= "Neutral"
    end

    if OriginalPosition ~= 0 and OriginalPosition == OriginalPosition and OriginalPosition ~= "" and OriginalPosition then
        return nil
    end

    local Team = p45:GetAttribute("Team")
    local v40 = KnitClient.Controllers.TeamController:getTeamById(Team)
    local FLAG_ICON = BedwarsImageId.FLAG_ICON

    if v40 ~= nil then
        v40 = v40.color
    end

    if v40 == nil then
        v40 = Color3.fromRGB(173, 255, 209)
    end

    local v41 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

    if v41 ~= nil then
        v41 = v41.id
    end

    if Team == v41 then
        v40 = Color3.fromRGB(255, 115, 115)
    end

    if p45:GetAttribute("Team") == "Neutral" then
        v40 = Color3.fromRGB(227, 115, 255)
    end

    p44:createIndicator(p45, {
        color = v40,
        icon = FLAG_ICON
    })
end

function self.getFlagReturnTime(_, p47) -- line: 668
    return (math.max(0, p47 + 5 - os.time()))
end

function self.getFlagPositions(p48) -- line: 671
    -- upvalues: KnitClient (copy), CollectionService (copy), Players (copy)
    if not (p48.enemyFlagOrigin and p48.teamFlagOrigin) then
        print("CATCHING!")
        print("Enemy Origin: " .. tostring(p48.enemyFlagOrigin))
        print("TEAM ORIGIN: " .. tostring(p48.teamFlagOrigin))

        local FlagBase = CollectionService:GetTagged("FlagBase")

        local function v43(p49) -- line: 680
            -- upvalues: p48 (copy), Players (copy)
            local TeamName = p49:GetAttribute("TeamName")
            local Team = Players.LocalPlayer.Team

            if Team ~= nil then
                Team = Team.Name
            end

            print("Team Name: " .. tostring(Team))

            local Team2
            local v44 = TeamName

            if TeamName == "" then
            elseif TeamName then
                Team2 = Players.LocalPlayer.Team

                if Team2 ~= nil then
                    Team2 = Team2.Name
                end

                v44 = TeamName == Team2
            end

            if v44 == "" or not v44 then
                if TeamName ~= "" and TeamName then
                    p48.enemyFlagOrigin = p49.Position
                end
            else
                p48.teamFlagOrigin = p49.Position
            end
        end

        for v45, v46 in FlagBase do
            v43(v46, v45 - 1, FlagBase)
        end

        if not (p48.enemyFlagOrigin and p48.teamFlagOrigin) then
            return {
                team = 0,
                enemy = 1,
                neutralFlag = nil
            }
        end
    end

    local n1 = 0
    local n2 = 1
    local v47

    for v48, v49 in p48.flagMap do
        local t5 = {
            v48,
            v49
        }
        local Character = t5[1].Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if Character then
            local Magnitude = (p48.teamFlagOrigin - Character).Magnitude
            local v50 = Magnitude / (Magnitude + (p48.enemyFlagOrigin - Character).Magnitude)
            local v51 = t5[1].Team == Players.LocalPlayer.Team

            if v51 then
                local Neutral = t5[2]:GetAttribute("Neutral")

                if Neutral == 0 then
                    Neutral = false
                elseif Neutral ~= Neutral or Neutral == "" then
                    Neutral = false
                end

                v51 = not Neutral
            end

            if v51 then
                n2 = v50
            else
                local Neutral = t5[2]:GetAttribute("Neutral")

                if Neutral == 0 then
                    n1 = v50
                elseif Neutral ~= Neutral or Neutral == "" then
                    n1 = v50
                elseif Neutral then
                    v47 = v50
                else
                    n1 = v50
                end
            end
        end
    end

    for v52, v53 in p48.flagLocation do
        local t6 = {
            v52,
            v53
        }
        local OriginalPosition = t6[1]:GetAttribute("OriginalPosition")

        if OriginalPosition == 0 then
            local Magnitude = (p48.teamFlagOrigin - t6[2]).Magnitude
            local v54 = Magnitude / (Magnitude + (p48.enemyFlagOrigin - t6[2]).Magnitude)
            local Team = t6[1]:GetAttribute("Team")
            local v55 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

            if v55 ~= nil then
                v55 = v55.id
            end

            if Team == "Neutral" then
                v47 = v54
            else
                local v56 = if Team == "" then Team else Team and Team == v55

                if v56 == "" then
                    if Team ~= "" and Team then
                        n2 = v54
                    end
                elseif v56 then
                    n1 = v54
                elseif Team ~= "" and Team then
                    n2 = v54
                end
            end
        elseif OriginalPosition ~= OriginalPosition or OriginalPosition == "" then
            local Magnitude = (p48.teamFlagOrigin - t6[2]).Magnitude
            local v63 = Magnitude / (Magnitude + (p48.enemyFlagOrigin - t6[2]).Magnitude)
            local Team = t6[1]:GetAttribute("Team")
            local v64 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

            if v64 ~= nil then
                v64 = v64.id
            end

            if Team == "Neutral" then
                v47 = v63
            else
                local v65 = if Team == "" then Team else Team and Team == v64

                if v65 == "" then
                    if Team ~= "" and Team then
                        n2 = v63
                    end
                elseif v65 then
                    n1 = v63
                elseif Team ~= "" and Team then
                    n2 = v63
                end
            end
        elseif OriginalPosition then
            if t6[1]:GetAttribute("Team") == "Neutral" then
                v47 = 0.5
            end
        else
            local Magnitude = (p48.teamFlagOrigin - t6[2]).Magnitude
            local v60 = Magnitude / (Magnitude + (p48.enemyFlagOrigin - t6[2]).Magnitude)
            local Team = t6[1]:GetAttribute("Team")
            local v61 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

            if v61 ~= nil then
                v61 = v61.id
            end

            if Team == "Neutral" then
                v47 = v60
            else
                local v62 = if Team == "" then Team else Team and Team == v61

                if v62 == "" then
                    if Team ~= "" and Team then
                        n2 = v60
                    end
                elseif v62 then
                    n1 = v60
                elseif Team ~= "" and Team then
                    n2 = v60
                end
            end
        end
    end

    return {
        team = n1,
        enemy = n2,
        neutralFlag = v47
    }
end

KnitClient.CreateController(self.new())

return nil
