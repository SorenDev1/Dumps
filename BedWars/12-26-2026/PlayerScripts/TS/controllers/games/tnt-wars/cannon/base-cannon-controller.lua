-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContextActionService, Players, RunService = services.CollectionService, services.ContextActionService, services.Players, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "tnt-wars", "cannon-constants")
local CANNON_COLLECTION_TAGS, TNTLoadResult = v1.CANNON_COLLECTION_TAGS, v1.TNTLoadResult
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ActiveCannonHud = RuntimeLib.import(script, script.Parent, "ui", "active-cannon-hud").ActiveCannonHud
local CannonBillboard = RuntimeLib.import(script, script.Parent, "ui", "cannon-billboard").CannonBillboard
local t1 = {
    "Aim",
    "Aim & Fire"
}
local t2 = {
    mounted = {
        cameraMinZoomDistance = 6.5,
        cameraMaxZoomDistance = 6.5
    },
    unmounted = {
        cameraMinZoomDistance = 0,
        cameraMaxZoomDistance = 14
    }
}
local v2 = TweenInfo.new(0.2, Enum.EasingStyle.Linear)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 53
        return "BaseCannonController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 59
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BaseCannonController"
    p1.cleanupMaid = Maid.new()
    p1.updateAccumulator = 0
    p1.cannonConfig = p2
end

function self.KnitStart(p3) -- line: 66
    -- upvalues: WatchCollectionTag (copy), default2 (copy)
    WatchCollectionTag("cannon-type", function(p4) -- line: 68
        -- upvalues: p3 (copy)
        if not p3:isRelevantCannon(p4) or p3:isBlockClientPredicted(p4) then
            return
        end

        p3:setupUI(p4)
        p3:updateCannon(p4)
        p3:offsetCannonCamera(p4)
        p3:startAutoFire(p4)

        if not p3:isFriendlyCannon(p4) then
            p3:highlightCannon(p4)
        end
    end)
    default2.Client:WaitFor("CannonSuccessfullyFired"):expect():Connect(function(p5) -- line: 85
        -- upvalues: p3 (copy)
        if p3:isRelevantCannon(p5.cannon) then
            p3:preFire(p5.player, p5.cannon)
        end
    end)
    default2.Client:WaitFor("CannonLoadTNTResult"):expect():Connect(function(p6) -- line: 90
        -- upvalues: p3 (copy)
        if p3:isRelevantCannon(p6.cannon) then
            p3:handleLoadResult(p6.result)
        end
    end)
end

function self.setupUI(p7, p8) -- line: 96
    p7:createCannonBillboard(p8)
    p7:createOperatePrompt(p8)
    p7:createAmmoLoadPrompt(p8)
end

function self.updateCannon(p9, p10) -- line: 101
    -- upvalues: TweenService (copy), v2 (copy)
    local connection = p10:GetAttributeChangedSignal("LookVector"):Connect(function() -- line: 102
        -- upvalues: p9 (copy), p10 (copy), TweenService (copy), v2 (copy)
        local LookVector = p10:GetAttribute("LookVector")

        if not LookVector or not (p10.Base and p10.Barrel) then
            return nil
        end

        local cannonConfig = p9.cannonConfig

        if cannonConfig ~= nil then
            cannonConfig = cannonConfig.axesInverted
        end

        local v4 = if cannonConfig then -90 else 180
        local BasePosition, BasePosition2 = p10.Base.Position, p10.Base.Position
        local v5 = LookVector * Vector3.new(1, 0, 1)
        local v6 = CFrame.new(BasePosition, BasePosition2 + v5) * CFrame.Angles(0, math.rad(v4), 0)

        TweenService:Create(p10.Base, v2, {
            CFrame = v6
        }):Play()

        local v7 = CFrame.new(p10.Barrel.Position, p10.Barrel.Position + LookVector) * CFrame.Angles(0, math.rad(v4), 0)

        TweenService:Create(p10.Barrel, v2, {
            CFrame = v7
        }):Play()
    end)
    local connection2

    connection2 = p10.AncestryChanged:Connect(function(_, p12) -- line: 139
        -- upvalues: connection (copy), connection2 (ref)
        if p12 then
            return
        end

        connection:Disconnect()
        connection2:Disconnect()
    end)
