-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "GamePortalController"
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
    p1.Name = "GamePortalController"
    p1.teleportTime = 0
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: default (copy), Workspace (copy)
    task.spawn(function() -- line: 31
        -- upvalues: p2 (copy), default (copy), Workspace (copy)
        local v3 = Workspace:WaitForChild("Lobby", 10)

        if not v3 then
            default.Warn("[GamePortalController] Timed out waiting for Workspace.Lobby")

            return nil
        end

        local GamePortals = v3:FindFirstChild("GamePortals")

        if GamePortals ~= nil then
            GamePortals = GamePortals:FindFirstChild("Islands")
        end

        if GamePortals then
            p2:hookPortal(GamePortals)
        end
    end)
end

function self.hookPortal(p3, p4) -- line: 48
    -- upvalues: Players (copy), default2 (copy), self (copy)
    local Portal = p4:FindFirstChild("Portal")

    if Portal then
        Portal.Touched:Connect(function(p5) -- line: 51
            -- upvalues: p3 (copy), Players (copy), default2 (copy), self (copy)
            if Players.LocalPlayer.Character and p5.Parent == Players.LocalPlayer.Character and tick() - p3.teleportTime >= self.TELEPORT_COOLDOWN then
                p3.teleportTime = tick()
                default2.Client:Get("TeleportToGame"):SendToServer({
                    game = "islands"
                })
            end
        end)
    end
end

self.TELEPORT_COOLDOWN = 5

return {
    GamePortalController = KnitClient.CreateController(self.new())
}
