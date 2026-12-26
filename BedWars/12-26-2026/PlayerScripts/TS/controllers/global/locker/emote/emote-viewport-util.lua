-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "EmoteViewportUtil"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 17
end

function self.resolveAsset(_, p3) -- line: 19
    -- upvalues: ReplicatedStorage (copy)
    local v3 = ReplicatedStorage.Assets

    for _, v4 in string.split(p3, "/") do
        if v3 ~= nil then
            v3 = v3:FindFirstChild(v4)
        end

        if not v3 then
            return nil
        end
    end

    return v3
end

function self.attachModels(p4, p5, p6, p7) -- line: 33
    -- upvalues: make (copy)
    local t4 = {}

    for _, v5 in p6 do
        local v6 = if type(v5) == "string" then {
            path = v5
        } else v5
        local v7 = p4:resolveAsset(v6.path)

        if v7 then
            if v7:IsA("Accessory") then
                table.insert(t4, v7)
            elseif v7:IsA("Model") or v7:IsA("BasePart") then
                local attachTo = v6.attachTo

                if attachTo == nil then
                    attachTo = "HumanoidRootPart"
                end

                local v8 = p5:FindFirstChild(attachTo)

                if if v8 == nil then v8 else v8:IsA("BasePart") then
                    local clone = v7:Clone()
                    local PrimaryPart = if clone:IsA("BasePart") then clone else clone.PrimaryPart or clone:FindFirstChildWhichIsA("BasePart", true)

                    if PrimaryPart then
                        if clone:IsA("Model") then
                            clone.PrimaryPart = PrimaryPart
                        end

                        clone:PivotTo(v8.CFrame * (v6.offset or CFrame.new()))

                        local t5 = {
                            clone
                        }
                        local v9 = #t5
                        local Descendants = clone:GetDescendants()

                        table.move(Descendants, 1, #Descendants, v9 + 1, t5)

                        for _, v10 in t5 do
                            if v10:IsA("LuaSourceContainer") then
                                v10:Destroy()
                            elseif v10:IsA("BasePart") then
                                v10.Anchored = v6.attachTo == nil
                                v10.CanCollide = false
                                v10.CanTouch = false
                                v10.CanQuery = false
                                v10.Massless = true

                                local attachTo = v6.attachTo

                                if attachTo ~= "" then
                                    attachTo = attachTo and v10 ~= PrimaryPart
                                end

                                if attachTo ~= "" and attachTo then
                                    make("WeldConstraint", {
                                        Part0 = PrimaryPart,
                                        Part1 = v10,
                                        Parent = PrimaryPart
                                    })
                                end
                            end
                        end

                        local attachTo = v6.attachTo

                        if attachTo ~= "" and attachTo then
                            p7:GiveTask(make("Motor6D", {
                                Name = PrimaryPart.Name,
                                Part0 = v8,
                                Part1 = PrimaryPart,
                                C0 = v8.CFrame:ToObjectSpace(PrimaryPart.CFrame),
                                Parent = v8
                            }))
                        end

                        clone.Parent = p5
                        p7:GiveTask(clone)
                    else
                        clone:Destroy()
                    end
                end
            end
        end
    end

    return t4
end

return {
    EmoteViewportUtil = self
}