end

function self.offsetCannonCamera(_, p14) -- line: 146
    local CameraPosition = p14.Camera.Position

    p14.Camera.Position = CameraPosition + Vector3.new(0, 2, 0)
end

function self.handleLoadResult(_, p16) -- line: 151
    -- upvalues: AudioManager (copy), TNTLoadResult (copy), GameSound (copy)
    AudioManager:playAudio(if p16 == TNTLoadResult.SUCCESS then GameSound.INFO_NOTIFICATION else GameSound.ERROR_NOTIFICATION)
end

function self.startAutoFire(p17, p18) -- line: 155
    local autoFire = p17.cannonConfig.autoFire

    if not autoFire then
        return nil
    end

    task.spawn(function() -- line: 160
        -- upvalues: p17 (copy), p18 (copy), autoFire (copy)
        while true do
            local v9 = task.wait(autoFire.fireInterval)

            if v9 ~= 0 and v9 == v9 and v9 and p18 and p18.Parent then
                p17:requestCannonFire(p18)
                continue
            end

            break
        end
    end)
end

function self.createCannonBillboard(p19, p20) -- line: 173
    -- upvalues: src2 (copy), CannonBillboard (copy)
    src2.mount(src2.createElement(CannonBillboard, {
        config = p19.cannonConfig,
        cannon = p20
    }), p20)
end

function self.createOperatePrompt(p21, p22) -- line: 179
    -- upvalues: KnitClient2 (copy), CollectionService (copy), Players (copy), CANNON_COLLECTION_TAGS (copy), t1 (copy)
    local cannonConfig = p21.cannonConfig

    if cannonConfig ~= nil then
        cannonConfig = cannonConfig.isAimable
    end

    local v10 = not cannonConfig

    if v10 then
        local cannonConfig = p21.cannonConfig

        if cannonConfig ~= nil then
            cannonConfig = cannonConfig.autoFire
        end

        v10 = cannonConfig
    end

    if v10 then
        return nil
    end

    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t5 = {
        Name = "OperatePrompt",
        HoldDuration = 0.4,
        RequiresLineOfSight = false,
        MaxActivationDistance = 10,
        ClickablePrompt = false,
        UIOffset = Vector2.new(0, -40)
    }
    local cannonConfig2 = p21.cannonConfig

    if cannonConfig2 ~= nil then
        cannonConfig2 = cannonConfig2.autoFire
    end

    t5.ActionText = if cannonConfig2 then t1[1] else t1[2]
    t5.Parent = p22

    local v11 = ProximityPromptController:createProximityPrompt(t5)

    CollectionService:AddTag(v11, CANNON_COLLECTION_TAGS.proximity)
    v11.Triggered:Connect(function(p23) -- line: 214
        -- upvalues: p21 (copy), p22 (copy), Players (copy)
        if p23 == Players.LocalPlayer then
            p21:operateCannon(p22)
        end
    end)
end

function self.highlightCannon(_, p25) -- line: 220
    -- upvalues: make (copy)
    local t6 = {
        p25.Base,
        p25.Barrel
    }

    local function v12(p26) -- line: 222
        -- upvalues: make (copy)
        make("Highlight", {
            OutlineTransparency = 0.1,
            FillTransparency = 0.6,
            Adornee = p26,
            OutlineColor = Color3.fromRGB(255, 0, 0),
            FillColor = Color3.fromRGB(255, 0, 0),
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
            Parent = p26
        })
    end

    for v13, v14 in t6 do
        v12(v14, v13 - 1, t6)
    end
