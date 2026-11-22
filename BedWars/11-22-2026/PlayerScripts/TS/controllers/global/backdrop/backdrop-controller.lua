-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local LobbyEnvironment = RuntimeLib.import(script, script.Parent.Parent.Parent, "lobby", "ambience", "environments", "lobby-environment").LobbyEnvironment
local OG_LOBBY_ENVIRONMENT = RuntimeLib.import(script, script.Parent.Parent.Parent, "lobby", "ambience", "environments", "og-lobby-environment").OG_LOBBY_ENVIRONMENT
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "screen-space")
local ScreenWidthToWorldWidth = v1.ScreenWidthToWorldWidth
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "BackdropController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: Maid (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BackdropController"
    p1.camera = Workspace.CurrentCamera
    p1.fov = 0
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.setupBackdrop(p3, p4) -- line: 47
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), LobbyEnvironment (copy), OG_LOBBY_ENVIRONMENT (copy), Theme (copy)
    p3.maid:DoCleaning()
    p3.maid = Maid.new()
    p3.fov = p4.fov
    KnitClient2.Controllers.LobbyHudController:hideLobbyHud("backdrop-open")
    KnitClient2.Controllers.HotbarController:hideHotbar("backdrop-open")

    if DeviceUtil.isMobileControls() then
        KnitClient.Controllers.MobileUiController:hideUi("backdrop-open")
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local v4 = if PlayerGui == nil then PlayerGui else PlayerGui:FindFirstChild("ActionBarScreenGui")

    if v4 then
        v4.Enabled = false
    end

    local v5 = if PlayerGui == nil then PlayerGui else PlayerGui:FindFirstChild("RoactTree")

    if v5 then
        v5.Enabled = false
    end

    if PlayerGui ~= nil then
        PlayerGui = PlayerGui:FindFirstChild("QueueRegionDisplay")
    end

    if PlayerGui then
        PlayerGui.Enabled = false
    end

    p3.maid:GiveTask(function() -- line: 82
        -- upvalues: PlayerGui (ref), v4 (copy), v5 (copy), DeviceUtil (copy), KnitClient (copy), KnitClient2 (copy)
        if DeviceUtil.isMobileControls() then
            KnitClient.Controllers.MobileUiController:unhideUi("backdrop-open")
        end

        KnitClient2.Controllers.LobbyHudController:unhideLobbyHud("backdrop-open")
        KnitClient2.Controllers.HotbarController:unhideHotbar("backdrop-open")

        if v4 then
            v4.Enabled = true
        end

        if v5 then
            v5.Enabled = true
        end

        if PlayerGui then
            PlayerGui.Enabled = true
        end
    end)

    local t4 = {}

    for _, v6 in (Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbilities()) do
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):blockAbility(v6.abilityId, "backdrop-open")
        table.insert(t4, v6.abilityId)
    end

    p3.maid:GiveTask(function() -- line: 109
        -- upvalues: t4 (copy), Flamework (copy)
        local function v7(p5) -- line: 110
            -- upvalues: Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):unblockAbility(p5, "backdrop-open")
        end

        for v8, v9 in t4 do
            local _ = v8 - 1

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):unblockAbility(v9, "backdrop-open")
        end
    end)
    p3.maid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = true
    }))

    local v10 = make("Part", {
        Name = "Backdrop",
        CastShadow = false,
        Anchored = true,
        Transparency = 1,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Size = p3:getBackdropSize(),
        CFrame = p4.cframe,
        Parent = Workspace
    })
    local t5 = {
        LightInfluence = 0,
        Parent = v10,
        Face = Enum.NormalId.Back
    }
    local image = p4.image

    if image == nil then
        image = ""
    end

    local t6 = {
        Image = image,
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Stretch,
        BackgroundColor3 = p4.backgroundColor or ColorUtil.darken(Theme.backgroundPrimary, 0.25)
    }
    local imageTransparency = p4.imageTransparency

    t6.ImageTransparency = if imageTransparency == nil then 0.9 else imageTransparency
    t6.BorderSizePixel = 0
    t5.Children = { make("ImageLabel", t6) }
    make("SurfaceGui", t5)
    RunService:BindToRenderStep("viewport-backdrop", Enum.RenderPriority.Camera.Value + 3, function() -- line: 160
        -- upvalues: p3 (copy), v10 (copy)
        if p3.camera then
            v10.CFrame = CFrame.lookAt(v10.CFrame.Position, p3.camera:GetPivot().Position)
            v10.CFrame = p3.camera:GetPivot() + p3.camera:GetPivot().LookVector * 140
        end
    end)

    local camera = p3.camera

    if camera ~= nil then
        camera = camera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 170
            -- upvalues: p3 (copy)
            if p3.backdrop then
                p3.backdrop.Size = p3:getBackdropSize()
            end
        end)
    end

    local v13 = KnitClient.Controllers.EnvironmentController:getCurrentEnvironment()

    KnitClient.Controllers.EnvironmentController:setupEnvironment(OG_LOBBY_ENVIRONMENT)
    p3.maid:GiveTask(function() -- line: 180
        -- upvalues: v13 (copy), KnitClient (copy), LobbyEnvironment (copy)
        KnitClient.Controllers.EnvironmentController:setupEnvironment(v13 or LobbyEnvironment)
    end)

    local v14 = KnitClient2.Controllers.LightingController:getAtmosphereModifier():addModifier(100, {
        Density = 0
    })
    local v15 = KnitClient2.Controllers.LightingController.sunRayModifier:addModifier(100, {
        Enabled = false
    })
    local v16 = KnitClient2.Controllers.LightingController.colorCorrectionModifier:addModifier(100, {
        Saturation = 0
    })

    p3.maid:GiveTask(function() -- line: 192
        -- upvalues: v13 (copy), v14 (copy), v15 (copy), v16 (copy), KnitClient (copy), LobbyEnvironment (copy)
        v14:destroy()
        v15:destroy()
        v16:destroy()
        KnitClient.Controllers.EnvironmentController:setupEnvironment(v13 or LobbyEnvironment)
    end)
    KnitClient.Controllers.ShiftLockController:registerShiftLockControlDisabler("backdrop")
    p3.maid:GiveTask(function() -- line: 200
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.ShiftLockController:unregisterShiftLockControlDisabler("backdrop")
    end)
    p3.backdrop = v10
    p3.maid:GiveTask(v10)
    p3.maid:GiveTask(function() -- line: 205
        -- upvalues: camera (ref)
        local v17 = camera

        if camera ~= nil then
            v17 = camera:Disconnect()
        end

        return v17
    end)
    p3.maid:GiveTask(function() -- line: 212
        -- upvalues: RunService (copy)
        return RunService:UnbindFromRenderStep("viewport-backdrop")
    end)
end

function self.clearBackdrop(p6) -- line: 216
    p6.maid:DoCleaning()
end

function self.changeBackdropFov(p7, p8) -- line: 219
    if not p7.backdrop then
        return nil
    end

    p7.fov = p8
    p7.backdrop.Size = p7:getBackdropSize()
end

function self.getBackdropSize(p9) -- line: 226
    -- upvalues: v1 (copy), ScreenWidthToWorldWidth (copy)
    return (Vector3.new(ScreenWidthToWorldWidth(v1.ViewSizeX(), -1, p9.fov) * 165, ScreenWidthToWorldWidth(v1.ViewSizeY(), -1, p9.fov) * 165, 1))
end

KnitClient.CreateController(self.new())

return nil
