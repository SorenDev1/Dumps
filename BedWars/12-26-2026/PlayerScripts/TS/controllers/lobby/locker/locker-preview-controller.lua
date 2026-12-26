-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, UILayers, WatchCharacter = out.ColorUtil, out.UILayers, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "screen-space")
local ScreenWidthToWorldWidth = v1.ScreenWidthToWorldWidth
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ArmorTrimEffectRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRank
local CharacterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "character", "character-util").CharacterUtil
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local LockerPreviewUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-preview-util").LockerPreviewUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local LockerPreviewFullscreen = RuntimeLib.import(script, script.Parent, "ui", "preview", "locker-preview-fullscreen").LockerPreviewFullscreen
local LockerPreviewPlainBackground = RuntimeLib.import(script, script.Parent, "ui", "preview", "locker-preview-plain-background").LockerPreviewPlainBackground
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "LockerPreviewController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: Maid (copy), Players (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LockerPreviewController"
    p1.camera = Workspace.CurrentCamera
    p1.initialCameraMaxZoom = Players.LocalPlayer.CameraMaxZoomDistance
    p1.initialCameraMinZoom = Players.LocalPlayer.CameraMinZoomDistance
    p1.initialOcclusionMode = Players.LocalPlayer.DevCameraOcclusionMode
    p1.previewOpen = false
    p1.isFullscreen = false
    p1.effectsPlaying = false
    p1.viewportOffsetBound = false
    p1.previewAngle = CFrame.Angles(0, 3.141592653589793, 0)
    p1.previewOffset = Vector3.new(0, 0, 0)
    p1.previewWorldPosition = CFrame.new(10000, 10000, 10000)
    p1.backstageWorldPosition = CFrame.new(-10000, 10000, 10000)
    p1.previewMaid = Maid.new()
    p1.fullscreenMaid = Maid.new()
    p1.effectsMaid = Maid.new()
    p1.previewRequestId = 0
end

function self.KnitStart(p2) -- line: 71
    -- upvalues: default (copy), ColorUtil (copy), WatchCharacter (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), GameAnimationUtil (copy), ArmorTrimEffectRank (copy), CharacterUtil (copy), InventoryEntity (copy), default2 (copy)
    KnitController.KnitStart(p2)
    task.spawn(function() -- line: 74
        -- upvalues: p2 (copy), Players (copy)
        while not game:IsLoaded() do
            task.wait(0.5)
        end

        p2.initialCameraMaxZoom = Players.LocalPlayer.CameraMaxZoomDistance
        p2.initialCameraMinZoom = Players.LocalPlayer.CameraMinZoomDistance
    end)
    p2.previewScene = ReplicatedStorage.Assets.Misc.LockerPreview:Clone()
    p2.previewScene.Parent = Workspace
    p2.previewScene:PivotTo(p2.previewWorldPosition)
    p2:toggleLighting(false)
    p2:setFloorVisible(false)
    default2.Client:Get("OpenArmorTrimEffectPreview"):Connect(function(p3) -- line: 87
        -- upvalues: p2 (copy), ColorUtil (copy), ArmorTrimEffectRank (copy)
        p2:openPlainArmorTrimPreview({
            type = p3.armorTrimType,
            color = ColorUtil.WHITE,
            effectRank = ArmorTrimEffectRank.T7,
            effectType = p3.armorTrimEffectType,
            armorSet = p3.armorSet
        })
    end)
    WatchCharacter(function(p4, p5, _) -- line: 97
        -- upvalues: p2 (copy), default (copy), KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), GameAnimationUtil (copy), CharacterUtil (copy), InventoryEntity (copy)
        if p4.UserId ~= Players.LocalPlayer.UserId then
            return nil
        end

        task.spawn(function() -- line: 101
            -- upvalues: p4 (copy), p5 (copy), p2 (copy), default (copy), KnitClient (copy), Maid (copy), Workspace (copy), GameAnimationUtil (copy), CharacterUtil (copy), InventoryEntity (copy)
            if p4 and not p4:HasAppearanceLoaded() then
                p4.CharacterAppearanceLoaded:Wait()
            end

            if not p5:WaitForChild("HumanoidRootPart", 5) then
                if p4.Character == p5 and p5:IsDescendantOf(Workspace) then
                    default.Warn("[LockerPreviewController] Timed out waiting for " .. p5:GetFullName() .. ".HumanoidRootPart")
                end

                return nil
            end

            p5.Archivable = true
            p2.characterClone = p5:Clone()
            p2.characterClone.Name = p5.Name .. "_LockerPreviewClone"
            p2.characterClone.Parent = Workspace
            CharacterUtil.sanitizeBedwarsChar(p2.characterClone)
            p2.characterClone:FindFirstChild("HumanoidRootPart").Anchored = true
            p2.characterClone:PivotTo(p2.backstageWorldPosition)
            KnitClient.Controllers.NametagController:hideNametag(p2.characterClone)
            p2.cloneEntityInstance = p2.characterClone
            p2.cloneInventoryEntity = InventoryEntity.new(p2.cloneEntityInstance)

            local idle = GameAnimationUtil:getAnimationFromCharacter(p2.characterClone, "idle")

            if idle then
                p2.characterClone.Humanoid.Animator:LoadAnimation(idle):Play()
            end

            KnitClient.Controllers.EmoteHandlerController:hookEmoteHandlers(-1, p2.characterClone, Maid.new())
        end)
    end)
