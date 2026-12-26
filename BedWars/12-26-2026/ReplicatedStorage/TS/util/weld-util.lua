-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "WeldUtil"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 20
end

function self.rigidWeldAttachments(_, p3, p4) -- line: 22
    -- upvalues: make (copy)
    return make("RigidConstraint", {
        Name = "AccessoryRigidConstraint",
        Attachment0 = p3,
        Attachment1 = p4,
        Parent = p3.Parent
    })
end

function self.weldAttachments(_, p6, p7) -- line: 30
    -- upvalues: make (copy)
    return make("Weld", {
        Name = "AccessoryAttachment",
        Part0 = p6.Parent,
        Part1 = p7.Parent,
        C0 = p6.CFrame,
        C1 = p7.CFrame,
        Parent = p6.Parent
    })
end

function self.weldParts(_, p9, p10) -- line: 40
    -- upvalues: make (copy)
    return make("WeldConstraint", {
        Name = p10.Name,
        Part0 = p9,
        Part1 = p10,
        Parent = p9
    })
end

function self.weldPartsWithJoint(_, p12, p13, p14) -- line: 48
    local v4 = Instance.new(p14)

    v4.Name = "WELD_" .. tostring(p12) .. "_" .. tostring(p13)
    v4.Part0 = p12
    v4.Part1 = p13
    v4.C0 = CFrame.new()
    v4.C1 = p13.CFrame:ToObjectSpace(p12.CFrame)
    v4.Parent = p12

    return v4
end

function self.findFirstMatchAttachment(p15, p16, p17) -- line: 58
    -- upvalues: MapUtil (copy), Maid (copy), v1 (copy)
    local v5 = p15.firstMatchAttachment[p16]

    if v5 then
        local v6 = v5[p17]

        if (if v6 == nil then v6 else v6.Name) == p17 and v6:IsDescendantOf(p16) then
            return v6
        end

        v5[p17] = nil
    end

    local v7, v8

    for _, child in p16:GetChildren() do
        if (child:IsA("Bone") or child:IsA("Attachment")) and child.Name == p17 then
            local KneeRigAttachment = v1.endsWith(child.Name, "KneeRigAttachment")

            if KneeRigAttachment then
                local Parent = child.Parent

                if Parent ~= nil then
                    Parent = Parent.Name
                end

                if Parent == nil then
                    Parent = ""
                end

                KneeRigAttachment = v1.includes(Parent, "Upper")
            end

            if not KneeRigAttachment then
                v7 = child
                v8 = child
                break
            end
        elseif not child:IsA("Accoutrement") and not child:IsA("Tool") then
            v8 = p15:findFirstMatchAttachment(child, p17)

            if v8 then
                v7 = v8
                break
            end
        end

        v8 = nil
    end

    if v8 then
        local v9 = MapUtil.getOrCreate(p15.firstMatchAttachment, p16, {})

        v9[p17] = v8

        local v10 = Maid.new()

        v10:GiveTask(function() -- line: 118
            -- upvalues: p17 (copy), v7 (ref), v9 (copy)
            if v9[p17] == v7 then
                v9[p17] = nil
            end
        end)
        v10:GiveTask(v7:GetPropertyChangedSignal("Name"):Connect(function() -- line: 125
            -- upvalues: v10 (copy)
            v10:DoCleaning()
        end))
        v10:GiveTask(v7.AncestryChanged:Connect(function() -- line: 128
            -- upvalues: v10 (copy)
            v10:DoCleaning()
        end))
    end

    return v7
end

function self.weldCharacterAccessories(p18, p19, p20) -- line: 134
    for _, child in (p20 or p19):GetChildren() do
        if child:IsA("Accessory") then
            p18:weldAccessory(p19, child)
        end
    end
end

