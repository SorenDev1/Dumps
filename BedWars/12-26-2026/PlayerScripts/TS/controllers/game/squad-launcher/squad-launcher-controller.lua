-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, ExpireList, MobileTouchType = out.AnimationUtil, out.DeviceUtil, out.ExpireList, out.MobileTouchType
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, StarterPlayer = services.Players, services.ReplicatedStorage, services.RunService, services.StarterPlayer
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local AbilityIndicatorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "ability-indicator", "ability-indicator-util").AbilityIndicatorUtil
local SquadLauncherUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "squad-launcher", "squad-launcher-util").SquadLauncherUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SquadLauncherUI = RuntimeLib.import(script, script.Parent, "squad-launcher-ui").SquadLauncherUI
local v1 = Color3.fromRGB(4, 175, 236)
local v2 = Color3.fromRGB(219, 97, 99)
local t1 = {
    GameSound.SQUAD_LAUNCH_1,
    GameSound.SQUAD_LAUNCH_2,
    GameSound.SQUAD_LAUNCH_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "SquadLauncherController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: ExpireList (copy), Maid (copy), Workspace (copy), KnitController (copy), SquadLauncherUtil (copy)
    KnitController.constructor(p1)
    p1.Name = "SquadLauncherController"
    p1.camera = Workspace.CurrentCamera
    p1.targetMarked = false
    p1.aimCameraMaid = Maid.new()
    p1.preLaunchMaid = Maid.new()
    p1.fakeCharacterMap = {}
    p1.fakeCharacterMaidMap = {}
    p1.fakeCharacterInvisibilityMaidMap = {}
    p1.isLaunchingMap = {}
    p1.launchInitiatedMap = {}
    p1.launchInitiatedTimeMap = {}
    p1.launcherPlayersMap = {}
    p1.launcherPromptMap = {}
    p1.launcherOpenHeadHoleMap = {}
    p1.headHoleMaidMap = {}
    p1.launcherCooldownList = ExpireList.new(SquadLauncherUtil.LAUNCHER_COOLDOWN_TIME)
end

function self.KnitStart(p2) -- line: 75
    -- upvalues: RuntimeLib (copy), DeviceUtil (copy), WatchCollectionTag (copy), KnitClient2 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), PlayerEntity (copy), SquadLauncherUtil (copy), default (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("squad-launcher", function(p3) -- line: 77
        -- upvalues: p2 (copy), DeviceUtil (copy), KnitClient2 (copy), SquadLauncherUtil (copy), default (copy)
        local v5 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Initialize Launch Sequence",
            ObjectText = "Squad Launcher",
            RequiresLineOfSight = false,
            Parent = p3,
            MaxActivationDistance = SquadLauncherUtil.PROXIMITY_PROMPT_DISTANCE,
            HoldDuration = SquadLauncherUtil.PROXIMITY_PROMPT_HOLD_DURATION,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        p2.launcherPromptMap[p3] = v5

        local connection

        v5.PromptButtonHoldBegan:Connect(function(p4) -- line: 91
            -- upvalues: p3 (copy), v5 (copy), connection (ref), default (copy)
            if not default.Client:Get("RequestSquadLauncherProximityHold"):CallServer({
                player = p4,
                squadLauncher = p3
            }) then
                v5:InputHoldEnd()
            end

            connection = default.Client:Get("RejectSquadLauncherProximityHold"):Connect(function() -- line: 99
                -- upvalues: v5 (copy)
                v5:InputHoldEnd()
            end)
        end)
        v5.Triggered:Connect(function(p5) -- line: 103
            -- upvalues: p3 (copy), connection (ref), p2 (copy), default (copy)
            if p2.launchInitiatedMap[p5] then
                return nil
            end

            p2.launchInitiatedMap[p5] = true
            p2.preLaunchMaid:GiveTask(function() -- line: 113
                -- upvalues: p5 (copy), p2 (copy)
                p2.launchInitiatedMap[p5] = false
            end)
            connection:Disconnect()
            default.Client:Get("RequestEnterSquadLauncher"):CallServer({
                squadLauncher = p3
            })
        end)
    end)
    ClientSyncEvents.SharedStatefulEntityDeath:connect(function(p6) -- line: 124
        -- upvalues: p2 (copy), RuntimeLib (copy), Players (copy), PlayerEntity (copy)
        if not RuntimeLib.instanceof(p6.entity, PlayerEntity) then
            return nil
        end

        local v6 = p6.entity:getPlayer()

        if v6 == nil then
            return nil
        end

        p2.isLaunchingMap[v6] = false

        if v6 == Players.LocalPlayer then
            p2.aimCameraMaid:DoCleaning()
            p2.preLaunchMaid:DoCleaning()
        end
    end)
    default.Client:Get("PlayerLaunched"):Connect(function(p7) -- line: 138
        -- upvalues: p2 (copy), Players (copy), SquadLauncherUtil (copy)
        p2:launchEffect(p7.player, p7.playerNumber, p7.squadLauncher, p7.target)
        p2.launcherOpenHeadHoleMap[p7.squadLauncher] = 0

        local v7 = p2.launcherPlayersMap[p7.squadLauncher]

        if v7 ~= nil then
            local t5 = {}
            local n1 = 0

            for v8, v9 in v7 do
                local _ = v8 - 1

                if v9 ~= p7.player == true then
                    n1 += 1
                    t5[n1] = v9
                end
            end

            v7 = t5
        end

        if v7 then
            p2.launcherPlayersMap[p7.squadLauncher] = v7
        end

        if not p2.launcherCooldownList:has(p7.squadLauncher) then
            p2.launcherCooldownList:add(p7.squadLauncher)

            local v10 = p2.launcherPromptMap[p7.squadLauncher]

            if v10 then
                v10.ActionText = "Launcher on Cooldown!"
                v10.Enabled = true
                task.delay(SquadLauncherUtil.LAUNCHER_COOLDOWN_TIME, function() -- line: 177
                    -- upvalues: v10 (copy)
                    v10.ActionText = "Initialize Launch Sequence"
                end)
            end
        end

        if p7.player == Players.LocalPlayer then
            p2.preLaunchMaid:DoCleaning()
            p2.isLaunchingMap[p7.player] = false
        end
    end)
    default.Client:Get("SquadLauncherEntered"):Connect(function(p8) -- line: 189
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), SquadLauncherUtil (copy)
        local v11 = p2.launcherPlayersMap[p8.squadLauncher] or {}

        table.insert(v11, p8.player)
        p2.launcherPlayersMap[p8.squadLauncher] = v11

        local v12 = p2.launcherPromptMap[p8.squadLauncher]

        if v12 then
            v12.ActionText = "Join Launch!" .. " " .. tostring(#v11) .. "/" .. tostring(SquadLauncherUtil.MAX_LAUNCH_SQUAD_SIZE)
        end

        local v15 = p2.launcherPlayersMap[p8.squadLauncher]

        if v15 ~= nil then
            v15 = #v15
        end

        local v16, v17

        if v15 == 0 then
            v17 = false
        elseif v15 == v15 and v15 then
            v16 = v15
            v17 = true
        else
            v17 = false
        end

        if not v17 then
            v16 = 0
        end

        local v18 = SquadLauncherUtil.MAX_LAUNCH_SQUAD_SIZE <= v16
        local v19 = p8.player == Players.LocalPlayer

        if (v18 or v19) and v12 then
            v12.Enabled = false
        end

        if p8.isOperator and not p2.indicator then
            p2.launchInitiatedTimeMap[p8.squadLauncher] = Workspace:GetServerTimeNow()

            if p8.player == Players.LocalPlayer then
                task.delay(0.8, function() -- line: 233
                    -- upvalues: p8 (copy), p2 (copy)
                    p2:enableLaunchControls(p8.player, p8.squadLauncher)
                end)
            end
        end

        if p8.player == Players.LocalPlayer then
            local v20 = p2.launchInitiatedTimeMap[p8.squadLauncher]

            if v20 == 0 or v20 ~= v20 or not v20 then
                return nil
            end

            p2:mountLauncherUI(p8.squadLauncher, v20, v20 + SquadLauncherUtil.LAUNCH_SEQUENCE_TIME_LIMIT)
        end

        p2:enterLauncherEffect(p8.player, p8.squadLauncher)
    end)
    default.Client:Get("SquadLauncherExited"):Connect(function(p9) -- line: 249
        -- upvalues: p2 (copy), Players (copy), SquadLauncherUtil (copy)
        p2.isLaunchingMap[p9.player] = false
        p2:exitLauncherEffect(p9.player, p9.squadLauncher)

        local v21 = p2.headHoleMaidMap[p9.player]

        if v21 ~= nil then
            v21:DoCleaning()
        end

        local v22 = p2.launcherPromptMap[p9.squadLauncher]

        if v22 then
            v22.Enabled = true
        end

        local v23 = p2.launcherPlayersMap[p9.squadLauncher]

        if v23 ~= nil then
            local t6 = {}
            local n2 = 0

            for v24, v25 in v23 do
                local _ = v24 - 1

                if v25 ~= p9.player == true then
                    n2 += 1
                    t6[n2] = v25
                end
            end

            v23 = t6
        end

        if v23 then
            p2.launcherPlayersMap[p9.squadLauncher] = v23

            if v22 then
                if #v23 == 0 then
                    v22.ActionText = "Initialize Launch Sequence"
                else
                    v22.ActionText = "Join Launch!" .. " " .. tostring(#v23) .. "/" .. tostring(SquadLauncherUtil.MAX_LAUNCH_SQUAD_SIZE)
                end
            end
        end

        if p9.newOperator == Players.LocalPlayer then
            p2:enableLaunchControls(p9.newOperator, p9.squadLauncher)
        end
    end)
end

function self.enableLaunchControls(p10, p11, p12) -- line: 304
    -- upvalues: Workspace (copy), SquadLauncherUtil (copy)
    p10:activateIndicator()
    p10:setupAimCamera(p12:GetPivot().Position, p11)
    task.delay(SquadLauncherUtil.LAUNCH_SEQUENCE_TIME_LIMIT, function() -- line: 310
        -- upvalues: p10 (copy), p11 (copy), p12 (copy), Workspace (copy), SquadLauncherUtil (copy)
        if not p10.indicator then
            return nil
        end

        local v28 = p10.launchInitiatedTimeMap[p12]

        if v28 ~= 0 and v28 == v28 and v28 then
            if v28 + SquadLauncherUtil.LAUNCH_SEQUENCE_TIME_LIMIT <= Workspace:GetServerTimeNow() then
                p10:launch(p11)
            end

            return
        end

        p10:exitLauncher(p11, p12)

        return nil
    end)
end

function self.enterLauncherEffect(p13, p14, p15) -- line: 327
    -- upvalues: AnimationUtil (copy), Maid (copy), make (copy), Players (copy), StarterPlayer (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), SquadLauncherUtil (copy)
    local Character = p14.Character
    local v29 = EntityUtil:getEntity(p14)

    if v29 ~= nil then
        v29:hideNametag()
    end

    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    if not (Character and PrimaryPart) then
        return nil
    end

    Character.Archivable = true

    local v30 = p13.fakeCharacterMaidMap[p14]

    if v30 ~= nil then
        v30:DoCleaning()
    else
        v30 = Maid.new()
    end

    local clone = Character:Clone()

    clone:SetAttribute("Transparency", 0)
    clone.Parent = Workspace

    if not clone.PrimaryPart then
        return nil
    end

    p13.fakeCharacterMap[p14] = clone

    if p14 == Players.LocalPlayer and Workspace.CurrentCamera then
        Workspace.CurrentCamera.CameraSubject = p15:FindFirstChild("CameraSubject")
        Players.LocalPlayer.CameraMaxZoomDistance = 40
        Players.LocalPlayer.CameraMinZoomDistance = 15
    end

    v30:GiveTask(function() -- line: 367
        -- upvalues: p13 (copy), p14 (copy), Character (copy), v29 (copy), Players (copy), StarterPlayer (copy), Workspace (copy)
        local v31 = p13.fakeCharacterMap[p14]

        if v31 ~= nil then
            v31:Destroy()
        end

        p13.fakeCharacterMap[p14] = nil

        if Workspace.CurrentCamera and p14 == Players.LocalPlayer then
            Workspace.CurrentCamera.CameraSubject = Character.Humanoid
            Players.LocalPlayer.CameraMaxZoomDistance = StarterPlayer.CameraMaxZoomDistance
            Players.LocalPlayer.CameraMinZoomDistance = StarterPlayer.CameraMinZoomDistance
        end

        Character:SetAttribute("Transparency", 0)

        if v29 ~= nil then
            v29:showNametag()
        end
    end)
    p13.fakeCharacterMaidMap[p14] = v30
    Character:SetAttribute("Transparency", 1)

    local v32 = p13.launcherOpenHeadHoleMap[p15]
    local v33, v34

    if v32 == 0 then
        v34 = false
    elseif v32 == v32 and v32 then
        v33 = v32
        v34 = true
    else
        v34 = false
    end

    if not v34 then
        v33 = 0
    end

    local v35 = v33 % SquadLauncherUtil.MAX_LAUNCH_SQUAD_SIZE

    p13.launcherOpenHeadHoleMap[p15] = v35 + 1

    local v36 = p13.headHoleMaidMap[p14] or Maid.new()

    v36:GiveTask(function() -- line: 412
        -- upvalues: p13 (copy), p15 (copy), v35 (copy)
        p13.launcherOpenHeadHoleMap[p15] = v35
    end)
    p13.headHoleMaidMap[p14] = v36

    local descendant

    for v37, descendant2 in (p15:GetDescendants()) do
        local _ = v37 - 1

        if descendant2.Name == "Head" .. tostring(v35) == true then
            descendant = descendant2
            break
        end

        descendant = nil
    end

    local LookVector, Position = descendant:GetPivot().LookVector, descendant:GetPivot().Position
    local Pivot = descendant:GetPivot()
    local v38 = p13:getHighPoint(PrimaryPart, Position, 12)
    local v39 = TweenInfo.new(0.3)
    local v40 = TweenService:Create(clone.PrimaryPart, v39, {
        CFrame = CFrame.new(v38, LookVector)
    })
    local v41 = AnimationUtil:playAnimation(clone.Humanoid.Animator, GameAnimationUtil:getAssetId(AnimationType.ROBLOX_NINJA_JUMP))

    v40:Play()

    local v42 = TweenService:Create(clone.PrimaryPart, TweenInfo.new(0.2), {
        CFrame = Pivot
    })

    v40.Completed:Connect(function() -- line: 448
        -- upvalues: v42 (copy)
        v42:Play()
    end)
    v42.Completed:Connect(function() -- line: 451
        -- upvalues: p13 (copy), p14 (copy), p15 (copy), clone (copy), v41 (copy), Maid (copy), make (copy)
        if v41 ~= nil then
            v41:Stop()
        end

        if v41 ~= nil then
            v41:Destroy()
        end

        local Top = p15:FindFirstChild("Top")

        if if Top == nil then Top else Top.PrimaryPart then
            local t7 = {
                Part0 = if Top == nil then Top else Top.PrimaryPart,
                Part1 = clone.PrimaryPart
            }

            t7.Parent = clone.PrimaryPart
            make("WeldConstraint", t7)
        end

        local Head = clone:FindFirstChild("Head")
        local v43 = clone:FindFirstChild("3DClothing")

        if v43 ~= nil then
            v43 = v43:FindFirstChild("Head")
        end

        local Descendants = clone:GetDescendants()

        local function v44(p16) -- line: 485
            -- upvalues: Head (copy), v43 (ref)
            if Head then
                if p16:IsDescendantOf(Head) or p16 == Head then
                    return nil
                end

                local Descendants = p16:GetDescendants()

                local function v45(p17) -- line: 492
                    return p17:IsA("Weld")
                end

                local v46

                for v47, v48 in Descendants do
                    local _ = v47 - 1

                    if v48:IsA("Weld") == true then
                        v46 = v48
                        break
                    end

                    v46 = nil
                end

                if v46 ~= nil then
                    v46 = v46.Part1
                end

                if v46 == Head then
                    return nil
                end
            end

            if v43 and (p16:IsDescendantOf(v43) or p16 == v43) then
                return nil
            end

            if p16:IsA("BasePart") or p16:IsA("Decal") then
                p16.Transparency = 1
            end
        end

        for v49, v50 in Descendants do
            v44(v50, v49 - 1, Descendants)
        end

        local v51 = p13.fakeCharacterInvisibilityMaidMap[p14] or Maid.new()

        v51:GiveTask(function() -- line: 534
            -- upvalues: Head (copy), v43 (ref), clone (copy)
            local Descendants = clone:GetDescendants()

            local function v52(p18) -- line: 536
                -- upvalues: Head (copy), v43 (ref)
                if Head and (p18:IsDescendantOf(Head) or p18 == Head) or v43 and (p18:IsDescendantOf(v43) or p18 == v43) then
                    return nil
                end

                if p18:IsA("BasePart") or p18:IsA("Decal") then
                    p18.Transparency = 0
                end
            end

            for v53, v54 in Descendants do
                v52(v54, v53 - 1, Descendants)
            end
        end)
        p13.fakeCharacterInvisibilityMaidMap[p14] = v51
    end)
end

function self.launchEffect(p19, p20, p21, p22, p23) -- line: 562
    -- upvalues: AnimationUtil (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), SquadLauncherUtil (copy)
    local Character = p20.Character
    local v55 = p19.fakeCharacterMaidMap[p20]
    local v57 = Vector3.new(p22:GetPivot().Position.X, p22:GetPivot().Position.Y + 6, p22:GetPivot().Position.Z)

    if not (Character and v57) then
        return nil
    end

    Character.Archivable = true

    local v58 = p19.fakeCharacterMap[p20]

    if not (if v58 == nil then v58 else v58.PrimaryPart) then
        return nil
    end

    if p20 == Players.LocalPlayer then
        Workspace.CurrentCamera.CameraSubject = v58.Humanoid

        if v55 ~= nil then
            v55:GiveTask(function() -- line: 586
                -- upvalues: Character (copy), Workspace (copy)
                Workspace.CurrentCamera.CameraSubject = Character.Humanoid
            end)
        end
    end

    local Top = p22:FindFirstChild("Top")

    if not (if Top == nil then Top else Top.PrimaryPart) then
        return nil
    end

    local v61 = TweenService:Create(Top.PrimaryPart, TweenInfo.new(0.5), {
        CFrame = CFrame.new(Top.PrimaryPart.CFrame.Position, (Vector3.new(p23.X, p23.Y + 50, p23.Z)))
    })

    v61:Play()

    local v62, v63
    local Animator = v58.Humanoid.Animator
    local v64 = p19:getHighPoint(v57, p23, SquadLauncherUtil.LAUNCH_HEIGHT)
    local v65 = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
    local v66 = TweenService:Create(v58.PrimaryPart, v65, {
        CFrame = CFrame.new(v64, p23)
    })

    v61.Completed:Connect(function() -- line: 612
        -- upvalues: p19 (copy), p20 (copy), p21 (copy), v58 (copy), v62 (ref), Animator (copy), v66 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v67 = v58

        if v58 ~= nil then
            v67 = v58.PrimaryPart
        end

        if not v67 then
            return nil
        end

        task.wait(0.5)

        local WeldConstraint = v58.PrimaryPart:FindFirstChildWhichIsA("WeldConstraint")

        if WeldConstraint ~= nil then
            WeldConstraint:Destroy()
        end

        v62 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.ROBLOX_NINJA_JUMP))
        p19:playEffects(v58.PrimaryPart.CFrame, p21)

        local v68 = p19.fakeCharacterInvisibilityMaidMap[p20]

        if v68 ~= nil then
            v68:DoCleaning()
        end

        v66:Play()
    end)

    local v69

    v66.Completed:Connect(function() -- line: 639
        -- upvalues: Character (copy), v55 (copy), v58 (copy), v62 (ref), v63 (ref), Animator (copy), v69 (ref), AnimationUtil (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v70 = v62

        if v70 ~= nil then
            v70:Destroy()
        end

        v63 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.ROBLOX_DEFAULT_FREEFALL))

        local v71 = v58

        if v58 ~= nil then
            v71 = v58.PrimaryPart
        end

        if not v71 then
            return nil
        end

        local PrimaryPart = v58.PrimaryPart
        local v72 = TweenInfo.new(0.3)
        local PrimaryPart2 = Character.PrimaryPart

        if PrimaryPart2 ~= nil then
            PrimaryPart2 = PrimaryPart2.CFrame
        end

        v69 = TweenService:Create(PrimaryPart, v72, {
            CFrame = PrimaryPart2
        })
        v69:Play()
        v69.Completed:Connect(function() -- line: 664
            -- upvalues: v55 (copy), v63 (ref)
            if v55 ~= nil then
                v55:DoCleaning()
            end

            local v73 = v63

            if v73 ~= nil then
                v73:Destroy()
            end
        end)
    end)
