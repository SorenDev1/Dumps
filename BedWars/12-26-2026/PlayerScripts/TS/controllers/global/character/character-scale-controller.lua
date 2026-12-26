-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "CharacterScaleController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CharacterScaleController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: default (copy), WatchCharacter (copy), Workspace (copy), KnitController (copy), AccessoryUtil (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4, p5) -- line: 30
        -- upvalues: default (copy), Workspace (copy), AccessoryUtil (copy), WeldUtil (copy)
        local v3 = true

        p5:GiveTask(function() -- line: 32
            -- upvalues: v3 (ref)
            v3 = false
        end)

        local v4 = p4:WaitForChild("Humanoid", 5)

        if v3 then
            if if v4 == nil then v4 else v4:IsA("Humanoid") then
                local v5 = v4:WaitForChild("BodyDepthScale", 5)

                if not v3 then
                    return nil
                end

                if not (if v5 == nil then v5 else v5:IsA("NumberValue")) then
                    v5 = nil
                end

                local function v6() -- line: 59
                    -- upvalues: p3 (copy), p4 (copy), v3 (ref), v4 (copy), Workspace (copy), AccessoryUtil (copy), WeldUtil (copy)
                    if not v3 or p3.Character ~= p4 or not p4:IsDescendantOf(Workspace) or v4.Health <= 0 or p4:GetAttribute("Dead") == true then
                        return nil
                    end

                    local Children = p4:GetChildren()

                    local function v7(p6) -- line: 64
                        return p6:IsA("Accessory")
                    end

                    local t4 = {}
                    local n1 = 0

                    for v8, v9 in Children do
                        local _ = v8 - 1

                        if v9:IsA("Accessory") == true then
                            n1 += 1
                            t4[n1] = v9
                        end
                    end

                    for _, v10 in t4 do
                        if v10:GetAttribute("Amount") ~= nil or v10:GetAttribute("ArmorSlot") ~= nil or v10:GetAttribute("IsBackpack") == true then
                            AccessoryUtil:updateAccessoryScale(p4, v10)
                        end
                    end

                    WeldUtil:weldCharacterAccessories(p4)
                end

                local v11 = false

                local function v12() -- line: 86
                    -- upvalues: v3 (ref), v6 (copy), v11 (ref)
                    if not v3 or v11 then
                        return nil
                    end

                    v11 = true
                    task.defer(function() -- line: 91
                        -- upvalues: v6 (copy), v11 (ref)
                        v11 = false
                        v6()
                    end)
                end

                local function v14(p7) -- line: 96
                    -- upvalues: p4 (copy), v3 (ref), v6 (copy), v11 (ref)
                    if not p7:IsA("Attachment") then
                        return nil
                    end

                    local BasePart = p7:FindFirstAncestorWhichIsA("BasePart")

                    if BasePart ~= nil then
                        BasePart = BasePart.Parent
                    end

                    if BasePart ~= p4 then
                        return nil
                    end

                    if not v3 or v11 then
                        return
                    end

                    v11 = true
                    task.defer(function() -- line: 91
                        -- upvalues: v6 (copy), v11 (ref)
                        v11 = false
                        v6()
                    end)
                end

                p5:GiveTask(p4.DescendantAdded:Connect(v14))
                p5:GiveTask(p4.DescendantRemoving:Connect(v14))

                if v5 then
                    p5:GiveTask(v5.Changed:Connect(v12))
                end

                p5:GiveTask(p4.ChildAdded:Connect(function(p8) -- line: 115
                    -- upvalues: p4 (copy), AccessoryUtil (copy)
                    if not p8:IsA("Accessory") then
                        return nil
                    end

                    AccessoryUtil:updateAccessoryScale(p4, p8)
                end))
                v6()

                return
            end

            if p3.Character == p4 and p4:IsDescendantOf(Workspace) then
                default.Warn("[CharacterScaleController] Humanoid was not available for " .. p3.Name .. " after 5 seconds.")
            end
        end

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
