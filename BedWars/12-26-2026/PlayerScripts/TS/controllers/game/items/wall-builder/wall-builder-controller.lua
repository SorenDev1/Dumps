-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "WallBuilderController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WallBuilderController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: BlockEngineClientEvents (copy), Workspace (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    BlockEngineClientEvents.PlaceBlock:connect(function(p3) -- line: 28
        -- upvalues: Workspace (copy), default (copy)
        local v3 = #p3.blockType - 7
        local v4 = v3 <= 0

        if not v4 then
            v4 = string.sub(p3.blockType, v3) ~= "_builder"
        end

        if v4 then
            return nil
        end

        local LookVector = Workspace.CurrentCamera.CFrame.LookVector
        local v6 = if math.abs(LookVector.X) - math.abs(LookVector.Z) > 0 then Vector3.new(0, 0, 1) else Vector3.new(1, 0, 0)

        default.Client:Get("WallBuilderPlaced"):SendToServer({
            blockPosition = p3.blockPosition,
            direction = v6,
            blockType = p3.blockType
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
