-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local AnimateScriptUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animate-script-util").AnimateScriptUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local t1 = {}

function t1.isAirborneState(p1) -- line: 13
    if p1 == Enum.HumanoidStateType.Jumping then
        return true
    end

    return p1 == Enum.HumanoidStateType.Freefall
end

function t1.isGroundedState(p2) -- line: 17
    if p2 == Enum.HumanoidStateType.Landed or p2 == Enum.HumanoidStateType.Running then
        return true
    end

    return p2 == Enum.HumanoidStateType.RunningNoPhysics
end

local function isCharacterPartPair(p3, p4, p5) -- line: 21
    if p3 == nil or p4 == nil then
        return false
    end

    return p3:IsDescendantOf(p5) and p4:IsDescendantOf(p5)
end

local function isCharacterConstraint(p6, p7) -- line: 24
    local Attachment0, Attachment1 = p6.Attachment0, p6.Attachment1

    if Attachment0 and Attachment1 then
        local Attachment0Parent = Attachment0.Parent
        local Attachment1Parent = Attachment1.Parent

        if Attachment0Parent and Attachment1Parent and Attachment0Parent:IsA("BasePart") and Attachment1Parent:IsA("BasePart") then
            if Attachment0Parent == nil or Attachment1Parent == nil then
                return false
            end

            return Attachment0Parent:IsDescendantOf(p7) and Attachment1Parent:IsDescendantOf(p7)
        end
    end

    return false
end

local function destroyCharacterJoints(p8) -- line: 40
    -- upvalues: isCharacterConstraint (copy)
    for _, descendant in p8:GetDescendants() do
        if descendant:IsA("JointInstance") then
            descendant:Destroy()
        elseif descendant:IsA("WeldConstraint") then
            local Part0, Part1 = descendant.Part0, descendant.Part1

            if Part0 ~= nil and Part1 ~= nil and Part0:IsDescendantOf(p8) and Part1:IsDescendantOf(p8) or descendant:IsA("Constraint") and isCharacterConstraint(descendant, p8) then
                descendant:Destroy()
            end
        elseif descendant:IsA("Constraint") and isCharacterConstraint(descendant, p8) then
            descendant:Destroy()
        end
    end
end

local function breakJoints(p9) -- line: 51
    -- upvalues: destroyCharacterJoints (copy)
    local Humanoid = p9:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.BreakJointsOnDeath = true
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    end

    p9:BreakJoints()
    task.defer(function() -- line: 59
        -- upvalues: p9 (copy), destroyCharacterJoints (copy)
        return destroyCharacterJoints(p9)
    end)
end

t1.breakJoints = breakJoints

function t1.getCharacterScale(p10) -- line: 64
    -- upvalues: default (copy), Players (copy), Workspace (copy)
    local v1 = p10:WaitForChild("Humanoid", 5)

    if v1 then
        if v1:IsA("Humanoid") then
            local BodyDepthScale = v1:FindFirstChild("BodyDepthScale")

            if if BodyDepthScale == nil then BodyDepthScale else BodyDepthScale:IsA("NumberValue") then
                return BodyDepthScale.Value
            end
        end
    else
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p10)

        if not ((not PlayerFromCharacter or PlayerFromCharacter.Character == p10) and p10:IsDescendantOf(Workspace)) then
            return 1
        end

        default.Warn("[CharacterUtil] Timed out waiting for Humanoid in " .. p10:GetFullName())
    end

    return 1
end

function t1.getHumanoidCameraFocusPosition(p11) -- line: 85
    if not (if p11 == nil then p11 else p11.RootPart) then
        return nil
    end

    local v3 = Vector3.new(0, p11.RootPart.Size.Y / 2 + 0.5, 0)

    if p11 == nil then
        return p11
    end

    return p11.RootPart.Position + v3
end

function t1.getPlayerCameraFocusPosition(p12) -- line: 101
    local Character = p12.Character

    if Character ~= nil then
        Character = Character:FindFirstChildOfClass("Humanoid")
    end

    if not Character or not (if Character == nil then Character else Character.RootPart) then
        return nil
    end

    local v5 = Vector3.new(0, Character.RootPart.Size.Y / 2 + 0.5, 0)

    if Character ~= nil then
        Character = Character.RootPart.Position + v5
    end

    return Character
end

function t1.getHumanoidCameraFocusOffsetHeight(p13) -- line: 113
    return if if p13 == nil then p13 else p13.RootPart then p13.RootPart.Size.Y / 2 + 0.5 else nil
end

