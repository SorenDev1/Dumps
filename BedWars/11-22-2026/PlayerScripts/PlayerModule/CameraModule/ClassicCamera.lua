-- https://lua.expert

Vector2.new(0, 0)

local n1 = 0
local v1 = CFrame.fromOrientation(-0.2617993877991494, 0, 0)
local CommonUtils = script.Parent.Parent:WaitForChild("CommonUtils")
local FlagUtil = require(CommonUtils:WaitForChild("FlagUtil"))
local UserCameraInputDt = FlagUtil.getUserFlag("UserCameraInputDt")
local UserFixCameraFPError = FlagUtil.getUserFlag("UserFixCameraFPError")
local Players = game:GetService("Players")
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"))
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local self = setmetatable({}, BaseCamera)

self.__index = self

function self.new() -- line: 40
    -- upvalues: CameraUtils (copy), BaseCamera (copy), self (copy)
    local v4 = setmetatable(BaseCamera.new(), self)

    v4.isFollowCamera = false
    v4.isCameraToggle = false
    v4.lastUpdate = tick()
    v4.cameraToggleSpring = CameraUtils.Spring.new(5, 0)

    return v4
end

function self.GetCameraToggleOffset(p1, p2) -- line: 51
    -- upvalues: CameraInput (copy), CameraUtils (copy)
    if not p1.isCameraToggle then
        return (Vector3.new())
    end

    local currentSubjectDistance = p1.currentSubjectDistance

    if CameraInput.getTogglePan() then
        p1.cameraToggleSpring.goal = math.clamp(CameraUtils.map(currentSubjectDistance, 0.5, p1.FIRST_PERSON_DISTANCE_THRESHOLD, 0, 1), 0, 1)
    else
        p1.cameraToggleSpring.goal = 0
    end

    local v7 = math.clamp(CameraUtils.map(currentSubjectDistance, 0.5, 64, 0, 1), 0, 1) + 1

    return (Vector3.new(0, p1.cameraToggleSpring:step(p2) * v7, 0))
end

function self.SetCameraMovementMode(p3, p4) -- line: 69
    -- upvalues: BaseCamera (copy)
    BaseCamera.SetCameraMovementMode(p3, p4)
    p3.isFollowCamera = p4 == Enum.ComputerCameraMovementMode.Follow
    p3.isCameraToggle = p4 == Enum.ComputerCameraMovementMode.CameraToggle
end

