-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local RespawnTimerWrapper = RuntimeLib.import(script, script.Parent, "ui", "respawn-timer").RespawnTimerWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "BedwarsRespawnController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedwarsRespawnController"
    p1.respawnCameraMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: WatchCharacter (copy), KnitClient (copy), default (copy), make (copy), src (copy), Players (copy), Workspace (copy), GamePlayerUtil (copy), RespawnTimerWrapper (copy)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p3) -- line: 36
        -- upvalues: p2 (copy), default (copy), make (copy), src (copy), Players (copy), Workspace (copy), GamePlayerUtil (copy), RespawnTimerWrapper (copy)
        if p3.entityInstance ~= Players.LocalPlayer.Character then
            return
        end

        p2:cleanupRespawnView()

        if p3.customUI or GamePlayerUtil.getGamePlayer(Players.LocalPlayer):isSpectator() then
            return nil
        end

        p2:setupKillCamera()

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.fromEntity)
        local Head = p3.entityInstance:FindFirstChild("Head")

        if Head ~= nil then
            Head = Head.Position
        end

        local RespawnView = Workspace:FindFirstChild("RespawnView")

        if Head then
            local v3 = make("Part", {
                Name = "DeathRespawnView",
                CanCollide = false,
                CanQuery = false,
                Anchored = true,
                Size = Vector3.new(0.1, 0.1, 0.1),
                Transparency = 1,
                Position = Head,
                Parent = Workspace
            })

            RespawnView = v3
            p2.respawnCameraMaid:GiveTask(v3)
        end

        p2.respawnCameraMaid:GiveTask(task.delay(0.1, function() -- line: 63
            -- upvalues: PlayerFromCharacter (copy), RespawnView (ref), Workspace (copy)
            local CurrentCamera = Workspace.CurrentCamera

            if not CurrentCamera then
                return nil
            end

            local v4 = PlayerFromCharacter

            if PlayerFromCharacter ~= nil then
                v4 = PlayerFromCharacter.Character

                if v4 ~= nil then
                    v4 = v4:FindFirstChild("HumanoidRootPart")
                end
            end

            if if v4 == nil then v4 else v4:IsA("BasePart") then
                CurrentCamera.CameraSubject = v4
            elseif RespawnView then
                CurrentCamera.CameraType = Enum.CameraType.Custom
                CurrentCamera.CameraSubject = RespawnView
            end
        end))

        if p3.respawnDuration == 0 then
            return nil
        end

        local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v5 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return nil
        end

        p2.respawnTree = src.mount(src.createElement(RespawnTimerWrapper, {
            RespawnDuration = p3.respawnDuration,
            KilledByPlayer = PlayerFromCharacter,
            DamageType = p3.damageType
        }), v5)
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("Spectator"):Connect(function() -- line: 102
        -- upvalues: p2 (copy), Players (copy), GamePlayerUtil (copy)
        if GamePlayerUtil.getGamePlayer(Players.LocalPlayer):isSpectator() then
            p2:cleanupRespawnView()
        end
    end)
    WatchCharacter(function(p4, p5) -- line: 107
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), GamePlayerUtil (copy)
        if p4 ~= Players.LocalPlayer then
            return
        end

        if not GamePlayerUtil.getGamePlayer(p4):isSpectator() then
            local Humanoid = p5:FindFirstChildOfClass("Humanoid")
            local CurrentCamera = Workspace.CurrentCamera

            if Humanoid and CurrentCamera then
                CurrentCamera.CameraType = Enum.CameraType.Custom
                CurrentCamera.CameraSubject = Humanoid
            end
        end

        p2:cleanupRespawnView()
    end)
end

function self.cleanupRespawnView(p6) -- line: 121
    -- upvalues: src (copy)
    p6.respawnCameraMaid:DoCleaning()

    if p6.respawnTree then
        src.unmount(p6.respawnTree)
        p6.respawnTree = nil
    end
end

function self.setupKillCamera(p7) -- line: 128
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy)
    local LocalPlayer = Players.LocalPlayer
    local CurrentCamera = Workspace.CurrentCamera
    local CameraMode, CameraMinZoomDistance, CameraMaxZoomDistance = LocalPlayer.CameraMode, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance
    local v6 = if CurrentCamera then (CurrentCamera.CFrame.Position - CurrentCamera.Focus.Position).Magnitude else LocalPlayer.CameraMinZoomDistance

    if CameraMode == Enum.CameraMode.LockFirstPerson or KnitClient.Controllers.CameraPerspectiveController:calculateCameraPerspective() == 0 then
        LocalPlayer.CameraMode = Enum.CameraMode.Classic
    end

    LocalPlayer.CameraMinZoomDistance = CameraMaxZoomDistance
    LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance
    p7.respawnCameraMaid:GiveTask(function() -- line: 149
        -- upvalues: LocalPlayer (copy), CameraMode (copy), CameraMinZoomDistance (copy), CameraMaxZoomDistance (copy), v6 (copy), KnitClient (copy)
        LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance
        LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance
        LocalPlayer.CameraMode = CameraMode

        if CameraMode ~= Enum.CameraMode.LockFirstPerson then
            KnitClient.Controllers.CameraController:setZoom(v6)
        end
    end)
end

return {
    BedwarsRespawnController = KnitClient.CreateController(self.new())
}
