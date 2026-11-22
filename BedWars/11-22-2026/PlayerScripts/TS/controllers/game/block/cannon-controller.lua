-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, CollectionTagAdded, AudioManager = out.AudioCategory, out.CollectionTagAdded, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContextActionService, Players, TweenService = services.CollectionService, services.ContextActionService, services.Players, services.TweenService
local Workspace = services.Workspace
local GamepadUtil = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "controls", "gamepad-util").GamepadUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    ItemSkinType.GOLD_VICTORIOUS_CANNON,
    ItemSkinType.PLATINUM_VICTORIOUS_CANNON,
    ItemSkinType.DIAMOND_VICTORIOUS_CANNON,
    ItemSkinType.EMERALD_VICTORIOUS_CANNON,
    ItemSkinType.NIGHTMARE_VICTORIOUS_CANNON
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "CannonController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: Flamework (copy), Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CannonController"
    p1.aimingMaid = Maid.new()
    p1.aiming = false
    p1.aimingSessionId = 0
    p1.actionBinderController = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController")
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: BlockEngine (copy), AudioCategory (copy), CollectionTagAdded (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), TweenService (copy), GamepadUtil (copy), getItemSkinMeta (copy), ItemSkinType (copy), default (copy), GameSound (copy), t1 (copy)
    CollectionTagAdded("cannon", function(p3) -- line: 50
        -- upvalues: p2 (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), TweenService (copy), GamepadUtil (copy), ItemSkinType (copy), t1 (copy)
        local ItemSkin = p3:GetAttribute("ItemSkin")

        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "AimPrompt",
            HoldDuration = 0.2,
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            ActionText = "Aim Cannon",
            ClickablePrompt = false,
            Parent = p3,
            GamepadKeyCode = GamepadUtil.getGamepadKeybind("Ping")
        }).Triggered:Connect(function(p4) -- line: 62
            -- upvalues: p3 (copy), p2 (copy), Players (copy)
            if p4 == Players.LocalPlayer then
                p2:startAiming(p3)
            end
        end)
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "StopAimingPrompt",
            HoldDuration = 0,
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            ActionText = "Stop Aiming",
            Enabled = false,
            Parent = p3,
            GamepadKeyCode = GamepadUtil.getGamepadKeybind("Ping")
        }).Triggered:Connect(function(p5) -- line: 77
            -- upvalues: p2 (copy), Players (copy)
            if p5 == Players.LocalPlayer then
                p2:stopAiming()
            end
        end)
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "FirePrompt",
            HoldDuration = 0.4,
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            ActionText = "Shoot TNT",
            Enabled = false,
            ClickablePrompt = false,
            Parent = p3,
            GamepadKeyCode = Enum.KeyCode.ButtonA
        }).Triggered:Connect(function(p6) -- line: 93
            -- upvalues: p3 (copy), KnitClient (copy), Players (copy)
            if p6 == Players.LocalPlayer then
                KnitClient.Controllers.CannonHandController:fireCannon(p3)
            end
        end)
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "LaunchSelfPrompt",
            HoldDuration = 0.4,
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            ActionText = "Launch Self",
            Enabled = true,
            ClickablePrompt = false,
            KeyboardKeyCode = Enum.KeyCode.X,
            GamepadKeyCode = GamepadUtil.getGamepadKeybind("Interact"),
            UIOffset = Vector2.new(0, -80),
            Parent = p3
        }).Triggered:Connect(function(p7) -- line: 111
            -- upvalues: p3 (copy), KnitClient (copy), Players (copy)
            if p7 == Players.LocalPlayer then
                KnitClient.Controllers.CannonHandController:launchSelf(p3)
            end
        end)

        local n1 = -90

        if ItemSkin == ItemSkinType.CANNON_GHOST then
            n1 = 90
        elseif ItemSkin and table.find(t1, ItemSkin) ~= nil or ItemSkin == ItemSkinType.CANNON_DEEPSEA then
            n1 = 0
        end

        local function v3() -- line: 122
            -- upvalues: p3 (copy), n1 (ref), TweenService (copy)
            local v4 = p3:GetAttribute("LookVector") or Vector3.new()

            if p3:FindFirstChild("Base") then
                local BasePosition, BasePosition2 = p3.Base.Position, p3.Base.Position
                local v5 = v4 * Vector3.new(5, 0, 5)
                local v8 = CFrame.new(BasePosition, BasePosition2 + v5) * CFrame.Angles(0, math.rad(n1), 0)

                TweenService:Create(p3.Base, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                    CFrame = v8
                }):Play()
            end

            if p3:FindFirstChild("Barrel") then
                local BarrelPosition, BarrelPosition2 = p3.Barrel.Position, p3.Barrel.Position
                local v9 = v4 * 5
                local v12 = CFrame.new(BarrelPosition, BarrelPosition2 + v9) * CFrame.Angles(0, math.rad(n1), 0)

                TweenService:Create(p3.Barrel, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                    CFrame = v12
                }):Play()
            end
        end

        p3:GetAttributeChangedSignal("LookVector"):Connect(function() -- line: 150
            -- upvalues: v3 (copy)
            v3()
        end)
        v3()
    end)
    default.Client:WaitFor("CannonFired"):andThen(function(p8) -- line: 158
        -- upvalues: BlockEngine (copy), AudioCategory (copy), AudioManager (copy), Players (copy), getItemSkinMeta (copy), GameSound (copy)
        p8:Connect(function(p9) -- line: 159
            -- upvalues: BlockEngine (copy), AudioCategory (copy), AudioManager (copy), Players (copy), getItemSkinMeta (copy), GameSound (copy)
            local v13 = p9.player == Players.LocalPlayer
            local CANNON_FIRE = GameSound.CANNON_FIRE
            local v14 = BlockEngine:getStore():getBlockAt(p9.cannonBlockPos)
            local v15 = if v14 == nil then v14 else v14:GetAttribute("ItemSkin")

            if v15 then
                local davey = getItemSkinMeta(v15).davey

                if davey ~= nil then
                    davey = davey.cannonFireSound
                end

                CANNON_FIRE = davey ~= "" and davey or CANNON_FIRE
            end

            AudioManager:playAudio(CANNON_FIRE, {
                rollOffMaxDistance = 220,
                position = if v13 then nil else BlockEngine:getWorldPosition(p9.cannonBlockPos),
                category = AudioCategory.GAMEPLAY
            })

            if v14 ~= nil then
                v14 = v14:FindFirstChild("Barrel")

                if v14 ~= nil then
                    v14 = v14:FindFirstChild("Attachment")
                end
            end

            if not v14 then
                return
            end

            local Descendants = v14:GetDescendants()

            local function v16(p10) -- line: 194
                if p10:IsA("ParticleEmitter") then
                    p10:Emit(10)
                end
            end

            for v17, v18 in Descendants do
                local _ = v17 - 1

                if v18:IsA("ParticleEmitter") then
                    v18:Emit(10)
                end
            end
        end)
    end)