end

function self.openPreview(p7, p8, p9) -- line: 133
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), BedwarsImageId (copy), default2 (copy)
    local v4 = Maid.new()

    if KnitClient.Controllers.SprintController:isSprinting() then
        KnitClient.Controllers.SprintController:stopSprinting(true, true)

        if p7.camera then
            p7.camera.FieldOfView = KnitClient.Controllers.FovController:getBaseFOV()
        end
    end

    local BackdropController = KnitClient.Controllers.BackdropController
    local t4 = {
        fov = 35,
        cframe = p7.previewWorldPosition
    }
    local v5 = if p9 == nil then p9 else p9.image

    t4.image = if v5 == nil then BedwarsImageId.BW_IN_GAME_ILLUSTRATION_BACKGROUND else v5
    t4.backgroundColor = if p9 == nil then p9 else p9.backgroundColor
    t4.imageTransparency = if p9 == nil then p9 else p9.imageTransparency
    BackdropController:setupBackdrop(t4)
    v4:GiveTask(function() -- line: 171
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.BackdropController:clearBackdrop()
    end)
    p7:setupPreviewCamera()
    v4:GiveTask(function() -- line: 176
        -- upvalues: p7 (copy), KnitClient (copy), Players (copy), default2 (copy)
        if p7.camera then
            local _ = Players.LocalPlayer.Character

            KnitClient.Controllers.CameraController:deregisterCameraSubject("locker-preview")
            p7.camera.FieldOfView = KnitClient.Controllers.FovController:getBaseFOV()
            Players.LocalPlayer.CameraMinZoomDistance = p7.initialCameraMinZoom
            Players.LocalPlayer.CameraMaxZoomDistance = p7.initialCameraMaxZoom
        end

        default2.Client:Get("ChangeCameraOcclusionMode"):SendToServer({
            occlusionMode = p7.initialOcclusionMode
        })
    end)

    if not p8 then
        p7:enableViewportOffset()
        v4:GiveTask(function() -- line: 191
            -- upvalues: p7 (copy)
            return p7:disableViewportOffset()
        end)
    end

    p7:resetCamera()
    p7.previewOpen = true
    p7.previewMaid = v4
end

function self.enableViewportOffset(p10) -- line: 199
    -- upvalues: RunService (copy), v1 (copy), ScreenWidthToWorldWidth (copy)
    RunService:BindToRenderStep("viewport-offset", Enum.RenderPriority.Camera.Value + 2, function() -- line: 200
        -- upvalues: p10 (copy), v1 (copy), ScreenWidthToWorldWidth (copy)
        if p10.camera then
            local v7 = ScreenWidthToWorldWidth(v1.ViewSizeX(), 1, 35) * 9.5
            local _CFrame = p10.camera.CFrame
            local v8 = CFrame.new(v7 + p10.previewOffset.X, 0.5 + p10.previewOffset.Y, 5 + p10.previewOffset.Z)

            p10.camera.CFrame = _CFrame * v8
        end
    end)
    p10.viewportOffsetBound = true
end

