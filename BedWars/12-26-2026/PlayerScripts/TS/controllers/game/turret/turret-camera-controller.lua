-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ConstantManager, AudioManager, WatchCollectionTag = out.AudioCategory, out.ConstantManager, out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, RunService, TweenService, UserInputService = services.CollectionService, services.RunService, services.TweenService, services.UserInputService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-types")
local isLitTurretBlock, isTurretBlock = v1.isLitTurretBlock, v1.isTurretBlock
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v2 = ConstantManager.registerConstants(script, {
    Sensitivity = 0.004,
    ControllerDeltaMultiplier = 5,
    AngleLowerLimitY = 0.8,
    AngleUpperLimitY = 0.8,
    DampingRatio = 0.75,
    Frequency = 4,
    AimSendRate = 0.2
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "TurretCameraController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 54
    -- upvalues: src2 (copy), Maid (copy), KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "TurretCameraController"
    p1.turretToMaid = {}
    p1.aimTurret = default.Client:Get("AimTurret")
    p1.nextSendAim = -1
    p1.switchTurret = default.Client:Get("SwitchTurret")
    p1.angleX = 0
    p1.angleY = 0
    p1.angleMotor = src2.GroupMotor.new({
        x = 0,
        y = 0
    })
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 69
    -- upvalues: BlockEngine (copy), WatchCollectionTag (copy), KnitClient2 (copy), src2 (copy), Maid (copy), CollectionService (copy), RunService (copy), UserInputService (copy), Workspace (copy), KnitController (copy), ClientStore (copy), isLitTurretBlock (copy), isTurretBlock (copy), v2 (copy)
    KnitController.KnitStart(p2)

    local CurrentCamera = Workspace.CurrentCamera

    ClientStore.changed:connect(function(p3, p4) -- line: 72
        -- upvalues: p2 (copy), BlockEngine (copy)
        if p3.Game.selectedTurret == p4.Game.selectedTurret then
            return nil
        end

        p2.maid:DoCleaning()

        local selectedTurret = p3.Game.selectedTurret

        p2.switchTurret:SendToServer({
            turretBlockPos = if selectedTurret then BlockEngine:getBlockPosition(selectedTurret.Position) else nil
        })

        if selectedTurret == nil then
            return nil
        end

        local AngleX = selectedTurret:GetAttribute("AngleX")
        local AngleY = selectedTurret:GetAttribute("AngleY")

        p2.angleX = if AngleX == nil then 0 else math.rad(AngleX)
        p2.angleY = if AngleY == nil then 0 else math.rad(AngleY)
    end)

    local MouseBehavior

    RunService.RenderStepped:Connect(function() -- line: 90
        -- upvalues: p2 (copy), CurrentCamera (copy), MouseBehavior (ref), src2 (copy), UserInputService (copy), ClientStore (copy), v2 (copy)
        local selectedTurret = ClientStore:getState().Game.selectedTurret

        if selectedTurret == nil then
            if MouseBehavior then
                UserInputService.MouseBehavior = MouseBehavior
                MouseBehavior = nil
            end

            return nil
        end

        if not UserInputService.TouchEnabled then
            if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
                MouseBehavior = UserInputService.MouseBehavior
            end

            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end

        local v7 = if p2.thumbstickPosition then Vector2.new(p2.thumbstickPosition.X, -p2.thumbstickPosition.Y) * v2.ControllerDeltaMultiplier else UserInputService:GetMouseDelta()

        p2.angleX -= v7.X * v2.Sensitivity
        p2.angleY = math.clamp(p2.angleY - v7.Y * v2.Sensitivity, -v2.AngleLowerLimitY, v2.AngleUpperLimitY)
        p2.angleMotor:setGoal({
            x = src2.Spring.new(p2.angleX, {
                dampingRatio = v2.DampingRatio,
                frequency = v2.Frequency
            }),
            y = src2.Spring.new(p2.angleY, {
                dampingRatio = v2.DampingRatio,
                frequency = v2.Frequency
            })
        })

        if not selectedTurret:FindFirstChild("Head") then
            return nil
        end

        CurrentCamera.CFrame = selectedTurret.Head.CameraOrigin.WorldCFrame
    end)
    RunService.Heartbeat:Connect(function() -- line: 132
        -- upvalues: p2 (copy), BlockEngine (copy), ClientStore (copy), v2 (copy)
        local selectedTurret = ClientStore:getState().Game.selectedTurret

        if selectedTurret == nil then
            return nil
        end

        if not (time() > p2.nextSendAim) then
            return
        end

        p2.nextSendAim = time() + v2.AimSendRate
        p2.aimTurret:SendToServer({
            turretBlockPos = BlockEngine:getBlockPosition(selectedTurret.Position),
            angleX = math.deg(p2.angleX % 6.283185307179586),
            angleY = math.deg(p2.angleY)
        })
    end)
    WatchCollectionTag("Turret", function(p5) -- line: 146
        -- upvalues: p2 (copy), Maid (copy), UserInputService (copy), ClientStore (copy), isLitTurretBlock (copy), isTurretBlock (copy)
        if not isTurretBlock(p5) then
            return nil
        end

        local v11 = Maid.new()

        p2:updateAngleOfTurret(p5)

        if isLitTurretBlock(p5) then
            p2:toggleLightsOnTurret(p5, false)
        end

        local function v12() -- line: 155
            -- upvalues: p5 (copy), p2 (copy), ClientStore (copy)
            if ClientStore:getState().Game.selectedTurret ~= p5 then
                p2:updateAngleOfTurret(p5)
            end
        end

        v11:GiveTask(p5:GetAttributeChangedSignal("AngleX"):Connect(v12))
        v11:GiveTask(p5:GetAttributeChangedSignal("AngleY"):Connect(v12))
        v11:GiveTask(p5:GetAttributeChangedSignal("IsActive"):Connect(function() -- line: 162
            -- upvalues: p5 (copy), p2 (copy), isLitTurretBlock (copy)
            if isLitTurretBlock(p5) then
                p2:toggleLightsOnTurret(p5)
            end
        end))
        v11:GiveTask(p5.AncestryChanged:Connect(function() -- line: 167
            -- upvalues: p5 (copy), v11 (copy)
            if not p5.Parent then
                v11:DoCleaning()
            end
        end))
        v11:GiveTask(UserInputService.InputChanged:Connect(function(p6) -- line: 173
            -- upvalues: p2 (copy)
            if p6.UserInputType == Enum.UserInputType.Gamepad1 and p6.KeyCode == Enum.KeyCode.Thumbstick1 then
                p2:handleConsoleInput(p6)
            end
        end))
        v11:GiveTask(UserInputService.InputEnded:Connect(function(p7) -- line: 180
            -- upvalues: p2 (copy)
            if p7.UserInputType == Enum.UserInputType.Gamepad1 and p7.KeyCode == Enum.KeyCode.Thumbstick1 then
                p2.thumbstickPosition = nil
            end
        end))
    end)
    CollectionService:GetInstanceRemovedSignal("Turret"):Connect(function(p8) -- line: 188
        -- upvalues: p2 (copy), KnitClient2 (copy), ClientStore (copy), isTurretBlock (copy)
        if isTurretBlock(p8) then
            local v13 = p2.turretToMaid[p8]

            if v13 ~= nil then
                v13:DoCleaning()
            end

            p2.turretToMaid[p8] = nil

            local selectedTurret = ClientStore:getState().Game.selectedTurret

            if selectedTurret and p8 == selectedTurret then
                ClientStore:dispatch({
                    type = "SetSpectatedTurret",
                    selectedTurret = KnitClient2.Controllers.TurretController:getNextTurret(selectedTurret:GetAttribute("TurretId"))
                })
            end
        end
    end)
    p2.angleMotor:onStep(function(p9) -- line: 209
        -- upvalues: ClientStore (copy)
        local selectedTurret = ClientStore:getState().Game.selectedTurret

        if selectedTurret == nil then
            return nil
        end

        local v15 = CFrame.new(selectedTurret.Rotate.Position)
        local v16 = CFrame.Angles(0, p9.x, 0)
        local v17 = CFrame.Angles(p9.y, 0, 0)

        selectedTurret.Rotate.CFrame = v15 * v16 * v17
    end)
end

function self.handleConsoleInput(p10, p11) -- line: 220
    if p11.Position.Magnitude > 0.1 then
        p10.thumbstickPosition = p11.Position
    else
        p10.thumbstickPosition = nil
    end
end

function self.updateAngleOfTurret(_, p13) -- line: 227
    -- upvalues: AudioCategory (copy), AudioManager (copy), TweenService (copy), ItemSkinType (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local AngleX = p13:GetAttribute("AngleX")
    local AngleY = p13:GetAttribute("AngleY")

    if AngleX == nil or AngleY == nil then
        return nil
    end

    local v18
    local ItemSkin = p13:GetAttribute("ItemSkin")

    if ItemSkin ~= nil then
        ItemSkin = string.lower(ItemSkin)
    end

    local v19 = if ItemSkin == "" then ItemSkin else ItemSkin and ItemSkin == "camera_turret_vampire"
    local v20, v21

    if v19 == "" then
        v20 = if ItemSkin == "" then ItemSkin else ItemSkin and ItemSkin == "camera_turret_cream_soda"
        v21 = false
    elseif v19 then
        v21 = true
    else
        v20 = if ItemSkin == "" then ItemSkin else ItemSkin and ItemSkin == "camera_turret_cream_soda"
        v21 = false
    end

    if v21 then
        v18 = AudioManager:playAudio(GameSound.TURRET_VAMPIRE_ROTATE, {
            position = p13.Position
        })
    else
        local v22, v23

        if v20 == "" then
            v22 = if ItemSkin == "" then ItemSkin else ItemSkin and ItemSkin == ItemSkinType.CAMERA_TURRET_STARRYSOLDIER
            v23 = false
        elseif v20 then
            v23 = true
        else
            v22 = if ItemSkin == "" then ItemSkin else ItemSkin and ItemSkin == ItemSkinType.CAMERA_TURRET_STARRYSOLDIER
            v23 = false
        end

        if v23 then
            v18 = AudioManager:playAudio(GameSound.TURRET_CREAM_SODA_ROTATE, {
                position = p13.Position
            })
        elseif v22 == "" or not v22 then
            v18 = AudioManager:playAudio(GameSound.TURRET_ROTATE, {
                position = p13.Position
            })
        else
            AudioManager:playAudio(BedwarsKitSkinMeta[BedwarsKitSkin.STARRYSOLDIER_VULCAN].vulcan.rotateSound, {
                position = p13.Position,
                category = AudioCategory.GAMEPLAY
            })
        end
    end

    local Rotate = p13.Rotate
    local v24 = TweenInfo.new(0.2, Enum.EasingStyle.Linear)
    local v25 = CFrame.new(p13.Rotate.Position)
    local v26 = CFrame.Angles(0, math.rad(AngleX), 0)
    local v27 = CFrame.Angles(math.rad(AngleY), 0, 0)
    local v28 = TweenService:Create(Rotate, v24, {
        CFrame = v25 * v26 * v27
    })

    v28:Play()

    local connection

    connection = v28.Completed:Connect(function() -- line: 285
        -- upvalues: v18 (ref), connection (ref)
        local v29 = v18

        if v29 ~= nil then
            v29:Stop()
        end

        if v29 ~= nil then
            v29:Destroy()
        end

        connection:Disconnect()
    end)
end

function self.toggleLightsOnTurret(_, p15, p16) -- line: 297
    -- upvalues: AudioCategory (copy), AudioManager (copy), ItemSkinType (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local v30 = p16 == nil or p16
    local IsActive = p15:GetAttribute("IsActive")
    local ItemSkin = p15:GetAttribute("ItemSkin")

    if IsActive == nil then
        if v30 then
            local v31 = if ItemSkin == "" then ItemSkin else ItemSkin and string.lower(ItemSkin) == "camera_turret_vampire"
            local v32, v33

            if v31 == "" then
                v32 = if ItemSkin == "" then ItemSkin else ItemSkin and string.lower(ItemSkin) == "camera_turret_cream_soda"
                v33 = false
            elseif v31 then
                v33 = true
            else
                v32 = if ItemSkin == "" then ItemSkin else ItemSkin and string.lower(ItemSkin) == "camera_turret_cream_soda"
                v33 = false
            end

            if v33 then
                AudioManager:playAudio(GameSound.TURRET_VAMPIRE_OFF, {
                    position = p15.Position
                })
            else
                local v34, v35

                if v32 == "" then
                    v34 = if ItemSkin == "" then ItemSkin else ItemSkin and string.lower(ItemSkin) == ItemSkinType.CAMERA_TURRET_STARRYSOLDIER
                    v35 = false
                elseif v32 then
                    v35 = true
                else
                    v34 = if ItemSkin == "" then ItemSkin else ItemSkin and string.lower(ItemSkin) == ItemSkinType.CAMERA_TURRET_STARRYSOLDIER
                    v35 = false
                end

                if v35 then
                    AudioManager:playAudio(GameSound.TURRET_CREAM_SODA_OFF, {
                        position = p15.Position
                    })
                elseif v34 == "" or not v34 then
                    AudioManager:playAudio(GameSound.TURRET_OFF, {
                        position = p15.Position
                    })
                else
                    AudioManager:playAudio(BedwarsKitSkinMeta[BedwarsKitSkin.STARRYSOLDIER_VULCAN].vulcan.offSound, {
                        position = p15.Position,
                        category = AudioCategory.GAMEPLAY
                    })
                end
            end
        end

        return nil
    end

    if not v30 then
        return
    end

    local v36 = if ItemSkin == "" then ItemSkin else ItemSkin and string.lower(ItemSkin) == "camera_turret_vampire"

    if v36 ~= "" and v36 then
        AudioManager:playAudio(GameSound.TURRET_VAMPIRE_ON, {
            position = p15.Position
        })
    else
        local v37 = if ItemSkin == "" then ItemSkin else ItemSkin and string.lower(ItemSkin) == "camera_turret_cream_soda"

        if v37 ~= "" and v37 then
            AudioManager:playAudio(GameSound.TURRET_CREAM_SODA_ON, {
                position = p15.Position
            })
        else
            if ItemSkin ~= "" then
                ItemSkin = ItemSkin and string.lower(ItemSkin) == ItemSkinType.CAMERA_TURRET_STARRYSOLDIER
            end

            if ItemSkin ~= "" and ItemSkin then
                AudioManager:playAudio(BedwarsKitSkinMeta[BedwarsKitSkin.STARRYSOLDIER_VULCAN].vulcan.onSound, {
                    position = p15.Position,
                    category = AudioCategory.GAMEPLAY
                })
            else
                AudioManager:playAudio(GameSound.TURRET_ON, {
                    position = p15.Position
                })
            end
        end
    end
end

KnitClient.CreateController(self.new())

return nil