function self.weldAccessory(p21, p22, p23) -- line: 141
    -- upvalues: Maid (copy)
    if p23.Parent ~= p22 then
        p23.Parent = p22
    end

    local v11 = p21.characterAccessoryWelds[p23]

    if v11 then
        if v11.memoizedAttachment.attachment.Position == v11.memoizedAttachment.currentPosition and v11.weld:IsDescendantOf(p22) and v11.memoizedAttachment.attachment:IsDescendantOf(p22) then
            local Weld = v11.weld:IsA("Weld")

            if Weld then
                Weld = v11.weld.Part0

                if Weld ~= nil then
                    Weld = Weld:IsDescendantOf(p22)
                end

                if Weld then
                    Weld = v11.weld.Part1

                    if Weld ~= nil then
                        Weld = Weld:IsDescendantOf(p23)
                    end
                end
            end

            local RigidConstraint, v12

            if Weld then
                v12 = true
            else
                RigidConstraint = v11.weld:IsA("RigidConstraint")

                if RigidConstraint then
                    RigidConstraint = v11.weld.Attachment0

                    if RigidConstraint ~= nil then
                        RigidConstraint = RigidConstraint:IsDescendantOf(p23)
                    end

                    if RigidConstraint then
                        RigidConstraint = v11.weld.Attachment1

                        if RigidConstraint ~= nil then
                            RigidConstraint = RigidConstraint:IsDescendantOf(p22)
                        end
                    end
                end

                v12 = false
            end

            if v12 or RigidConstraint then
                return nil
            end
        end

        if v11 ~= nil then
            v11.weld:Destroy()
        end
    end

    local Handle = p23:FindFirstChild("Handle")

    if Handle then
        local Children = Handle:GetChildren()
        local t4

        if p23:GetAttribute("InvItem") == true and p23:GetAttribute("ArmorSlot") == nil and p23:GetAttribute("IsBackpack") == nil then
            local function v13(p24) -- line: 200
                return p24:IsA("Attachment") and (p24.Name == "RightGripAttachment" or p24.Name == "LeftGripAttachment" or p24.Name == "BodyFrontAttachment")
            end

            t4 = {}

            local n1 = 0

            for v14, v15 in Children do
                local _ = v14 - 1
                local Attachment = v15:IsA("Attachment") and (v15.Name == "RightGripAttachment" or v15.Name == "LeftGripAttachment" or v15.Name == "BodyFrontAttachment")

                if Attachment == true then
                    n1 += 1
                    t4[n1] = v15
                end
            end
        else
            t4 = {}
        end

        if #t4 ~= 0 then
            Children = t4
        end

        for _, v16 in Children do
            if v16:IsA("Attachment") then
                local v17 = p21:findFirstMatchAttachment(p22, v16.Name)

                if v17 then
                    local Bone = v17:IsA("Bone")

                    if not Bone then
                        Bone = v17.Parent

                        if Bone ~= nil then
                            Bone = Bone:IsA("Bone")
                        end
                    end

                    local v18 = if Bone then p21:rigidWeldAttachments(v16, v17) else p21:weldAttachments(v17, v16)

                    p21.characterAccessoryWelds[p23] = {
                        weld = v18,
                        memoizedAttachment = {
                            attachment = v17,
                            currentPosition = v17.Position
                        }
                    }

                    local v19 = Maid.new()

                    v19:GiveTask(function() -- line: 247
                        -- upvalues: p21 (copy), p23 (copy), v18 (copy)
                        local v20 = p21.characterAccessoryWelds[p23]

                        if v20 ~= nil then
                            v20 = v20.weld
                        end

                        if v20 == v18 then
                            p21.characterAccessoryWelds[p23] = nil
                        end
                    end)
                    v19:GiveTask(function() -- line: 260
                        -- upvalues: v18 (copy)
                        v18:Destroy()
                    end)
                    v19:GiveTask(v16.AncestryChanged:Connect(function(_, p26) -- line: 263
                        -- upvalues: v19 (copy)
                        if p26 == nil then
                            v19:DoCleaning()
                        end
                    end))
                    break
                end
            end
        end
    end

    for _, descendant in p23:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false
        end
    end
end

function self.weldModel(_, p28) -- line: 280
    -- upvalues: make (copy)
    local PrimaryPart = p28.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    for v21, descendant in (PrimaryPart:GetDescendants()) do
        local _ = v21 - 1

        if descendant:IsA("BasePart") then
            make("WeldConstraint", {
                Name = "WeldUtil_WeldModel",
                Part0 = descendant,
                Part1 = PrimaryPart,
                Parent = descendant
            })
        end
    end
end

function self.wellDescendentsToPart(_, p30) -- line: 300
    -- upvalues: make (copy)
    local Descendants = p30:GetDescendants()

    local function v22(p31) -- line: 302
        -- upvalues: p30 (copy), make (copy)
        if not p31:IsA("BasePart") then
            return
        end

        local WeldConstraint = p31:FindFirstChildWhichIsA("WeldConstraint")

        if WeldConstraint then
            WeldConstraint:Destroy()
        end

        make("WeldConstraint", {
            Name = "WeldUtil_WeldModel",
            Part0 = p31,
            Part1 = p30,
            Parent = p31
        })
    end

    for v23, v24 in Descendants do
        v22(v24, v23 - 1, Descendants)
    end
end

self.characterAccessoryWelds = {}
self.firstMatchAttachment = {}

return {
    WeldUtil = self
}
