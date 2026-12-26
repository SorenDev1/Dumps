-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ContextActionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ContextActionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "DebugController"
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
    p1.Name = "DebugController"
    p1.debugTimers = {}
    p1.debugTimerArrays = {}
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: ContextActionService (copy), KnitController (copy), default (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if PlaceUtil.isProduction() then
        return nil
    end

    ContextActionService:BindAction("debug-action", function(_, p4, _) -- line: 34
        -- upvalues: p2 (copy)
        if p4 ~= Enum.UserInputState.Begin then
            return nil
        end

        task.spawn(function() -- line: 38
            -- upvalues: p2 (copy)
            p2:debugFunction()
        end)
    end, false, Enum.KeyCode.RightShift)
    default.Client:Get("DebugResponse"):Connect(function(_) -- line: 42
        -- upvalues: p2 (copy)
        task.spawn(function() -- line: 43
            -- upvalues: p2 (copy)
            p2:responseFunction()
        end)
    end)
end

function self.debugFunction(_) -- line: 48
    -- upvalues: default (copy)
    print("[DEBUG CLIENT]: Local debug function called.")
    default.Client:Get("DebugRequest"):SendToServer({})
end

function self.responseFunction(_) -- line: 54
    print("[DEBUG CLIENT]: Server response received.")
end

KnitClient.CreateController(self.new())

return nil