end

function self.operateCannon(p27, p28) -- line: 237
    p27:setPromptVisibility(false)
    p27:setBillboardVisibility(false)
    p27:toggleMovement(false)
    p27:setCharacterVisible(false)
    p27:setCannonTransparency(p28, 0.8)
    p27:setCameraTargetCannon(p28)
    p27:mountActiveHud(p28)
    p27:handleAiming(p28)
end

function self.stopOperatingCannon(p29, p30) -- line: 247
    p29:setPromptVisibility(true)
    p29:setBillboardVisibility(true)
    p29:toggleMovement(true)
    p29:setCharacterVisible(true)
    p29:setCannonTransparency(p30, 0)
    p29:setCameraTargetHumanoid()
    p29:unmountActiveHud()
end

function self.requestCannonFire(_, p32) -- line: 256
    -- upvalues: default2 (copy)
    default2.Client:Get("CannonFireRequest"):SendToServer({
        cannon = p32
    })
end

function self.handleAiming(p33, p34) -- line: 261
    -- upvalues: default (copy), Players (copy), RunService (copy), Workspace (copy), default2 (copy)
    local Character = Players.LocalPlayer.Character

    if Character then
        local v15 = Character:WaitForChild("Humanoid", 5)

        if v15 then
            p33:setCameraToCannon(p34)

            local connection = RunService.Heartbeat:Connect(function(p35) -- line: 276
                -- upvalues: p33 (copy), p34 (copy), Workspace (copy), default2 (copy)
                p33.updateAccumulator += p35

                if not (p33.updateAccumulator >= 0.2) then
                    return
                end

                local CurrentCamera = Workspace.CurrentCamera

                if CurrentCamera ~= nil then
                    CurrentCamera = CurrentCamera.CFrame
                end

                local CurrentCamera2 = Workspace.CurrentCamera

                if CurrentCamera2 ~= nil then
                    CurrentCamera2 = CurrentCamera2.CFrame.LookVector
                end

                if not CurrentCamera2 or not CurrentCamera then
                    p33.updateAccumulator = 0

                    return nil
                end

                default2.Client:Get("CannonLookVectorUpdate"):SendToServer({
                    cannon = p34,
                    cameraCFrame = CurrentCamera,
                    lookVector = CurrentCamera2
                })
                p33.updateAccumulator = 0
            end)
            local connection2 = p34.AncestryChanged:Connect(function(_, p37) -- line: 303
                -- upvalues: p33 (copy)
                if not p37 then
                    p33.cleanupMaid:DoCleaning()
                end
            end)
            local connection3 = v15.Died:Connect(function() -- line: 309
                -- upvalues: p33 (copy)
                p33.cleanupMaid:DoCleaning()
            end)

            p33.cleanupMaid:GiveTask(function() -- line: 312
                -- upvalues: p33 (copy), p34 (copy), connection (copy), connection2 (copy), connection3 (copy)
                connection2:Disconnect()
                connection:Disconnect()
                connection3:Disconnect()
                p33:stopOperatingCannon(p34)
            end)

            return
        end

        if Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace) then
            default.Warn("Timed out waiting for " .. Character:GetFullName() .. ".Humanoid")
        end
    end

    return nil
end

function self.setCannonTransparency(_, p39, p40) -- line: 319
    if p39 and p39.Parent and p39.Base and p39.Barrel then
        p39.Base.Transparency = p40
        p39.Barrel.Transparency = p40
    end
end