end

function self.exitLauncherEffect(p24, p25, p26) -- line: 676
    -- upvalues: AnimationUtil (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v74 = p24.fakeCharacterMap[p25]

    if if v74 == nil then v74 else v74.PrimaryPart then
        if p25 == Players.LocalPlayer then
            Workspace.CurrentCamera.CameraSubject = v74.Humanoid
        end

        local Character = p25.Character
        local v76 = Vector3.new(p26:GetPivot().Position.X, p26:GetPivot().Position.Y + 6, p26:GetPivot().Position.Z)
        local PrimaryPart

        if Character ~= nil then
            PrimaryPart = Character.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end
        else
            PrimaryPart = Character
        end

        if Character and v76 and PrimaryPart then
            Character.Archivable = true

            local v77 = p24:getHighPoint(v76, PrimaryPart, 10)
            local v78 = p24.fakeCharacterInvisibilityMaidMap[p25]

            if v78 ~= nil then
                v78:DoCleaning()
            end

            local v79 = TweenInfo.new(0.3)
            local v80 = TweenService:Create(v74.PrimaryPart, v79, {
                CFrame = CFrame.new(v77, p26.Position)
            })
            local v81 = AnimationUtil:playAnimation(v74.Humanoid.Animator, GameAnimationUtil:getAssetId(AnimationType.ROBLOX_NINJA_JUMP))

            v80:Play()

            local PrimaryPart2 = v74.PrimaryPart
            local v82 = TweenInfo.new(0.2)
            local PrimaryPart3 = Character.PrimaryPart

            if PrimaryPart3 ~= nil then
                PrimaryPart3 = PrimaryPart3.CFrame
            end

            local v83 = TweenService:Create(PrimaryPart2, v82, {
                CFrame = PrimaryPart3
            })

            v80.Completed:Connect(function() -- line: 743
                -- upvalues: v83 (copy)
                v83:Play()
            end)
            v83.Completed:Connect(function() -- line: 746
                -- upvalues: p24 (copy), p25 (copy), v81 (copy)
                local v84 = p24.fakeCharacterMaidMap[p25]

                if v84 ~= nil then
                    v84:DoCleaning()
                end

                if v81 ~= nil then
                    v81:Destroy()
                end
            end)

            return
        end

        local v85 = p24.fakeCharacterMaidMap[p25]

        if v85 ~= nil then
            v85:DoCleaning()
        end

        local v86 = p24.fakeCharacterInvisibilityMaidMap[p25]

        if v86 ~= nil then
            v86:DoCleaning()
        end
    end

    return nil
end

function self.getHighPoint(_, p28, p29, p30) -- line: 760
    local v87 = (p28.X + p29.X) / 2
    local v88 = (p28.Z + p29.Z) / 2

    return (Vector3.new(v87, math.max(p28.Y, p29.Y) + p30, v88))
end

function self.launch(p31, p32) -- line: 766
    -- upvalues: default (copy)
    if p31.isLaunchingMap[p32] or not p31.indicator then
        return false
    end

    local v90

    if p31.targetMarked then
        v90 = p31.indicator.Position
    else
        if not p31.lastValidLandingTarget then
            return false
        end

        v90 = p31.lastValidLandingTarget
    end

    p31.isLaunchingMap[p32] = true
    p31.preLaunchMaid:DoCleaning()

    local v91 = default.Client:Get("RequestSquadLaunch"):CallServer({
        player = p32,
        target = v90
    })

    if v91 == nil then
        v91 = false
    end

    return v91
end

function self.exitLauncher(p33, _, p35) -- line: 799
    -- upvalues: default (copy)
    task.delay(0.5, function() -- line: 800
        -- upvalues: p33 (copy)
        p33.aimCameraMaid:DoCleaning()
        p33.preLaunchMaid:DoCleaning()
    end)

    if p35 then
        default.Client:Get("RequestExitSquadLauncher"):CallServer({
            squadLauncher = p35
        })
    end
end

function self.activateIndicator(p36) -- line: 810
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileTouchType (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AbilityIndicatorUtil (copy), SquadLauncherUtil (copy), v1 (copy), v2 (copy)
    if p36.indicator then
        return nil
    end

    p36.indicator = ReplicatedStorage.Assets.Misc.WizardIndicator:Clone()
    p36.indicator.Parent = Workspace

    local v92 = Vector3.new()

    p36.preLaunchMaid:GiveTask(function() -- line: 817
        -- upvalues: p36 (copy)
        p36:disableIndicator()
    end)

    local v94 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Squad Launch",
        boundFunction = function(_, p38, _) -- boundFunction | line: 824
            -- upvalues: p36 (copy), Players (copy)
            if p38 ~= Enum.UserInputState.Begin or not p36.targetMarked then
                return nil
            end

            p36:launch(Players.LocalPlayer)
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 835
                -- upvalues: p36 (copy), Players (copy)
                if not p36.targetMarked then
                    return nil
                end

                p36:launch(Players.LocalPlayer)
            end
        }
    })

    p36.preLaunchMaid:GiveTask(v94)

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 845
        -- upvalues: p36 (copy), v92 (ref), connection (ref), DeviceUtil (copy), Players (copy), AbilityIndicatorUtil (copy), SquadLauncherUtil (copy), v1 (copy), v2 (copy)
        if not p36.camera then
            return nil
        end

        if p36.indicator then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            if not Character then
                return nil
            end

            local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
            local v95 = if DeviceUtil.isMobileControls() then p36.camera.CFrame.LookVector.Unit else UnitRay.Direction

            v92 = AbilityIndicatorUtil:calculateBlockTargetPoint(p36.camera.CFrame.Position, v95, 300, Character)

            if v92 then
                local v96 = Vector3.new(p36.camera.CFrame.Position.X, v92.Y, p36.camera.CFrame.Position.Z)

                p36.indicator:PivotTo(CFrame.lookAt(v92, v96) * CFrame.Angles(0, 3.141592653589793, 0))

                local v97 = v1

                if (v92 - Character).Magnitude > SquadLauncherUtil.LAUNCH_RANGE then
                    v97 = v2
                    p36.targetMarked = false
                else
                    p36.targetMarked = true
                    p36.lastValidLandingTarget = v92
                end

                for v98, child in (p36.indicator:GetChildren()) do
                    local _ = v98 - 1

                    if child:IsA("BasePart") then
                        child.Color = v97
                    end
                end
            else
                p36.targetMarked = false
            end

            return
        end

        connection:Disconnect()

        return nil
    end)