function self.disableViewportOffset(p11) -- line: 210
    -- upvalues: RunService (copy)
    if p11.viewportOffsetBound then
        RunService:UnbindFromRenderStep("viewport-offset")
        p11.viewportOffsetBound = false
    end
end

function self.setupPreviewCamera(p12) -- line: 216
    -- upvalues: KnitClient (copy), default2 (copy)
    if p12.camera then
        p12:resetCamera()

        local previewScene = p12.previewScene

        if previewScene ~= nil then
            previewScene = previewScene:FindFirstChild("CameraSubject")
        end

        KnitClient.Controllers.CameraController:registerCameraSubject("locker-preview", 100, previewScene)
        p12.camera.FieldOfView = 35
    end

    default2.Client:Get("ChangeCameraOcclusionMode"):SendToServer({
        occlusionMode = Enum.DevCameraOcclusionMode.Invisicam
    })
end

function self.setupFullscreenCamera(p13) -- line: 231
    -- upvalues: Players (copy)
    if p13.camera then
        p13:resetCamera()
        Players.LocalPlayer.CameraMinZoomDistance = 12
        Players.LocalPlayer.CameraMaxZoomDistance = 12
        Players.LocalPlayer.CameraMaxZoomDistance = 30
        Players.LocalPlayer.CameraMinZoomDistance = 3
        p13.camera.FieldOfView = 70
    end
end

function self.resetCamera(p14) -- line: 242
    -- upvalues: Players (copy)
    if p14.camera then
        p14.camera.CameraType = Enum.CameraType.Scriptable
        p14.camera.CameraType = Enum.CameraType.Custom
        Players.LocalPlayer.CameraMaxZoomDistance = 27
        Players.LocalPlayer.CameraMinZoomDistance = 27
        p14:applyPreviewAngle()
    end
end

function self.applyPreviewAngle(p15) -- line: 252
    if p15.camera then
        p15.camera:PivotTo(CFrame.new(p15.camera:GetPivot().Position) * p15.previewAngle)
    end
end

function self.setFloorVisible(p16, p17) -- line: 260
    local previewScene = p16.previewScene

    if previewScene ~= nil then
        previewScene = previewScene:FindFirstChild("Floor")
    end

    if p17 and previewScene then
        previewScene.Transparency = 0

        local Children = previewScene:GetChildren()

        local function v9(p18) -- line: 269
            if p18:IsA("Texture") then
                p18.Transparency = 0
            end
        end

        for v10, v11 in Children do
            local _ = v10 - 1

            if v11:IsA("Texture") then
                v11.Transparency = 0
            end
        end
    else
        previewScene.Transparency = 1

        local Children = previewScene:GetChildren()

        local function v12(p19) -- line: 280
            if p19:IsA("Texture") then
                p19.Transparency = 1
            end
        end

        for v13, v14 in Children do
            local _ = v13 - 1

            if v14:IsA("Texture") then
                v14.Transparency = 1
            end
        end
    end
end

function self.closePreview(p20) -- line: 290
    p20:cleanup()
    p20.previewMaid:DoCleaning()
    p20.previewOpen = false
end

function self.isPreviewOpen(p21) -- line: 295
    return p21.previewOpen
end

function self.isEffectsPlaying(p22) -- line: 298
    return p22.effectsPlaying
end

function self.cleanupEffects(p23) -- line: 301
    -- upvalues: KnitClient (copy), Maid (copy), ClientSyncEvents (copy)
    p23.effectsPlaying = false
    p23.effectsMaid:DoCleaning()
    p23.effectsMaid = Maid.new()
    ClientSyncEvents.LockerPreviewEnded:fire()
    KnitClient.Controllers.BackgroundMusicController:setMusicPaused(false)
    p23:setFloorVisible(false)
end

function self.cleanup(p24) -- line: 309
    p24.previewRequestId += 1
    p24:cleanupEffects()
end

