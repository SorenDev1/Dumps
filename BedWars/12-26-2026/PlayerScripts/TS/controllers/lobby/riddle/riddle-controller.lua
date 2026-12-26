-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "RiddleController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RiddleController"
    p1.riddleCache = {}
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SendRiddleDataToPlayer"):Connect(function(p3, p4) -- line: 28
        -- upvalues: p2 (copy)
        p2.riddleCache[p3] = p4
    end)
end

function self.getRiddle(p5, p6) -- line: 35
    -- upvalues: RuntimeLib (copy), default (copy)
    local v3 = p5.riddleCache[p6]

    if v3 then
        return RuntimeLib.Promise.new(function(p7) -- line: 40
            -- upvalues: v3 (copy)
            return p7(v3)
        end)
    end

    local v4 = default.Client:Get("RequestRiddleData"):CallServerAsync(p6)

    v4:andThen(function(p8) -- line: 46
        -- upvalues: p5 (copy), p6 (copy)
        if p8 then
            p5.riddleCache[p6] = p8
        end
    end)

    return v4
end

KnitClient.CreateController(self.new())

return nil
