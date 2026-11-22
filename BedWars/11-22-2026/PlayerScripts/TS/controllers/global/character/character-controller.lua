-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CharacterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "character", "character-util").CharacterUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "CharacterController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CharacterController"
end

function self.KnitStart(_) -- line: 30
    -- upvalues: default (copy), WatchCharacter (copy), Players (copy), Workspace (copy), CharacterUtil (copy)
    WatchCharacter(function(p3, p4) -- line: 31
        -- upvalues: default (copy), Players (copy), Workspace (copy), CharacterUtil (copy)
        local v3 = p4:WaitForChild("Humanoid", 5)

        if not (if v3 == nil then v3 else v3:IsA("Humanoid")) then
            if p3.Character == p4 and p4:IsDescendantOf(Workspace) then
                default.Warn("[CharacterController] Humanoid was not available for " .. p3.Name .. " after 5 seconds.")
            end

            return nil
        end

        v3.Died:Connect(function() -- line: 44
            -- upvalues: p4 (copy), CharacterUtil (copy)
            return CharacterUtil.breakJoints(p4)
        end)

        if p3 == Players.LocalPlayer then
            v3:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            v3:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