function self.openFullscreenPreview(p25, p26, p27) -- line: 313
    -- upvalues: Flamework (copy), UILayers (copy), KnitClient (copy), Maid (copy), LockerPreviewUtil (copy), LockerPreviewFullscreen (copy)
    local v15 = Maid.new()

    KnitClient.Controllers.FovController:setFOVOverride("locker-fullscreen-preview", 70, 100)

    local v16 = not p25.previewOpen

    if v16 then
        p25:openPreview(true)
        v15:GiveTask(function() -- line: 319
            -- upvalues: p25 (copy)
            return p25:cleanup()
        end)
    else
        v15:GiveTask(function() -- line: 323
            -- upvalues: p25 (copy)
            return p25:enableViewportOffset()
        end)
    end

    KnitClient.Controllers.BackdropController:changeBackdropFov(70)

    if v16 then
        v15:GiveTask(function() -- line: 329
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.BackdropController:changeBackdropFov(35)
        end)
    end

    if not p27.fromLocker then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = LockerPreviewUtil.LOCKER_PREVIEW_FULLSCREEN_APP_ID,
        app = LockerPreviewFullscreen,
        layer = if p27.fromLocker then UILayers.OVERLAY else UILayers.MAIN
    }, {
        AppId = LockerPreviewUtil.LOCKER_PREVIEW_FULLSCREEN_APP_ID,
        FromLocker = p27.fromLocker,
        PreviewItem = p26,
        OnClose = p27.onClose
    })

    if p27.onOpen then
        p27.onOpen()
    end

    p25.isFullscreen = true
    p25.fullscreenMaid = v15
    p25:disableViewportOffset()
    p25:setupFullscreenCamera()
    p25:preview(p26)
end

function self.openPlainArmorTrimPreview(p28, p29) -- line: 355
    -- upvalues: Flamework (copy), UILayers (copy), KnitClient (copy), LockerPreviewUtil (copy), Theme (copy), LockerPreviewPlainBackground (copy)
    p28:closePlainArmorTrimPreview()
    p28:openPreview(true, {
        imageTransparency = 1,
        backgroundColor = Theme.backgroundTertiary
    })
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = LockerPreviewUtil.LOCKER_PREVIEW_PLAIN_BACKGROUND_APP_ID,
        app = LockerPreviewPlainBackground,
        layer = UILayers.MAIN
    }, {
        AppId = LockerPreviewUtil.LOCKER_PREVIEW_PLAIN_BACKGROUND_APP_ID,
        OnClose = function() -- OnClose | line: 367
            -- upvalues: p28 (copy)
            return p28:closePlainArmorTrimPreview()
        end
    })
    p28.isFullscreen = true
    p28:disableViewportOffset()
    p28:setupFullscreenCamera()
    KnitClient.Controllers.BackdropController:changeBackdropFov(70)
    p28:preview({
        armorTrim = p29
    })
end

