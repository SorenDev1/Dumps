-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "AfkController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AfkController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: RunService (copy), Workspace (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)

    local CurrentCamera = Workspace.CurrentCamera
    local CurrentCamera2 = CurrentCamera
    local v3 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.CFrame.LookVector
    local v4 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.CFrame.Position
    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 41
        -- upvalues: CurrentCamera2 (ref), v3 (ref), v4 (ref), connection (ref), Workspace (copy), default (copy)
        local CurrentCamera = Workspace.CurrentCamera
        local v5 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.CFrame.LookVector

        if v5 then
            if v3 then
                local v7 = (v3 - v5).Magnitude > 1 and v4

                v7 = v7 and (v4 - CurrentCamera.CFrame.Position).Magnitude < 10

                if v7 then
                    connection:Disconnect()
                    default.Client:Get("AfkInfo"):SendToServer({
                        afk = false
                    })

                    return nil
                end

                v4 = CurrentCamera.CFrame.Position

                return
            end

            CurrentCamera2 = CurrentCamera
            v3 = v5
            v4 = CurrentCamera.CFrame.Position
        else
            CurrentCamera2 = nil
            v3 = nil
            v4 = nil
        end

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