end

function self.startAiming(p11, p12) -- line: 207
    -- upvalues: BlockEngine (copy), KnitClient (copy), ContextActionService (copy), Players (copy), Workspace (copy), default (copy)
    p11:stopAiming()

    local CurrentCamera = Workspace.CurrentCamera
    local Character = Players.LocalPlayer.Character
    local v19 = if Character == nil then Character else Character:FindFirstChildOfClass("Humanoid")
    local v20 = if Character == nil then Character else Character.PrimaryPart
    local Camera = p12:FindFirstChild("Camera")
    local v21 = not CurrentCamera or not v19 or not v20

    if not v21 then
        v21 = not (if Camera == nil then Camera else Camera:IsA("BasePart")) or not p12.Parent
    end

    if v21 then
        return nil
    end

    p11.aimingSessionId += 1

    local aimingSessionId = p11.aimingSessionId
    local Position = v20.Position

    p11.aiming = true
    KnitClient.Controllers.CannonHandController:updateAllCannonPrompts()
    p11.aimingMaid:GiveTask(p12.Destroying:Connect(function() -- line: 241
        -- upvalues: p11 (copy), aimingSessionId (copy)
        p11:stopAiming(aimingSessionId)
    end))
    p11.aimingMaid:GiveTask(v19.Died:Connect(function() -- line: 244
        -- upvalues: p11 (copy), aimingSessionId (copy)
        p11:stopAiming(aimingSessionId)
    end))
    p11.aimingMaid:GiveTask(Players.LocalPlayer.CharacterRemoving:Connect(function(p13) -- line: 247
        -- upvalues: p11 (copy), Character (copy), aimingSessionId (copy)
        if p13 == Character then
            p11:stopAiming(aimingSessionId)
        end
    end))
    p11.aimingMaid:GiveTask(Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() -- line: 252
        -- upvalues: p11 (copy), aimingSessionId (copy)
        p11:stopAiming(aimingSessionId)
    end))

    local CameraSubject = CurrentCamera.CameraSubject
    local CameraMinZoomDistance, CameraMaxZoomDistance = Players.LocalPlayer.CameraMinZoomDistance, Players.LocalPlayer.CameraMaxZoomDistance

    CurrentCamera.CameraSubject = Camera
    Players.LocalPlayer.CameraMinZoomDistance = 6.5
    Players.LocalPlayer.CameraMaxZoomDistance = 6.5
    p11.aimingMaid:GiveTask(function() -- line: 261
        -- upvalues: Camera (copy), CameraSubject (copy), CameraMinZoomDistance (copy), CameraMaxZoomDistance (copy), Players (copy), Workspace (copy)
        local CurrentCamera = Workspace.CurrentCamera
        local v22 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.CameraSubject

        if CurrentCamera and (not v22 or v22 == Camera or v22.Parent == nil) then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:FindFirstChildOfClass("Humanoid")
            end

            local v23 = CameraSubject

            if CameraSubject ~= nil then
                v23 = CameraSubject.Parent
            end

            CurrentCamera.CameraSubject = if v23 ~= nil then CameraSubject else Character
        end

        Players.LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance
        Players.LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance
    end)

    local v24 = task.defer(function() -- line: 283
        -- upvalues: p11 (copy), p12 (copy), Character (copy), Camera (copy), aimingSessionId (copy), Position (copy), BlockEngine (copy), Players (copy), Workspace (copy), default (copy)
        local LookVector

        while true do
            if p11.aiming and p11.aimingSessionId == aimingSessionId then
                local CurrentCamera = Workspace.CurrentCamera
                local PrimaryPart = if Players.LocalPlayer.Character == Character then Character.PrimaryPart else nil
                local v25 = not CurrentCamera or not p12.Parent or not Camera.Parent

                if not v25 then
                    v25 = not (if PrimaryPart == nil then PrimaryPart else PrimaryPart.Parent) or (PrimaryPart.Position - Position).Magnitude > 6
                end

                if v25 then
                    break
                end

                local LookVector2 = CurrentCamera.CFrame.LookVector

                if LookVector and LookVector == LookVector2 then
                    LookVector2 = LookVector
                else
                    default.Client:Get("AimCannon"):SendToServer({
                        cannonBlockPos = BlockEngine:getBlockPosition(p12.Position),
                        lookVector = LookVector2
                    })
                end

                task.wait(0.2)
                LookVector = LookVector2
                continue
            end

            return
        end

        p11:stopAiming(aimingSessionId)

        return nil
    end)

    p11.aimingMaid:GiveTask(v24)
    ContextActionService:BindAction("cannon-stop-aiming", function(_, p15, _) -- line: 315
        -- upvalues: p11 (copy), aimingSessionId (copy)
        if p15 == Enum.UserInputState.Begin then
            p11:stopAiming(aimingSessionId)
        end
    end, false, Enum.UserInputType.MouseButton1, Enum.KeyCode.ButtonR2)
    p11.aimingMaid:GiveTask(function() -- line: 320
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("cannon-stop-aiming")
    end)
end

function self.stopAiming(p17, p18) -- line: 324
    -- upvalues: KnitClient (copy)
    if p18 ~= nil and p18 ~= p17.aimingSessionId then
        return nil
    end

    p17.aiming = false
    p17.aimingSessionId += 1
    p17.aimingMaid:DoCleaning()
    KnitClient.Controllers.CannonHandController:updateAllCannonPrompts()
end

function self.isAiming(p19) -- line: 333
    return p19.aiming
end

function self.getCannons(_) -- line: 336
    -- upvalues: CollectionService (copy)
    return CollectionService:GetTagged("cannon")
end

KnitClient.CreateController(self.new())

return nil
