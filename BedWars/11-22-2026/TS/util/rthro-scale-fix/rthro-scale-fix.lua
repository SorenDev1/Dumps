-- https://lua.expert

local function getObjectValue(p1, p2, p3) -- line: 3
    local v1 = p1:FindFirstChild(p2)

    if v1 then
        return v1.Value
    end

    return p3
end

local function matchHeadToMesh(p4, p5) -- line: 11
    for _, child in pairs(p4:GetChildren()) do
        if child:IsA("Attachment") and not p5:FindFirstChild(child.Name) then
            local Vector3Value = Instance.new("Vector3Value")

            Vector3Value.Name = child.Name
            Vector3Value.Value = child.Position
            Vector3Value.Parent = p5
        end
    end

    local AvatarPartScaleType = p4:FindFirstChild("AvatarPartScaleType")

    if AvatarPartScaleType and not p5:FindFirstChild("AvatarPartScaleType") then
        AvatarPartScaleType:Clone().Parent = p5
    end
end

local function getMaxHeight(p6) -- line: 27
    local RootPart, Parent = p6.RootPart, p6.Parent
    local UpperTorso, Head = Parent.UpperTorso, Parent.Head
    local Root = Parent.LowerTorso.Root
    local Waist = UpperTorso.Waist
    local Neck = Head.Neck
    local v2 = Root.C0 * Root.C1:Inverse() * Waist.C0 * Waist.C1:Inverse()
    local v3 = v2 * Neck.C0 * Neck.C1:Inverse()

    return math.max(v2.Y + UpperTorso.Size.Y / 2, v3.Y + Head.Size.Y / 2) + RootPart.Size.Y / 2 + p6.HipHeight
end

local function rthroScaleFix(p7) -- line: 51
    -- upvalues: matchHeadToMesh (copy), getMaxHeight (copy)
    local Humanoid = p7.Humanoid
    local RootPart = Humanoid.RootPart
    local v6 = RootPart.CFrame * CFrame.new(0, -(RootPart.Size.Y / 2 + Humanoid.HipHeight), 0)
    local v7 = 5 / getMaxHeight(Humanoid)
    local BodyHeightScale = Humanoid:FindFirstChild("BodyHeightScale")
    local v8 = v7 * (if BodyHeightScale then BodyHeightScale.Value else 1)
    local Head = p7.Head
    local SpecialMesh = Head:FindFirstChildWhichIsA("SpecialMesh")
    local v9 = SpecialMesh.MeshType == Enum.MeshType.FileMesh
    local t1 = {}

    for _, child in pairs(p7:GetChildren()) do
        if child:IsA("Accessory") then
            child:FindFirstChildWhichIsA("BasePart"):FindFirstChild("AccessoryWeld"):Destroy()
            child.Parent = nil
            t1[child] = true
        end
    end

    matchHeadToMesh(Head, SpecialMesh)

    for _, descendant in pairs(p7:GetDescendants()) do
        if descendant:IsA("Motor6D") then
            local C0Position = descendant.C0.Position
            local C1Position = descendant.C1.Position

            descendant.C0 = descendant.C0 - C0Position + C0Position * v8
            descendant.C1 = descendant.C1 - C1Position + C1Position * v8
        elseif descendant:IsA("Attachment") then
            descendant.Position *= v8
            descendant.OriginalPosition.Value = descendant.OriginalPosition.Value * v8
        elseif descendant.Name == "OriginalSize" then
            local Parent = descendant.Parent

            if Parent:IsA("BasePart") then
                Parent.Size *= v8
                descendant.Value *= v8
            elseif Parent == SpecialMesh then
                for _, child in pairs(Parent:GetChildren()) do
                    if child:IsA("Vector3Value") and child ~= descendant then
                        child.Value *= v8
                    end
                end

                if v9 then
                    Parent.Scale *= v8
                    descendant.Value *= v8
                end
            end
        end
    end

    for v10, _ in pairs(t1) do
        local BasePart = v10:FindFirstChildWhichIsA("BasePart")

        BasePart.OriginalSize.Value = BasePart.OriginalSize.Value * v8
        Humanoid:AddAccessory(v10)
    end

    Humanoid.HipHeight *= v8
    RootPart.CFrame = v6 * CFrame.new(0, RootPart.Size.Y / 2 + Humanoid.HipHeight, 0)
end

return rthroScaleFix
