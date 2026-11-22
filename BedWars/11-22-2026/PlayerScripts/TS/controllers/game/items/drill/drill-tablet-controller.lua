-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local MobileTouchType, AudioManager = out.MobileTouchType, out.AudioManager
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "device-util").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, UserInputService = services.CollectionService, services.Players, services.RunService, services.UserInputService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local DrillCameraViewWrapper = RuntimeLib.import(script, script.Parent, "ui", "drill-camera-view").DrillCameraViewWrapper
local DrillCountDisplay = RuntimeLib.import(script, script.Parent, "ui", "drill-count-ui").DrillCountDisplay
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "DrillTabletController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: DeviceUtil (copy), Workspace (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "DrillTabletController"
    p1.drillList = {}
    p1.camera = Workspace.CurrentCamera
    p1.index = -1
    p1.isFirstPerson = false
    p1.lastAttackTime = -1
    p1.YTargetOffset = DeviceUtil.isMobileControls() and 0.25 or 0.05
    p1.playerAnimationMap = {}
end

function self.isRelevantItem(_, p3) -- line: 54
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.DRILL_CONTROLLER
end

function self.onEnable(p4, _, _) -- line: 57
    -- upvalues: Flamework (copy), MobileTouchType (copy), KnitClient (copy), src2 (copy), CreateRoduxApp (copy), DrillCameraViewWrapper (copy), DrillCountDisplay (copy)
    p4:setupYield(function() -- line: 58
        -- upvalues: p4 (copy), KnitClient (copy), src2 (copy), DrillCountDisplay (copy)
        local StatusInfoListController = KnitClient.Controllers.StatusInfoListController
        local t4 = {}
        local n1 = 0

        for _ in p4.drillList do
            n1 += 1
        end

        t4.count = n1
        p4.drillCountTree = StatusInfoListController:waitForSetupAddElement(src2.createElement(DrillCountDisplay, t4))

        return function() -- line: 69
            -- upvalues: p4 (copy), src2 (copy)
            if p4.drillCountTree then
                src2.unmount(p4.drillCountTree)
            end
        end
    end)

    local n2 = 0

    for _ in p4.drillList do
        n2 += 1
    end

    if n2 == 0 then
        return nil
    end

    p4.index = 0

    local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Drill Attack",
        boundFunction = function(_, p8, _) -- boundFunction | line: 89
            -- upvalues: p4 (copy)
            if p8 ~= Enum.UserInputState.Begin then
                return nil
            end

            p4:attack()
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 97
                -- upvalues: p4 (copy)
                p4:attack()
            end
        }
    })

    p4:setupYield(function() -- line: 102
        -- upvalues: p4 (copy), v4 (copy), CreateRoduxApp (copy), DrillCameraViewWrapper (copy)
        p4:nextDrill()
        p4.tree = CreateRoduxApp("EngineerCameraView", DrillCameraViewWrapper)

        return function() -- line: 105
            -- upvalues: p4 (copy), v4 (copy)
            p4:exitDrill()
            v4:DoCleaning()
        end
    end)
end

function self.onDisable(p10) -- line: 111
    p10:exitDrill()
end