function self.closePlainArmorTrimPreview(p30) -- line: 379
    -- upvalues: Flamework (copy), KnitClient (copy), LockerPreviewUtil (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(LockerPreviewUtil.LOCKER_PREVIEW_PLAIN_BACKGROUND_APP_ID) then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(LockerPreviewUtil.LOCKER_PREVIEW_PLAIN_BACKGROUND_APP_ID)
    end

    if p30.previewOpen then
        p30:closePreview()
    end

    p30.isFullscreen = false
    KnitClient.Controllers.FovController:removeFOVOverride("locker-fullscreen-preview")
end

function self.closeFullscreenPreview(p31, p32) -- line: 389
    -- upvalues: Flamework (copy), KnitClient (copy), LockerPreviewUtil (copy)
    KnitClient.Controllers.FovController:removeFOVOverride("locker-fullscreen-preview")
    p31.fullscreenMaid:DoCleaning()
    p31:resetCamera()
    p31:setupPreviewCamera()

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(LockerPreviewUtil.LOCKER_PREVIEW_FULLSCREEN_APP_ID) then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(LockerPreviewUtil.LOCKER_PREVIEW_FULLSCREEN_APP_ID)
    end

    p31.isFullscreen = false

    if p32 then
        p32()
    end
end

function self.preview(p33, p34, p35) -- line: 402
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy)
    p33.previewRequestId += 1

    local previewRequestId = p33.previewRequestId

    if not p33.previewOpen then
        p33:openPreview()
    end

    p33:cleanupEffects()
    p33.effectsPlaying = true
    ClientSyncEvents.LockerPreviewStarted:fire()

    local v19

    if p34.killEffect then
        KnitClient.Controllers.BackgroundMusicController:setMusicPaused(true)
        v19 = KnitClient.Controllers.KillEffectPreviewController:previewKillEffect(p34.killEffect)
    elseif p34.bedBreakEffect then
        KnitClient.Controllers.BackgroundMusicController:setMusicPaused(true)
        v19 = KnitClient.Controllers.BedBreakEffectPreviewController:previewBedBreakEffect(p34.bedBreakEffect)
    elseif p34.bedSkin then
        v19 = KnitClient.Controllers.BedSkinPreviewController:previewBedSkin(p34.bedSkin)
    elseif p34.itemSkin then
        v19 = KnitClient.Controllers.BedSkinPreviewController:previewBedSkin(p34.itemSkin)
    elseif p34.lobbyGadget then
        if p33.characterClone then
            v19 = KnitClient.Controllers.LobbyGadgetPreviewController:previewLobbyGadget(p34.lobbyGadget, p33.characterClone, p33.cloneInventoryEntity)
        end
    elseif p34.emote then
        if p33.characterClone then
            KnitClient.Controllers.BackgroundMusicController:setMusicPaused(true)
            v19 = KnitClient.Controllers.EmotePreviewController:previewEmote(p34.emote, p33.characterClone)
        end
    elseif p34.armorTrim then
        v19 = KnitClient.Controllers.KitPreviewController:previewArmorTrim(p34.armorTrim)
    elseif not p34.kit or p34.kitSkin then
        if p34.kitSkin and p33.characterClone then
            v19 = KnitClient.Controllers.KitPreviewController:previewKit({
                kind = "kitSkin",
                kitSkin = p34.kitSkin,
                kit = p34.kit
            }, p33.characterClone)
        end
    elseif p33.characterClone then
        v19 = KnitClient.Controllers.KitPreviewController:previewKit({
            kind = "kit",
            kit = p34.kit
        }, p33.characterClone)
    end

    if previewRequestId ~= p33.previewRequestId then
        if v19 ~= nil then
            v19:DoCleaning()
        end

        return nil
    end

    if v19 then
        p33.effectsMaid = v19
    end

    if not p33.isFullscreen and not p35 then
        p33:resetCamera()
    end
end

function self.setPreviewAngle(p36, p37) -- line: 463
    p36.previewAngle = p37

    if p36.isFullscreen then
        p36:applyPreviewAngle()
    end
end

function self.setPreviewOffset(p38, p39) -- line: 469
    p38.previewOffset = p39
end

function self.getBackstageWorldPosition(p40) -- line: 472
    return p40.backstageWorldPosition
end

function self.getPreviewDummyPosition(p41) -- line: 475
    local previewScene = p41.previewScene

    if previewScene ~= nil then
        previewScene = previewScene:FindFirstChild("DummyPosition")
    end

    return previewScene.WorldPosition
end

function self.getBedAttachment(p42) -- line: 482
    local previewScene = p42.previewScene

    if previewScene ~= nil then
        previewScene = previewScene:FindFirstChild("BedPosition")
    end

    return previewScene
end

function self.getBedCenterAttachment(p43) -- line: 489
    local previewScene = p43.previewScene

    if previewScene ~= nil then
        previewScene = previewScene:FindFirstChild("BedCenterPosition")
    end

    return previewScene
end

function self.getCameraSubject(p44) -- line: 496
    local previewScene = p44.previewScene

    if previewScene ~= nil then
        previewScene = previewScene:FindFirstChild("CameraSubject")
    end

    return previewScene
end

function self.toggleLighting(p45, p46) -- line: 503
    local previewScene = p45.previewScene

    if previewScene ~= nil then
        previewScene = previewScene:FindFirstChild("BackLighting")

        if previewScene ~= nil then
            previewScene = previewScene:FindFirstChild("PointLight")
        end
    end

    local previewScene2 = p45.previewScene

    if previewScene2 ~= nil then
        previewScene2 = previewScene2:FindFirstChild("Lighting")

        if previewScene2 ~= nil then
            previewScene2 = previewScene2:FindFirstChild("PointLight")
        end
    end

    previewScene2.Brightness = 0.5

    if previewScene then
        previewScene.Enabled = p46
    end

    if previewScene2 then
        previewScene2.Enabled = p46
    end
end

KnitClient.CreateController(self.new())

return nil