function t1.getPlayerCameraFocusOffsetHeight(p14) -- line: 124
    local Character = p14.Character

    if Character ~= nil then
        Character = Character:FindFirstChildOfClass("Humanoid")
    end

    return if Character and (if Character == nil then Character else Character.RootPart) then Character.RootPart.Size.Y / 2 + 0.5 else nil
end

function t1.sanitizeBedwarsChar(p15, p16, p17) -- line: 147
    -- upvalues: default (copy), make (copy), Workspace (copy), AnimateScriptUtil (copy), EntityUtil (copy), breakJoints (copy)
    local v6 = if p16 == nil then p16 else p16:GetAttribute("UsingKitSkinModel")

    if v6 == nil then
        v6 = false
    end

    if not (not p16 or p16:HasAppearanceLoaded() or v6 ~= 0 and v6 == v6 and v6 ~= "" and v6) then
        p16.CharacterAppearanceLoaded:Wait()
    end

    local v7 = p15:WaitForChild("Humanoid", 5)

    if not v7 then
        local v8 = if p16 then p16.Character == p15 else nil

        if not ((not p16 or v8) and p15:IsDescendantOf(Workspace)) then
            return nil
        end

        default.Warn("[CharacterUtil] Timed out waiting for Humanoid in " .. p15:GetFullName())

        return nil
    end

    if not (if p17 == nil then p17 else p17.ignoreScale) then
        if not v7:FindFirstChild("BodyHeightScale") then
            make("NumberValue", {
                Name = "BodyHeightScale",
                Value = 1,
                Parent = v7
            })
        end

        if not v7:FindFirstChild("BodyWidthScale") then
            make("NumberValue", {
                Name = "BodyWidthScale",
                Value = 1,
                Parent = v7
            })
        end

        if not v7:FindFirstChild("BodyDepthScale") then
            make("NumberValue", {
                Name = "BodyDepthScale",
                Value = 1,
                Parent = v7
            })
        end

        if not v7:FindFirstChild("HeadScale") then
            make("NumberValue", {
                Name = "HeadScale",
                Value = 1,
                Parent = v7
            })
        end
    end

    v7.BreakJointsOnDeath = true
    v7:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    v7:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    v7.Died:Connect(function() -- line: 205
        -- upvalues: p15 (copy), breakJoints (copy)
        return breakJoints(p15)
    end)
    v7.RequiresNeck = false

    if v6 == true then
        return nil
    end

    local AppliedDescription = v7:GetAppliedDescription()

    AppliedDescription.Torso = 0
    AppliedDescription.RightLeg = 0
    AppliedDescription.LeftLeg = 0
    AppliedDescription.RightArm = 0
    AppliedDescription.LeftArm = 0

    if not (if p17 == nil then p17 else p17.ignoreScale) then
        AppliedDescription.HeadScale = 1
        AppliedDescription.DepthScale = 1
        AppliedDescription.WidthScale = 0.95
        AppliedDescription.HeightScale = 1
        AppliedDescription.BodyTypeScale = 0
        AppliedDescription.ProportionScale = 1
    end

    local v9 = EntityUtil:getEntity(p15)

    if v9 ~= nil then
        v9 = v9:getInstance()
    end

    if v9 then
        AnimateScriptUtil.validateAnimations(v9)
    end

    if not (if p17 == nil then p17 else p17.ignoreScale) then
        v7:ApplyDescription(AppliedDescription)
    end

    for _, descendant in p15:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Smoke") then
            descendant:Destroy()
        end
    end

    local t2 = {}

    for _, child in p15:GetChildren() do
        if child:IsA("Accessory") and child.Name ~= "HatAttachment" then
            local MeshPart = child:FindFirstChildOfClass("MeshPart")

            if MeshPart then
                local t3 = {
                    MeshPart.Size.X,
                    MeshPart.Size.Y,
                    MeshPart.Size.Z
                }

                local function v10(p18, p19) -- line: 273
                    return p19 < p18
                end

                table.sort(t3, v10)

                local v11 = t3[1]
                local Descendants = child:GetDescendants()

                local function v12(p20) -- line: 282
                    return p20:IsA("WrapLayer")
                end

                local v13

                for v14, v15 in Descendants do
                    local _ = v14 - 1

                    if v15:IsA("WrapLayer") == true then
                        v13 = v15
                        break
                    end

                    v13 = nil
                end

                local v16, v17

                if v13 then
                    local _ = t2[child.AccessoryType]

                    v16 = 3
                    v17 = true
                else
                    v16 = 3.5
                    v17 = false
                end

                if v16 < v11 or v17 then
                    child:Destroy()
                elseif v13 then
                    t2[child.AccessoryType] = child.Name
                end
            end
        end
    end
end

return {
    CharacterUtil = t1
}