function self.setCameraToCannon(_, p42) -- line: 325
    -- upvalues: Workspace (copy)
    local LastCameraCFrame = p42:GetAttribute("LastCameraCFrame")

    if LastCameraCFrame == "" or not LastCameraCFrame then
        return nil
    end

    local v16 = string.split(LastCameraCFrame, ",")

    local function v17(p43) -- line: 333
        return (tonumber(p43))
    end

    local v19 = table.create(#v16)

    for v20, v21 in v16 do
        local _ = v20 - 1

        v19[v20] = tonumber(v21)
    end

    local v22 = CFrame.new(v19[1], v19[2], v19[3], v19[4], v19[5], v19[6], v19[7], v19[8], v19[9], v19[10], v19[11], v19[12])

    Workspace.CurrentCamera.CFrame = v22
end

function self.setCameraTargetCannon(_, p45) -- line: 346
    -- upvalues: Players (copy), Workspace (copy), t2 (copy)
    Workspace.CurrentCamera.CameraSubject = p45.Camera
    Players.LocalPlayer.CameraMinZoomDistance = t2.mounted.cameraMinZoomDistance
    Players.LocalPlayer.CameraMaxZoomDistance = t2.mounted.cameraMaxZoomDistance
end

function self.setCameraTargetHumanoid(_) -- line: 351
    -- upvalues: Players (copy), Workspace (copy), t2 (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("Humanoid")
    end

    Workspace.CurrentCamera.CameraSubject = Character
    Players.LocalPlayer.CameraMinZoomDistance = t2.unmounted.cameraMinZoomDistance
    Players.LocalPlayer.CameraMaxZoomDistance = t2.unmounted.cameraMaxZoomDistance
end

function self.createAmmoLoadPrompt(_, p48) -- line: 360
    -- upvalues: KnitClient2 (copy), CollectionService (copy), Players (copy), CANNON_COLLECTION_TAGS (copy), default2 (copy)
    local v23 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        Name = "AmmoPrompt",
        HoldDuration = 0.4,
        RequiresLineOfSight = false,
        MaxActivationDistance = 10,
        ClickablePrompt = false,
        ActionText = "Load TNT",
        UIOffset = Vector2.new(0, 40),
        KeyboardKeyCode = Enum.KeyCode.X,
        Parent = p48
    })

    CollectionService:AddTag(v23, CANNON_COLLECTION_TAGS.proximity)
    v23.Triggered:Connect(function(p49) -- line: 373
        -- upvalues: p48 (copy), Players (copy), default2 (copy)
        if p49 == Players.LocalPlayer then
            default2.Client:Get("CannonLoadTNT"):SendToServer({
                cannon = p48
            })
        end
    end)
end

function self.setPromptVisibility(_, p51) -- line: 381
    -- upvalues: CollectionService (copy), CANNON_COLLECTION_TAGS (copy)
    for v24, v25 in (CollectionService:GetTagged(CANNON_COLLECTION_TAGS.proximity)) do
        local _ = v24 - 1

        v25.Enabled = p51
    end
end

function self.setBillboardVisibility(_, p53) -- line: 391
    -- upvalues: CollectionService (copy), CANNON_COLLECTION_TAGS (copy)
    for v26, v27 in (CollectionService:GetTagged(CANNON_COLLECTION_TAGS.billboard)) do
        local _ = v26 - 1

        v27.Enabled = p53
    end
end

function self.toggleMovement(_, p55) -- line: 401
    -- upvalues: ContextActionService (copy), Players (copy)
    if p55 then
        local EnumItems = Enum.PlayerActions:GetEnumItems()

        local function v28(p56) -- line: 423
            -- upvalues: ContextActionService (copy)
            ContextActionService:UnbindAction("freeze-movement" .. "-" .. p56.Name)
        end

        for v29, v30 in EnumItems do
            local _ = v29 - 1

            ContextActionService:UnbindAction("freeze-movement" .. "-" .. v30.Name)
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character then
            Players.LocalPlayer.Character.PrimaryPart.Anchored = false
        end
    else
        local EnumItems = Enum.PlayerActions:GetEnumItems()

        local function v31(p57) -- line: 405
            -- upvalues: ContextActionService (copy)
            ContextActionService:BindAction("freeze-movement" .. "-" .. p57.Name, function() -- line: 406
                return Enum.ContextActionResult.Sink
            end, false, p57)
        end

        for v32, v33 in EnumItems do
            local _ = v32 - 1

            ContextActionService:BindAction("freeze-movement" .. "-" .. v33.Name, function() -- line: 406
                return Enum.ContextActionResult.Sink
            end, false, v33)
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character then
            Players.LocalPlayer.Character.PrimaryPart.Anchored = true
        end
    end
