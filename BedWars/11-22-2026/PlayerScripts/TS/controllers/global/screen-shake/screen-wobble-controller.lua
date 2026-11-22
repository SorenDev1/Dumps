-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchPlayerCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "ScreenWobbleController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ScreenWobbleController"
    p1.maid = Maid.new()
    p1.wobbleRunning = false
    p1.wobbleAlive = false
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.enableScreenWobble(p3) -- line: 36
    -- upvalues: default (copy), WatchPlayerCharacter (copy), KnitClient (copy), Players (copy), Workspace (copy)
    p3.maid:GiveTask(Players.LocalPlayer.CharacterRemoving:Connect(function() -- line: 37
        -- upvalues: p3 (copy)
        p3.wobbleAlive = false
    end))
    p3.maid:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function(p4, p5) -- line: 40
        -- upvalues: p3 (copy), default (copy), KnitClient (copy), Players (copy), Workspace (copy)
        local v3 = p4:WaitForChild("Humanoid", 5)

        if not (v3 and v3:IsA("Humanoid")) then
            if Players.LocalPlayer.Character == p4 and p4:IsDescendantOf(Workspace) then
                default.Warn("[ScreenWobbleController] Timed out waiting for " .. p4:GetFullName() .. ".Humanoid")
            end

            return nil
        end

        p3.maid:GiveTask(v3.Died:Connect(function() -- line: 49
            -- upvalues: p5 (copy), p3 (copy)
            p3.wobbleAlive = false
            p5:DoCleaning()
        end))

        if not p4.PrimaryPart then
            p4:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        local PrimaryPart = p4.PrimaryPart
        local v4 = v3.MoveDirection.Magnitude ~= 0
        local t4 = {}

        table.insert(t4, (v3:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 71
            -- upvalues: v3 (copy), PrimaryPart (copy), v4 (ref), p3 (copy), KnitClient (copy)
            local v5 = v3.MoveDirection.Magnitude ~= 0 and not PrimaryPart.Anchored

            if v5 == v4 then
                return
            end

            v4 = v5

            local v6 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0

            if v4 and v6 then
                p3:startWobble(v3)
            else
                p3.wobbleAlive = false
            end
        end)))
        table.insert(t4, (PrimaryPart:GetPropertyChangedSignal("Anchored"):Connect(function() -- line: 75
            -- upvalues: v3 (copy), PrimaryPart (copy), v4 (ref), p3 (copy), KnitClient (copy)
            local v7 = v3.MoveDirection.Magnitude ~= 0 and not PrimaryPart.Anchored

            if v7 == v4 then
                return
            end

            v4 = v7

            local v8 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0

            if v4 and v8 then
                p3:startWobble(v3)
            else
                p3.wobbleAlive = false
            end
        end)))
        table.insert(t4, (KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(_) -- line: 79
            -- upvalues: v3 (copy), PrimaryPart (copy), v4 (ref), p3 (copy), KnitClient (copy)
            local v9 = v3.MoveDirection.Magnitude ~= 0 and not PrimaryPart.Anchored

            if v9 == v4 then
                return
            end

            v4 = v9

            local v10 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0

            if v4 and v10 then
                p3:startWobble(v3)
            else
                p3.wobbleAlive = false
            end
        end)))

        for _, v11 in t4 do
            p5:GiveTask(v11)
            p3.maid:GiveTask(v11)
        end

        if v4 then
            p3:startWobble(v3)
        end
    end))
end

function self.startWobble(p7, p8) -- line: 92
    -- upvalues: Maid (copy), RunService (copy), Workspace (copy)
    if p7.wobbleRunning then
        p7.wobbleAlive = true
    else
        p7.wobbleRunning = true
        p7.wobbleAlive = true

        local n1 = 0
        local v12 = Maid.new()

        v12:GiveTask(function() -- line: 101
            -- upvalues: p7 (copy)
            p7.wobbleRunning = false
        end)

        local n2 = 0

        RunService:BindToRenderStep("wobble-pre-camera", Enum.RenderPriority.Character.Value + 2, function(p9) -- line: 109
            -- upvalues: p7 (copy), p8 (copy), n1 (ref), v12 (copy), n2 (ref), Workspace (copy)
            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera then
                n2 += p9

                local v14 = (CurrentCamera.CFrame - CurrentCamera.CFrame.Position):Inverse() * p8.MoveDirection
                local v15 = math.atan2(v14.X, v14.Z)
                local v17 = math.abs((math.cos(v15)))
                local t5 = {
                    Enum.HumanoidStateType.Jumping,
                    Enum.HumanoidStateType.FallingDown,
                    Enum.HumanoidStateType.Freefall,
                    Enum.HumanoidStateType.Flying
                }
                local State = p8:GetState()

                if table.find(t5, State) ~= nil then
                    v17 *= 0.2
                end

                if not p7.wobbleAlive then
                    v17 *= 2
                end

                local v18 = if math.cos(v15) > 0 then -1 else 1

                if not p7.wobbleAlive then
                    v18 = if n1 % 3.141592653589793 < 1.5707963267948966 then -1 else 1
                end

                local v19 = p9 * (p8.WalkSpeed / 24) * 1.6216216216216215 * 3.141592653589793 * 2 * v17 * v18

                if p7.wobbleAlive or not (n1 % 3.141592653589793 > (n1 + v19) % 3.141592653589793) then
                    n1 = (n1 + v19) % 6.283185307179586

                    local v20 = CurrentCamera.CFrame - CurrentCamera.CFrame.Position
                    local v22 = math.min(n2 / 1, 1) * 0.35
                    local v27 = Vector3.new(math.cos(n1 - 1.5707963267948966) * v22, math.sin(n1 * 2) * v22 * 0.65, 0)

                    CurrentCamera.CFrame = v20 + CurrentCamera.CFrame * v27

                    return
                end

                v12:DoCleaning()
            end

            return nil
        end)
        v12:GiveTask(function() -- line: 155
            -- upvalues: RunService (copy)
            return RunService:UnbindFromRenderStep("wobble-pre-camera")
        end)

        local CurrentCamera

        RunService:BindToRenderStep("wobble-post-camera", Enum.RenderPriority.Camera.Value + 1, function(_) -- line: 160
            -- upvalues: CurrentCamera (ref), Workspace (copy)
            local CurrentCamera2 = Workspace.CurrentCamera

            if CurrentCamera2 ~= nil then
                CurrentCamera2 = CurrentCamera2.CFrame
            end

            CurrentCamera = CurrentCamera2
        end)
        v12:GiveTask(function() -- line: 168
            -- upvalues: RunService (copy)
            return RunService:UnbindFromRenderStep("wobble-post-camera")
        end)
        v12:GiveTask(RunService.Stepped:Connect(function() -- line: 171
            -- upvalues: CurrentCamera (ref), Workspace (copy)
            local CurrentCamera2 = Workspace.CurrentCamera

            if CurrentCamera2 and CurrentCamera then
                CurrentCamera2.CFrame = CurrentCamera
            end
        end))
    end

    return nil
end

function self.disableScreenWobble(p11) -- line: 180
    p11.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
