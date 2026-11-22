-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "TabFreezeAnticheat"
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
    p1.Name = "TabFreezeAnticheat"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: RunService (copy), Workspace (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    RunService.RenderStepped:Connect(function(p3) -- line: 31
        -- upvalues: Workspace (copy), default (copy)
        if p3 > 2.5 then
            default.Client:Get("TabFreezeAnticheat_ClientToServerReport"):SendToServer({
                report = {
                    frozenSeconds = p3,
                    endServerTime = Workspace:GetServerTimeNow()
                }
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