function self.KnitStart(p11) -- line: 114
    -- upvalues: KnitClient (copy), KnitClient2 (copy), src2 (copy), CollectionService (copy), Players (copy), RunService (copy), UserInputService (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), DrillCountDisplay (copy)
    HandKnitController.KnitStart(p11)
    CollectionService:GetInstanceAddedSignal("Drill"):Connect(function(p12) -- line: 116
        -- upvalues: p11 (copy), src2 (copy), Players (copy), DrillCountDisplay (copy)
        if p12:GetAttribute("PlacedByUserId") ~= Players.LocalPlayer.UserId then
            return
        end

        p11.drillList[p12] = true

        if p11.drillCountTree then
            local drillCountTree = p11.drillCountTree
            local t7 = {}
            local n3 = 0

            for _ in p11.drillList do
                n3 += 1
            end

            t7.count = n3
            src2.update(drillCountTree, src2.createElement(DrillCountDisplay, t7))
        end
    end)
    CollectionService:GetInstanceRemovedSignal("Drill"):Connect(function(p13) -- line: 136
        -- upvalues: p11 (copy), src2 (copy), Players (copy), DrillCountDisplay (copy)
        if p13:GetAttribute("PlacedByUserId") ~= Players.LocalPlayer.UserId then
            return nil
        end

        p11.drillList[p13] = nil

        if p11.targetDrill == p13 then
            p11:exitDrill()
        end

        if p11.drillCountTree then
            local drillCountTree = p11.drillCountTree
            local t8 = {}
            local n4 = 0

            for _ in p11.drillList do
                n4 += 1
            end

            t8.count = n4
            src2.update(drillCountTree, src2.createElement(DrillCountDisplay, t8))
        end
    end)
    default.Client:Get("UseTablet"):Connect(function(p14, p15) -- line: 160
        -- upvalues: p11 (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p15 and p11.playerAnimationMap[p14] == nil then
            local v5 = GameAnimationUtil:playAnimation(p14, AnimationType.USE_TABLET, {
                looped = true
            })

            if v5 then
                p11.playerAnimationMap[p14] = v5
            end
        end

        if p15 then
            return
        end

        local v6 = p11.playerAnimationMap[p14]

        if v6 ~= nil then
            v6:Stop()
        end

        if v6 ~= nil then
            v6:Destroy()
        end

        p11.playerAnimationMap[p14] = nil
    end)
    default.Client:Get("ReceiveResourceFromDrill"):Connect(function(p16) -- line: 194
        -- upvalues: KnitClient (copy), Players (copy)
        local Character = Players.LocalPlayer.Character
        local v7 = if Character == nil then Character else Character.PrimaryPart

        if not (Character and v7) then
            return nil
        end

        local Position = v7.Position

        KnitClient.Controllers.ReceiveItemEffectController:playEffectForItems({
            {
                itemType = p16.item,
                amount = p16.amount
            }
        }, Position, function() -- line: 208
            -- upvalues: Character (copy)
            local PrimaryPart = Character.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.CFrame
            end

            return PrimaryPart
        end, "PlayLocally")
    end)
    RunService.Heartbeat:Connect(function() -- line: 216
        -- upvalues: p11 (copy), KnitClient2 (copy)
        if not p11.targetDrill then
            return nil
        end

        local camera = p11.camera

        if camera ~= nil then
            camera = (camera.Focus.Position - p11.camera.CFrame.Position).Magnitude
        end

        if camera ~= 0 and camera == camera and camera then
            if not (camera < 0.6) or p11.isFirstPerson then
                if camera > 0.6 and p11.isFirstPerson then
                    p11.isFirstPerson = false

                    local targetDrill = p11.targetDrill

                    if targetDrill ~= nil then
                        local Descendants = targetDrill:GetDescendants()

                        local function v8(p17) -- line: 266
                            return p17:IsA("MeshPart") or p17:IsA("Decal") or p17:IsA("ParticleEmitter")
                        end

                        targetDrill = {}

                        local n5 = 0

                        for v9, v10 in Descendants do
                            local _ = v9 - 1

                            if v8(v10) == true then
                                n5 += 1
                                targetDrill[n5] = v10
                            end
                        end
                    end

                    local function v11(p18) -- line: 282
                        if p18:IsA("MeshPart") or p18:IsA("Decal") then
                            p18.Transparency = 0
                        end
                    end

                    for v12, v13 in targetDrill do
                        local _ = v12 - 1

                        if v13:IsA("MeshPart") or v13:IsA("Decal") then
                            v13.Transparency = 0
                        end
                    end
                end
            else
                p11.isFirstPerson = true

                local targetDrill = p11.targetDrill

                if targetDrill ~= nil then
                    local Descendants = targetDrill:GetDescendants()

                    local function v14(p19) -- line: 236
                        return p19:IsA("MeshPart") or p19:IsA("Decal") or p19:IsA("ParticleEmitter")
                    end

                    targetDrill = {}

                    local n6 = 0

                    for v15, v16 in Descendants do
                        local _ = v15 - 1

                        if v14(v16) == true then
                            n6 += 1
                            targetDrill[n6] = v16
                        end
                    end
                end

                local function v17(p20) -- line: 252
                    if p20:IsA("MeshPart") or p20:IsA("Decal") then
                        p20.Transparency = 1
                    end
                end

                for v18, v19 in targetDrill do
                    local _ = v18 - 1

                    if v19:IsA("MeshPart") or v19:IsA("Decal") then
                        v19.Transparency = 1
                    end
                end

                KnitClient2.Controllers.ViewmodelController:setHeldItem(nil)
            end

            if p11.isFirstPerson then
                local PrimaryPart = p11.targetDrill.PrimaryPart

                if not (PrimaryPart and p11.camera) then
                    return nil
                end

                p11.targetDrill:PivotTo(CFrame.new(PrimaryPart.Position) * p11.camera.CFrame.Rotation)
            end

            return
        end

        return nil
    end)
    UserInputService.TouchTapInWorld:Connect(function(p21, p22) -- line: 302
        -- upvalues: p11 (copy)
        if not p22 and p11.targetDrill then
            p11:attack(p21)
        end
    end)
    ClientSyncEvents.SwitchDrill:connect(function(p23) -- line: 307
        -- upvalues: p11 (copy)
        p11.index += p23.index

        if p11.index < 0 then
            local n7 = 0

            for _ in p11.drillList do
                n7 += 1
            end

            p11.index = n7 - 1
        else
            local index = p11.index
            local n8 = 0

            for _ in p11.drillList do
                n8 += 1
            end

            if n8 <= index then
                p11.index = 0
            end
        end

        p11:nextDrill()
    end)
end

function self.nextDrill(p24) -- line: 332
    -- upvalues: AudioManager (copy), default (copy), GameSound (copy)
    local n9 = 0

    for _ in p24.drillList do
        n9 += 1
    end

    if n9 == 0 then
        p24:exitDrill()
    elseif p24.camera then
        local t9 = {}
        local v20 = #t9

        for v21 in p24.drillList do
            v20 += 1
            t9[v20] = v21
        end

        local v22 = t9[p24.index + 1]

        if v22 then
            local v23 = default.Client:Get("PlayerUseDrillController"):CallServer({
                drill = v22
            })

            AudioManager:playAudio(GameSound.TV_STATIC)

            if v23 then
                if v22.Parent then
                    local PrimaryPart = v22.PrimaryPart

                    if PrimaryPart then
                        p24.camera.CameraSubject = PrimaryPart
                        p24.targetDrill = v22

                        return
                    end

                    p24:exitDrill()
                else
                    p24:nextDrill()
                end
            end
        else
            p24:exitDrill()
        end
    end

    return nil
end

function self.exitDrill(p25) -- line: 378
    -- upvalues: src2 (copy), Players (copy), default (copy)
    p25.targetDrill = nil
    p25.index = -1
    task.spawn(function() -- line: 381
        -- upvalues: default (copy)
        default.Client:Get("PlayerUseDrillController"):CallServer({
            drill = nil
        })
    end)

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChildOfClass("Humanoid")
    end

    if p25.camera and Character then
        p25.camera.CameraSubject = Character
    end

    if p25.tree then
        src2.unmount(p25.tree)
        p25.tree = nil
    end
end

function self.attack(p26, p27) -- line: 400
    -- upvalues: default (copy)
    if p26:isClickingTooFast() then
        return nil
    end

    local v24 = p26:getTargetPoint(p27)

    default.Client:Get("DrillAttack"):SendToServer({
        targetPosition = v24
    })
end

function self.isClickingTooFast(p28) -- line: 409
    -- upvalues: Workspace (copy), ClientSyncEvents (copy), BalanceFile (copy)
    if ClientSyncEvents.ItemCooldownModifierCheck:fire(BalanceFile.DrillKit.DRILL_ATTACK_COOLDOWN).cooldown > Workspace:GetServerTimeNow() - p28.lastAttackTime then
        return true
    end

    p28.lastAttackTime = Workspace:GetServerTimeNow()

    return false
end

function self.getTargetPoint(p29, p30) -- line: 417
    -- upvalues: Players (copy), Workspace (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local CurrentCamera = Workspace.CurrentCamera

    if not (Character and CurrentCamera) then
        return nil
    end

    local CharacterPosition = Character.Position
    local Mouse = Players.LocalPlayer:GetMouse()
    local v25 = Vector2.new(Mouse.X, Mouse.Y)

    p30 = p30 or v25

    local CFrame = CurrentCamera.CFrame
    local Unit = (CurrentCamera:ScreenPointToRay(p30.X, p30.Y).Unit.Direction + Vector3.new(0, p29.YTargetOffset, 0)).Unit

    return CFrame.Position + Unit * ((CFrame.Position - CharacterPosition).Magnitude * 10)
end

KnitClient.CreateController(self.new())

return nil