function self.Update(p5, p6) -- line: 76
    -- upvalues: n1 (ref), v1 (copy), UserCameraInputDt (copy), UserFixCameraFPError (copy), Players (copy), CameraInput (copy), CameraUtils (copy)
    local v9 = tick()
    local v10 = v9 - p5.lastUpdate

    if UserCameraInputDt then
        v10 = p6
    end

    local CurrentCamera = workspace.CurrentCamera
    local _CFrame, Focus = CurrentCamera.CFrame, CurrentCamera.Focus
    local lookVector

    if p5.resetCameraAngle then
        local HumanoidRootPart = p5:GetHumanoidRootPart()

        lookVector = if HumanoidRootPart then (HumanoidRootPart.CFrame * v1).lookVector else v1.lookVector
        p5.resetCameraAngle = false
    end

    local LocalPlayer = Players.LocalPlayer
    local Humanoid = p5:GetHumanoid()
    local CameraSubject = CurrentCamera.CameraSubject
    local v11, v12

    if CameraSubject then
        v11 = CameraSubject:IsA("VehicleSeat")
        v12 = CameraSubject:IsA("SkateboardPlatform")
    else
        v12 = CameraSubject
        v11 = CameraSubject
    end

    local v13 = Humanoid and Humanoid:GetState() == Enum.HumanoidStateType.Climbing

    if p5.lastUpdate == nil or v10 > 1 then
        p5.lastCameraTransform = nil
    end

    local v14 = CameraInput.getRotation(v10)

    p5:StepZoom()

    local CameraHeight = p5:GetCameraHeight()

    if v14 ~= Vector2.new() then
        n1 = 0
        p5.lastUserPanCamera = tick()
    end

    local v15 = v9 - p5.lastUserPanCamera < 2
    local SubjectPosition = p5:GetSubjectPosition()
    local v16, v17

    if SubjectPosition and LocalPlayer and CurrentCamera then
        local CameraToSubjectDistance = p5:GetCameraToSubjectDistance()

        if CameraToSubjectDistance < 0.5 then
            CameraToSubjectDistance = 0.5
        end

        local v18 = v14
        local v19 = SubjectPosition

        if p5:GetIsMouseLocked() then
            if p5:IsInFirstPerson() then
                local v20 = if Humanoid then Vector3.new(0, 0, 0) + Humanoid.CameraOffset else Vector3.new(0, 0, 0)

                if CameraUtils.IsFiniteVector3(v20) then
                    v19 = SubjectPosition + v20
                end
            else
                local v21 = p5:CalculateNewLookCFrameFromArg(lookVector, v14)
                local MouseLockOffset = p5:GetMouseLockOffset()

                if Humanoid then
                    MouseLockOffset += Humanoid.CameraOffset
                end

                local v22 = MouseLockOffset.X * v21.RightVector + MouseLockOffset.Y * v21.UpVector + MouseLockOffset.Z * v21.LookVector

                if CameraUtils.IsFiniteVector3(v22) then
                    v19 = SubjectPosition + v22
                end
            end
        elseif v14 ~= Vector2.new() then
        elseif p5.lastCameraTransform then
            local v23 = p5:IsInFirstPerson()

            if (v11 or v12 or p5.isFollowCamera and v13) and p5.lastUpdate and Humanoid and Humanoid.Torso then
                if v23 then
                    if p5.lastSubjectCFrame and (v11 or v12) and CameraSubject:IsA("BasePart") then
                        local v24 = -CameraUtils.GetAngleBetweenXZVectors(p5.lastSubjectCFrame.lookVector, CameraSubject.CFrame.lookVector)

                        v18 = if CameraUtils.IsFinite(v24) then v14 + Vector2.new(v24, 0) else v14
                        n1 = 0
                    end
                elseif not v15 then
                    local lookVector = Humanoid.Torso.CFrame.lookVector
                    local v26 = n1

                    n1 = math.clamp(v26 + 3.839724354387525 * v10, 0, 4.363323129985824)

                    local v28 = math.clamp(n1 * v10, 0, 1)

                    if p5:IsInFirstPerson() and (not p5.isFollowCamera or not p5.isClimbing) then
                        v28 = 1
                    end

                    local v29 = CameraUtils.GetAngleBetweenXZVectors(lookVector, p5:GetCameraLookVector())

                    if CameraUtils.IsFinite(v29) and math.abs(v29) > 1E-04 then
                        v18 = v14 + Vector2.new(v29 * v28, 0)
                    end
                end
            elseif p5.isFollowCamera and not v23 and not v15 then
                local v30 = -(p5.lastCameraTransform.p - SubjectPosition)
                local v31 = CameraUtils.GetAngleBetweenXZVectors(v30, p5:GetCameraLookVector())

                if CameraUtils.IsFinite(v31) and math.abs(v31) > 1E-04 and math.abs(v31) > 0.4 * v10 then
                    v18 = v14 + Vector2.new(v31, 0)
                end
            end
        end

        local v32, v33

        if p5.isFollowCamera then
            local v34 = p5:CalculateNewLookVectorFromArg(lookVector, v18)

            v32 = CFrame.new(v19)
            v33 = if UserFixCameraFPError then CFrame.lookAlong(v32.p - CameraToSubjectDistance * v34, v34) else CFrame.new(v32.p - CameraToSubjectDistance * v34, v32.p) + Vector3.new(0, CameraHeight, 0)
        else
            v32 = CFrame.new(v19)

            local p = v32.p
            local v35 = p5:CalculateNewLookVectorFromArg(lookVector, v18)

            v33 = if UserFixCameraFPError then CFrame.lookAlong(p - CameraToSubjectDistance * v35, v35) else CFrame.new(p - CameraToSubjectDistance * v35, p)
        end

        local CameraToggleOffset = p5:GetCameraToggleOffset(v10)

        v16 = v32 + CameraToggleOffset
        v17 = v33 + CameraToggleOffset
        p5.lastCameraTransform = v17
        p5.lastCameraFocus = v16

        if (v11 or v12) and CameraSubject:IsA("BasePart") then
            p5.lastSubjectCFrame = CameraSubject.CFrame
        else
            p5.lastSubjectCFrame = nil
        end
    else
        v16 = Focus
        v17 = _CFrame
    end

    p5.lastUpdate = v9

    return v17, v16
end

return self