end

function self.setupAimCamera(p40, p41, p42) -- line: 893
    -- upvalues: make (copy), Players (copy), Workspace (copy)
    if not Workspace.CurrentCamera or p42 ~= Players.LocalPlayer then
        return nil
    end

    local Character = p42.Character

    if not (Character and p42.Character) then
        return nil
    end

    local t13 = {
        Size = Vector3.new(1, 1, 1)
    }

    t13.CFrame = CFrame.new(p41 + Vector3.new(0, 50, 0), p42.Character:GetPivot().LookVector)
    t13.Anchored = true
    t13.CanCollide = false
    t13.Transparency = 1
    t13.Parent = Workspace

    local v99 = make("Part", t13)

    Workspace.CurrentCamera.CameraSubject = v99
    p40.aimCameraMaid:GiveTask(function() -- line: 917
        -- upvalues: Character (copy), v99 (copy), Workspace (copy)
        if Workspace.CurrentCamera then
            Workspace.CurrentCamera.CameraSubject = Character.Humanoid
        end

        v99:Destroy()
    end)
end

function self.setIndicatorTransparency(p43, p44) -- line: 924
    if not p43.indicator then
        return nil
    end

    for v100, child in (p43.indicator:GetChildren()) do
        local _ = v100 - 1

        if child:IsA("Part") or child:IsA("MeshPart") or child:IsA("UnionOperation") then
            child.Transparency = p44
        end
    end
end

function self.disableIndicator(p45, _) -- line: 938
    local indicator = p45.indicator

    if indicator ~= nil then
        indicator:Destroy()
    end

    p45.indicator = nil
end

function self.mountLauncherUI(p47, p48, p49, p50) -- line: 945
    -- upvalues: Flamework (copy), src2 (copy), SquadLauncherUI (copy)
    local v101 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(SquadLauncherUI, {
        StartTime = p49,
        EndTime = p50,
        SquadLauncher = p48
    }))

    p47.preLaunchMaid:GiveTask(v101)
end

function self.playEffects(_, p52, p53) -- line: 953
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), SquadLauncherUtil (copy), t1 (copy)
    AudioManager:playAudio(t1[p53 % SquadLauncherUtil.MAX_LAUNCH_SQUAD_SIZE + 1], {
        rollOffMaxDistance = 100,
        volumeMultiplier = 5,
        position = p52.Position
    })

    local clone = ReplicatedStorage.Assets.Effects.SquadLauncherEffect:Clone()

    clone.Parent = Workspace
    clone.CFrame = p52
    clone.RootAttachment.OutlineExplosion:Emit(1)
    clone.Smoke:Emit(6)
    task.delay(1.5, function() -- line: 968
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
