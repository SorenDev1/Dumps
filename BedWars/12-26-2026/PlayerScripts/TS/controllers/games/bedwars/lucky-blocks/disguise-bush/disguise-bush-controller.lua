-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "DisguiseBushController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DisguiseBushController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: default (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), default2 (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("ApplyBushDisguise", function(p3) -- line: 31
        -- upvalues: default (copy), ReplicatedStorage (copy), Workspace (copy), WeldUtil (copy)
        local target = p3.target
        local Character = target.Character

        if Character then
            if not Character:IsDescendantOf(Workspace) then
                Character.AncestryChanged:Wait()
            end

            local v3 = Character:WaitForChild("Humanoid", 5)

            if v3 then
                local clone = ReplicatedStorage.Assets.Misc.BushDisguise:Clone()

                v3:AddAccessory(clone)
                WeldUtil:weldCharacterAccessories(Character)
                Character.Destroying:Connect(function() -- line: 53
                    -- upvalues: clone (copy)
                    clone:Destroy()
                end)
                task.delay(60, function() -- line: 56
                    -- upvalues: clone (copy)
                    if clone then
                        clone:Destroy()
                    end
                end)

                return
            end

            if target.Character == Character and Character:IsDescendantOf(Workspace) then
                default.Warn("Timed out waiting for " .. Character:GetFullName() .. ".Humanoid")
            end
        end

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
