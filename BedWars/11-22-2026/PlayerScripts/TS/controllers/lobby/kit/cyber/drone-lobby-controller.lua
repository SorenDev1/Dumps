-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "DroneLobbyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DroneLobbyController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: WatchCollectionTag (copy), RunService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("LobbyDrone", function(p3) -- line: 27
        -- upvalues: RunService (copy)
        local v3 = math.random()
        local PrimaryPartCFrame = p3:GetPrimaryPartCFrame()
        local v4 = v3 * 5

        RunService.RenderStepped:Connect(function(p4) -- line: 31
            -- upvalues: p3 (copy), v3 (copy), PrimaryPartCFrame (copy), v4 (ref)
            v4 += p4
            p3:PivotTo(PrimaryPartCFrame + Vector3.new(0, math.sin(6.283185307179586 * v4 * 0.2) * (v3 * 0.8 + 0.2), 0))
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