end

function self.setCharacterVisible(_, p59) -- line: 439
    -- upvalues: KnitClient (copy), Players (copy)
    KnitClient.Controllers.InvisibilityPotionController:setTransparencyOfCharacter(Players.LocalPlayer.Character, p59 and 0 or 1)
end

function self.mountActiveHud(p60, p61) -- line: 442
    -- upvalues: src2 (copy), default (copy), Players (copy), ActiveCannonHud (copy)
    local v34 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v34 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    p60.activeHud = src2.mount(src2.createElement(ActiveCannonHud, {
        cannon = p61,
        config = p60.cannonConfig,
        unmount = function() -- unmount | line: 451
            -- upvalues: p60 (copy), p61 (copy)
            p60:stopOperatingCannon(p61)
            p60.cleanupMaid:DoCleaning()
        end,
        requestFire = function(p62) -- requestFire | line: 455
            -- upvalues: p60 (copy)
            p60:requestCannonFire(p62)
        end
    }), v34)
end

function self.unmountActiveHud(p63) -- line: 460
    -- upvalues: src2 (copy)
    if p63.activeHud then
        src2.unmount(p63.activeHud)
    end
end

function self.isRelevantCannon(p64, p65) -- line: 465
    local cannonConfig = p64.cannonConfig

    if cannonConfig ~= nil then
        cannonConfig = cannonConfig.cannonType
    end

    return cannonConfig == p65.Name
end

function self.isBlockClientPredicted(_, p67) -- line: 472
    return p67:GetAttribute("ClientPlaced")
end

function self.isFriendlyCannon(_, p69) -- line: 475
    -- upvalues: Players (copy)
    local PlayerByUserId = Players:GetPlayerByUserId((p69:GetAttribute("PlacedByUserId")))

    if PlayerByUserId ~= nil then
        PlayerByUserId = PlayerByUserId.Team

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId.Name
        end
    end

    local Team = Players.LocalPlayer.Team

    if Team ~= nil then
        Team = Team.Name
    end

    return PlayerByUserId == Team
end

function self.isLocalPlayer(_, p71) -- line: 491
    -- upvalues: Players (copy)
    return p71.UserId == Players.LocalPlayer.UserId
end

function self.preFire(p72, p73, p74) -- line: 494
    p72:playCannonSound(p73, p74)
    p72:playScreenShake(p73, p74)
    p72:onFire(p73, p74)
end

function self.playCannonSound(p75, p76, p77) -- line: 499
    -- upvalues: AudioManager (copy), GameSound (copy)
    local cannonConfig = p75.cannonConfig

    if cannonConfig ~= nil then
        cannonConfig = cannonConfig.autoFire
    end

    if cannonConfig then
        AudioManager:playAudio(GameSound.CANNON_FIRE, {
            position = p77.Position
        })

        return nil
    end

    AudioManager:playAudio(GameSound.CANNON_FIRE, {
        position = if p75:isLocalPlayer(p76) then nil else p77.Position
    })
end

function self.playScreenShake(p78, p79, _) -- line: 515
    -- upvalues: KnitClient (copy)
    local cannonConfig = p78.cannonConfig

    if cannonConfig ~= nil then
        cannonConfig = cannonConfig.autoFire
    end

    if cannonConfig then
        return nil
    end

    if p78:isLocalPlayer(p79) then
        KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), (Vector3.new(0, -2, 0)))
    end
end

return {
    BaseCannonController = self
}
